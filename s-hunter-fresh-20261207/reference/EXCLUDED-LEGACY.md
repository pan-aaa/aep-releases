# 旧猎装资料隔离清单

本次已获授权建立全新适配基线。为保持历史可追溯，当前采用“原位隔离”：下列旧资料继续留在原路径，不作为本轮输入，也没有移动或删除。可逆迁移属于本次重启范围；若后续要移动，先列出逐项源→目标映射及消费者并核对；任何删除均需另有明确授权。

已知入口按路径归类见 reference/LEGACY-PATH-INDEX.md。该索引是有限路径清单，不代表全盘检索或物理清理。

## 旧猎装工程与作者/发行资料（不作为新输入）

- E:/muwindown/哪吒S猎装/增强源码
- E:/muwindown/哪吒S猎装/target
- E:/muwindown/哪吒S猎装/metadata
- E:/muwindown/哪吒S猎装/out
- E:/muwindown/哪吒S猎装/.local（旧作者/签名凭据仅留原位，不复制）
- E:/muwindown/哪吒S猎装/记录
- E:/muwindown/哪吒S猎装/.work

原件来源保留在 E:/muwindown/哪吒S猎装/原件。新根仅复制经身份核对的原 APK 与其单成员 ZIP 容器；旧工程中其余资料均不导入。

## 旧猎装运行证据与构建缓存（不作为新输入）

- E:/muwindown/日志/猎装：整棵旧猎装日志/候选/审查/实测材料树，包括 ADAS首值生命周期-20261207、统一候选新接替-20261207、统一诊断链验证-20261207、实测回查-20261206、L效果完整对齐 等目录。目录名含 L 不构成本轮输入许可。
- E:/muwindown/.work/s-sr：旧猎装选择、生成、构建与恢复工作缓存；其中也有 L parity 对照缓存，均不导入。
- E:/muwindown/.work/s-sr/unified-test-20261207-r1-recovery
- E:/muwindown/.work/s-sr/unified-test-20261207-r1-recovery02

不递归扫描或复用以上目录中的候选、DEX、smali、日志、APK/AEP 或快照。本索引仅记录已知入口路径，不声称枚举或清除了全工作区所有提及猎装的文件。

## 混合历史文档与 L 工程

- E:/muwindown/docs/旧版适配 中历史材料整体不作为新输入；其中 主线统一接收接续.md 只允许在本次获准位置前置新的重启摘要，既有正文必须逐字节保留。双版本功能差异.md 等混合/旧文档不复制进新根。
- E:/muwindown/HozonMultiWindow-app-enhance（L 工程）保持原位、原字节；不复制其 src、target、metadata、.local 或 out。
- 新根仅保留 reference/l-experience/增强工程经验.md 与 reference/l-experience/界面与日志经验.md 两份筛选参考。文档中的示例、L 接口、身份、包版本与实现都不自动成为猎装需求或实现；必须先由本次原包和新规格核实。

此处是新工程的输入边界，不是文件系统 ACL，也不表示旧资料已物理搬迁。
