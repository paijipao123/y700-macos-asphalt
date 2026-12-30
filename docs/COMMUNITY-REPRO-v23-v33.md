# 社区复现记录：按 DEBUG-LOG 重建构建并实测 v22 → v33（TB320FC 国行 12+256）

> 记录时间：2026-12-30 20:12 – 2026-12-31 00:19（HKT）
> 社区复现者：Joseph-qygo
> 设备：联想拯救者 Y700 2023 二代（TB320FC / asphalt / SM8475），国行 12+256
> 相关讨论：本仓库 issue #2（v22 首测、v23 进展、v24–v33 进展）

## 0. 范围与身份说明

- **社区重建，不是维护者原版。** 维护者在 `docs/DEBUG-LOG.md` 里记录了 v1–v22（其中 v22 为“待上机”），作者本地的 `uefi-asphalt-overlay`、改过的 `board.toml` 与 DarwinBoot 补丁并未公开。本文的构建环境、`asphaltPkg` 与配套改动，是社区按 `README.md`、`docs/DEBUG-LOG.md`、`docs/PROBE.md` 在 WSL2 上重建的；所有上机镜像均为社区自建。
- **v 编号含义。** v1–v22 是维护者的实验构建序号；v23–v33 是本次社区自建的序号。本文实测的 v22 也是社区重建的同口径版本（不是维护者原始 v22 产物），用它接上 DEBUG-LOG 的二分进度继续往前。
- **没有 `--paint-halt`。** 我们钉版 UniXNU `f383c9f` 的 `patch-xnu-entry-probe.py` 没有 `--paint-halt` / 整屏涂绿选项，`board.toml` 里的 `entry_probe_paint_halt = true` 被 `payload.py` 忽略，所以 v22–v33 全程没有出现整屏绿色。判读只用重置信号：**打点后约 10 秒触发 PSCI SYSTEM_RESET 并继续循环 = 已通过该打点；屏幕静止、不再重启 = 未通过该打点**（与 `docs/PROBE.md` 的“图例文字但重启循环 / 图例文字静止不动”口径等价）。每版通过时都能看到右下角绿/蓝/品红三色信号方块（绿 = DarwinBoot 已交接，蓝 = 内核入口 MMU off，品红 = MMU 开启前）。
- **哈希不可与作者产物比对。** 重建版与作者原版必然不同（作者 overlay 中可能还有未写进日志的改动）；本文所有大小与 sha256 只用于标识社区自建产物、让上机记录可追溯，不声称与维护者或上游构建字节一致。
- **不含 Apple 二进制。** 仓库与本文只含文档：命令、补丁说明、大小、sha256、上机现象。不包含 `kernel.macho`、`boot*.img`、`payload`、IPSW、kernelcache、原始分区镜像，也没有设备序列号、eMMC CID 等标识。
- **结论边界。** 截至 v33 仍未越过 PAC failure；这是早期启动调试记录，不是可用的 macOS 桌面。v33 是本次最后一版，之后已恢复 ZUI 15.0.677 + Magisk 31.1。

## 1. 设备与环境

### 1.1 设备

| 项目 | 内容 |
|---|---|
| 机型 | 联想拯救者 Y700 2023 二代，TB320FC，代号 asphalt，SM8475（骁龙 8+ Gen 1） |
| 版本 / 配置 | 国行 12+256；ZUI 15.0.677（`TB320FC_CN_OPEN_USER_Q00031.0_T_ZUI_15.0.677_ST_231014`） |
| 解锁 / root | Bootloader 已解锁（`ro.boot.flash.locked=0`，`verifiedbootstate=orange`）；Magisk 31.1 Root（`su -c id` → `uid=0(root)`）；fastboot 正常 |
| 测试节奏 | 每版刷实验镜像前先刷回 `magisk_patched.img` 并验证 Android+Root 正常；测试后同样恢复 Android。v33 后不再改动 |

### 1.2 构建主机与工具链

- 宿主：Windows 10 22H2，i5-11600KF（6 核 12 线程），34 GB 内存。
- 构建环境：WSL2 Ubuntu 24.04.5 LTS（root）；WSL 内 12 vCPU、15 GiB RAM、`/` 约 951 GiB 可用。
- 工具链：预编译 `Lsm-cn/UniXNU` release `toolchain-v1` 的 `unixnu-linux.tar.gz`，60,742,388 B，SHA-256 `3a79adfaf0fe8682c2dce9f1e74c28ae183216734a03260f47a29793609d7030`（校验通过），解压到 `/opt/unixnu-linux`；clang 24.0.0git，commit `58c46bae21181fb4240cf964461bea738d96d50e`（与 `setup-toolchain.py` 钉版一致）；`/usr/bin` 下安装 `xcrun`、`plutil`、`codesign` shim。
- apt 依赖（按 `setup-toolchain.py --print-packages`）：`build-essential`、`pkg-config`、`ninja-build`、`cmake`、`clang-18`、`lld`、`llvm-dev`、`libclang-dev`、`libssl-dev`、`zlib1g-dev`、`libbsd-dev`、`uuid-dev`、`mtools`、`unflex`/`tcsh` 等；`setup-toolchain.py --check` 输出 host dependencies ready（退出码 0）。
- IPSW：`UniversalMac_27.3_26C5035r_Restore.ipsw`，27,206,093,542 B。内核 prelink 从 Apple 官方 IPSW 取 kernelcache（由 `unixnu` 流程下载/提取，不随附）。

### 1.3 钉版版本表

| 组件 | 来源 | 钉版 commit | WSL 内路径 |
|---|---|---|---|
| UniXNU 主框架 | `https://github.com/UniXNU/UniXNU.git` | `f383c9fad229bee0e9b2161fd05c6eaf78bc858e` | `/root/y700-macos/src/UniXNU` |
| UniXNU-asphalt | `epiloguess/UniXNU-asphalt` | `0ecf7e6953a3e8e4fe55dcae125c32e22b8d60d0` | `/root/y700-macos/src/UniXNU-asphalt` |
| UniXNU-sm8475-common | `epiloguess`（`defconfig` 自动 fetch） | `a8b37cd07584dff256603d50f57f9ef043fd5fa3` | `out/feeds/UniXNU-sm8475-common*`；另在 `src/` 建同名软链 |
| uefi-liuqin | `document97/uefi-liuqin` 已 404，从 fork `wuhaoran956-cyber/uefi-liuqin` 恢复同一钉版 | `54cbe7dea749a61762dedd28a341bb9d6ecc1ba5` | `/root/y700-macos/reference/uefi-liuqin`（约 38 MB，六个子模块按钉版检出） |
| macOS 目标 | Apple IPSW 27.3 | build `26C5035r`（`macos-27.3-26C5035r`） | `/root/y700-macos/dl/` |

## 2. 重建摘要

上游 `uefi-liuqin` 没有 `Platforms/Lenovo/asphaltPkg`，asphalt 仓库也没有 overlay。以下为按 DEBUG-LOG 重建的最小改动集（只在本机工作树，不随本 PR 提交；对应本地脚本 `make_overlay.py`）。重建出的 UEFI FD `SILICIUM_UEFI.fd` 为 3,145,728 B，SHA-256 `1aa044ba57eaaab936564a17cd4d10d13dac221c70f6d9238b4194179a68c1e1`（v22 记录；后续版本未再改固件）。

| 模块 | 改动 | 目的 / 真机表现 |
|---|---|---|
| `asphaltPkg`（从 `Platforms/Xiaomi/liuqinPkg` 派生到 `Platforms/Lenovo/asphaltPkg`） | `liuqin.dsc/.fdf/.dec` 改名 asphalt；`PLATFORM_NAME=asphalt`、GUID `0F665E87-41BA-40C8-945A-AF6CCCBA1798`；SMBIOS 改 `Lenovo` / `Legion Y700 Gen 2`（Retail SKU `TB320FC_asphalt`），帧缓冲 1600×2560；`MemoryMapLib`/`ConfigurationMapLib` 指向 `asphaltPkg`；`LibraryClasses` 增 `FdtLib`（`BaseFdtLib.inf`）、`HobLib`（`DxeHobLib.inf`）；`asphalt.dsc` 的 `[Components]` 与 `asphalt.fdf` 增 `UniXNURamDiskDxe.inf`；`DeviceBuild.py` 的 `PackagesSupported=asphaltPkg`、`Platforms/Lenovo`；`Resources/Configs/asphalt.toml` 复制 `liuqin.toml`（FD base `0xA7100000`，size `0x300000`） | 上游未发布 asphaltPkg，只能从 liuqinPkg 派生并复用 SM8475 QcomPkg 二进制（`BINARIES_DEVICE=pong`）。真机：UEFI 跑起、DXE 加载、UniXNU 菜单出现、DarwinBoot 交接成功 |
| 摘 PMIC / 按键驱动 | `Include/DXE.inc`、`Include/APRIORI.inc` 注释掉 `PmicDxeLa.inf`、`SPMIDxe.inf`、`ButtonsDxe.inf`、`PmicGlinkDxe.inf` | pong 的 PMIC 配置访问 Y700 未实现的 SPMI channel，触发 external abort（v2，FAR `0x0C6E3008`）；摘除后 UEFI 能继续。代价：菜单无触摸/按键，靠超时或 USB 键盘 |
| `MemoryMapLib` | 新增 `{"Initrd", 0xA8000000, 0x10000000, AddMem, MEM_RES, SYS_MEM_CAP, Reserv, WRITE_BACK_XN}` 与 `{"XNU DRAM", 0x900000000, 0x17CE00000, AddMem, SYS_MEM, SYS_MEM_CAP, Conv, WRITE_BACK_XN}` | Initrd：ABL 把拼接 initrd 放在 splash 下方 `0xB4DBF000`，未映射 → RamDiskDxe translation fault（v3，FAR `0xB4DBF000`）；XNU DRAM：UEFI 内存图没有 `0x900000000` 大 bank，5.95 GiB 窗口分配报 Out of Resources（v7/v8） |
| `RamDiskDxe` | 用框架 `package/UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.{c,inf}` 覆盖 `uefi-liuqin/Platforms/Nothing/UniXNUPkg/Driver/UniXNURamDiskDxe/` 的旧版；`.c` 增按字节扫描 `UNXNFAT1` 并 rebase（`mRamBase += Scan; mSourceBytes -= Scan`），删掉后面把 `mRamBase` 重置回 `Start` 的一行 | 旧版没有 `uefi-chunks`/UNXNFAT1 解压；Lenovo ABL 把 vendor ramdisk 拼在 packed ramdisk 前面（真机日志 `packed payload at initrd+0xA2D1AD`、`packed 39669531 decoded 167772160 chunks 160`）。扫描步长 1 字节 |
| DarwinBoot（`drivers/DarwinBoot`） | ① `ParseKernel`：`(U32 (Data + Header + 8) != U32 (Data + 8))` 改为按 `& 0x00ffffff` 掩码比较；② `AllocateWindow`：候选窗口增加约束，必须落在 ADT DRAM `[0x900000000, 0x900000000 + 0x17CE00000)` 内（当前是硬编码本机 DRAM 范围，作者原版可能从 ADT 读取） | ① fileset 父头 `0xc0000002` 与成员头 `0x80000002` capability 高位不同 → Load Error（v5/v6）；② 1 GiB 窗口 first-fit 落到 `0x840000000`，不在 ADT DRAM 内（v6）。修复后 kernel pa `0x900004000`、window `0x170000000` |
| `board.toml`（UniXNU-asphalt） | `owned_memory_size` `0x17cc00000` → `0x170000000`；`kernel_args` `serial=0` → `serial=3`；`[bootimg.image]` 增 `ramdisk_compression="uefi-chunks"`、`ramdisk_max_bytes=83886080`；`[payload]` 增 `entry_probe_reset_delay=10`、`entry_probe_paint_halt=true`、`entry_probe_reset_after="_PE_init_platform"`、`entry_probe_reset_in="_arm_init"`、`entry_probe_reset_occurrence=2` | owned：窗口比连续 FREE 大 133.6 MiB（kernel pool 占走 135.6 MiB）；serial=3 对齐 liuqin/sheng（后来 v21 排查证明本机 serial putc 为空操作）；uefi-chunks 把 160 MiB payload 压到约 37.8 MiB，塞进 96 MiB `boot_a`；探针键为 v22 初始值，v23–v33 只改这里 |

> 注：SMBIOS 字符串、硬编码 DRAM 范围、RamDiskDxe 扫描步长等细节是按 DEBUG-LOG 的合理推断，后续在真机跑通（v22–v33），但作者原版 overlay 中可能仍有未写进日志的改动。

## 3. 实测结果表

12 版均为同一台 TB320FC 上电实测，时间 HKT。所有 `boot-slice0` 镜像 header v4，`kernel_size=3,150,897`，ramdisk 为 `uefi-chunks`（UNXNFAT1 头），`text_offset=0`，`os_version=0x1e000196`；v22–v32 镜像 42,831,872 B，v33 为 42,827,776 B。重建内核 `kernel.macho` 142,163,968 B（v28 重建记录）。

| 版本（实测时间） | 探针点 / 改动 | boot-slice0 sha256 | kernel.macho sha256 | 结果 / 判读 |
|---|---|---|---|---|
| v22（2026-12-30 20:12–20:14） | entry probe：`--reset-delay 10 --reset-after _PE_init_platform --in _arm_init --occurrence 2` | `033ea601df5a36aa0de4825e0ed0186f52044fb24d1f1e19b28d4166194bdd94` | `0860b8306a7ecfd92af6480a97445cb9ae9e5b05beb32153d6b44b9d83e2bd60` | **通过** `_PE_init_platform` 第 2 次调用（TRUE，in `_arm_init`）。菜单 → DarwinBoot 交接日志 → 三色方块 → 约 10 秒 PSCI 重置循环；hang 在 `PE_init_platform` 返回之后至 `_scale_setup` 之间；无整屏涂绿 |
| v23（2026-12-30 22:36–22:38） | 探针后移至 `_cpu_timebase_init`（`_arm_init`，occurrence=1）；与 v22 的唯一配置差异为 board.toml 的 `entry_probe_reset_after`/`entry_probe_reset_occurrence`；固件/内核未动 | `3c58978b1124253cbec9a209f5c9139949e1bd074872914b81488e0d086e8307` | 同 v22（记录：kernel 未动） | **通过** `_cpu_timebase_init`。约 10 秒自动重启循环；hang 在 `cpu_timebase_init` 返回之后 |
| v24（2026-12-30 22:45–22:46） | 探针 `_PE_init_cpu`（`_arm_init`，occurrence=1） | `c27661c5fe897a65931fae8ad47d362a2029a1498b3bec24a7bd930c660e8ceb` | 同 v22（记录：kernel 未动） | **通过** `_PE_init_cpu`。10 秒 PSCI 重置循环；hang 在 `PE_init_cpu` 返回之后 |
| v25（2026-12-30 22:50–22:58） | 探针 `_printf`（`_kernel_bootstrap`，occurrence=1） | `a8c17f9e7ac7fdd64a253d76b58b18da23d66095635e7c4cb6967ddb90104bf5` | 同 v22（记录：kernel 未动） | **未通过**：屏幕静止（停在菜单 `Booting macOS … in 1 s` + DarwinBoot 交接日志 + 三色方块），不再自动重启 |
| v26（2026-12-30 22:59–23:00） | 探针 `_early_random`（`_arm_init`，occurrence=1） | `602e88938c13a68c662cef009425336080807a94b0f96347395462dca5bf9b7d` | 同 v22（记录：kernel 未动） | **未通过**：屏幕静止。hang 在 `_PE_init_cpu` 返回之后、`early_random()` 返回之前 |
| v27（2026-12-30 23:08–23:10） | 探针 `_fiq_context_init`（`_arm_init`，occurrence=1） | `9d9ad0933d3fc0942f802e2e79890eb0ea3d3d60cdc89cea58cc1506af9f60ab` | 同 v22（记录：kernel 未动） | **未通过**：屏幕静止；`apt_msg_init()`/`apt_msg_init_cpu()` 为空桩（`ret`）→ hang 锁进 `fiq_context_init()` 内部 |
| v28（2026-12-30 23:23–23:27） | 新增设备补丁 `0005-timers-avoid-trapped-physical-timer.patch`（删 `_enable_virtual_timer()` 中写 `CNTP_CTL_EL0` 及 `HAS_APPLE_GENERIC_TIMER` 时写 `S3_1_C15_C13_4`）；探针参数同 v27（唯一变量是 timer 补丁）；重建 kernel | `1df2eee7d35eb05cd128e1624bea16654cdb6e2a91649c84f0b1d9b899c27185` | `224377ba2b561c54f5147a0bdec2a1eaed39b1d4d03a83e36fdfd1e3d3c8c032` | **通过** `_fiq_context_init`：不再静止，用户确认“自动重启了”（10 秒 PSCI 重置循环）。反汇编确认 `_fiq_context_init` 只剩 DAIF 检查 + `msr CNTV_CTL_EL0` + `ret`，不再写 `CNTP_CTL_EL0` |
| v29（2026-12-30 23:29–23:33） | 自由运行、无探针：`board.toml` 的 5 个 `entry_probe_*` 键已注释，payload 未调用 `patch-xnu-entry-probe.py`；内核带 0005 | `6a1f18d9e19ade224b9d55a8c78079d03e87a48c7d07735ff87bfb800498d10a` | `224377ba2b561c54f5147a0bdec2a1eaed39b1d4d03a83e36fdfd1e3d3c8c032`（记录：同 v28） | **首次完整 XNU verbose**：`Darwin Kernel Version 7.0.0（Fri Oct 30 01:19:25 PDT 2026; root:AppleImage4-374-17089/AppleImage4/RELEASE_ARM64E）`、vm_page_bootstrap、zone、IOTimeSyncFamily、APFS、AppleImage4、AMFI/Sandbox/Quarantine/EndpointSecurity…，最后 `no external trust caches found (segment length is zero)` → panic `arm_vm_init.c:1376 Assertion failed: ((ppte[i] & ARM_PTE_HINT) == (ptmp & ARM_PTE_HINT))` |
| v30（2026-12-30 23:36–23:46） | kernel_args 加 `use_contiguous_hint=0`（与 sheng/liuqin 一致）；其余同 v29；无探针；无需重编内核 | `9473f2e72d90970c381777bee142cddba09fe9166f4acdda7ba8aee733e06480` | 记录未单列（v29 记录的下一步：“无需重编内核，只需重建 payload/bootimg”） | `arm_vm_init.c:1376` 断言消失。新 panic：`PAC failure from kernel with IA key while branching to x8`（照片重影，记录注明 x8/x0 难以 100% 确认），紧跟在 `no external trust caches found (segment length is zero)` → `No POST boot-arg set.` 之后 |
| v31（2026-12-30 23:55–23:58） | 新增 0006 `linux-iokit-vtable-compare`（PR #350 本地 backport）+ 0007 `asphalt-earlyboot-markers`（临时 kprintf 标记）；重建 kernel | `d90d930f751713a0f74603a84d299e8df7b0c7ae74e91ff907e81d304bed7831` | `27645ed4677915f92e96e89747701c53b93a6837914a1f851cfd124f79a06c5e` | 仍 `PAC failure from kernel with IA key`；屏幕无任何 `[asphalt] marker:`。`kprintf` 在 `CONFIG_NO_KPRINTF_STRINGS` 下被替换为空操作 → 标记不可见；PR #350 的 vtable compare 补丁未单独消除该 PAC failure |
| v32（2026-12-31 00:05–00:09） | 0007 标记全部由 `kprintf` 改为 `printf`（3 个 IOKit C++ 文件加 `extern "C" int printf(const char *fmt, ...);` 声明），并在 `kernel_do_post()` 返回后加 marker；重建 kernel | `14bba4bf43b71c394d56806178fa061bab1b3852a50c7e81ef5a1f83ae6dea0b` | `97e056f8f749793512c95f56c6f623f4779735caafaad51853eefdde1fda57dc` | PAC failure 仍在；printf 标记全部可见并依次通过：`kernel_do_post returned` → `before/after PE_lockdown_iokit` → `StartIOKitMatching enter/calling startIOServiceMatching` → `PlatformExpert startIOServiceMatching enter` → `IOWorkLoop::workLoop`（new/init done/workLoop）→ `before/after registerService` → `startIOServiceMatching returned 1` → `after vm_set_restrictions`；无 `after kperf_init_early`、无 `before bsd_init` → PAC failure 在 `kperf_init_early()` 内部 |
| v33（2026-12-31 00:17:36–00:19） | 新增 0008 `asphalt-kperf-wait-markers`（`kperf_init_early` / `ml_wait_max_cpus` / `thread_block_reason` / `thread_dispatch` 加 printf 标记）；重建 kernel | `60aa46f99b16553c75e5b442c021314fa1b03ecc85757c8b30b8e78d2226357c` | `21b7601e417c08f3d4d7d32f78aa0ca5fc097cc964a03ca12a6f7bea6a453c08` | 旧 marker 正常；新 marker：`[asphalt] k: kperf_init_early enter` → `[asphalt] m: wait_max enter lockd=1 init=0` → `wait_max locked init=0` → `wait_max sleeping init=2`，随后 panic `Console I/O from interrupt-disabled context`（`serial_console.c:179`）。`ml_wait_max_cpus()` 置 `MAX_CPUS_WAIT(2)` 后进入 `lck_mtx_sleep` → `thread_block_reason()`；`splsched()` 关中断后的 printf 自触发人为 panic，掩盖原 PAC failure。未出现 `after kperf_init_early` 和 `[asphalt] s: thread_block_reason ...` |

表注：

- v22–v27 的 kernel.macho 一列写“同 v22”，依据是各版记录原文：v23“Firmware/kernel 未动”，v24–v27“firmware/kernel 未动”。v22 的 kernel.macho sha256 为 `0860b8306a7ecfd92af6480a97445cb9ae9e5b05beb32153d6b44b9d83e2bd60`。
- v30 的 kernel.macho sha256 在 `PROBE_RESULT_v30.md` 中未单列；本表不填猜测值。
- 每版记录都包含刷写前后的 Android+Root 恢复验证：ZUI 15.0.677、`unlocked`/`orange`、`su -c id` → `uid=0(root)`、Magisk 31.1。

## 4. 关键发现

### 4.1 v25–v28：Gunyah 下写 `CNTP_CTL_EL0` 的未定义指令陷阱（补丁 0005）

**现象。** v24 已通过 `_PE_init_cpu`；随后 v25 `_printf` 未过、v26 `_early_random` 未过、v27 `_fiq_context_init` 未过，三版都是“屏幕静止、不再重启”。因为 `apt_msg_init()`/`apt_msg_init_cpu()` 是空桩（`ret`），hang 点收窄到 `fiq_context_init(TRUE)` 内部。

**反汇编（before，`machine_routines.o` 的 `_fiq_context_init`）：**

```
_fiq_context_init（加 0005 前）
  assert(DAIF masked)        ; mrs DAIF 检查，不通过则 brk #0xbffc
  msr CNTV_CTL_EL0, #1       ; 使能虚拟定时器
  msr CNTP_CTL_EL0, #2       ; 屏蔽物理定时器
  ret
```

**根因。** Qualcomm Gunyah（SM8450/SM8475）下 EL1 不拥有物理定时器（`CNTHCTL_EL2.EL1PCEN` clear），写 `CNTP_CTL_EL0` 会陷入未定义指令（trap as undefined instruction）。XNU 用的是上方的虚拟定时器，物理定时器不应去动。

**修复（0005，设备仓库 `patches/xnu/0005-timers-avoid-trapped-physical-timer.patch`）。** 删除 `osfmk/arm64/machine_routines.c` 的 `_enable_virtual_timer()` 里对 `CNTP_CTL_EL0`（以及 `#if HAS_APPLE_GENERIC_TIMER` 时写 `S3_1_C15_C13_4`）的写入，只保留 `CNTV_CTL_EL0` 使能：

```diff
 	__builtin_arm_wsr64(KERNEL_CNTV_CTL_EL0, cntvctl);
-	/* disable the physical timer as a precaution, as its registers reset to architecturally unknown values */
-	__builtin_arm_wsr64("CNTP_CTL_EL0", CNTP_CTL_EL0_IMASKED);
-#if HAS_APPLE_GENERIC_TIMER
-	__builtin_arm_wsr64("S3_1_C15_C13_4", CNTP_CTL_EL0_IMASKED);
-#endif
+	/*
+	 * Under Qualcomm Gunyah (SM8450/SM8475), EL1 does not own the physical
+	 * timer (CNTHCTL_EL2.EL1PCEN is clear), so writing CNTP_CTL_EL0 traps
+	 * as an undefined instruction. XNU uses the virtual timer above; leave
+	 * the physical timer undisturbed.
+	 */
```

**反汇编（after）：**

```
_fiq_context_init（加 0005 后）
  mrs DAIF 检查
  mov w8, #1
  msr CNTV_CTL_EL0, x8
  ret                        ; 不再有 msr CNTP_CTL_EL0
```

**验证。** v28 只加这个补丁（探针参数与 v27 相同），结果从“静止”变为自动重启循环 → 通过 `_fiq_context_init`。v28 记录结论：此前 v13–v21、v25–v27 的“静止”都是被这个更早的陷阱挡住，根因已消除。

**参考。** 同芯片 `menglilongxia/UniXNU-liuqin-ipados27` 的 SoC 补丁 `soc/sm8475/patches/xnu-12377/timers-avoid-trapped-physical-timer.patch`；0005 直接移植自该补丁，并追加到设备仓库 `patches/xnu/series`（在 arch、soc、os 序列之后应用）。

### 4.2 v29–v30：首次 verbose 与 `arm_vm_init.c:1376` 断言

- v29 去掉全部复位探针后，屏幕第一次滚动完整 XNU verbose：`Darwin Kernel Version 7.0.0（Fri Oct 30 01:19:25 PDT 2026; root:AppleImage4-374-17089/AppleImage4/RELEASE_ARM64E）`，随后 vm_page_bootstrap、zone、IOTimeSyncFamily、APFS、AppleImage4、AMFI/Sandbox/Quarantine/EndpointSecurity 等；最后一行 `no external trust caches found (segment length is zero)`，再往后 panic 并打印寄存器转储（x0–x30、fp、lr、sp、pc、cpsr 等）。
- panic 行（照片有重影，结合源码确认）：`arm_vm_init.c:1376 Assertion failed: ((ppte[i] & ARM_PTE_HINT) == (ptmp & ARM_PTE_HINT))`，来自 `osfmk/arm64/arm_vm_init.c:1376`（`arm_vm_page_granular_helper` 内）：

```c
assert(!kva_active || (ppte[i] == ARM_PTE_EMPTY) || ((ppte[i] & ARM_PTE_HINT) == (ptmp & ARM_PTE_HINT)));
```

源码注释：不要在已生效的映射上改变 contiguous hint 位（否则可能导致 TLB conflict）。
- 线索：同芯片/同门的 sheng、liuqin 的 `board.toml` kernel_args 都带 `use_contiguous_hint=0`，而 asphalt 的 kernel_args 没有这个参数。
- v30：kernel_args 加 `use_contiguous_hint=0`，无需重编内核，只重建 payload/bootimg。结果 `arm_vm_init.c:1376` 断言不再出现；新 panic 为 `PAC failure from kernel with IA key while branching to x8`（v30 记录注明照片重影、x8/x0 难以 100% 确认），紧跟在 `no external trust caches found (segment length is zero)` → `No POST boot-arg set.` 之后。
- v30 的 kernel_args 原文：

```
-v vc-text=1 serial=3 debug=0x14e cpus=1 kt_fixed_zones=240 -no_slto_panic use_contiguous_hint=0 disable-watchdogd=1 timebase-hz=19200000 native-source-storage=1 native-ufs-probe=13
```

- 结论：timer 修复解除了“XNU 无输出”；`use_contiguous_hint=0` 越过 PTE 断言；新卡点是 PAC failure（`osfmk/arm64/sleh.c` 的 `handle_pac_fail()` 输出 `PAC failure from kernel with %s key while branching to %s`，即某次 PAC 认证的间接调用/分支 `blraa/blraaz/braa` 目标验证失败）。

### 4.3 v31：0006（PR #350 backport）与剩余的 PAC failure

- v30 的怀疑方向：Linux 工具链 clang 没有 `__builtin_load_member_function_pointer`（实测 `__has_builtin` 为 0），IOKit 的 `OSMemberFunctionCast` 走 `_ptmf2ptf(self, func)` 回退；UniXNU 主仓库有尚未合并的 PR #350 `linux-iokit-vtable-compare.patch`（修 arm64e PAC + Linux clang 的 IOKit 虚函数/成员函数指针 override 比较问题）。
- v31 新增设备补丁 `0006-linux-iokit-vtable-compare.patch`（PR #350 的本地 backport）与 `0007-asphalt-earlyboot-markers.patch`（临时 kprintf 标记），重建 kernel。
- 0006 摘要（PR #350 原文思路）：上游 Linux clang 不实现 Apple 的 `__builtin_load_member_function_pointer`；arm64e PAC 下 `OSMemberFunctionCast` 回退到 `OSMetaClassBase::_ptmf2ptf(self, func)`，忽略 `self`、对两个对象返回同一虚 thunk，LTO 下三处 IOKit override 比较被常量折叠为 false：
  1. `IOWorkLoop::eventSourcePerformsWork`（`IOEventSource::checkForWork`，slot `0x140`）：没有显式 `kActive` 的 event source 被放进 `passiveEventChain`，`checkForWork()` 不会运行；
  2. `IOService::PMinit`（`IOService::powerChangeDone`，slot `0x878`）：`fPCDFunctionOverride` 保持 false；
  3. `IOService::handleRegisterPowerDriver`（`powerStateDidChangeTo` slot `0x840`、`powerStateWillChangeTo` slot `0x838`）：`IOMobileFramebufferLegacy` 等驱动收不到电源状态通知，WindowServer 卡在启动进度条。
  
  补丁在 `#if defined(HAS_APPLE_PAC) && !__has_builtin(__builtin_load_member_function_pointer)` 下直接比较 PAC-stripped vtable slot；Xcode clang（提供该 builtin）与非 PAC 构建不受影响。PR #350 作者 TongHuaQWQ，状态 open、未合并。
- 结果：v31 仍 `PAC failure from kernel with IA key`，屏幕无任何 `[asphalt] marker:`。结论：PR #350 的 vtable compare 补丁没有单独消除这个 PAC failure（或故障点与那三处比较无关）；0006 保留在设备仓库 series，v32/v33 都基于它。

### 4.4 v31 → v32：`kprintf` 被 `CONFIG_NO_KPRINTF_STRINGS` 吞掉，改用 `printf`

- v31 的 0007 用 kprintf 打的标记全部不可见。原因（v31 记录）：`pexpert/pexpert/pexpert.h` 中当 `CONFIG_NO_KPRINTF_STRINGS` 时，`kprintf` 被宏替换成 `_consume_kprintf_args(...)`/空操作，不产生任何输出。
- v32 把 0007 的所有标记由 `kprintf` 改为 `printf`（`No POST boot-arg set.` 就是 printf 输出、屏幕可见），并在 3 个 IOKit C++ 文件加 `extern "C" int printf(const char *fmt, ...);` 声明；另在 `kernel_do_post()` 返回后加一条 marker。重建 kernel.macho `97e056f8…`。
- 屏幕日志最后几行（marker 全部可见）：

```
no external trust caches found (segment length is zero)
No POST boot-arg set.
[asphalt] marker: kernel_do_post returned
[asphalt] marker: before PE_lockdown_iokit
[asphalt] marker: StartIOKitMatching enter
[asphalt] marker: StartIOKitMatching calling startIOServiceMatching
[asphalt] marker: PlatformExpert startIOServiceMatching enter
[asphalt] marker: workLoopWithOptions new=0xfffffff853026650
[asphalt] marker: calling workLoop init
[asphalt] marker: workLoop init done
[asphalt] marker: workLoop=0xfffffff853026650
[asphalt] marker: before registerService
[asphalt] marker: after registerService
[asphalt] marker: startIOServiceMatching returned 1
[asphalt] marker: after PE_lockdown_iokit
[asphalt] marker: after vm_set_restrictions
panic(cpu 0 caller 0x…): "PAC failure from kernel with IA key while branching to …"
```

- 没有出现 `after kperf_init_early`，也没有出现 `before bsd_init`。结论：`PE_lockdown_iokit`（含 `StartIOKitMatching` / `workLoop` / `registerService`）与 `vm_set_restrictions` 全部成功；PAC failure 发生在 `kperf_init_early()` 内部。
- `kperf_init_early()` 先调用 `ml_wait_max_cpus()`，再 `PE_parse_boot_arg_str("kperf", ...)`；本机未设 kperf boot-arg，不会调用 `kperf_kernel_configure`。

### 4.5 v33：`splsched()` 之后用 `printf` 触发人为 panic，掩盖了原 PAC failure

- v33 新增 `0008-asphalt-kperf-wait-markers.patch`，在 `kperf_init_early`、`ml_wait_max_cpus`、`thread_block_reason`、`thread_dispatch` 加 printf 标记；重建 kernel.macho `21b7601e…`。
- 屏幕最后几行（旧 marker 与 v32 相同且正常）：

```
[asphalt] k: kperf_init_early enter
[asphalt] m: wait_max enter lockd=1 init=0
[asphalt] m: wait_max locked init=0
[asphalt] m: wait_max sleeping init=2
panic(cpu 0 …): "Console I/O from interrupt-disabled context"
```

- 没有出现 `after kperf_init_early`，也没有出现 `[asphalt] s: thread_block_reason ...`。
- 判读：
  - `_ml_wait_max_cpus`（`machine_routines_common.o`）源码顺序：`assert(lockdown_done)` → `lck_mtx_lock(&max_cpus_lock)` → 若 `max_cpus_initialized != 1`，置为 2（`MAX_CPUS_WAIT`）并 `lck_mtx_sleep(&max_cpus_lock, LCK_SLEEP_DEFAULT, &max_cpus_initialized, THREAD_UNINT)` → unlock → 返回 `machine_info.max_cpus`。屏幕的 `enter lockd=1 init=0` → `locked init=0` → `sleeping init=2` 与之吻合：`kperf_init_early()` 确实在等 `cpu_boot_thread` / `ml_set_max_cpus`，已进入睡眠路径。
  - `lck_mtx_sleep` → `assert_wait` → `thread_block` → `thread_block_reason`。0008 在 `thread_block_reason()` 的 `splsched()`（关中断）之后插入了 printf。
  - 新 panic 不是原来的 PAC failure，而是 `osfmk/console/serial_console.c:179` 的 `console_io_allowed()`：当 `!allow_printf_from_interrupts_disabled_context && startup_phase >= STARTUP_SUB_EARLY_BOOT && !ml_get_interrupts_enabled()` 时 `panic("Console I/O from interrupt-disabled context")`。
  - 因此这是 v33 在关中断上下文里打 printf 标记自己触发的人为 panic，把原 PAC failure 掩盖了；诊断到 `ml_wait_max_cpus()` 睡眠路径为止。

## 5. 当前状态与后续线索

### 5.1 状态

- v33 为本次最后一版（2026-12-31 00:19 HKT 结束）。之后已刷回官方 Magisk boot：ZUI 15.0.677、Magisk 31.1、`su -c id` → `uid=0(root)`，平板正常；本次不再改动，项目暂停。
- 已确认的进入睡眠前的链路：`kperf_init_early()` → `ml_wait_max_cpus()` → 持锁后 `max_cpus_initialized=0` → 置 `MAX_CPUS_WAIT(2)` → `lck_mtx_sleep(&max_cpus_lock, LCK_SLEEP_DEFAULT, &max_cpus_initialized, THREAD_UNINT)` → `assert_wait` → `thread_block` → `thread_block_reason()`（`splsched()` 关中断）→ …
- `max_cpus_initialized` 只由 `ml_set_max_cpus()` 置 1；其调用者只有 `AppleARMSMP.cpp:167`（`cpu_boot_thread`，在 `kernel_thread_start` 后等待 IOPlatformExpert 匹配、PassthruInterruptController 创建、waitForChildController 之后才调用）和 `IOCPU.cpp:632`（`IOCPUInterruptController::initCPUInterruptController`）。也就是说 `kperf_init_early` 在等 `cpu_boot_thread` / `ml_set_max_cpus`。

### 5.2 已排除 / 已核对

- `lck_mtx_lock` fast path、`lck_mtx_lock_slow`、`lck_mtx_sleep`、`lck_mtx_unlock` 内部无 PAC 认证间接分支（`blraa/braa`）。
- `kperf_init_early()` 在 `ml_wait_max_cpus()` 之后才 `PE_parse_boot_arg_str("kperf", ...)`；本机未设 kperf boot-arg。
- v33 的 `Console I/O from interrupt-disabled context` 是标记自身引入的人为 panic，不是新卡点。

### 5.3 剩余定位（PAC failure）

- 原 PAC failure（v30–v32 的 `PAC failure from kernel with IA key while branching to …`）仍在 `thread_block_reason → thread_select / thread_dispatch` 调度路径的 `blraa x8, x17` 间接调用处，尚未定位到具体指令。
- 首个可能执行 `blraa x8` 的位置：`thread_block_reason` → `thread_thread_select`（v32 记录原文）中的 `SCHED(can_update_priority)`（`blraa x8, x17`，#0x307a，经 `sched_clutch_dispatch+0xa8`）。已核对 `sched_clutch_dispatch` 在 kernel.macho 中的 32 位 auth-pointer 表项与代码中 x17 判别子一致（如 `0xa8=0x8010307a049a5570`；`can_update_priority` 0xa8 → 0x307a）。
- 其他候选：`thread_dispatch` 中 `SCHED(initial_quantum_size)`（0x98，x17=0x307a）等 `blraa x8` 位置；或 `machine_switch_perfcontrol_context` 的 perfcontrol 回调（若已注册）。
- 照片里 panic 行的 pc/lr/寄存器数字因屏幕摄像机重影（每个字符双影）无法可靠逐位读取。

### 5.4 若继续的建议

- 不要在 `splsched()` 之后用 `printf` 打标记：可改为仅在 `ml_get_interrupts_enabled()` 时打印，或写内存日志。
- 在 `thread_select` 的 `SCHED(can_update_priority)` 等 `blraa x8, x17` 处进一步细分定位，或检查 `sched_clutch_dispatch` 表/调度路径中未初始化或签名不匹配的函数指针。

## 6. 复现步骤概要

> 以下命令来自本次重建时的本地脚本与 `docs/DEBUG-LOG.md` 的记录，仅作为复现路线参考。所有镜像、`kernel.macho`、payload、IPSW 均不随本文或 PR 分发；本文只给大小与 sha256。

### 6.1 红线

- **只操作 `boot_a`（96 MiB）**；不碰 `abl`/`xbl`/`tz`，不 relock，不改 GPT。
- 刷前保留原厂 boot 与 Magisk boot 备份（本地备份不随仓库分发）；每版刷前、刷后都用 Magisk boot 恢复并验证 Android+Root 正常。
- 不分发 Apple 二进制：IPSW、kernelcache、`kernel.macho`、`boot*.img`、`payload` 由本机从 Apple 官方 IPSW 下载并构建。
- 早期镜像会循环重启或停在静态画面；v25–v27 的静态画面下长按电源无法关机，记录里的做法是 **音量下 + 电源** 强制关机、**音量上 + 电源** 进 FASTBOOT。

### 6.2 环境与工具链

```bash
# WSL2 Ubuntu 24.04.5，root；工具链包 unixnu-linux.tar.gz（60,742,388 B）
echo "3a79adfaf0fe8682c2dce9f1e74c28ae183216734a03260f47a29793609d7030  unixnu-linux.tar.gz" | sha256sum -c -
tar -xzf unixnu-linux.tar.gz -C /opt/unixnu-linux
# 按 UniXNU/scripts/setup-toolchain.py --print-packages 安装 apt 依赖
# /usr/bin 下安装 xcrun、plutil、codesign shim（scripts/linux）；--check 应输出 host dependencies ready
```

### 6.3 检出钉版源码

```bash
mkdir -p /root/y700-macos/src /root/y700-macos/reference
# UniXNU 主框架 @ f383c9f
git init /root/y700-macos/src/UniXNU
cd /root/y700-macos/src/UniXNU
git remote add origin https://github.com/UniXNU/UniXNU.git
git fetch --depth 1 origin f383c9fad229bee0e9b2161fd05c6eaf78bc858e
git checkout FETCH_HEAD
# UniXNU-asphalt @ 0ecf7e6
git clone https://github.com/epiloguess/UniXNU-asphalt.git /root/y700-macos/src/UniXNU-asphalt
git -C /root/y700-macos/src/UniXNU-asphalt checkout 0ecf7e6953a3e8e4fe55dcae125c32e22b8d60d0
# uefi-liuqin @ 54cbe7d（document97/uefi-liuqin 已 404，改从 fork 取同一钉版）
git init /root/y700-macos/reference/uefi-liuqin
cd /root/y700-macos/reference/uefi-liuqin
git remote add origin https://github.com/wuhaoran956-cyber/uefi-liuqin.git
git fetch --depth 1 origin 54cbe7dea749a61762dedd28a341bb9d6ecc1ba5
git checkout FETCH_HEAD
# 六个子模块按钉版检出：
git submodule update --init --recursive
# UniXNU-sm8475-common @ a8b37cd 由 defconfig 自动 fetch 到 out/feeds/
# 另在 /root/y700-macos/src/ 建 UniXNU-sm8475-common 软链指向 feed（preflight 按此路径找 dts）
```

### 6.4 重建 asphaltPkg 与设备配置

按第 2 节修改本地工作树（本次用本地脚本 `make_overlay.py` 生成，不随 PR）。随后重建固件：

```bash
cd /root/y700-macos/src/UniXNU
python3 ./unixnu build firmware --os macos-27 -D ../UniXNU-asphalt --uefi /root/y700-macos/reference/uefi-liuqin
# 产物：/root/y700-macos/reference/uefi-liuqin/Build/asphaltPkg/DEBUG_CLANGPDB/FV/SILICIUM_UEFI.fd
# 大小 3,145,728 B；v22 记录的 SHA-256：1aa044ba57eaaab936564a17cd4d10d13dac221c70f6d9238b4194179a68c1e1
```

### 6.5 内核 / payload / boot.img

```bash
export PATH=/opt/unixnu-linux/CommandLineTools/usr/bin:/opt/unixnu-linux/bin:$PATH
cd /root/y700-macos/src/UniXNU
# 内核（slice 0；按 DEBUG-LOG：不带 --os，带 --os 会因 per_os 强制 ufs defconfig）
python3 ../UniXNU-asphalt/scripts/patch-unixnu-linux-env.py --unixnu /root/y700-macos/src/UniXNU
python3 ./unixnu defconfig asphalt_macos_defconfig -D ../UniXNU-asphalt
python3 ./unixnu build kernel -j 12 -D ../UniXNU-asphalt
# payload（UNIXNU_UNIQUE_CHIP_ID=00000001 为占位值）
UNIXNU_UNIQUE_CHIP_ID=00000001 python3 ./unixnu payload -D ../UniXNU-asphalt
# boot.img
OUT=out/asphalt/macos-27.3-26C5035r/asphalt_macos
python3 ./unixnu bootimg -D ../UniXNU-asphalt --uefi /root/y700-macos/reference/uefi-liuqin --dtb "$OUT/device-tree/hardware.dtb" --ramdisk "$OUT/payload/payload.img" -o /root/y700-macos/boot-slice0-vNN-raw.img
```

- IPSW 提取用 `unixnu ipsw info/fetch -D ../UniXNU-asphalt --os macos-27 --ipsw /root/y700-macos/dl/UniversalMac_27.3_26C5035r_Restore.ipsw`，以及 `unixnu defconfig ... --os macos-27`、`unixnu tree ... --os macos-27`（本次由本地 `prep_kernel.sh` 封装）。
- **boot 后处理（每次重建都要做，对应本地 `patch_boot_vNN.py`）**：校验 `ANDROID!` 魔数；把 offset 16 的 `os_version` 由原值 `0x1a000186` 写成 `0x1e000196`，把 offset 4104 的 `text_offset` 由原值 `0xa7100000` 写成 `0`；输出最终镜像并打印 sha256。`text_offset` 不清零时 Lenovo abl 会落到 DRAM 空洞（v1 回 fastboot 的根因），`os_version` 升到 15.0.0 是为通过版本检查。
- 设备补丁 `0005`/`0006`/`0007`/`0008` 放在 `UniXNU-asphalt/patches/xnu/` 并追加到 `series`；0007/0008 是临时诊断补丁，未上游。v28 时 `prepare-xnu-source.py` 拉取 raw.githubusercontent 头文件超时，重试并加本地缓存 tar 回退后才完成构建（记录于 `PROBE_RESULT_v28.md`）。

### 6.6 版本变量对照（单变量推进）

| 版本 | 相对上一版的变量（board.toml / 内核补丁） |
|---|---|
| v22 | 基线：设备补丁 0001–0004；探针 `_PE_init_platform`，`_arm_init`，occurrence=2；`entry_probe_reset_delay=10` |
| v23 | `entry_probe_reset_after` → `_cpu_timebase_init`，occurrence 2 → 1（`_arm_init` 内仅一次调用） |
| v24 | `entry_probe_reset_after` → `_PE_init_cpu`（occurrence 保持 1） |
| v25 | `entry_probe_reset_after` → `_printf`，`entry_probe_reset_in` → `_kernel_bootstrap` |
| v26 | `entry_probe_reset_after` → `_early_random`，`entry_probe_reset_in` → `_arm_init` |
| v27 | `entry_probe_reset_after` → `_fiq_context_init`（`_arm_init`，occurrence=1） |
| v28 | 新增 0005 timer 补丁；探针参数同 v27；重建 kernel |
| v29 | 注释 5 个 `entry_probe_*` 键（无探针自由运行）；内核同 v28 |
| v30 | kernel_args 加 `use_contiguous_hint=0`（不重编内核） |
| v31 | 新增 0006（PR #350 backport）与 0007（kprintf 标记）；重建 kernel |
| v32 | 0007 由 kprintf 改 printf（3 个 IOKit C++ 文件加 `extern "C"` 声明；`kernel_do_post()` 返回后加 marker）；重建 kernel |
| v33 | 新增 0008（kperf/wait/sched printf 标记）；重建 kernel |

本次的 `set_v23.py` … `set_v30.py` 只做上表对应的 board.toml 单点修改；`set_v29.py` 注释 5 个探针键，`set_v30.py` 插入 kernel_args。

### 6.7 刷机与恢复

```bash
fastboot flash boot_a boot-slice0-vNN.img
fastboot reboot
# 测试结束恢复 Android：
fastboot flash boot_a magisk_patched.img
fastboot reboot
# 验证：su -c id → uid=0(root)；ZUI 15.0.677；ro.boot.flash.locked=0；verifiedbootstate=orange；Magisk 31.1
```

- 判读口径见第 0 节：打点后约 10 秒 PSCI 重置循环 = 通过；屏幕静止不重启 = 未通过。
- 只刷 `boot_a`；不碰 `abl`/`xbl`/`tz`，不 relock。
- 所有镜像不随本文分发；第 3 节表格中的大小与 sha256 是唯一的产物标识。

### 6.8 本地脚本名对照（仅列出，不随 PR 提交）

| 脚本 | 作用 |
|---|---|
| `make_overlay.py` | 生成 asphaltPkg、改 RamDiskDxe / DarwinBoot / board.toml（第 2 节改动） |
| `set_v23.py` … `set_v30.py` | 按版本改 board.toml 探针键 / 注释 `entry_probe_*` / 加 `use_contiguous_hint=0` |
| `build_kernel.sh` | `patch-unixnu-linux-env.py` → `defconfig` → `build kernel -j 12`，日志 `kernel_build1.log` |
| `build_fw.sh` | `unixnu build firmware --os macos-27 … --uefi …`，日志 `firmware_build1.log` |
| `build_payload.sh` | `UNIXNU_UNIQUE_CHIP_ID=00000001 unixnu payload`，日志 `payload_build1.log` |
| `build_bootimg.sh`、`build_bootimg_v23.sh` … `build_bootimg_v33.sh` | `unixnu bootimg … -o boot-slice0-vNN-raw.img` |
| `patch_boot.py`、`patch_boot_v23.py` … `patch_boot_v33.py` | boot header 后处理（`os_version` / `text_offset`）并打印 sha256 |
| `prep_kernel.sh` | `unixnu ipsw info/fetch`、`defconfig --os macos-27`、`unixnu tree` |

## 7. 参考与致谢

- 维护者 [paijipao123/y700-macos-asphalt](https://github.com/paijipao123/y700-macos-asphalt) 的 `README.md`、[docs/DEBUG-LOG.md](DEBUG-LOG.md)、[docs/PROBE.md](PROBE.md)：v1–v22 的排查记录、屏幕判读方法与构建坑。没有这些公开文档，就没有本次复现。
- [menglilongxia/UniXNU-liuqin-ipados27](https://github.com/menglilongxia/UniXNU-liuqin-ipados27) 的 SoC 补丁 `soc/sm8475/patches/xnu-12377/timers-avoid-trapped-physical-timer.patch`：Gunyah 物理定时器陷阱的定位与修法；设备补丁 0005 直接移植自它。
- [UniXNU/UniXNU PR #350](https://github.com/UniXNU/UniXNU/pull/350)（作者 TongHuaQWQ）：`linux: fix arm64e IOKit PAC vtable override checks and host build scripts for upstream clang`；设备补丁 0006 为其本地 backport（PR 公开时 open、未合并）。
- 上游源码与工具链：`UniXNU/UniXNU` @ `f383c9f`；[epiloguess/UniXNU-asphalt](https://github.com/epiloguess/UniXNU-asphalt) @ `0ecf7e6`；`epiloguess/UniXNU-sm8475-common` @ `a8b37cd`；[wuhaoran956-cyber/uefi-liuqin](https://github.com/wuhaoran956-cyber/uefi-liuqin) @ `54cbe7d`（原 `document97/uefi-liuqin` 已 404）；[Lsm-cn/UniXNU toolchain-v1](https://github.com/Lsm-cn/UniXNU/releases/tag/toolchain-v1)。
- 同芯片平台 sheng、liuqin 的 `board.toml` kernel_args 中 `use_contiguous_hint=0` 的线索（v29 记录）。
- 感谢 issue #2 中的讨论与维护者的回复；复现、构建与上机由 Joseph-qygo 完成。本文是社区记录，与上述项目及作者无隶属关系，错误与不准确之处由本文负责。
