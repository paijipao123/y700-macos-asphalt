# Y700 Gen 2 (asphalt) macOS 移植 — 完整进度

更新：2026-12-31
维护：仓库所有者本人不是 AI；协作与文档由 Muse 代为处理，刷测与拍板由所有者本人进行。

> 诚实口径：本文严格区分三类信息——**本机实测**（所有者 12+256 真机照片/日志）、**协作者报告**（他人真机/离线分析，未在本机复现）、**未验证**（构建产物或推测）。目前**没有** XNU 文本上屏，**没有**进桌面，“首开”未达成，不要引用本文夸大进度。

## 1. 项目目标

联想拯救者 Y700 2023 二代（TB320FC，代号 asphalt，骁龙 8+ Gen 1 / SM8475）原生运行 macOS。

- 路线：UniXNU 框架 + `epiloguess/UniXNU-asphalt` 配置，目标 macOS 27.3（26C5035r，XNU 12377.121.6）。
- 顺序：先适配（UEFI → DarwinBoot → XNU 控制台 → 驱动），最后才考虑切 sda 分区装 rootfs。当前分区未切，userdata 保持原厂未切布局（约 212GiB）。
- 上游状态（接手时）：asphalt 配置 host-side 完成到 UFS slice，零真机验证；`asphaltPkg` UEFI 板级包未发布，是最大未验证项。

## 2. 设备与协作者

| 参与者 | 设备 | 状态 |
|---|---|---|
| 仓库所有者（本机） | Y700 Gen 2 TB320FC，**12+256**，ColorOS 16 移植，bootloader 已解锁，current slot a | v1–v21 本机实测；v22 已构建、**本机尚未刷测** |
| lukamorefree | Y700 Gen 2 TB320FC，**16+512 / CN478** | 只读取证 + 离线分析；实机试过几次，一直进 crashdump，未进桌面（协作者报告，2026-12-31） |
| Joseph-qygo | Y700 Gen 2，**12+256**（与本机同配置） | 真机测 v22–v24 并定位新卡点（协作者报告，见 §6，未在本机复现） |

注意：16+512 的内存/分区数据与 12+256 对不上，只能作对照参考，不能直接套到 12+256 机型。

本机分区要点（本机实测）：boot_a/boot_b 各 96MiB，recovery 100MiB，vendor_boot_a 96MiB；userdata sda15 约 212GiB，super sda10 约 12GiB。刷测只动 boot_a，恢复 = 刷回 boot 备份；vbmeta_a 仅为关 AVB 校验刷过一次。

## 3. 路线与关键约束

- **abl 无 `fastboot boot`**（本机实测：`FAILED (remote: 'unknown command')`，不是镜像大小问题）。只能刷 boot_a 测试。
- boot_a 只有 96MiB，未压缩镜像 164MiB 塞不下。payload FAT 160MiB 里实际只有 kernel.macho 约 135.6MiB + ADT + toml，其余是 FAT 空闲；用框架 `ramdisk_compression="uefi-chunks"`（1MiB 独立 TianoCompress、按需解码）压到 40.8MiB 镜像，塞进 boot_a 还有余量。
- **asphaltPkg 派生**：上游未发布，从 liuqinPkg 派生 `Platforms/Lenovo/asphaltPkg`：SMBIOS 改 Lenovo Legion Y700 Gen 2，帧缓冲 1600×2560，新 GUID，`BINARIES_DEVICE=pong` 复用 SM8475 QcomPkg 二进制，MemoryMap/ConfigurationMap 沿用 SM8475 参考值，FD 窗口 `0xA7100000+0x300000`。
- 构建：`scripts/build-linux.sh kernel/firmware/package` + `unixnu release`。坑：PROXY 默认是上游作者局域网地址，必须传自己的；JOBS 默认 64，按本机核数传；llvm-lib 需加 PATH。内核工具链可用预编译包（llvm commit 与钉版一致时）。
- `unique_chip_id` 目前是占位 `00000001`，原厂 boot DTB / uefiplat.cfg / devcfg 尚未采集（未验证项）。
- 菜单输入：UEFI 无触摸驱动，音量键依赖的 PMIC 驱动已摘（见 v3），只能等超时自动进默认条目，或 USB 键盘（OTG）。

## 4. 本机实测里程碑（12+256）

已跑通（本机实测）：

- ✅ 派生 asphaltPkg 固件在真机跑起，DXE 驱动加载，Project Silicium 界面与 UniXNU 菜单出现
- ✅ RamDisk payload 发现（uefi-chunks 解压 + UNXNFAT1 签名定位）
- ✅ DarwinBoot 加载内核、hand-off 跳转；entry probe 蓝+品红块实证内核入口已进、MMU 已开启
- ✅ 内核窗口落在正确 DRAM bank：kernel pa `0x900004000`，window `0x170000000`（5.75GiB），ADT dram `0x900000000+0x17CE00000`
- ✅ GOP 交接参数：video base `0xB8000000`，1600×2560，row/步幅 6400 字节，depth=32，display=1

未达成：

- ❌ XNU 文本输出（vc-text 无字）
- ❌ vcattach 回放画字、控制台、桌面
- ❌ UFS 探针（slice 2）、rootfs、GPU/触控/Wi-Fi/PMIC 按键

## 5. v1–v22 逐版记录（本机实测，除注明外）

详细现象/根因/判读见 [DEBUG-LOG.md](DEBUG-LOG.md)，探针方法见 [PROBE.md](PROBE.md)。这里是全量摘要。

- **v1（boot-slice0-small.img）**：刷 boot_a 后第一屏约 2 秒回 fastboot，无菜单。关 AVB 后一样，AVB 不是卡点。
- **v2**：根因是 BootShim ARM64 header 的 `text_offset` 被框架写成 FD 地址 `0xA7100000`，Lenovo abl 按 DRAM 基址+偏移加载落进 bank 空洞。清零 text_offset（shim 自拷贝 FD）+ os_version 升 15.0.0/2025-06。结果：UEFI 首次在真机跑起，DXE 阶段 SPMI external abort（FAR `0x0C6E3008`，SPMI PMIC arbiter chnls 窗口）：pong 二进制按 pong 的 PMIC 配置算 channel，Y700 PMIC 组合不同，访问未实现 channel 崩。
- **v3**：摘 SPMIDxe/PmicDxeLa/ButtonsDxe/PmicGlinkDxe（slice 0 不需要 PMIC/按键）。结果：驱动逐个加载，崩在 UniXNURamDiskDxe 读 initrd，translation fault（FAR `0xB4DBF000`）。三因：ABL 把拼接 initrd 放在 MemoryMapLib 未声明的 DRAM 空洞；实际编进 FD 的是旧版 RamDiskDxe（无 uefi-chunks 解压）；payload 被 vendor ramdisk 顶在后面需签名定位。
- **v4**：三修——MemoryMapLib 新增 Initrd 保留段 `0xA8000000+0x10000000`；RamDiskDxe 换 framework 版（带 uefi-chunks）；扫描 UNXNFAT1 签名 rebase。结果：UniXNU 菜单出，选 macOS 条目 Load Error（drivers 0/0）。
- **v5（诊断版）**：DarwinBoot 加 DBFAIL 大字诊断（stage/status/kernel 校验和），窗口临时缩 1GiB。结果：DBFAIL stage 2，kernel 校验和与主机一致，数据无损坏，卡 ParseKernel。
- **v6**：根因是 DarwinBoot 真 bug——fileset 父头 cpu subtype `0xc0000002` 与 com.apple.kernel 成员头 `0x80000002` 全字精确比较，capability 高位不同即 Load Error；改掩码 `&0x00ffffff`。结果：过 ParseKernel，hand-off 跳转绿块出现，之后静默无输出。窗口当时落在 `0x840000000` 的 bank，不在 ADT 声明 DRAM 内。
- **v7**：恢复大窗口 `0x17CC00000`，DarwinBoot 约束窗口落在 ADT dram 范围内，加青色标记块。结果：DBFAIL stage 6 Out of Resources——UEFI 内存图里根本没有 `0x900000000` 大 bank（RamManager 没报这段），FREE 只有低地址小块。
- **v8**：MemoryMapLib 新增 XNU DRAM 段 `0x900000000+0x17CE00000` conventional；诊断 FREE 列表优先显示大段。结果：大段进内存图，但窗口差 133MiB 塞不下——kernel pool 先从 bank 顶部切走 135.6MiB，剩余连续 FREE `0x174667000` 小于窗口。
- **v9**：`owned_memory_size` `0x17CC00000→0x170000000`（5.75GiB），dram_size 保持物理真值。结果：hand-off 成功，kernel pa `0x900004000` 正确 bank，绿+黄块都在，XNU 仍无输出，屏幕停在 hand-off 文本，方块未被清——挂在 vc-text 出字之前或出字不可见。
- **v10（entry probe）**：加框架 entry probe（reset delay 10s）。结果：绿+蓝+品红三块 + 约 10 秒自动重启。判读：内核入口已进（stage1 蓝）、MMU 已开启（stage2 品红）、PSCI reset 触发；挂在 MMU 之后、vc-text 出字之前。注意自动重启是探针定时器，不证明走到了 console。
- **v11**：单变量 `serial=0→3`（怀疑 vc-text console_mirror 写未初始化 serial 卡死）。结果：仍静默、重启循环。排除 serial 镜像为唯一卡点。
- **v12**：探针打 `_PE_create_console` 返回后（`_arm_init` 内）。结果：三块 + 约 10 秒重启 = 已过 PE_create_console。关键纠正：PE_create_console 返回不等于出字——`gc_enabled` 仍 FALSE，vcputc 丢字；要等 vcattach（PE_init_iokit 里 PE_init_printf(TRUE) 调用）回放 msgbuf 才第一次画字。
- **v13**：探针打 `_PE_init_printf` 返回后（`_PE_init_iokit` 内，vcattach 被内联改打外层）。结果：三块静止超 30 秒不重启 = hang 在 PE_init_iokit 之前（machine_startup/kernel_bootstrap 段），vcattach 未跑。
- **v14**：探针打 `_clock_init` 返回后（`_kernel_bootstrap` 内中点）。未上机即被 v15 取代（判读方式问题，见下）。
- **v15（屏幕判读版）**：所有者要求判读直接画屏幕、拍照即可，不数秒不盯重启。DarwinBoot 预画大字图例，探针过打点后整屏涂绿 + park。打点仍 `_clock_init`。结果：未整屏绿，说明文字与旧日志重叠。未过 clock_init，或涂绿映射不可见，两者同貌。
- **v16**：打点前移 `_machine_init`；DarwinBoot 清屏 + 大字（scale 8），说明挪到全部日志之后。结果：大字 TEXT = NOT PAST IT，未绿。未过 machine_init，或涂绿不可见。
- **v17**：打点前移 `_console_init`；涂绿改双信号（整屏涂绿 + 10 秒 PSCI 重置），排除涂绿不可见的同貌问题。结果：大字静止、无重启循环 = 未过 console_init，hang 在 vm_mem_bootstrap/console_init 段。
- **v18**：打点前移 `_vm_mem_bootstrap`。结果：静止 = 未过 vm_mem_bootstrap，hang 在其前或其内未返回。内存图排查无可直接修的错误（ADT/DTS 一致、窗口在 dram 内、avail_end 未越界）。
- **v19**：打点进 vm_mem 内部，`_vm_page_bootstrap` 返回后。结果：静止 = 未过 vm_page_bootstrap，hang 在 printf/scale_setup/vm_page 本身，或静默 panic（无 serial 通道，panic 与 hang 同貌）。
- **v20**：单变量缩窗口 5.75GiB→2GiB，探针不变。结果：仍静止。缩窗无效，hang 与窗口大小无关，排除 vm_page steal/页数组 size-dependent 嫌疑。
- **v21**：探针前移 `_scale_setup` 返回后（vm_mem 之前），窗口恢复 5.75GiB。结果：静止 = 未过 scale_setup。serial printf 排查排除：ADT 无 serial-device，serial putc 是空操作，printf(version) 不可能卡 UART。未探区间修正为：PE_create_console 返回到 scale_setup 返回之间整段——PE_init_printf(FALSE)、cpu_machine_idle_init、PE_init_platform(TRUE)（第二次）、pe_arm_debug_init_early、ml_map_cpu_pio、cpu_timebase_init、PE_init_cpu、apt_msg_init、fiq_context_init、early_random、machine_startup、printf、scale_setup。
- **v22**：探针打 `_PE_init_platform` 第二次调用返回后（occurrence=2，双信号 + 清屏大字，图例 V22 PE PLATFORM2）。2026-12-26 构建交付，**本机尚未刷测**，无本机屏幕结果。判读口径：整屏绿/重启循环 = 已过 PE_init_platform(TRUE)，hang 在其后；大字静止 = 未过，hang 在 PE_init_printf(FALSE)/cpu_machine_idle_init/PE_init_platform 本身。

## 6. 协作者进展（报告，未在本机复现）

### Joseph-qygo（12+256，同配置，2026-12-31 报告）

- 真机实测：**v22（`_PE_init_platform` 第二次）、v23 `_cpu_timebase_init`、v24 `_PE_init_cpu` 均通过**。
- 卡点定位：`_fiq_context_init` 里写 `CNTP_CTL_EL0` 被 Gunyah（高通虚拟化层）陷阱拦下；**删掉这个写入后进入正常内核初始化**。
- 结论：此前怀疑的 GIC 中断映射未命中**不是**这段 hang 的原因。
- 仍待他补充（已在 Issue #1 请求）：删写入的具体位置/diff（整段跳过还是只跳过这一写）、删后走到了哪一步（是否到 vcattach/控制台、最后停在哪、日志或屏幕照片）、CNTP 不使能对后续定时器/timebase/中断的影响是否观测到。
- 注意：这是协作者在其 12+256 上的结果，**不是本机刷测结果**；删写入后是否出 XNU 文本/到桌面，报告未声称，不要外推。

### lukamorefree（16+512 / CN478，2026-12-29 至 12-31 报告）

- 只读取证（未写分区）：89 个分区边界、5 段 RAM、15 个动态节点（14 CMA + ramoops）、引导链对照、LU0/LU4 计数更正；离线核对 XNU 源码事实（第二次 PE_init_platform 调 pe_arm_init_interrupts 不查返回值、pe_arm_map_interrupt_controller 按 master 值查 interrupt-controller），与 Joseph 实测不冲突。
- 本人说明：不太理解测试进度细节，跟着 AI 步骤推进，不确定发现对项目有没有帮助；实机试过几次，一直进 crashdump，未进桌面。
- 16GB 侧数据只作对照；16GB 内存 / 4KiB 页主机回归结论待其贴回 Issue #1。

## 7. 当前卡点与未验证项

当前卡点（综合本机实测 + 协作者报告）：

- 本机：hang 在 PE_create_console 返回到 scale_setup 返回之间，v22 探针未刷测，无 XNU 文本。
- Joseph 同款机：已越过该段，卡点在 `_fiq_context_init` 写 `CNTP_CTL_EL0` 被 Gunyah 拦，删写入可进正常内核初始化；删后终点未明。

未验证项：

- Joseph 删 CNTP 写入的 diff 尚未拿到，本机未复现
- vcattach/控制台出字、msgbuf 回放是否可见
- `unique_chip_id` 占位、原厂 boot DTB / uefiplat.cfg / devcfg 未采集
- PMIC/按键恢复（需原厂 devcfg 确认 PMIC SID/PPID，或原厂 QcomPkg 二进制）
- 触控、GPU、Wi-Fi、UFS 探针（slice 2）、rootfs 切分区、桌面
- 16+512 机型的内存映射适配（与 12+256 不同）
- CNTP 不使能对定时器子系统的长期影响

## 8. 下一步

1. 等 Joseph 补 diff/终点/定时器影响（Issue #1 已请求）。
2. 本机先刷 v22 拿本机判读，再按 Joseph 改法做新版在本机 12+256 复现。
3. 目标里程碑：过 fiq_context_init → vcattach 出字 → XNU 文本控制台停在 no root 附近（slice 0 预期终点）。
4. 之后才是 slice 1/2（source-storage、UFS 探针）、驱动（PMIC/触控/GPU/Wi-Fi）、最后切分区装 rootfs。
5. 协作都先串在 Issue #1；改法在本机复现后再开分支合入。

## 9. 红线

- **不碰 abl/xbl/tz，不 relock**；刷测只动 boot_a，刷前备份 boot，恢复刷回备份。
- **不分发 Apple 二进制**：macOS 镜像/kernelcache 由构建时从 Apple 官方下载、本机组装；仓库只有代码、文档、补丁说明。
- 不写任何人的私人信息；不提交镜像、密钥、token。
- 实验性项目，刷机有风险，自己备份。

## 10. 文档索引

- [README](../README.md) — 项目入口与当前状态
- [DEBUG-LOG.md](DEBUG-LOG.md) — v1–v22 逐版现象/根因/判读全量
- [PROBE.md](PROBE.md) — 屏幕判读探针方法
- Issue #1 — 协作者对照与 Joseph/lukamorefree 进展串
