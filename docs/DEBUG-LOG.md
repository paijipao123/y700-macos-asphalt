# Y700 Gen2 (asphalt) UniXNU macOS 移植排查记录 v1-v22

日期：2026-12-26，真机 TB320FC 12+256。

## 2026-12-26 构建进展（用户已同意跑构建脚本）

- 克隆 UniXNU 主仓库并 checkout 钉版 f383c9f（src/UniXNU），uefi-liuqin checkout 54cbe7d（reference/uefi-liuqin），asphalt 软链到 src/UniXNU-asphalt。
- defconfig asphalt_macos_defconfig 成功，fetch 拉到 epiloguess/UniXNU-sm8475-common@a8b37cd0（out/feeds/），另软链 UniXNU-sm8475-common 指向 feed（preflight 脚本按此路径找 dts）。
- asphaltPkg 确认未发布（uefi-liuqin 无 Platforms/Lenovo，asphalt 仓库无 overlay）。已从 liuqinPkg 派生 Platforms/Lenovo/asphaltPkg：改名 asphalt、SMBIOS Lenovo Legion Y700 Gen 2、帧缓冲 1600x2560、新 GUID 0F665E87-41BA-40C8-945A-AF6CCCBA1798、BINARIES_DEVICE=pong（复用 SM8475 QcomPkg 二进制，与 liuqin 同做法）、MemoryMap/ConfigurationMap 沿用 SM8475 参考值（pong/liuqin 两份除注释外完全相同）。Resources/Configs/asphalt.toml 复制 liuqin.toml（FD base 0xA7100000 size 0x300000，SM8475 通用窗口，Lenovo 真机未验证）。
- firmware 构建成功：reference/uefi-liuqin/Build/asphaltPkg/DEBUG_CLANGPDB/FV/SILICIUM_UEFI.fd（3.0M），日志 logs/firmware5.log。含 framework DarwinBoot + UniXNU 菜单。
- 坑：build-linux.sh 的 PROXY 默认作者局域网 192.168.122.216:7890，必须传 PROXY=$https_proxy；JOBS 默认 64，本机 4 核传 JOBS=4；llvm-lib 在 /usr/lib/llvm-23/bin 需加 PATH；apt 镜像 cogentco/azure 抽风，换 archive.ubuntu.com 后正常（ubuntu.sources 已改，备份 /tmp/ubuntu.sources.bak）。
- 内核工具链 setup-toolchain.py 构建中（编 clang/cctools/mig/iig/lzfse 到 /opt/unixnu-linux），日志 logs/toolchain2.log。之后跑 kernel（slice 0 defconfig）-> package -> unixnu release 出 boot.img。
- 工具链改用预编译：Lsm-cn/UniXNU toolchain-v1 release 的 unixnu-linux.tar.gz（58M，llvm commit 与 setup-toolchain.py 钉版相同 58c46bae，__builtin_xnu_type_summary 验证通过），解压到 /opt/unixnu-linux，shims（xcrun/plutil/codesign）从 scripts/linux 拷到 /usr/bin。本地编 clang 到 781/3136 步时停掉。tarball 留在 unixnu-linux.tar.gz。
- kernel slice 0 构建成功（不用 --os，否则 per_os 强制 ufs defconfig）：out/asphalt/macos-27.3-26C5035r/asphalt_macos/kernel/kernel.macho 136M，日志 logs/kernel4.log。prelink 从 Apple CDN 拉了 UniversalMac_27.3_26C5035r_Restore.ipsw 的 kernelcache（out/ipsw/）。
- package、payload 成功：payload.img 160MiB，kernel_args 含 native-ufs-probe=13（board.toml 原样，slice0 内核 NATIVE_UFS=n），unique-chip-id 用占位 00000001。
- boot.img 打包成功：boot-slice0.img，170934272 字节（164M），header v4，日志 logs/bootimg2.log。dtb 用 payload 步产出的 device-tree/hardware.dtb。
- 未验证项：asphaltPkg 派生版（FD base/内存映射/帧缓冲 1600x2560/BINARIES_DEVICE=pong）零真机验证；unique_chip_id 占位；原厂 boot DTB 未采集。
- 上机：fastboot boot boot-slice0.img（RAM 启动不写分区），预期 UniXNU 菜单 10s 超时后 DarwinBoot 加载 XNU，vc-text 文本控制台，最后停在 no root / root policy 相关行。黑屏/卡 splash/重启都拍照记录等待时长。不要 flash 任何分区。

## 2026-12-26 slice 0 瘦身（abl 无 fastboot boot，boot_a 96MiB）

- 真机反馈：`fastboot boot` 返回 unknown command（Lenovo abl 阉割）；boot_a 0x6000000=96MiB，recovery_a 100MiB，vendor_boot_a 96MiB，vm-bootsys_a 262MiB（abl 不从此启动），current-slot a，unlocked yes。原 boot-slice0.img 164MiB 刷不进去。
- payload 构成：160MiB FAT 里只有 kernel.macho 142,180,352B（135.6MiB）+ ADT 15,692B + unixnu.toml 502B，其余全是 FAT 空闲。kernel.macho 是 macOS fileset prelink（__TEXT_EXEC 55MiB、__LINKEDIT 37MiB 符号、__PRELINK_TEXT 13MiB、__DATA_CONST 13MiB），gzip -9 压到 36.7MB，xz 23.6MB——压缩率足够，不需要裁 kext/strip。
- 路线：框架自带 ramdisk_compression="uefi-chunks"（sheng 在用）：FAT 按 1MiB 独立 TianoCompress，UniXNURamDiskDxe 1MiB 缓存按需解码，DarwinBoot 也认 UNXNFAT1。board.toml [bootimg.image] 加 ramdisk_compression="uefi-chunks"、ramdisk_max_bytes=80MiB。
- 顺带发现 bug：派生 asphaltPkg 的 DSC/FDF 缺 UniXNURamDiskDxe（官方 required integration 必需，原 FD 里没有，payload 本来就发现不了）。已补 DSC [Components] + FDF INF + HobLib/FdtLib 映射，firmware 重编成功（logs/firmware6.log），FV 里已有 75CA63AD UniXNURamDiskDxe。DiskIoDxe/PartitionDxe/Fat 本来就在 Include 里。
- 新镜像：boot-slice0-small.img，42,831,872B（40.8MiB），header v4，kernel 字段 shim+FD 3,150,897B，ramdisk uefi-chunks 39,667,184B（逻辑 160MiB，160 chunks），boot.json 已更新。主机验证：ANDROID! 魔数、UNXNFAT1 头、ramdisk decode 往返与原 payload.img sha256 一致（b7bc4c68...）。距 boot_a 上限余 55MiB。
- 备选路线评估（未采用）：拆 vendor_boot/dtbo 需改 RamDiskDxe 拼接逻辑，无必要；刷 recovery_a 100MiB 同样装不下未压缩镜像且按键启动多一层变量；改 GPT 扩 boot 风险最高，拒绝。
- 上机步骤：先在 TWRP/系统里 dd 备份 boot_a（及 vendor_boot_a/vbmeta_a）到 /sdcard 并拷出平板；fastboot flash boot_a boot-slice0-small.img；fastboot reboot。预期 UniXNU 菜单 10s 超时 → DarwinBoot → XNU vc-text 文本 → 停 no root 附近。恢复：fastboot flash boot_a boot_a-backup.img。不要碰 abl，不要 relock，vbmeta 先不动（unlocked 应放行，AVB 报错再议）。
- 未验证：uefi-chunks 在 Lenovo abl 下的 initrd 传递（vendor_boot ramdisk 拼接是否污染尾部，理论上 RamDiskDxe 按逻辑大小读、尾部忽略）；asphaltPkg 派生版其余未验证项同前。

## 2026-12-26 slice 0 上机失败与 v2

- 现象：boot-slice0-small.img 刷 boot_a，关 AVB 后仍第一屏（bootloader unlocked）2 秒内回 fastboot，无 UniXNU 菜单。
- 结构检查：header v4，kernel=BootShim(112B)+FD(3MiB)+appended dtb(5057B)，ramdisk uefi-chunks 39.7MB，cmdline 空，os_version 13.0.0/2024-06，sig_size 4096 全零。
- 头号嫌疑：BootShim ARM64 header 的 text_offset 被框架写成 FD_BASE=0xA7100000。ARM64 协议里 text_offset 是相对 DRAM 基址的加载偏移，正常为 0；abl 按 0x80000000+0xA7100000=0x127100000 加载正好落在 DRAM bank 空洞（bank0 止于 0xEA000000，bank1 起于 0xED900000）→ 加载/跳转失败回 fastboot。liuqin 走 fastboot boot 时 abl 可能忽略 text_offset，刷 boot 路径则按协议走，故此差异只在 Lenovo 刷入时暴露。
- v2：boot-slice0-v2.img（同大小 42,831,872B），只改两处：text_offset 改 0（shim 仍自拷贝 FD 到 0xA7100000，该地址在 bank0 内、Qualcomm UEFI 窗口内），os_version 升 15.0.0/2025-06（防 rollback/os 版本检查）。其余 kernel/ramdisk/dtb 不变。
- 若 v2 仍回 fastboot：需要用户提供原厂 boot_a、vendor_boot_a 备份镜像（对比 header/os_version/cmdline/dtb 表）和 uefi_a 提取的 uefiplat.cfg（确认 Lenovo FD 窗口地址是否 0xA7000000），再排查 FD base 覆盖 abl、appended dtb 无 msm-id 被 abl 拒、vendor_boot 匹配。
- 上机：fastboot flash boot_a boot-slice0-v2.img && fastboot reboot，拍照记录；恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v2 上机：UEFI 跑起，SPMI external abort，v3 摘驱动链

- 现象：v2 刷 boot_a 后屏幕出 ArmCpuDxe 异常转储：Data abort Synchronous external abort，ESR 0x96000010 (EC 0x25)，FAR 0x00000000C6E3008，ELR 0xFE496870，LR 0xFE495964，SP 0xA764B920，ASSERT [ArmCpuDxe] CpuExceptionHandlerLib.c(438)。text_offset 修复有效，abl 已加载 shim+FD，UEFI DXE 阶段崩。
- FAR 分析：0x0C6E3008 落在 SM8475 SPMI PMIC arbiter 的 chnls 窗口 0x0C500000+0x400000 内（core 0x0C400000 / obsrvr 0x0C440000 / cnfg 0x0C42D000 / intr 0x0C4C0000，sm8450.dtsi 与 pong.dts 一致；栈上亦有 0x0C440018/0x0C44001C、0x0C500010/0x0C500014、偏移 0x1E3000）。即 pong 二进制 SPMI/PMIC 驱动链按 pong 的 PMIC 配置（devcfg 内嵌于 pong QcomPkg 二进制）访问 channel，Y700 的 PMIC 组合/PPID 分配不同，访问未实现 channel 触发 external abort。源码配置里无此地址常量，是二进制驱动运行时算出的。
- v3 修复：asphaltPkg Include/DXE.inc 与 APRIORI.inc 注释掉 SPMIDxe、PmicDxeLa、ButtonsDxe、PmicGlinkDxe（slice 0 不需要 PMIC/按键；UniXNU 菜单靠超时）。固件重编成功（logs/firmware7.log，PATH 需 /usr/lib/llvm-23/bin，dtc 已装），FV 里已无 PmicDxe/SPMIDxe 字符串。bootimg 需显式 --ramdisk out/.../asphalt_macos/payload/payload.img（否则 ramdisk empty 只出 3M），再打 v2 同款补丁（text_offset 清零、os_version 15.0.0/2025-06）。
- 产物：boot-slice0-v3.img 42,831,872B，与 v2 同大小，header v4。未真机验证。
- 上机：fastboot flash boot_a boot-slice0-v3.img && fastboot reboot，拍照。预期 UniXNU 菜单 → DarwinBoot → XNU vc-text → 停 no root。若再崩，拍全屏（尤其 FAR/ELR）；下一嫌疑是其余 pong Qcom 驱动（Clock/Vcs/Tsens/Limits 等）。恢复刷回 boot 备份。不要碰 abl，不要 relock。
- 后续若要恢复 PMIC/按键：需要原厂 uefi_a 提取的 devcfg/uefiplat.cfg 与原厂 DTB 确认 Y700 PMIC SID/PPID，或换 asphalt 原厂 QcomPkg 二进制；slice 0 阶段不需要。

## 2026-12-26 v3 上机：RamDiskDxe translation fault，v4 三修

- 现象：v3 驱动逐个加载（视频抽帧确认：Project Silicium for Lenovo Legion Y700 Gen 2、Loading driver 列表，最后一行 UniXNURamDiskDxe.efi at 0xFBCE1000 EntryPoint 0xFBCE2AEC），随即 Synchronous Exception at 0xFBCE4D98；照片：Data abort Translation fault second level，ESR 0x96000006，FAR 0x00000000B4DBF000，ELR 0xFBCE4D98（在 RamDiskDxe 镜像内）。
- FAR 分析：0xB4DBF000 落在 MemoryMapLib 未声明的 DRAM 空洞 0xA8000000-0xB8000000（UEFI RESV 止于 0xA8000000，Display Reserved 起于 0xB8000000）。ABL 把拼接 initrd（vendor_boot ramdisk + boot generic ramdisk）放在 splash 区正下方：0xB8000000-0xB4DBF000=50.25MiB = vendor ramdisk 约12.4MiB + 我们的 uefi-chunks 37.8MiB。FAR 即 initrd 起始地址，RamDiskDxe 首次读 CompareMem 就因该区未映射进 DXE 页表而 translation fault。liuqin/sheng 的 ABL 放置位置落在已映射区，故未暴露。
- 顺带发现真 bug：实际编进 FD 的是 uefi-liuqin Platforms/Nothing 的旧版 UniXNURamDiskDxe（DeviceBuild PackagesPath 优先于 framework {tree}/package），旧版根本没有 uefi-chunks/UNXNFAT1 解压逻辑，只把压缩 ramdisk 原样发布为块设备。已把 framework 版 RamDiskDxe.c/.inf 覆盖进 uefi-liuqin 对应目录（本地 overlay）。
- v4 三修：(1) MemoryMapLib 新增 {"Initrd",0xA8000000,0x10000000,AddMem,MEM_RES,SYS_MEM_CAP,Reserv,WRITE_BACK_XN} 映射 initrd 空洞且防 DXE 分配器覆盖；(2) RamDiskDxe 换 framework 版（带 uefi-chunks 解压）；(3) RamDiskDxe 扫描 UNXNFAT1 签名定位被 vendor ramdisk 顶在后面的 packed payload 并 rebase（同时删掉后面把 mRamBase 重置回 Start 的一行）。固件重编成功 logs/firmware9.log，efi strings 确认含 packed payload offset 日志。
- 产物：boot-slice0-v4.img 42,831,872B，header v4，已打 text_offset 清零 + os_version 15.0.0 补丁。未真机验证。
- 上机：fastboot flash boot_a boot-slice0-v4.img && fastboot reboot，拍照。预期 UniXNURAMDISK packed 日志 → UniXNU 菜单 → DarwinBoot → XNU vc-text → 停 no root。若再崩拍全屏 FAR/ELR。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v4 上机：UniXNU 菜单出，DarwinBoot Load Error，v5 诊断版

- 现象：v4 菜单正常（UniXNU 0.1.0，config \EFI\UniXNU\unixnu.toml，条目 macOS (native, EL1) Y700 2023），选中返回 Load Error，drivers 0/0、kits 0、acpi 0。abl→shim→FD→DXE→RamDisk payload 发现→config→菜单全通，卡在 DarwinBoot 加载内核。
- 排查结论：payload FAT 文件齐（unixnu.toml 502B、Payloads/kernel.macho 142,180,352B、kernel.macho.adt 15,692B），toml 路径 Payloads/kernel.macho 相对 \EFI\UniXNU 解析正确；主机侧复刻 ParseKernel 全过（fileset、10 段、entry 0xfffffff00bbac488、span 135.6MiB、80 entries），内核文件本身没问题。EFI_LOAD_ERROR 在 DarwinBoot 里只有 ParseKernel/Kext staging/窗口溢出/DescribeWindow 几处；ADT 无 excluded 表走 AllocateWindow。头号嫌疑：真机读到的 kernel 数据与主机不一致（uefi-chunks 解码/FAT 大文件读损坏）导致 ParseKernel 失败；次嫌疑：owned_memory_size 0x17cc00000≈5.95GiB 窗口过大（但那通常报 Out of Resources）。
- v5 两改：(1) DarwinBoot 加 DiagDraw 大字诊断（本地改 drivers/DarwinBoot/.../DarwinBoot.c，build tree 硬链接同一文件）：失败时屏幕停 20 秒显示 DBFAIL stage N status、kernel u32 校验和（主机值 0x34534323）、window 大小。stage: 1 读 kernel / 2 ParseKernel / 3 读 ADT / 4 ADT 解析完 / 5 读 video / 6 分配窗口。校验和对不上=数据损坏，对得上且 stage2=解析逻辑问题，stage>=4 看 status。(2) board.toml owned_memory_size 0x17cc00000→0x40000000（1GiB），payload 重打确认 ADT darwinboot-memory-size=0x40000000。
- 构建：firmware logs/firmware10.log、package logs/package3.log、payload logs/payload2.log（需 UNIXNU_UNIQUE_CHIP_ID=00000001，不带 --os）、bootimg logs/bootimg7.log（显式 --uefi/--dtb hardware.dtb/--ramdisk payload.img）。产物 boot-slice0-v5.img 42,831,872B，已打 text_offset 清零 + os_version 15.0.0/2025-06 补丁；DarwinBoot.efi 内含 DBFAIL 字符串（FD 为压缩 FV，镜像里查不到明文属正常）。
- 上机：fastboot flash boot_a boot-slice0-v5.img && fastboot reboot，选条目后若失败屏幕会停 20 秒大字，拍 DBFAIL 那屏；若进 XNU 文本拍最后一行。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v5 诊断：ParseKernel subtype 精确比较 bug，v6 修复

- 现象：DBFAIL stage 2 Load Error，kernel sum 34534323 与主机一致，数据无损坏。另 PONG INITRD FDT Not Found、PMIC GPIO protocol 失败（摘 PMIC 驱动的已知副作用，非卡点）。
- 根因：逐行复刻 ParseKernel 后定位——fileset 父头 cpu subtype 0xc0000002，com.apple.kernel 成员头 0x80000002，DarwinBoot 原代码 `(U32(Header+8) != U32(Data+8))` 全字精确比较，capability 高位（0xc0 vs 0x80）不同即 Load Error。ParseKernelHeader 本身是掩码比较（&0x00ffffff），唯独此处漏掩码。本地 prelink 产出的 collection 父/成员 capability 位不一致（官方/liuqin/sheng 的 kernel 恰好一致故未暴露）。
- 修复：DarwinBoot.c 该比较改掩码 &0x00ffffff；另给 ParseKernelHeader/ParseKernel 内 17 个 EFI_LOAD_ERROR 返回点编号 mDiagSub，DBFAIL 行显示 stage+sub。主机复刻修复后全过（80 fileset 条目、member 10 段、entry 一致）。
- 构建：firmware logs/firmware11.log（dtc 缺失且 apt 锁被系统 replay 占用，用 /tmp/shim/dtc 拷贝既有 hardware.dtb 绕过 preflight，DTS 未改故等价）、bootimg logs/bootimg8.log，产物 boot-slice0-v6.img 42,831,872B，已打 text_offset 清零 + os_version 15.0.0/2025-06 补丁。payload/kernel 未动。
- 上机：fastboot flash boot_a boot-slice0-v6.img && fastboot reboot，选条目。预期过 ParseKernel → ADT/窗口 → DarwinEnter → XNU vc-text → 停 no root。若 DBFAIL 拍 stage/sub/sum；若 XNU panic 拍最后行。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v6 上机：hand-off 后内核静默，v7 修窗口落错 bank

- 现象：v6 DarwinBoot hand-off to kernel，绿块出现（已跳转），之后无输出停住。kernel pa 0x840004000，window 0x40000000，video 0xB8000000 1600x2560，CurrentEL 1。
- 根因嫌疑（强）：ADT chosen dram-base=0x900000000、dram-size=0x17ce00000（DTS memory@900000000），但 AllocateWindow first-fit 把 1GiB 窗口放在 0x840000000 的 bank（RamManager 把所有 bank 加为 conventional），不在 ADT 声明的 DRAM 范围内；且 boot_args MemorySize=1GiB 与 ADT dram-size 5.95GiB 不一致。v5 把 owned_memory_size 从原设计 0x17cc00000 缩到 1GiB 是诱因（大窗口只能落进 0x900000000 的 6GiB bank）。
- v7 三改：(1) board.toml owned_memory_size 恢复 0x17cc00000；(2) DarwinBoot 扫描 ADT dram-base/dram-size，AllocateWindow 约束窗口必须落在 ADT DRAM 范围内（候选不在范围内时改用范围内首个对齐地址），并打印 adt dram 行；(3) hand-off 前左下角画青色方块（右下绿块为跳转标记），区分内核是否清屏/重绘。
- 构建：firmware logs/firmware13.log、payload logs/payload3.log（UNIXNU_UNIQUE_CHIP_ID=00000001）、bootimg logs/bootimg9.log，产物 boot-slice0-v7.img 42,831,872B，已打 text_offset 清零 + os_version 补丁（header 偏移16 改 0x1e000196）。
- 上机：fastboot flash boot_a boot-slice0-v7.img && fastboot reboot，选条目。预期 kernel pa 落在 0x900000000 附近、window 0x17cc00000，之后 XNU vc-text 文本。若仍静默，拍全屏（看 pa/dram 行、青/绿块是否还在、屏幕是否被清）。恢复刷回 boot 备份。不要碰 abl，不要 relock。
- 未排除：vc-text 帧缓冲 0xB8000000 在窗口外、unique_chip_id 占位、ADT 节点缺失；窗口修正后若仍无输出再逐个查。

## 2026-12-26 v7 上机：大窗口无处落，v8 加 XNU DRAM 段 + 输入现状

- 现象：DBFAIL stage 6 Out of Resources，window 0x17CC00000，adt dram 0x900000000+0x17CE00000；FREE 只有 BAB00000+500000、E5700000+3100000、F1400000+6C00000、F8000000+26B4000、FFC00000+400000 低地址小块。菜单触摸/音量键都选不了，只能等超时。
- 根因：UEFI 内存图里没有 0x900000000 大 bank。MemoryMapLib 只声明低地址区 + HYP Reserved 0x830000000+0x10000000；高 bank 本应由 RamManagerDxe 经 Qcom RamPartition 协议（pong EnvDxe）加入，但 asphalt 上该协议没报这段（v6 的 1GiB 窗口能落在 0x840000000，说明部分高 bank 有报、0x900000000 段没有或被切碎）。真机五段 bank（asphalt.dts，12GB）：0x80000000+0x6A000000、0xED900000+0x12700000、0x800000000+0x39900000、0x840000000+0xC0000000、0x900000000+0x180000000。
- v8 改动：MemoryMapLib 新增 {"XNU DRAM", 0x900000000, 0x17CE00000, AddMem, SYS_MEM, SYS_MEM_CAP, Conv, WRITE_BACK_XN}，与 ADT dram-base/size 一致，尾部避开 ramoops 0xA7CE00000+2MiB；与已有描述符无重叠（HYP Reserved 止于 0x840000000），RamManager 会先减已有描述符再加 partition 段，重复上报无害。另 DarwinBoot 失败诊断 FREE 列表改为优先显示 >=0x800000000 或 >=256MiB 的 conventional 段（v7 诊断按 map 顺序只显示前几块低地址，误导排查）。
- 输入现状：菜单只读 ConIn 键盘（Menu.c ReadKeyStroke），无触摸（SimplePointer/AbsolutePointer 驱动全树没有，触摸 IC 无 UEFI 驱动）；音量键走 PMIC GPIO，ButtonsDxe/SPMIDxe/PmicDxeLa v3 已摘（pong PMIC 配置在 asphalt 上 external abort），恢复需原厂 devcfg/PMIC 配置，slice 0 阶段不做。可用办法：USB 键盘（UsbKbDxe/XhciDxe 在包里，OTG 转接）方向键+回车选；否则等超时自动进默认 macOS 条目，slice 0 不受影响。
- 构建：firmware logs/firmware14.log、bootimg logs/bootimg10.log，产物 boot-slice0-v8.img 42,831,872B，已打 text_offset 清零 + os_version 15.0.0/2025-06（0x1e000196）补丁，header v4/ANDROID!/ARMd 魔数验证。
- 上机：fastboot flash boot_a boot-slice0-v8.img && fastboot reboot，等超时或 USB 键盘选 macOS。预期窗口落在 0x900004000 附近、window 0x17CC00000，hand-off 后 XNU vc-text 文本停 no root。若 DBFAIL 拍 stage/sub/FREE 全屏；若 hand-off 后静默拍全屏看 pa 行与青/绿块。恢复刷回 boot 备份。不要碰 abl，不要 relock。
- 未验证：Conv 大段加入后 DXE 页表/分配器行为、AllocatePages 5.95GiB EfiLoaderCode、XNU 在正确 bank 内是否出字。

## 2026-12-26 v8 上机：窗口差 133MiB，v9 缩 owned_memory_size

- 现象：DBFAIL stage 6 Out of Resources，FREE 900000000+174667000、A7CE00000+3200000 等，window 17CC00000。大段已进内存图但比窗口小一截。
- 差额分析（实锤）：ADT 段 0x17CE00000 - FREE 0x174667000 = 0x8799000 = kernel.macho 142,180,352B (0x8798000) + 1 页。DarwinBoot 先 ReadFile 把 kernel 读进 AllocatePool，EDK2 pool 从 0x900000000 bank 顶部切走这 135.6MiB，剩余连续 FREE 0x174667000，窗口要求整段连续 0x17CC00000，差 0x8599000≈133.6MiB 塞不下。
- 修法选择：只缩 owned_memory_size 0x17CC00000→0x170000000（5.75GiB），不改分配顺序、不挪 kernel pool。理由：(1) dram_size 0x17CE00000 是物理真值，生成器强制与 DTS memory 节点一致（devicetree.py），改它要连 DTS 一起改、波及 abl 读的 hardware.dtb；(2) 原设计本就是 dram=owned+2MiB 不等，XNU 的 span 以 boot_args PhysicalBase/MemorySize 为准（DarwinBoot.c MemorySize=WindowSize），窗口落在 dram 范围内即可，三者关系：dram [0x900000000,+0x17CE00000) ⊃ window [0x900004000,+0x170000000)，MemorySize=0x170000000；(3) 先分配窗口再读 kernel 的重构风险大（窗口占满后 kernel pool 要去别的 bank，PlaceImage/CopyMem 顺序全动），slice 0 不值得。
- 余量：FREE 0x174667000 - 候选偏移 0x4000 - 窗口 0x170000000 = 0x4663000≈70MiB（FREE 是失败时实测值，已含 ADT/trustcache 等全部 pool 分配）。
- 构建：board.toml owned_memory_size 改 0x170000000（附注释）；payload logs/payload4.log（dtc 缺失，/tmp/shim/dtc 复用既有 hardware.dtb，DTS 未改等价；UNIXNU_UNIQUE_CHIP_ID=00000001）；payload.img 内 ADT 验证 darwinboot-memory-size=0x170000000、dram-base=0x900000000、dram-size=0x17CE00000；bootimg logs/bootimg11.log（PATH 需 /usr/lib/llvm-23/bin），产物 boot-slice0-v9.img 42,831,872B，已打 text_offset 清零 + os_version 0x1e000196 补丁，ANDROID!/ARMd 魔数验证。固件未动（DarwinBoot 从 ADT 读窗口大小）。
- 上机：fastboot flash boot_a boot-slice0-v9.img && fastboot reboot，等超时或 USB 键盘选 macOS。预期 adt dram 行 window 0x170000000，kernel pa 0x900004000 附近，hand-off 后 XNU vc-text 文本停 no root。若 DBFAIL 拍 stage/sub/FREE 全屏；若 hand-off 后静默拍全屏看 pa 行与青/绿块。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v9 上机：正确 bank 仍静默，v10 entry probe 诊断版

- 现象：v9 hand-off 成功，kernel pa 0x900004000（ADT dram 0x900000000 内），window 0x170000000，绿块（右下 slot0）+ 黄块（左下）都在，XNU 无任何输出，屏幕停在 DarwinBoot hand-off 文本。照片 [photo] 等 5 张。黄/绿块未被清掉 => XNU 没清屏/没画 console，挂在 vc-text 初始化之前或帧缓冲写不可见。
- 排查：video base 0xB8000000 display=1 row=6400 1600x2560 depth=32，BootVideo.h 中 Video[1]=1 即 v_display，vc-text=1 时 pe_init.c 切 kPETextMode 并 console_mirror=true（镜像 serial）。帧缓冲在窗口外是各机型通用（liuqin 同为 ABL splash 0xb8000000，DTS framebuffer@b8000000+0x2b00000 no-map），暂不列头号嫌疑。ADT 完整：chosen(dram-base/size、unique-chip-id 占位、darwinboot-memory-size)、cpus cpu0-7(qcom,kryo、timebase-frequency)、memory-map、buttons 均在。timebase 19.2MHz 与 DTS timer clock-frequency 一致。EL1、SCTLR/TCR 正常，DarwinEnter 关 MMU/cache 后 br entry，x0=boot_args PA 保留。
- 未排除：serial 镜像（serial=0 + console_mirror 写 serial console 可能卡）、早期 pmap/bootstrap（PA>4GiB）、GIC/PSCI/cpu 亲和、ArmDTPlatform 早期挂点。先用框架自带 entry probe 分段，不盲改参数。
- v10 改动：board.toml [payload] 加 entry_probe_reset_delay=10（panic_screen 仍 false：实测 panic screen 0xa37 字节塞不进本内核 cave，padding 止于 0xfffffff00bbacff0，工具拒绝）。payload 重打 logs/payload5.log（probe 打进 payload 副本 kernel.macho 并 seal-source-crypto），bootimg logs/bootimg12.log，产物 boot-slice0-v10.img 42,831,872B，已打 text_offset 清零 + os_version 0x1e000196 补丁，ANDROID!/ARMd 验证。kernel_args 未动（保持单变量）。
- 上机判读：右下角方块从左到右 slot0 绿(DarwinBoot)/slot1 蓝(stage1 内核入口 MMU off)/slot2 品红(stage2 MMU 开启前)。无蓝块=没进内核入口；蓝无品红=挂 start_first_cpu 早期；蓝+品红且约 10 秒后自动重启(stage3 PSCI SYSTEM_RESET)=MMU 已开，挂在 pmap/PE/console 之后，下一步查 serial 镜像/vc-text/ArmDTPlatform；蓝+品红不重启=MMU 开启本身或 cntpct/PSCI 问题。拍照记录方块颜色与是否重启、等待时长。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v10 上机：绿+蓝+品红+10秒自动重启，v11 serial=3 单变量

- 现象：v10 右下绿+蓝+品红三块都在，约 10 秒自动重启。entry probe 判读：内核入口已进（stage1 蓝）、MMU 已开启（stage2 品红）、stage3 PSCI reset 按时触发；挂在 MMU 之后、vc-text 出字之前或出字不可见。注意自动重启是 probe 定时器，不证明内核走到了 console。
- 排查：macos-verbose-text-console.patch 中 vc-text=1 无条件 console_mirror=true，conslog_putc 先写主 console 再写另一 console。v10 的 serial=0 表示 serial console 未被选中/初始化，但镜像仍对每个 VC 字符调用 serial putc——这是无人验证过的组合（liuqin/pong SM8475 首启为 -v serial=3，sheng macOS 亦不用 serial=0+vc-text）。serial putc 在未初始化时卡死/ fault 是头号嫌疑；但 VC 字符先写、屏幕无字且方块未清，也不能排除挂在 PE_create_console 之前（pmap/PE_init_platform/ArmDTPlatform 早期）或帧缓冲写不可见。
- v11 单变量：board.toml kernel_args serial=0 -> serial=3，其余全不动（vc-text=1、entry_probe_reset_delay=10 保留，判读口径与 v10 一致）。serial=3 时 serial 为主 console 且正常初始化，镜像写 VC，与 liuqin 出字配置对齐。
- 构建：payload logs/payload6.log（PATH 需 /usr/lib/llvm-23/bin 供 llvm-nm，UNIXNU_UNIQUE_CHIP_ID=00000001，kernel args 行确认 serial=3）；bootimg logs/bootimg13.log（--uefi reference/uefi-liuqin + 显式 --fd/--dtb/--ramdisk）；产物 boot-slice0-v11.img 42,831,872B，已打 text_offset 清零 + os_version 0x1e000196 补丁，ANDROID!/ARMd 验证。固件/kernel 二进制未动。
- 上机判读：fastboot flash boot_a boot-slice0-v11.img && fastboot reboot，等超时进 macOS。entry probe 仍会在 MMU 后约 10 秒自动重启（循环），所以盯住 hand-off 后头 10 秒：出现 XNU 文本（哪怕滚几行就重启）= serial 镜像是卡点，下一步去掉 probe 延时看完整 no root；仍只有三块无字 = 挂点在 console 之前或帧缓冲不可见，下一步查 PE_init/ArmDTPlatform 早期与 vc 帧缓冲映射。拍照记录方块与任何文字。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v11 上机：serial=3 仍静默，v12 stage4 打点 PE_create_console

- 现象：v11 serial=3 仍无 XNU 文本，自动重启循环，重启前闪 UniXNU 菜单（probe 循环正常，照片 [photo] serial 镜像为唯一卡点。
- 排查：_arm_init 调用链（符号表+反汇编 bl 序列）：PE_init_platform(第10) -> ... -> arm_vm_init(第41，pmap) -> serial_init(第44) -> switch_to_serial_console -> PE_create_console(第55) -> PE_init_printf -> PE_init_platform 第二次 -> machine_startup。PE_create_console 内部：SecureDT 查 chosen、ml_io_map_wcomb 映射帧缓冲 0xB8000000（窗口外，wcomb 映射）、printf、CleanPoC、initialize_screen x2。ADT/DTS 与 liuqin 同源（sm8475.dtsi 共用，framebuffer@b8000000 no-map、memory@900000000、cpus/psci/gic 均齐），无已知节点差异可直接修；PA>4GiB 窗口本身 liuqin 同为高 bank 做法。
- v12 单变量诊断：board.toml [payload] 加 entry_probe_reset_after="_PE_create_console"、entry_probe_reset_in="_arm_init"（stage4 替代 stage3，delay 仍 10s）。判读：hand-off 后约 10 秒自动重启 = 已过 PE_create_console，挂在帧缓冲不可见/initialize_screen 之后；不重启、停在三块需强制重启 = 挂在 PE_create_console 之前（PE_init_platform/arm_vm_init pmap/serial_init 三选一，下一步再二分 arm_vm_init）。
- 构建：payload logs/payload7.log（probe --reset-after _PE_create_console --in _arm_init，seal 正常，kernel_args 未动 serial=3）；bootimg logs/bootimg14.log；产物 boot-slice0-v12.img 42,831,872B，已打 text_offset 清零 + os_version 0x1e000196 补丁，ANDROID!/ARMd/头 v4 验证。固件/kernel 二进制未动。
- 上机：fastboot flash boot_a boot-slice0-v12.img && fastboot reboot，等超时进 macOS，计时 hand-off 后是否约 10 秒自动重启并拍照方块；若停住超过 30 秒不重启，记录后强制重启回 fastboot。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v12 上机：过 PE_create_console 仍无字，v13 打点 vcattach

- 现象：v12 三块都在、无 XNU 文本、约 10 秒自动重启循环。stage4 判读：_PE_create_console 已返回。
- 关键纠正：PE_create_console 返回不等于 VC 出字。initialize_screen(kPETextMode) 只映射帧缓冲（kernel_map 尚 NULL，makeMapping=TRUE，ml_io_map_unmappable，flags 视 HAS_UCNORMAL_MEM 为 WCOMB/IO）+ gc_initialize，gc_enabled 仍 FALSE；vcputc 在 gc_enabled=FALSE 时直接丢字。gc_enable(TRUE) 要等 vcattach()，经 PE_init_printf(TRUE) 在 PE_init_iokit 首行调用（kernel_bootstrap 后段 startup.c:802），vcattach 回放 msgbuf 才第一次画字。早期 printf 只走 serial（serial=3 主 console，镜像 VC 被丢）。所以无字更可能是 hang 在 machine_startup/kernel_bootstrap 到 PE_init_iokit 之间，而非帧缓冲不可见；帧缓冲参数本身无异常（v_baseAddr 0xB8000000 PA、display=1、row 6400、1600x2560、depth 打包字段解码 depth=32/scale=1/rotate=0，DarwinBoot/探针方块同址可见）。
- v13 单变量诊断：entry_probe_reset_after="_PE_init_printf"、entry_probe_reset_in="_PE_init_iokit"（原想打 _vcattach in _PE_init_printf，探针报 0 call，vcattach 被内联/尾调用，改打其外层）。delay 仍 10s，kernel_args 未动。
- 构建：payload logs/payload8.log（PATH 需 /usr/lib/llvm-23/bin，UNIXNU_UNIQUE_CHIP_ID=00000001）；bootimg logs/bootimg15.log；产物 boot-slice0-v13.img 42,831,872B，已打 text_offset 清零（偏移 4104）+ os_version 0x1e000196（偏移 16）补丁，ANDROID! 验证。固件/kernel 二进制未动。
- 上机判读：fastboot flash boot_a boot-slice0-v13.img && fastboot reboot，等超时进 macOS，计时 hand-off 后：约 10 秒自动重启 = 已过 vcattach（回放已画字，若仍无字则是帧缓冲写不可见：映射属性/cache/display 节点）；停三块超 30 秒不重启 = hang 在 PE_init_iokit 之前（machine_startup/kernel_bootstrap，下一步二分 machine_startup 内）。拍照方块并记录是否重启。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v13 上机：PE_init_iokit 前 hang，v14 二分 kernel_bootstrap

- 现象：v13 三块都在、无 XNU 文本、超过 30 秒不自动重启。stage4 判读：hang 在 _PE_init_iokit 之前，即 machine_startup/kernel_bootstrap 到 bootstrap 线程 PE_init_iokit 之间，vcattach 未跑。
- 调用链确认（符号表+bl 序列）：_machine_startup 仅 40B、尾跳 _kernel_bootstrap（打点在其后永不触发，不能用）；_kernel_bootstrap 共 91 个 bl：printf/scale_setup/vm_mem_bootstrap(6)/atm_init/kernel_startup_initialize_upto/console_init(22)/stackshot/mac_policy/mapping_free_prime/machine_init(37)/clock_init(43)/thread_group/coalitions/code_signing/task_init/thread_init(59)/restartable/workq/turnstiles/page_worker/exception/sfi/kernel_thread_create(84)/load_context(90)。PE_init_iokit 在 bootstrap 线程里、load_context 切线程之后。
- v14 单变量诊断：entry_probe_reset_after="_clock_init"、entry_probe_reset_in="_kernel_bootstrap"（91 个调用的中点实质 init，delay 仍 10s，kernel_args 未动 serial=3）。
- 构建：payload logs/payload9.log（PATH 需 /tmp/debs/usr/bin 提供 mformat/dtc——系统 apt 被 replay 占用，从 /var/cache/apt/archives 的 mtools/device-tree-compiler .deb 解出；UNIXNU_UNIQUE_CHIP_ID=00000001）；bootimg logs/bootimg16.log（--uefi reference/uefi-liuqin + 显式 --fd/--dtb/--ramdisk）；产物 boot-slice0-v14.img 42,831,872B，已打 text_offset 清零（偏移 4104）+ os_version 0x1e000196（偏移 16）补丁，ANDROID!/ARM\x64（偏移 4152）验证。固件/kernel 二进制未动。
- 上机判读：fastboot flash boot_a boot-slice0-v14.img && fastboot reboot，等超时进 macOS，计时 hand-off 后：约 10 秒自动重启 = 已过 clock_init，hang 在其后（thread/task/sched/bootstrap 线程/PE_init_iokit，下一步打 _kernel_thread_create 或 _thread_init）；停三块超 30 秒不重启 = hang 在 clock_init 或之前（vm_mem_bootstrap/console_init/machine_init/clock_init，下一步打 _machine_init 或 _console_init）。拍照方块并记录是否重启。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v15 屏幕判读版（同 v14 打点，不数秒）

- 用户要求：判读信息直接画屏幕上，拍照即可，不要数秒/盯重启。v14 未上机即被 v15 取代，打点不变（_clock_init 返回后，_kernel_bootstrap 内），判读口径单变量不变，只换信号方式：定时重置 -> 静态屏幕。
- DarwinBoot 交接前 DiagDraw 预画大字说明（屏幕中部四行）：V15 CLOCK INIT TEST / GREEN SCREEN = PAST CLOCK INIT / THIS TEXT = NOT PAST CLOCK INIT / PHOTO ONLY - NO COUNTING。固件重编 logs/firmware15.log，DarwinBoot.efi 内 UTF16 字符串验证。
- 内核探针新增 --paint-halt（patch-xnu-entry-probe.py PAINT_HALT，payload.py 透传，board.toml entry_probe_paint_halt=true）：stage4 在 _clock_init 返回后经 _vinfo 映射（v_baseaddr/rowbytes/height）整屏涂绿（0xFF00FF00）后 wfe park，不再等 10 秒 PSCI 重置。cave 17 条指令 < 0x60 上限。stage1 蓝/stage2 品红方块保留。
- 构建：payload logs/payload10.log（probe 日志确认 stage 4 paint green + park after _clock_init at 0xfffffff00b9c868c，seal 正常，kernel_args 未动 serial=3）；bootimg logs/bootimg17.log；产物 boot-slice0-v15.img 42,831,872B，已打 text_offset 清零（偏移 4104）+ os_version 0x1e000196（偏移 16）补丁，ANDROID!/ARMd 验证。
- 上机判读（静态，任意时刻拍照）：整屏绿 = 已过 clock_init，hang 在其后（thread/task/sched/bootstrap 线程/PE_init_iokit，下一步打 _kernel_thread_create 或 _thread_init）；说明文字还在 = 未过 clock_init，hang 在其前（vm_mem_bootstrap/console_init/machine_init/clock_init，下一步打 _machine_init 或 _console_init）。两种结果屏幕都停住不动，记录后强制重启回 fastboot。恢复刷回 boot 备份。不要碰 abl，不要 relock。
- 未验证：_vinfo 映射在 clock_init 时点写整屏是否可见（PE_create_console 已映射帧缓冲，panic screen 同路径）；若映射不可写会 fault 停在说明文字，读作未过——与真 hang 同貌，下一版需换信号复核。

## 2026-12-26 v15 上机：未绿+说明重叠，v16 打点前移 machine_init + 清屏大字

- 现象：v15 屏幕未整屏绿，说明文字与旧日志重叠（可见 COUNTING 残字），绿+蓝+品红三块都在。按判读未过 _clock_init，或涂绿的 _vinfo 映射不可写/不可见，两者同貌。
- 重叠根因：DarwinBoot 的 DiagDraw 说明画在 dram/exiting 两行 DEBUG 大字日志之前，后画的日志盖住说明；菜单横幅等旧内容也未清。
- v16 两改：(1) 打点前移 _clock_init（第 43 调用）-> _machine_init（第 37 调用，_kernel_bootstrap 内），paint-halt 信号不变，作为涂绿信号本身的复核：绿=已过 machine_init 且涂绿可见，hang 在 machine_init..clock_init 或其后；说明文字=未过 machine_init，或涂绿映射坏。(2) DarwinBoot 新增 DiagClear 清屏 + DiagDrawScaled 大字（scale 8），说明挪到全部 DEBUG 日志之后清屏再画：V16 MACHINE INIT / GREEN = PAST IT / TEXT = NOT PAST IT / PHOTO ONLY；黄块清屏后重画，绿/蓝/品红块由 DarwinEnter/内核入口探针在清屏之后画，不受影响。
- 构建：firmware logs/firmware16.log（DarwinBoot.efi 内 V16 MACHINE INIT 字符串验证）；payload logs/payload11.log（probe --reset-after _machine_init --in _kernel_bootstrap --paint-halt，kernel_args 未动 serial=3；dtc/mformat 从 /var/cache/apt/archives 的 deb 解到 tmp/debs/usr/bin）；bootimg logs/bootimg18.log；产物 boot-slice0-v16.img 42,831,872B，已打 text_offset 清零（偏移 4104）+ os_version 0x1e000196（偏移 16）补丁，ANDROID!/ARMd 验证。
- 上机判读（静态，任意时刻拍照）：整屏绿 = 已过 _machine_init，涂绿信号可用，hang 在 machine_init 之后（下一步打点回 clock_init 与 machine_init 之间二分，如 console/machine 后段）；清屏大字说明还在 = 未过 _machine_init（hang 在 vm_mem_bootstrap/console_init/machine_init 段，下一步打 _console_init），或涂绿映射不可见（需再换信号，如物理帧缓冲方块式涂色复核）。两种结果屏幕都停住不动，记录后强制重启回 fastboot。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v16 上机：未过 machine_init，v17 打点 console_init + 双信号

- 现象：v16 清屏大字 TEXT = NOT PAST IT，未整屏绿。未过 _machine_init，或涂绿的 _vinfo 映射不可见，两者仍同貌。
- v17 两改：(1) 打点前移 _machine_init（第 37 调用）-> _console_init（第 22 调用，_kernel_bootstrap 内）。(2) 涂绿信号复核：paint-halt 改双信号——过打点后先经 _vinfo 整屏涂绿，再等 10 秒 PSCI 重置（探针用 stage3+4 合并 cave，patch-xnu-entry-probe.py 已改并同步 tree 副本）。物理帧缓冲本身已被 stage1 蓝/stage2 品红方块（boot_args 物理地址直写）证明可写，嫌疑只在 _vinfo VA 映射。
- DarwinBoot 图例更新：V17 CONSOLE INIT / GREEN = PAST IT / TEXT LOOP = PAST NO PAINT / TEXT STATIC = NOT PAST，清屏大字不变。
- 构建：firmware logs/firmware17.log（DarwinBoot.efi 内 V17 字符串验证）；payload logs/payload12.log（probe --reset-after _console_init --in _kernel_bootstrap --paint-halt，kernel_args 未动 serial=3）；bootimg logs/bootimg19.log；产物 boot-slice0-v17.img 42,831,872B，已打 text_offset 清零（偏移 4104）+ os_version 0x1e000196（偏移 16）补丁，ANDROID!/ARMd 验证。
- 上机判读：fastboot flash boot_a boot-slice0-v17.img && fastboot reboot，等超时进 macOS。整屏绿（约 10 秒后重启循环）= 已过 _console_init 且涂绿可见，hang 在 console_init..machine_init 段，下一步该段二分；图例文字但设备约 10 秒重启循环（闪菜单）= 已过 _console_init 但 _vinfo 涂绿不可见，涂绿信号作废、后续只用重置信号，hang 同样在 console..machine 段；图例文字静止不动 = 未过 _console_init，hang 在 vm_mem_bootstrap/console_init 段，下一步打 _vm_mem_bootstrap。拍照并记录是否循环。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v17 上机：未过 console_init，v18 打点 vm_mem_bootstrap

- 现象：v17 大字静止不动（TEXT STATIC），未整屏绿、无重启循环。未过 _console_init，hang 在 vm_mem_bootstrap/console_init 段；涂绿不可见的同貌问题被双信号排除（过打点会重启循环，未发生）。
- v18 单变量：打点前移 _console_init（第 22 调用）-> _vm_mem_bootstrap（第 6 调用，_kernel_bootstrap 内），双信号（涂绿+10 秒重置）与清屏大字判读不变，图例更新 V18 VM MEM BOOTSTRAP / GREEN = PAST IT / TEXT LOOP = PAST NO PAINT / TEXT STATIC = NOT PAST。
- 构建：firmware logs/firmware18.log（DarwinBoot.efi 内 V18 字符串验证）；payload logs/payload13.log（probe --reset-after _vm_mem_bootstrap --in _kernel_bootstrap --paint-halt，kernel_args 未动 serial=3）；bootimg logs/bootimg20.log；产物 boot-slice0-v18.img 42,831,872B，已打 text_offset 清零（偏移 4104）+ os_version 0x1e000196（偏移 16）补丁，ANDROID!/ARMd/头 v4 验证。
- 上机判读：fastboot flash boot_a boot-slice0-v18.img && fastboot reboot，等超时进 macOS。整屏绿（约 10 秒后重启循环）= 已过 _vm_mem_bootstrap，hang 在 vm_mem..console 段，下一步该段二分；图例文字但重启循环 = 已过但涂绿不可见，hang 同段；图例文字静止 = 未过 _vm_mem_bootstrap，hang 在其前（printf/scale_setup/vm_mem 本身），下一步查 vm_mem_bootstrap 内部/内存图。拍照并记录是否循环。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v18 上机：未过 vm_mem_bootstrap，v19 打点 vm_page_bootstrap

- 现象：v18 大字静止不动，未整屏绿、无重启循环。未过 _vm_mem_bootstrap，hang 在其前或其内未返回。
- 内存图排查：ADT dram-base 0x900000000 / dram-size 0x17ce00000 与 DTS memory@900000000 reg <0x9 0 0x1 0x7ce00000> 一致；owned window 0x170000000 落在 dram 内，boot_args PhysicalBase=0x900004000、MemorySize=0x170000000，avail_end=0xA70004000 未越界；memory-map 无 RAMDisk/TrustCache（slice0 无 data/trust），无 excluded/outside 表（asphalt 未设，内核 arm_vm_excluded/outside 计数为 0）。sheng macOS 用 6GiB 窗口，5.75GiB 本身不异常。serial 无 serial-device 节点时 serial_init 返回 0、putc 无操作，printf(version) 不应卡串口。无可直接修的内存图错误，不盲改窗口大小。
- v19 单变量诊断：打点进 _vm_mem_bootstrap 内部，entry_probe_reset_after="_vm_page_bootstrap"、entry_probe_reset_in="_vm_mem_bootstrap"（vm_mem 第一个子调用），双信号（涂绿+10 秒重置）与清屏大字不变，图例 V19 VM PAGE BOOTSTRAP / GREEN = PAST IT / TEXT LOOP = PAST NO PAINT / TEXT STATIC = NOT PAST。
- 构建：firmware logs/firmware19.log（DarwinBoot.efi 内 V19 UTF16 字符串验证）；payload logs/payload14.log（probe --reset-after _vm_page_bootstrap --in _vm_mem_bootstrap --paint-halt，kernel_args 未动 serial=3）；bootimg logs/bootimg21.log；产物 boot-slice0-v19.img 42,831,872B，已打 text_offset 清零（偏移 4104）+ os_version 0x1e000196（偏移 16）补丁，ANDROID!/ARMd/头 v4 验证。
- 上机判读：fastboot flash boot_a boot-slice0-v19.img && fastboot reboot，等超时进 macOS。整屏绿（约 10 秒后重启循环）= 已过 _vm_page_bootstrap，hang 在 vm_mem 后段（zone_bootstrap/vm_object/vm_map/kmem/vm_fault），下一步打 _zone_bootstrap 或 _kmem_init；图例文字但重启循环 = 已过但涂绿不可见，hang 同段；图例文字静止 = 未过 _vm_page_bootstrap，hang 在 printf/scale_setup/vm_page_bootstrap 本身（pmap_free_pages/steal/页数组），下一步查 vm_page 内部或缩窗口单变量验证。拍照并记录是否循环。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v19 上机：未过 vm_page_bootstrap，v20 缩窗口 2GiB 单变量

- 现象：v19 静止不动，未整屏绿、无重启循环。未过 _vm_page_bootstrap，hang 在 printf/scale_setup/vm_page_bootstrap 本身（pmap_free_pages/steal/页数组），或静默 panic（无 serial 输出通道，panic 与 hang 同貌）。
- v20 单变量：owned_memory_size 0x170000000（5.75GiB）-> 0x80000000（2GiB），探针位置不变（_vm_page_bootstrap 返回后，_vm_mem_bootstrap 内），双信号（涂绿+10 秒重置）与清屏大字不变，图例 V20 VM PAGE 2GIB WIN。dram_size 仍物理真值 0x17ce00000，窗口 [0x900004000,+0x80000000) 落在 dram 内。理由：vm_page_bootstrap 按 avail 页数 steal 页数组并逐页初始化，窗口大小直接决定 steal 量与页数；缩窗若过，证明 size-dependent；若仍静止，排除大小，下一步探针打 _scale_setup 返回后区分 printf/scale 与 vm_page 内部。
- 构建：firmware logs/firmware20.log（--uefi reference/uefi-liuqin，DarwinBoot.efi 内 V20 字符串验证）；payload logs/payload15.log（probe 参数不变，kernel_args 未动 serial=3）；ADT 验证 darwinboot-memory-size=0x80000000、dram-base=0x900000000、dram-size=0x17ce00000；bootimg logs/bootimg22.log；产物 boot-slice0-v20.img 42,831,872B，已打 text_offset 清零（偏移 4104）+ os_version 0x1e000196（偏移 16）补丁，ANDROID!/ARMd 验证。
- 上机判读：fastboot flash boot_a boot-slice0-v20.img && fastboot reboot，等超时进 macOS。整屏绿（约 10 秒后重启循环）= 2GiB 窗口已过 _vm_page_bootstrap，hang 是窗口大小相关，下一步在 2GiB 下继续往后探（zone/kmem/console/machine/clock）或二分窗口大小找阈值；图例文字但重启循环 = 已过但涂绿不可见，同上；图例文字静止 = 缩窗无效，hang 与大小无关，下一步探针打 _scale_setup 后（区分 printf/scale_setup 与 vm_page 内部）。拍照并记录是否循环。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v20 上机：2GiB 缩窗仍静止，v21 探针打 scale_setup + 恢复窗口

- 现象：v20（owned 窗口 2GiB，探针 _vm_page_bootstrap 后）仍静止不动，未整屏绿、无重启循环。缩窗无效，hang 与窗口大小无关，排除 vm_page steal/页数组的 size-dependent 嫌疑。
- v21 两改：(1) 探针前移到 _scale_setup 返回后（_kernel_bootstrap 内，vm_mem_bootstrap 之前），区分 printf(version)/scale_setup 与 vm_page 内部：绿/循环 = 已过 scale_setup，hang 在 vm_mem/vm_page 内部（与大小无关的内部路径）；静止 = hang 在 printf/scale_setup 本身或其前。(2) owned_memory_size 恢复 0x80000000 -> 0x170000000（v19 值），缩窗已证明无关，恢复大窗口保持后续路径有效。双信号（涂绿+10 秒重置）与清屏大字不变，图例 V21 SCALE SETUP。kernel_args 未动 serial=3。
- 构建：firmware logs/firmware21.log（DarwinBoot.efi 内 V21 SCALE SETUP 字符串验证）；payload logs/payload16.log（probe --reset-after _scale_setup --in _kernel_bootstrap --paint-halt，探针接受即该调用存在）；ADT 验证 darwinboot-memory-size=0x170000000、dram-base=0x900000000、dram-size=0x17ce00000；bootimg logs/bootimg23.log；产物 boot-slice0-v21.img 42,831,872B，已打 text_offset 清零（偏移 4104，原 0xa7100000）+ os_version 0x1e000196（偏移 16）补丁，ANDROID!/ARMd 验证。
- 上机判读：fastboot flash boot_a boot-slice0-v21.img && fastboot reboot，等超时进 macOS。整屏绿（约 10 秒后重启循环）= 已过 _scale_setup，hang 在 vm_mem/vm_page 内部，下一步探针进 vm_page 内部子调用或查 pmap_free_pages；图例文字但重启循环 = 已过但涂绿不可见，同上；图例文字静止 = 未过 _scale_setup，hang 在 printf(version)/scale_setup 本身，下一步查 serial printf 路径或探针打 printf 前。拍照并记录是否循环。恢复刷回 boot 备份。不要碰 abl，不要 relock。

## 2026-12-26 v21 上机：未过 scale_setup，serial 排除，v22 探针 PE_init_platform 第二次

- 现象：v21 静止不动，未整屏绿、无重启循环。未过 _scale_setup。
- serial printf 排查（排除）：ADT 无 serial-device phandle（只有 defaults 节点，strings 实测无 serial/uart），DTS/sm8475.dtsi 无 uart 节点。serial_init 因 get_serial_device_phandle 为假返回 0，gPESF=NULL，serial putc（含 vc-text console_mirror 镜像）遍历空链表为空操作；vcputc 在 gc_enabled=FALSE 时丢字。serial=3 只置 serialmode，serial_console_enabled 因 serial_exists=0 不置位，不切 serial console。printf(version) 不可能卡 UART，关 serial（serial=0）也不会改变这条路径，不做无信息量改动。
- 未探区间修正：PE_create_console 返回（v12 已证）到 scale_setup 返回之间还有 PE_init_printf(FALSE)、cpu_machine_idle_init、PE_init_platform(TRUE)（_arm_init 内第 2 次调用）、pe_arm_debug_init_early、ml_map_cpu_pio、cpu_timebase_init、PE_init_cpu、apt_msg_init、fiq_context_init、early_random、machine_startup、printf、scale_setup。hang 在这整段内，不限于 printf/scale。
- v22 单变量诊断：探针打 _PE_init_platform 第 2 次调用返回后（entry_probe_reset_after="_PE_init_platform"、entry_probe_reset_in="_arm_init"、entry_probe_reset_occurrence=2），双信号（涂绿+10 秒重置）与清屏大字不变，图例 V22 PE PLATFORM2。kernel_args 未动 serial=3，窗口 0x170000000 不变。
- 构建：firmware logs/firmware22.log（DarwinBoot.efi 内 V22 PE PLATFORM2 字符串验证）；payload logs/payload17.log（probe --reset-after _PE_init_platform --in _arm_init --occurrence 2 --paint-halt 接受，UNIXNU_UNIQUE_CHIP_ID=00000001）；bootimg logs/bootimg24.log；产物 boot-slice0-v22.img 42,831,872B，已打 text_offset 清零（偏移 4104，原 0xa7100000）+ os_version 0x1e000196（偏移 16）补丁，ANDROID!/ARMd 验证。
- 上机判读：fastboot flash boot_a boot-slice0-v22.img && fastboot reboot，等超时进 macOS。整屏绿（约 10 秒后重启循环）= 已过 PE_init_platform(TRUE)，hang 在其后（pe_arm_debug_init_early/ml_map_cpu_pio/cpu_timebase_init/PE_init_cpu/apt_msg/fiq/early_random/machine_startup/printf/scale_setup），下一步探针打 _cpu_timebase_init 或 _PE_init_cpu；图例文字但重启循环 = 已过但涂绿不可见，同上；图例文字静止 = 未过 PE_init_platform(TRUE)，hang 在 PE_init_printf(FALSE)/cpu_machine_idle_init/PE_init_platform 本身（ArmDTPlatform 二次初始化嫌疑上升），下一步探针打 _cpu_machine_idle_init 或进 PE_init_platform 内部。拍照并记录是否循环。恢复刷回 boot 备份。不要碰 abl，不要 relock。
