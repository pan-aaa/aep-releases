# F1/F10 隔离日志证据核验

已接收经过独审的 r2 离线工具。它读取明确提供的证据包，检查文件摘要、九类场景材料和可独立判断的约束。它不会运行日志 writer、操作车机、制造故障或给出自动“行为通过”。工单04仍开放，性能门槛仍未知。

工具位于 `E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-r2-20261110/`。该目录已经封存，后续结果应输出到独立工作目录，不能写回封存目录。工具 SHA256 为 `53e76ea16b1dcbfa43806a9b1082cca1d221393e373baf0e8fc89e681f55b7b6`。

先检查工具定义和固定合同：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-r2-20261110/verify_logging_evidence.py' --check-definition
```

核验已有的真实静态材料：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-r2-20261110/verify_logging_evidence.py' --root 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-r2-20261110' --manifest 'static-reference.evidence.json'
```

这份材料没有隔离运行记录，因此第二条命令预期返回 **3：行为未验证**。加 `--structure-only` 时可返回0，只证明结构和摘要有效。

| 退出码 | 含义 |
| --- | --- |
| 0 | 定义检查通过，或结构模式有效；不证明运行效果 |
| 2 | 输入、路径、合同或摘要无效，材料拒收 |
| 3 | 证据模式已读取材料，行为仍未验证 |
| 4 | 可用材料中发现可独立判定的约束违例；仍需核对真实来源 |

未来获得获准的真实隔离运行证据后，使用其绝对目录作为 `--root`，显式清单相对路径作为 `--manifest`。按封存的 `CASES.json`、schema及 README准备九类材料；不能把静态资料改名成运行证据，也不能为工具验证伪造故障日志或计时。

r2修复了一个误判：前置卷清单不完整时，不再据不完整候选集断言“选错日志卷”。后置清单的完整标记不能代替前置依据。若整个后置清单文件缺失，既有入口仍跳过相应比较，保留缺证；本轮没有扩展这个边界。

独审规范、规格、工具均0项；11次真实离线CLI结果符合预期。实际隔离运行0次、计时样本0份，没有动态复现选卷分支。详见[主线接收](../../specs/enhancement-roadmap/evidence/logging-isolation-r2-mainline-20261110.json)及[独审结果](../../specs/enhancement-roadmap/research/logging-isolation-r2-independent-review-20261110/RESULT.md)。本工具不进入APK，无需为它重新出包。
