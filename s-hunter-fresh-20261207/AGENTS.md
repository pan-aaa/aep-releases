# 新猎装工作根约束

- 本根是从原 APK 新建的猎装适配工程。先读 reference/input-freeze.json、reference/ALLOWED-INPUTS.md、reference/EXCLUDED-LEGACY.md 和 docs/RESET-SCOPE.md。
- 新适配输入只有冻结的原 APK/ZIP、reference/l-experience/ 中两份 L 通用经验文档，以及后续单独冻结的公共工具/framework。L 文档中的代码、接口、功能、身份和版本只是参考，不直接复制到猎装实现。
- 不从旧猎装源码、target、metadata、输出、作者/签名凭据、日志、候选、生成物、旧 .work/s-sr 或旧接续报告恢复产品代码。旧资料原位留存，不等于新输入；正常工作不要打开或扫描排除路径。
- 不从 L 工程复制源码、target、metadata、私钥、keystore、enhancement ID 或发行件。L 工程保持只读。新适配需求应从用户当前明确目标和冻结原包独立建立。
- 本次尚未确认新产品是否沿用任何旧安装身份；在用户明确身份/升级策略并审查签名、公钥和 enhancementId 影响之前，不复制、生成或替换任何作者/签名凭据。
- 解包、构建、临时文件、输出、日志和锁全部限定在本 ASCII 根或本批显式冻结的 ASCII staging。不得在旧工程、正式源/target/map、CURRENT、共享日志或 L 工程写入。
- 原 APK、ZIP 和 L 参考副本保持只读。reference/decoded 已从本根冻结的原 APK 使用 reference/decode-freeze.json 所列工具解包；实际 childExit=0，完整命令和退出记录见 reference/decode-freeze.json 与 reference/decode-exit.json。它只是原包的一次性只读基线，不是旧猎装源码输入。
- target/decoded 是独立维护副本。逐文件核验回执 evidence/target-copy-audit/summary-20261207T120708683Z.json 确认 reference 与 target 的 15406 个文件按相对路径、长度和 SHA-256 全匹配，聚合字节数均为 347442581；tree SHA-256 见回执。此结论不涵盖 ACL、时间戳、ADS 或空目录。
- 沿 app-enhance SOP 使用独立 reference/target，方法级审查宿主 smali；不盲目移植 L 或旧猎装补丁，不把离线构建当作实车验收。真实 ADB/安装/车辆操作需要其对应授权。
- 交接或阶段完成时记录输入摘要、实际命令/退出码、失败、修改及未验证边界；不将原位隔离描述为物理迁移/全盘清除。
