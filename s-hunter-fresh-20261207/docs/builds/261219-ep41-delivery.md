# EP41 本批交付候选

- 构建批次：`s-hunter-v1.0.0-261219-triple-align`；完整原入口启动时间（北京时间）：2026-12-19 19:25:52。
- 内容边界：已接收 `source-r1` 的 fresh LyricSearch、MusicFrameworkSession 与 SrNaming 38-class 映射；本批接收 Diagnostic / DiagnosticExport 的 100 MiB（104857600 bytes）、最多 10 个文件、24 小时保留修正。未套用 L 的 224-class music overlay，也未声称加入额外车模灯效诊断。
- runtimeVerified：`false`。无设备运行验证、发布或发码。

## 四件产物

| 类型 | 绝对路径 | 字节 | SHA-256 |
| --- | --- | ---: | --- |
| 最终 APK | `E:\muwindown\.work\build\l-adapt\261219-triple-align\EP41\out\s-hunter-v1.0.0-261219-triple-align.apk` | 192054952 | `4B6C24493535211A2F462B088818B39F8D422F55CF42F1E4288234F28DF71144` |
| 发行记录 JSON | `E:\muwindown\.work\build\l-adapt\261219-triple-align\EP41\out\s-hunter-v1.0.0-261219-triple-align.json` | 2315698 | `1CE6BA7B3AC62551FAAF73C73E02A84F60711D5086E8D5030EDDF8423E611A82` |
| AEP | `E:\muwindown\.work\build\l-adapt\261219-triple-align\EP41\out\多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-一-2026-1219-1925.aep` | 192061622 | `546E9C8BB79DBAC99B7F41FEF770042C5E1245F3EFCE182E6EEBD16CA1A1B269` |
| AEP 结果 JSON | `E:\muwindown\.work\build\l-adapt\261219-triple-align\EP41\out\s-hunter-v1.0.0-261219-triple-align.aep.json` | 1250 | `1D43BCFCBC235FB9EE76A7A36ED861AA5261081040ED0545DB2E674B654F9399` |

## 构建与检查回执

- 原入口 producer：实际 child exit 0、runner exit 0、PowerShell wrapper exit 0；细节见 `EP41/producer-exit.json`、`EP41/producer-wrapper-exit.json`。无重跑 build/check/create。
- 最终 APK check 原始日志：`EP41/work/s-hunter-v1.0.0-261219-triple-align-logs/apk-check.log`；签名、16 KiB 对齐、指定 RuntimeInjector 入口与全部 DEX 扫描通过。
- AEP create self-check：`EP41/work/s-hunter-v1.0.0-261219-triple-align-logs/aep-create.log`；`payloadVerified=true`、`apkSignatureVerified=true`。
- 独立 AEP structure 回执：`EP41/work/s-hunter-v1.0.0-261219-triple-align-logs/aep-check.log`；`verificationScope=structure-signature-only`，`payloadVerified=false`。该回执不代表 payload 或设备运行验证。
- Producer stdout/stderr 原始日志：`EP41/logs/producer.stdout.raw.log`、`EP41/logs/producer.stderr.raw.log`；stderr 为空。

## 输入与范围收据

- 本批仅修改的两份诊断 smali 静态回执：`EP41/smali-static-result.json`。`Diagnostic.smali` stage SHA-256 `AED26AD1D67C6E6DE1C938CB8F36EFEC385FE2AB3BBA75D16EDCE17C8CDC73E0`，来源 pin `5E7A91236B668C8D64EE0B2EEB6CB1C01F8C6E817F897F31032C6EF0F542D6F2`；`DiagnosticExport.smali` SHA-256 `A5612DEE9260A7271617C233446F490A49776BA64D22B29F4F621487F65AD5F9`。
- 已接收 source-r1 映射证据引用：`E:\muwindown\s-hunter-fresh-20261207\.work\build\s\261219-source-r1\source-freeze.json`、`source-to-dex-pins.json`、`dex-result.json`。这些是既有接收凭据，本记录未重跑 Java/D8 或全树比较。
- overlay gate 最终回执：`EP41/overlay-gate-result.json`。先前误写入的三项已用 `apply_patch` 精确撤回；三个撤回路径均读回不存在。按 overlay manifest 的 224 项，仅将 `smali_classes3`映射到 EP41 已确认的 `smali_classes2`后，224 个目标路径存在数为 0、overlay smali SHA 匹配数为 0。未启动 overlay 生产，未变更入口、Host 或 stub。

## 进程与锁

- 锁路径：`E:\muwindown\.work\build\l-adapt\261219-triple-align\EP41\work\aep-build.lock`。锁文件保留 1 字节 sentinel；使用与原入口相同的 Windows `msvcrt.locking` 对该字节执行非阻塞获取并释放，探针退出 0，证明内核锁已释放。
- 2026-12-19 20:17:22（北京时间）进程复核未发现该 EP41 根路径或 build ID 的其他活动进程；EP41 构建消费者已释放。
