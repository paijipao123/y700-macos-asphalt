# 社区复现记录（续）：v32 PAC failure 根因 → v34 修复实测 → v35 UFS 勘测构建（TB320FC 国行 12+256）

> 记录时间：2026-12-31 22:00 – 2027-01-01 01:36（HKT）
> 社区复现者：Joseph-qygo
> 设备：联想拯救者 Y700 2023 二代（TB320FC / asphalt / SM8475），国行 12+256
> 前篇：[COMMUNITY-REPRO-v23-v33.md](COMMUNITY-REPRO-v23-v33.md)（PR #3，止于 v33）
> 相关代码补丁：`epiloguess/UniXNU-asphalt` PR #1 分支（`Joseph-qygo/UniXNU-asphalt:asphalt-gunyah-timer`）

## 0. 范围与身份说明

- 本文是 PR #3 社区复现记录的续篇，v 编号沿用社区自建序号（v34、v35）。所有构建、打包、刷机均为社区在 WSL2 上自建产物，非维护者原版。
- 与 PR #3 一致：只含文档、补丁文本、脚本、大小与 sha256；不含 `kernel.macho`、`boot*.img`、`payload`、IPSW、kernelcache 或设备序列号等标识。
- **结论更新**：此前交接文档里「PAC failure 发生在 `kperf_init_early()` 内部」的判断作废。v32/v33 的 PAC failure 发生在 `kperf_init_early()` 通过 `ml_wait_max_cpus()` → `lck_mtx_sleep()` 主动让出 CPU 之后，被调度到的 IOKit 配置线程在 `IOService::_Dispatch(IORPC*)` 首次派发 `_Impl` 时。v34 实机已证实 PAC failure 消除。

## 1. v32/v33 PAC failure 根因

### 1.1 现场（高分辨率重裁照片 `IMG_20261231_000634.jpg`，旋转 0.2° 校正）

```text
PAC failure from kernel with IA key while branching to x8
pc 0xfffffff00c111e54
lr 0xfffffff00c111a50
caller 0xfffffff00c22cc23?  (重影，落在 _panic_with_thread_kernel_state 路径)
```

旧读数 `lr 0xfffffff00c111e20` 有误，已按行放大重读纠正为 `0x111a50`。

### 1.2 精确反汇编路径（v32/v33 `IOService::_Dispatch`）

```asm
fffffff00c111a4c: bl   0xfffffff00c0ace4c        ; 返回地址 = 0x111a50 <- lr
fffffff00c111a50: mov  x8, x0
fffffff00c111a64: cbz  x0, 0xfffffff00c111e30    ; 跳进 StateNotificationItemCreate case
...
fffffff00c111e30: mov  x2, #0
fffffff00c111e34: ldr  x1, [x21, #0x20]
fffffff00c111e38: adrp x16, 0xfffffff00c20f000
fffffff00c111e3c: add  x16, x16, #0x4a8          ; &IOService::StateNotificationItemCreate_Impl
fffffff00c111e40: mov  x17, #0xa2a5
fffffff00c111e44: pacia x16, x17                 ; 用 Impl 成员函数类型判别子 0xa2a5 签名
fffffff00c111e48: mov  x8, x16
fffffff00c111e4c: mov  x0, x19
fffffff00c111e50: mov  x17, #0xbcad
fffffff00c111e54: blraa x8, x17                  ; 用 Handler 类型判别子 0xbcad 认证 -> PAC fail
```

`StateNotificationItemCreate_Invoke` 在调用 handler 时固定用 `mov x17, #0xbcad; blraa x21, x17`。签名与认证判别子不同，必然失败。

### 1.3 Apple 原版 kernelcache 对照

来源：`UniXNU/out/ipsw/26C5035r/kernelcache.decompressed`（124,518,400 B，即 macOS 27.3 / 26C5035r 原版）。

- Apple 版 `IOService::_Dispatch` 位于 `0xfffffff00c2edb68`，走 hash-switch → `_Invoke` 函数（`bl`），回调指针由 caller 用 `pacia x16, #0xb842` 签好放 x2，被调 `SearchProperty_Invoke` 里 `blraa x22, x17(#0xb842)` → **sign→call 判别子一致**。
- Apple 版没有 `StateNotificationItemCreate_Impl` / `_Invoke` 这对符号（只有 `StateNotificationItemCreate`）；我们构建的内核由编译期「portable iig」生成了 `_Impl`/`_Invoke`。

### 1.4 源码级成因

生成文件 `tree/build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837/iokit/DriverKit/IOService.iig.cpp`：

```c
#if __has_builtin(__builtin_load_member_function_pointer)
#define SimpleMemberFunctionCast(cfnty, self, func) (cfnty)__builtin_load_member_function_pointer(self, func)
#else
#define SimpleMemberFunctionCast(cfnty, self, func) ({ union { typeof(func) memfun; cfnty cfun; } pair; pair.memfun = func; pair.cfun; })
#endif
...
case IOService_StateNotificationItemCreate_ID:
    ret = IOService::StateNotificationItemCreate_Invoke(rpc, self,
            SimpleMemberFunctionCast(IOService::StateNotificationItemCreate_Handler,
                                     *self, &IOService::StateNotificationItemCreate_Impl));
```

- 构建脚本给 arm64e 加了 `-fptrauth-function-pointer-type-discrimination`（Apple clang 在 `-mkernel` 下的默认值）。
- Linux 上游 clang 21–24 **没有** `__builtin_load_member_function_pointer` → 走 union 强转回退：`&IOService::StateNotificationItemCreate_Impl` 在形成 PMF 时被 `pacia #0xa2a5` 签名，union 强转不会重签，而 `(self->*cfun)(...)` 按 `#0xbcad` 认证 → PAC failure。
- 同源问题见 `TongHuaQWQ/xnu-linux-toolchain` 的 `MACOS-27-ARM64E.md`；asphalt 已有的 `0006-linux-iokit-vtable-compare.patch` 只修了 `OSMemberFunctionCast/_ptmf2ptf` 的 3 处虚表比较，没有覆盖 IIG 的 `SimpleMemberFunctionCast`。

### 1.5 为什么正解是重签而不是关掉类型判别

反汇编 v32 的 `OSMetaClassBase::_ptmf2ptf`（`0xfffffff00c0ace10`）：

```asm
fffffff00c0ace10: cbz   x1, 0xfffffff00c0ace44
fffffff00c0ace14: mov   x16, x1
fffffff00c0ace18: mov   x17, #0xa83d                ; PMF 类型判别子
fffffff00c0ace1c: autia x16, x17
fffffff00c0ace34: mov   x17, #0x4a27                ; void(*)(void) 判别子
fffffff00c0ace38: pacia x16, x17
fffffff00c0ace3c: mov   x0, x16
fffffff00c0ace40: ret
```

- 自定义 clang 的 `ptrauth_auth_and_resign / ptrauth_type_discriminator / ptrauth_function_pointer_type_discriminator` 是真实指令，不是 ptrauth.h 的 0 值回退；XNU 自身的 `OSMemberFunctionCast` 回退路径是**正确重签**的。
- v32 中 46 处 `bl _ptmf2ptf` 的第一处 `0xc153f10` 显示：`pacia #0xa83d` → `bl _ptmf2ptf` → `autia #0x4a27` → `pacia #0xbcad`（`(cfnty)` 强转自动 auth+resign）。
- 因此全局去掉 `-fptrauth-function-pointer-type-discrimination` 不必要且降低加固强度；只需让 IIG 的 `SimpleMemberFunctionCast` 走 `OSMemberFunctionCast` 的同一条路。

### 1.6 启动时序修正

v32 marker 实拍：`startIOServiceMatching enter` → `workLoopWithOptions new=...` → `calling WorkLoop init` → `startIOServiceMatching returned 1` → `after registerService` → `after PE_lockdown_iokit` → `after vm_set_restrictions` → panic。

`StartIOKitMatching()` 在 `PE_lockdown_iokit()` 里同步返回；真正的 `doServiceMatch`/驱动 probe 在其后的 `_IOConfigThread` 上跑。boot 线程进 `kperf_init_early()` → `ml_wait_max_cpus()` → `lck_mtx_sleep()` 让出 CPU → 配置线程首次触发 `IOService::_Dispatch` → PAC fail。v33 被 `0008` 的关中断 printf 引发的 `Console I/O from interrupt-disabled context` 抢先打断，跨过它后会撞同一个 PAC failure。

## 2. v34：工具链单行修复 + 关中断 printf 保护

### 2.1 修复 1：iig-port `SimpleMemberFunctionCast` 回退改用 `OSMemberFunctionCast`

生成器：`Nyktis/iig-port` @ `ea6d147d668ca15d490da638012243fcd705f30d`，`iig.cpp` 第 4773 行附近（`generate_impl()`）。

```diff
--- a/iig.cpp
+++ b/iig.cpp
@@ -4770,7 +4770,7 @@
 	    << "#if __has_builtin(__builtin_load_member_function_pointer)\n"
 	    << "#define SimpleMemberFunctionCast(cfnty, self, func) (cfnty)__builtin_load_member_function_pointer(self, func)\n"
 	    << "#else\n"
-	    << "#define SimpleMemberFunctionCast(cfnty, self, func) ({ union { typeof(func) memfun; cfnty cfun; } pair; pair.memfun = func; pair.cfun; })\n"
+	    << "#define SimpleMemberFunctionCast(cfnty, self, func) OSMemberFunctionCast(cfnty, &(self), func)\n"
 	    << "#endif\n";
```

- 只改 `#else` 回退分支；Apple clang 下 `#if __has_builtin(...)` 分支保持不变。
- `OSMemberFunctionCast(cptrtype, self, func)` 展开为 `(cptrtype) OSMetaClassBase::_ptmf2ptf(self, (void (OSMetaClassBase::*)(void)) func)`；37 个 `*.iig.cpp` 的 KERNEL 分支都 include `<libkern/c++/OSString.h>`，宏可见。
- 补丁与脚本见 [patches/iig-port-ptrauth-member-cast.patch](patches/iig-port-ptrauth-member-cast.patch)、[patches/fix-iig-toolchain.sh](patches/fix-iig-toolchain.sh)、[patches/patch-generated-iig-cpp.py](patches/patch-generated-iig-cpp.py)、[patches/scan_pac_pairs.py](patches/scan_pac_pairs.py)。

实际落地（WSL Ubuntu-24.04）：
1. `/opt/unixnu-linux/XcodeDefault.xctoolchain/usr/bin/iig`（520,472 B）`.rodata` 偏移 249,575 起第二个 `#define SimpleMemberFunctionCast` 模板字符串（旧 union 回退，138 B）就地替换为新宏串（95 B，`\0` 补齐），ELF magic 与文件大小不变；`#if` 分支未动。
2. 37 个已生成 `tree/build/xnu/ios-obj/DEVELOPMENT_ARM64_BCM2837/iokit/**/*.iig.cpp` 的 `#else` 宏同步替换，替换后不再含 `pair.memfun` / `union {` 回退写法。重编后 `IOService.iig.cpp` mtime 更新，确认新 iig 二进制生效。

### 2.2 修复 2：`patches/xnu/0008-asphalt-kperf-wait-markers.patch` 的 printf 加保护

`kperf.c`、`machine_routines_common.c`、`sched_prim.c` 里 13 处 `[asphalt]` 标记的裸 `printf(...)` 全部改为：

```c
if (ml_get_interrupts_enabled()) printf(...)
```

保持 hunk 行数不变；三个文件本来已包含 `ml_get_interrupts_enabled()`，无需新增声明。已用「当前 `xnu-work` 文件反向应用旧补丁 → 正向 `git apply --check` 新补丁」验证通过。

### 2.3 构建与刷前校验

构建命令（`cd /root/y700-macos/src/UniXNU`）：

```bash
python3 ./unixnu build kernel -j 64
```

注意不能带 `--os macos-27`：`config.py` 在 `args.os` 存在时会按 `board.toml [package.defconfig]` 走 `asphalt_macos_ufs_defconfig`，而 slice 1 的 `out/.../asphalt_macos_ufs` 无 `.config` → `no configuration`；不带 `--os` 则按 `state.json` 里的 `asphalt_macos_defconfig` 构建 slice 1。

产物：`out/asphalt/macos-27.3-26C5035r/asphalt_macos/kernel/kernel.macho`，142,163,968 B，SHA-256 `dbc86416f502127a715891cee7ded491d9f18b803db81b5b7d15086af2517abb`。

校验结果：
- `IOService::_Dispatch` = `0xfffffff00c110644`（`0x110644–0x112b44`）；`StateNotificationItemCreate_Impl` = `0xfffffff00c210ff4`；`OSMetaClassBase::_ptmf2ptf` = `0xfffffff00c0aced0`；`StateNotificationItemCreate_Invoke` = `0xfffffff00c1144a8`。
- ID `0xb35947bdab354e9e`（StateNotificationItemCreate）case 位于 `0xfffffff00c111970`：

```asm
0x111970: adrp/add x16, &Impl
0x111980: mov  x17, #0xa83d
0x111984: pacia x16, x17          ; PMF 转型
0x111994: bl   _ptmf2ptf          ; 0xc0aced0
0x1119a0: mov  x17, #0x4a27
0x1119a4: autia x16, x17
0x1119bc: mov  x17, #0xbcad
0x1119c0: pacia x16, x17          ; 重签为 Handler 类型
0x1119c4: mov  x22, x16
0x1119c8: b    0x112744
```

`StateNotificationItemCreate_Invoke` 中 `0x114574: mov x17,#0xbcad; 0x114578: blraa x21,x17`，判别子一致。`_Dispatch` 中 `#0xa2a5` 已消失，`blraa` 仍 36 条（结构不变）。
- `scan_pac_pairs.py`：`v32/v33 = 199 sites, same=29, diff=170` → `v34/v35 = 119 sites, same=29, diff=90`（剩余差异为扫描器把公共调用块误配到 `blraa #0xbcad`，不是真正的 sign→call 对）。

### 2.4 打包与刷机

```bash
cd /root/y700-macos/src/UniXNU
UNIXNU_UNIQUE_CHIP_ID=00000001 python3 ./unixnu payload -D ../UniXNU-asphalt
# 再跑 unixnu bootimg -D ../UniXNU-asphalt --uefi /root/y700-macos/reference/uefi-liuqin \
#   --dtb "$OUT/device-tree/hardware.dtb" --ramdisk "$OUT/payload/payload.img" \
#   -o /root/y700-macos/boot-slice0-v34-raw.img
# patch_boot_v34.py: os_version=0x1e000196, text_offset=0
```

- payload 内 `payload_kernel_sha256=dbc86416…`（167,772,160 B）；kernel 在 `payload.img` 里，所以 kernel 更新后必须重建 payload，否则 bootimg 的 sha 不会变。
- `boot-slice0-v34.img`：42,831,872 B，SHA-256 `f757fceb764109491201d10b2e9c06da55d2884ecb8bad1ff8be893b25eb9176`（kernel_size=3,150,897，ramdisk_size=39,666,792，header v4）。
- 刷机：`adb reboot bootloader`（<serial-redacted> fastboot）→ `fastboot flash boot_a boot-slice0-v34.img` OKAY → `fastboot reboot`。

## 3. v34 实机结果（照片 `IMG_20270101_005658 / 005727 / 005730 / 005734 / 005737.jpg`）

**PAC failure 消除；`Console I/O from interrupt-disabled context` 未再抢先打断；kperf、ml_wait_max_cpus、bsd_init、vfsinit、IOStorageFamily kext 加载、IOKit 类查找全部通过。**

屏幕最后可见行：

```text
AMFI finished 1 1
AppleCredentialManager KE[1] started
CoreAnalyticsHub start/completed
workLoop markers
ktriage_register_subsystem_strings: set subsystem 8 strings
ASPHALT SourceStorage: gate-passed
ASPHALT SourceStorage: kext-ioStorage-begin / done
ASPHALT SourceStorage: base-class-lookup-begin / done
ASPHALT SourceStorage: root-policy-begin
panic(cpu 0 caller 0xfffffff00c2b0be8?): ASPHALT SourceStorage: root policy handoff authentication failed @SourceStorage.cpp:98
MACH Reboot
```

源码对照（`package/AsphaltSourceStorage/SourceStorage.cpp:97-98`）：

```cpp
if (!native_source_root_policies_load())
    panic("ASPHALT SourceStorage: root policy handoff authentication failed");
```

反汇编 `native_source_storage_start`（v34 `0xfffffff00c2b06b0`，见 [evidence/v34_source_storage.asm](evidence/v34_source_storage.asm)）：`0x2b07c4 bl native_source_root_policies_load` → `0x2b07c8 tbz w0 → 0x2b0bcc` → `0x2b0bd4 mov w9,#0x62 (=98)` → `0x2b0be4 bl panic`，返回地址 `0x2b0be8`，与照片 caller 一致。

**这是 slice 1 设计内的 fail-closed 终点，不是新 bug**：slice 1 的 `XNU_ASPHALT_UFS=0`（`asphalt_macos_defconfig`）；`SourceRootPolicies.cpp:57-105` 需要 `/chosen/memory-map` 里的 `RootPolicies` 交接 blob；`build-asphalt-source-storage.py:65-74` 在无 `scripts/policies/26C5035r/OS/trusted-key.bin` 时使用「Stage-1 compile-only inert VROOTKEY（fails closed at runtime）」。

注：照片里 `workLoopWithOptions new=0xfffffff476b964c0` 这类指针高位为 `0xfffffff4…`，是 IOKit 堆对象地址，不是异常。

## 4. v35 = slice 2（UFS 寄存器勘测）构建状态

构建命令：

```bash
DEFCONFIG=asphalt_macos_ufs_defconfig ASPHALT_UFS=1 PROXY= \
UNIXNU_IPSW=/root/y700-macos/dl/UniversalMac_27.3_26C5035r_Restore.ipsw \
scripts/build-linux.sh kernel
```

新 out 目录：`out/asphalt/macos-27.3-26C5035r/asphalt_macos_ufs`。新目录踩的坑及绕过方式：

1. `build-linux.sh` 默认 `PROXY=http://192.168.122.216:7890` 不可达 → `prepare-xnu-source.py` 的 GitHub API 超时。把 slice 1 的 `tree/.cache/sources` 复制到新 tree 并设 `PROXY=`。
2. `prepare-xnu.py libs` 需要 `tree/.cache/linux`（llvm-project 稀疏检出 + Libc + cc_kext）、`.cache/libpthread-work`、`.cache/libdispatch-work`；从 slice 1 复制完整缓存，不联网即可过。
3. prelink 阶段 `Ipsw()` 用 RangeFile 发 HEAD 查远端 Apple CDN 文件大小 → 超时；设置 `UNIXNU_IPSW` 指向本地 27GB IPSW 即可。

产物：
- `asphalt_macos_ufs/kernel/kernel.macho`：142,229,504 B，SHA-256 `e05644004b26e6032d305e52514802d5a4751acd51ff98fb9ba08f5b3bb85563`（BUILD_EXIT=0）。
- payload：`payload_kernel_sha256=e05644…`，`payload_sha256=068f0ef4…`，kernel_args 仍 `native-source-storage=1 native-ufs-probe=13`。
- `boot-slice0-v35.img`：42,852,352 B，SHA-256 `f2eb2405ce49878b1f272fa65ddcdd7ca0df55dc9d991d3d0432e4d99955f4fe`（kernel_size=3,150,897 / ramdisk_size=39,689,424 / os_version `0x1e000196` / text_offset `0`）。
- 符号：`_native_ufs_inspect_pre_policy` = `0xfffffff00c2ac4bc`，`_native_source_storage_start` = `0xfffffff00c2c29e4`，`_Dispatch` = `0xfffffff00c110644`，`_ptmf2ptf` = `0xfffffff00c0aced0`；`scan_pac_pairs.py v35_kernel.macho` = `119 sites same=29 diff=90`，iig 修复保留。

预期 v35 屏幕：到 `root-policy-begin` 之前多出 `ASPHALT SourceStorage: ufs-pre-policy-inspect`，随后 `NATIVE_UFS pre-policy inspect (SM8475, GCC page 87000)` + gdsc / memphygdsc / powered / busclocks / axi / ahb / unipro / txsym / rxsym / aux / aggre / hc_read / cap / ver / is / hcs / hce / utrlba / memcfg / rsr / ahit / root 等寄存器值（`NativeUfs.cpp` 的 `native_ufs_inspect_pre_policy` 只读 GCC/UFSHCI，不写硬件；panic 保持屏幕）。

待办：截至 2027-01-01 01:36 Y700 不在 adb/fastboot（`adb devices` 里可见的 `<serial-redacted>` 是华为 SHT-W09 平板，不是 Y700，不能刷）。设备进 fastboot 后执行 `fastboot flash boot_a boot-slice0-v35.img` + `fastboot reboot`，再采集寄存器 dump 照片。

## 5. 本次附带的补丁、脚本与证据

| 文件 | 用途 |
|---|---|
| `patches/iig-port-ptrauth-member-cast.patch` | iig-port `iig.cpp` 单行补丁（`#else` 分支改用 `OSMemberFunctionCast`） |
| `patches/fix-iig-toolchain.sh` | 在 WSL 内按 `setup-toolchain.py: iig()` 重编并安装修补后的 iig |
| `patches/patch-generated-iig-cpp.py` | 快速替换现有 37 个 `*.iig.cpp` 的宏（不重编 iig 时的验证路径） |
| `patches/scan_pac_pairs.py` | 扫描 Mach-O / `__TEXT_EXEC` ELF 中 `pacia`/`blraa` 判别子配对 |
| `evidence/v34_dispatch.asm` | v34 `IOService::_Dispatch` 反汇编（`0x110644–0x112b44`） |
| `evidence/v34_source_storage.asm` | v34 `native_source_storage_start` 反汇编，核对 `SourceStorage.cpp:98` caller |
