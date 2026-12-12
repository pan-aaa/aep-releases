# 新适配允许输入

本次工作根 E:/muwindown/s-hunter-fresh-20261207 的适配输入限制如下：

1. input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.apk 与同名 ZIP 容器。摘要和包身份以 reference/input-freeze.json 及 .work/original-badging.txt、.work/original-signature.txt 为准。
2. reference/l-experience/增强工程经验.md 与 reference/l-experience/界面与日志经验.md。只借鉴 L 工程的一般流程/经验；不得直接复制其中代码、类、接口、版本、车型、增强身份或特定功能。
3. 后续由本次任务单独冻结、标明来源和摘要的公共构建工具与 Android framework/reference。不得从旧猎装候选、旧生成物、L 工程 target 或 L 私有目录恢复产品代码。
4. reference/decoded 由本根冻结的原 APK 使用本根已冻结工具一次性生成，记录见 reference/decode-freeze.json 与 reference/decode-exit.json；它是只读原包基线。target/decoded 的递归复制和逐文件核验均已完成；回执 evidence/target-copy-audit/summary-20261207T120708683Z.json 记录 reference/target 的 15406 个文件、347442581 bytes，路径集合、长度与 SHA-256 全匹配。该结论限于两棵 decoded 文件树。

L 工程、L 源码、作者凭据、签名 keystore、增强 ID、metadata 和成品保持原位，不自动复制到本根。新猎装作者/签名身份须在后续出包需求中单独确定；现阶段不复用旧猎装凭据，也不生成新凭据。

后续构建、解包或临时产物统一使用本 ASCII 路径根及其子目录。任何外置临时目录、framework、工具副本或新输入须先单独记录来源、版本/摘要、用途和实际 argv。

旧资料入口的路径级索引见 reference/LEGACY-PATH-INDEX.md；该索引只用于定位和排除，不授予打开、复制或复用旧猎装实现的权限。
