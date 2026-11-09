# V2.0.13 唯一完整构建失败终态

完整入口只运行一次，构建与 AEP 生成退出 0，末尾最终发行核验退出 1；当前产物不标记可交付。原始断言及全部日志、重提取和成品均保留，没有改生产/冻结或重新出包。

- Build ID：`multiwindow-05.33.33-20261109-114613430`。
- 构建前后 freeze --check 均退出 0：14,581 项，FREEZE `04e20b7c9723b1f80a1dab250cb8eaba1d16362f0a484b1ef8b799ee34981c84`；inputSet `3f8eaa00622fdf5af732307de2232000f18f1c448b99c7b5628ca66402b67305`。
- APK：`out/multiwindow-05.33.33-20261109-114613430.apk`，207,202,310 字节，SHA256 `a1bd11c9039167078ae4c09f777e8dbb61385c625a8b5079247d0dbd9f8cda2a`。
- AEP：`out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1109-1146.aep`，207,213,525 字节，SHA256 `9d2ddb6237c9ab55685ae9a480fe0c8cc0f104e32ae2d7bbe061d76ddb0d0de7`。文件标签沿用既有基底版本名，增强修订为 V2.0.13。
- 原审计：`.work/release-20261109T114544206`；外层调用/两次冻结日志：`.work/v213-builder-20261109T114450086`。

## 失败定位

[原始失败日志](../../.work/release-20261109T114544206/verify-console.log)在 `scripts/verify_release.py:78` 对 RoadTestReceiver 失败。原方法集合、全部 13 个方法 normalized 内容、10 个字段完整声明的多重集、除字段外 class/super 均相同。唯一 outside 差异为：源文件把 `private static sReceiver` 排在第 2 项；最终 DEX 反汇编后按 field_idx 将它放在 sPilotState 后。`canonical_class` 保留 outside 的字段声明顺序，因此相等断言失败。

[精确比较](../../.work/v213-builder-20261109T114450086/canonical-diff/result.json)、[outside 差异](../../.work/v213-builder-20261109T114450086/canonical-diff/outside.diff)与[二进制字段证据](../../.work/v213-builder-20261109T114450086/canonical-diff/dex-fields.json)均为本轮实际输出。最终 classes2.dex 中该类 class_def 索引 762、class_data_off 2039070、static_values_off=0，10 static / 0 instance、12 direct / 1 virtual；sReceiver field_idx=65224、access_flags=0xa，其他字段 flags=0x9。两份 smali 都无显式字段初值，也无 `<clinit>`；未见初值错配，引用默认 null、I/Z 默认 0/false。这里仅解释本次失败，不能将未完成的其它最终核验视为通过。

## 已完成范围与后续

APK 回编译、签名、16KB 对齐、最终 APK 运行库/DEX 检查、AEP create 载荷自检和独立 structure 均已完成；AEP full 信封解密未执行。另独立核对最终成品摘要、作者指纹、签名证书、enhancementId、vin 激活模式及原厂兼容条件与既有基线相同，所有原厂 SO 逐条与最终 APK 比较一致。未重新发码。

[结构化失败收据](BUILD-ATTEMPT.json)绑定原始证据摘要。协调者负责验证器修复的独立审查及 verification-only 新冻结，然后才能决定同成品续验；本次 builder 未放宽断言、未重跑完整入口、未设备导入/重启、未远端上传、未运行单元测试。
