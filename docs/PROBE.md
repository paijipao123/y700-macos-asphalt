# 屏幕判读探针方法

无串口、无文本输出时，用框架 entry probe + DarwinBoot 大字图例二分 XNU 早期启动，拍照判读，不用数秒盯重启。

## 信号

- 右下角方块：绿 = DarwinBoot 已交接，蓝 = 进内核入口（MMU off），品红 = MMU 开启前
- stage4 双信号：过打点后整屏涂绿（经 _vinfo 映射）+ 10 秒 PSCI 重置
  - 整屏绿（约 10 秒后重启循环）= 已过打点且涂绿可见
  - 图例文字但重启循环闪菜单 = 已过打点但涂绿不可见（信号作废，只用重置信号）
  - 图例文字静止不动 = 未过打点
- DarwinBoot 交接前清屏画大字图例（scale 8），说明画在全部 DEBUG 日志之后，避免重叠

## 配置（board.toml [payload]）

```toml
entry_probe_reset_delay = 10
entry_probe_paint_halt = true
entry_probe_reset_after = "_PE_init_platform"
entry_probe_reset_in = "_arm_init"
entry_probe_reset_occurrence = 2
```

## 已二分的结果（2026-12-26）

| 打点 | 结果 |
|---|---|
| 内核入口 / MMU | 过（蓝+品红+自动重启） |
| _PE_create_console | 过（v12） |
| _PE_init_printf (in _PE_init_iokit) | 未过（v13） |
| _clock_init / _machine_init / _console_init / _vm_mem_bootstrap / _vm_page_bootstrap / _scale_setup | 均未过（v15-v21） |
| 缩窗口 2GiB | 无效，排除大小相关（v20） |
| serial=3 | 无效，serial printf 已排除（无 serial-device 节点，putc 空操作） |
| _PE_init_platform 第 2 次 | v22 待上机 |

注意：PE_create_console 返回不等于 VC 出字。gc_enabled 仍 FALSE，vcputc 丢字；真正画字是 vcattach（PE_init_iokit 首行经 PE_init_printf(TRUE)），回放 msgbuf 才上屏。所以无字 ≠ 帧缓冲坏。

## 判读纪律

- 单变量：一版只改一个打点/参数
- 屏幕静态判读优先，不让上机的人数秒
- 每版记录现象、根因、判读口径（见 DEBUG-LOG.md）
