# 结束时 live source 漂移

检查时间：2026-11-07T13:02:53.823448+08:00。冻结输入46项逐字节保持；live 变化 8 项。冻结APK及OEM APK摘要检查：均相同。

2026-11-07 调度提醒：主线开始独立 V2.0.5 图标一致性修订，可能修改 MainActivity、RoadTestReceiver 与新增按钮刷新模块。以下为本次实际发现；不将已告知的修订冒充冻结包变化，也不把新源码用于冻结包通过结论。只检查输入清单，未宣称整个生产树无漂移。

| live 输入 | 冻结 SHA-256 | live SHA-256 | 记录 |
| --- | --- | --- | --- |
| E:\muwindown\HozonMultiWindow-app-enhance\target\decoded\smali_classes2\com\hozonauto\multiwindow\roadtest\RoadTestReceiver.smali | `926cbb105bfcd89fd73be165b133c186ebbbf64198d859b20f61e41486522f9f` | `e8aad8ae493713b25eba293d1a99bd715314f05f123a46172e6b57961fefafa1` | live-drift\diff-14.patch |
| E:\muwindown\HozonMultiWindow-app-enhance\metadata\aep.json | `2dd5f097628a098df95f33f82aaaef4f74658282e721f307590714dcdfd49297` | `cb67f2576517fdc204f96843de4c2806fead33fdf8647b88010c80b3b1b3e51b` | live-drift\diff-36.patch |
| E:\muwindown\HozonMultiWindow-app-enhance\metadata\release-plan.json | `01a5faacbe6c2c85efee01afc8f36e2911eb52ff13fd966d043aa683d1997eaa` | `77486461f008b8b0c54c685c627c7a2bba08c65e9df6b2bed0015b28a08a2fef` | live-drift\diff-37.patch |
| E:\muwindown\specs\enhancement-roadmap\map.md | `6c27690c03a8d2016aef2518315eacc7413dafd0ad7c29f98533b7a95c7cbc96` | `060fa4425eaba079e64098389689697b0e55c5547dae40ab2a34255cce83e7ef` | live-drift\diff-41.patch |
| E:\muwindown\specs\enhancement-roadmap\implementation-plan.md | `3832ae91254a9176ae9320b9bb2ae732541de8a8da88a432cb8538d65e8dd672` | `ff3aad63cd54747d0823f309c93d8fa574ffbea61caab1911e58e8d0989f9fe8` | live-drift\diff-42.patch |
| E:\muwindown\specs\enhancement-roadmap\tickets\07-geometry-contract.md | `a69384a148a4d0f84ffcd72e59bfc26cc94eb618ef411adf58d40c6b848faf8a` | `539137c5fc57c630ad1a2b5599bfb3d0b5d767687b5c9b62825f99b625bbf392` | live-drift\diff-43.patch |
| E:\muwindown\specs\enhancement-roadmap\tickets\11-ui-state-evidence.md | `da88faa46a3cbc24e69bf2ff141a85a597d78a424eaba41c2681972f569d2a9b` | `dff543995cae7d74e28f4d06ebe49afa21556c3b8ebb82f56b1b17baf173bb41` | live-drift\diff-44.patch |
| E:\muwindown\specs\enhancement-roadmap\tickets\12-lcc-oem-effects.md | `48a50c53870469cf431b41908ae87bbbbbeee2e379b894defe6805317dec9c5f` | `684e09e3159afa58e363776c7874f68696849642cce2248ff19ae634c02efd56` | live-drift\diff-45.patch |

## 本次实际变更方法

- RoadTestReceiver.smali：`ssSaveLccBand(Landroid/content/Context;Z)V`（changed）。
- RoadTestReceiver.smali：`ssSaveNamingMode(Landroid/content/Context;I)V`（changed）。
- RoadTestReceiver.smali：`ssSaveNnpIcon(Landroid/content/Context;Z)V`（changed）。
- RoadTestReceiver.smali：`ssSaveState(Landroid/content/Context;Z)V`（changed）。

几何、Unity发送和采集关键输入：

- EnvironmentData.smali：与冻结输入一致。
- SrUnityHelper.smali：与冻结输入一致。
- NavSnapshot.java：与冻结输入一致。
- NavCollector.java：与冻结输入一致。

MainActivity 未列入本线46项输入；其新修订不在本线漂移穷举声明内。快照、字节摘要、原方法差异与新源副本见 FINAL-INPUT-CHECK.json / live-drift/。

实际RoadTestReceiver差异仅在上述4个保存方法末尾增加图标资源选择及ShortcutButtonIcons.setIcon调用（编号0/1/2/3）；未在本次差异中改动G公式或状态归一化。该结论只针对捕获到的此文件；不构成V2.0.5完整审查或最终DEX验收。
