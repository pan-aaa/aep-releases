# 从头适配隔离范围

本次从猎装原包建立全新工作根；新适配只使用 input/ 的原 APK/ZIP、reference/l-experience/ 两份筛选过的 L 经验，以及之后单独冻结的公共工具/framework。L 示例只作经验，不把 L 功能、源码、车型配置或作者身份直接移植到猎装。

旧猎装工程、源码、target、metadata、输出、作者凭据、日志、候选、生成类和 .work/s-sr 全部留在旧位置并从新基线排除。没有进行文件移动或删除；这属于原位逻辑隔离，并非 ACL 或物理清除。可逆迁移属于当前重启授权范围，但需先给出精确源→目标映射与消费者；删除仍需明确授权。

L 工程保持原位不动。L 的代码、作者私钥、APK 签名 keystore、enhancement ID、metadata 和发行件均未复制。新猎装工作根尚无作者/签名凭据；完成包身份策略决策前不生成或借用凭据。

本轮已完成原包输入冻结、复制、签名/badging 身份核对、L 参考材料筛选和旧输入路径排除。随后已使用单独冻结的 apktool 2.12.1 从原 APK 生成一次性 reference/decoded，实际 childExit=0，见 reference/decode-freeze.json 与 reference/decode-exit.json；本次文档收尾没有重跑解包。target/decoded 递归复制及逐文件核验已完成；回执 evidence/target-copy-audit/summary-20261207T120708683Z.json 记录 reference/target 的 15406 个文件、347442581 bytes，路径集合、长度和 SHA-256 全匹配。尚未定义新猎装功能需求或写产品实现；未编译、构建、生成 AEP、ADB、安装或进行车辆测试。

旧资料路径索引见 reference/LEGACY-PATH-INDEX.md。原位隔离不等于物理迁移、删除或 ACL；可逆迁移在本次重启授权范围内，须先有逐项路径映射和消费者清单；删除仍需明确授权。
