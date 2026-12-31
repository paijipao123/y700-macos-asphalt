# Y700 Gen 2 (asphalt) macOS 移植 — 招募同行

联想拯救者 Y700 2023 二代（TB320FC，代号 asphalt，骁龙 8+ Gen 1 / SM8475，12+256）原生运行 macOS 的社区适配记录。基于 [UniXNU](https://github.com/epiloguess/UniXNU-asphalt) 框架（asphalt 配置上游已 host-side 完成到 UFS slice，但此前零真机验证）。

**一个人太慢了，公开拉人一起干。** 有同机型、搞过 XNU 早期启动 / EDK II / 高通 UEFI 的，欢迎来。

## 当前进度（2026-12-31）

完整进度见 [docs/PROGRESS.md](docs/PROGRESS.md)（目标/设备/路线/v1–v22 逐版/协作者进展/卡点/下一步/红线全量，区分本机实测、协作者报告与未验证）。

一句话状态：本机 12+256 已跑通 UEFI→菜单→DarwinBoot hand-off→内核入口/MMU，XNU 仍无文本、v22 本机未刷测；协作者 Joseph-qygo 同款 12+256 报告 v22–v24 通过、卡点在 `_fiq_context_init` 写 `CNTP_CTL_EL0` 被 Gunyah 拦、删写入进正常内核初始化（未在本机复现，未到桌面）；lukamorefree 16+512 只读取证完成、实机仍进 crashdump。

以下为 2026-12-26 本机实测记录：

已跑通：

- ✅ 派生 `asphaltPkg`（上游未发布）：从 liuqinPkg 派生，SMBIOS 改 Lenovo Legion Y700 Gen 2，帧缓冲 1600×2560，`BINARIES_DEVICE=pong` 复用 SM8475 QcomPkg 二进制，FD 窗口 `0xA7100000+0x300000`
- ✅ UEFI 固件在真机跑起，DXE 驱动加载，UniXNU 菜单出现
- ✅ RamDisk payload 发现（uefi-chunks 压缩，40.8MiB 镜像塞进 96MiB boot_a）
- ✅ DarwinBoot 加载内核、hand-off 跳转，内核入口已进、MMU 已开启（entry probe 蓝+品红块实证）
- ✅ 内核窗口落在正确 DRAM bank（`0x900004000`，window `0x170000000`）

当前卡点：

- ❌ XNU 无文本输出。本机探针二分：过了 `_PE_create_console`，没过 `_scale_setup`，hang 在两者之间整段（v22 探针打 `_PE_init_platform` occurrence=2，本机待上机）；Joseph 同款机报告已越过该段，新卡点见上
- 嫌疑：ArmDTPlatform 二次初始化、`cpu_machine_idle_init`、`cpu_timebase_init`、`PE_init_cpu`、early_random 等

还没开始：UFS 探针（slice 2）、切分区装 rootfs、GPU/触控/Wi-Fi/PMIC 按键、桌面。

## 关键修复（都已真机验证，细节见 docs/DEBUG-LOG.md）

1. **BootShim text_offset**：框架把 FD 地址写进 ARM64 header text_offset，Lenovo abl 按 DRAM 基址+偏移加载落进 bank 空洞回 fastboot。清零后 shim 自拷贝。os_version 升 15.0.0。
2. **abl 无 fastboot boot**（unknown command）：只能刷 boot_a（96MiB）。payload FAT 用框架 `ramdisk_compression="uefi-chunks"` 压缩 160MiB→37.8MiB。
3. **asphaltPkg 缺 UniXNURamDiskDxe**：官方 required 组件，补 DSC/FDF。且实际编进的是 uefi-liuqin 旧版 RamDiskDxe（无 uefi-chunks 解压），需换 framework 版，并扫描 UNXNFAT1 签名定位被 vendor ramdisk 顶在后面的 packed payload。
4. **SPMI external abort**：pong PMIC 配置与 Y700 PMIC 组合不同，访问未实现 channel 崩。摘 SPMIDxe/PmicDxeLa/ButtonsDxe/PmicGlinkDxe（菜单靠超时或 USB 键盘）。恢复需原厂 devcfg 确认 PMIC SID/PPID。
5. **initrd 未映射**：ABL 把拼接 initrd 放在 splash 区下方 `0xB4DBF000`，MemoryMapLib 未声明该 DRAM 空洞，RamDiskDxe 首读 translation fault。新增 Initrd 保留段 `0xA8000000+0x10000000`。
6. **DarwinBoot ParseKernel subtype bug**：fileset 父头 `0xc0000002` 与成员头 `0x80000002` 全字精确比较，capability 高位不同即 Load Error。改掩码 `&0x00ffffff`（ParseKernelHeader 本身就是掩码比较，此处漏了）。
7. **窗口落错 bank**：owned_memory_size 缩到 1GiB 时 AllocateWindow first-fit 落进 `0x840000000`，不在 ADT dram 范围。DarwinBoot 约束窗口落在 ADT dram 内。
8. **大 bank 不在 UEFI 内存图**：RamManager 没报 `0x900000000` 段，MemoryMapLib 新增 XNU DRAM 段 `0x900000000+0x17CE00000` conventional。
9. **窗口差 133MiB**：kernel pool 从 bank 顶部切走 135.6MiB，剩余连续 FREE 小于窗口。owned_memory_size `0x17CC00000→0x170000000`（5.75GiB）。
10. **屏幕判读探针**：entry probe 双信号（整屏涂绿 + 10 秒 PSCI 重置）+ DarwinBoot 清屏大字图例，拍照即可判读过没过打点，不用数秒。方法见 docs/PROBE.md。

## 怎么参与

- **有 Y700 二代真机**：帮忙上机验证探针版、采集原厂 boot DTB / uefiplat.cfg / devcfg（PMIC 配置）、unique_chip_id
- **懂 XNU 早期启动**：看当前卡点段（PE_init_platform 第二次 → scale_setup），ArmDTPlatform 在 SM8475 上的二次初始化有什么坑
- **懂 EDK II / 高通 UEFI**：PMIC/按键恢复、触控驱动、内存图校准
- **构建**：上游 asphalt 仓库 `scripts/build-linux.sh kernel/firmware/package`，注意 PROXY/JOBS 环境变量（见 DEBUG-LOG）

先开 issue 说你想干哪块，避免撞车。排查记录在 [docs/DEBUG-LOG.md](docs/DEBUG-LOG.md)，v1-v22 每一版的现象、根因、判读都在里面。

## 红线

- **不碰 abl/xbl/tz，不 relock**，刷机只动 boot_a，刷前备份 boot 备份
- **不分发 Apple 二进制**：macOS 镜像/kernelcache 由构建时从 Apple 官方下载、本机组装，仓库里只有文档和补丁说明
- 不写任何人的私人信息

## 上游与致谢

- [epiloguess/UniXNU-asphalt](https://github.com/epiloguess/UniXNU-asphalt) — asphalt 配置
- UniXNU 框架、uefi-liuqin（liuqinPkg/pongPkg 派生来源）
- 同芯片 SM8475 参考：小米平板 6 Pro（liuqin）、Redmi K50 Ultra（diting）

实验性项目，按现状提供，刷机有风险，自己备份。
