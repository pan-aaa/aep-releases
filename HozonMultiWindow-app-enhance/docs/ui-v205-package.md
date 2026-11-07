# V2.0.5 图标修复与采集保留包

本次构建完成，增强修订V2.0.5，产品V1.3.1，目标ep32-2.0.0；build-id为`multiwindow-05.33.33-20261107-122326148`。唯一完整入口于2026-11-07 12:40:35北京时间正常退出0，构建和最终核验各为0。

**当前先保留候选，暂缓长期启用。** 几何调查阶段报告新增G05：诊断代码对静态目标数组只判非null就读取第0项，空组可能中断该帧。主线已看到对应读取，但完整触发链、影响及修复尚未闭环；该代码在冻结V2.0.4中也存在。后续调查与V2.0.5独立验收被平台安全系统拦截，未重试或转派。已通过的包检查事实不变，但不能据此把该问题视为已排除。详见[阶段状态与未完成项](../../specs/enhancement-roadmap/research/09-interrupted-static-status.md)。

后续用户明确授权尝试恢复，两条原会话各做一次正常接续，目前均active且已成功执行检查；独立终审仍待结果。上段拦截/未重试是恢复授权之前的历史记录，暂缓长期启用建议继续有效。

## 产物

| 产物 | 大小（字节） | SHA-256 |
| --- | ---: | --- |
| [AEP](<E:/muwindown/HozonMultiWindow-app-enhance/out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1107-1223.aep>) | 207078178 | `1a88630ab751f21d089001fe2bae2ae2c5f466c1645bb6ca5b10436f9b8e81dd` |
| [签名APK](E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261107-122326148.apk) | 207071238 | `818634375d7c1d4e15b984876bd4890f74647a2188c625be8127fd5188fc3fc5` |
| [发行记录](E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261107-122326148.json) | 2143190 | `bbc3c250b18a2811477a0e6eba4dff824d3c1b0b4439a2320a2ffe927ab98a2d` |
| [AEP索引](E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261107-122326148.aep.json) | 1228 | `8af6a47f7774b8bd5d50e84ca534c61c4fcfb41592b0ffbf58dc939eb25d8a3d` |

摘要证据：[ui-v205-release.json](../../specs/enhancement-roadmap/evidence/ui-v205-release.json)。原审计目录`.work/release-20261107T122255725/`包含入口、生成/ABI门禁、全部DEX、原包载荷、签名和AEP结果。归档时直接复算上述四产物，并确认12:23交接的10项生产输入未变；没有重新构建。

## 改动与验证范围

在冻结1119采集版上只新增`ShortcutButtonIcons`一份Java及一生成类，修改MainActivity两方法、RoadTestReceiver四保存方法：ADAS初图按恢复值显示；既有点击、广播和其他保存入口同步当前四按钮图标。绑定/释放使用Activity及ImageView弱引用，保持UI线程约束，旧Activity销毁不会清新实例。图标表示当前选项，原apply保存方式不提供磁盘回执。

旧八个采集生成类保持逐字节一致，采集协议/预算/入口、原F1/F10、几何、LCC/NNP规则、资源、权限和车辆调用未在此修订修改。使用方式与[采集首版说明](collection-package.md)一致：驻车操作，车况第二页“采集/关闭”；成功有效样本落盘才进行中；日志位于`Download/zq-log/Mutwindown/nav-collection/`。5×10MB在峰值约49分钟，3天仅年龄上限，需分批回收。

最终签名APK提取三DEX共11115类；相对Pan1857的累计允许差异为九新增类和五宿主十一方法，97相关方法静态检查0错误；资源/Manifest及其他非DEX非签名载荷变化0，九原厂SO、身份/证书/兼容和六宿主历史快照保持。相对1119的一类/两宿主六方法是主线源码与预检结论，独立最终成品增量终审未完成。

AEP生成自检与structure独立结构工具通过；structure不解密APK载荷，不等于独立会话终审。没有执行full信封解密、单元测试、ART、装车、广播、实际采集、重启、触摸/昼夜画面或长期存储性能验收。

V2.0.5独立线仅完成103项输入记录与10项冻结摘要匹配，随后平台拦截，不能称独立规范/规格/成品审查通过。V2.0.4已完成的独立终审作为其历史范围保留；G05是后续新增发现，尚未修复。完整动态UI、歌词接入、几何策略和LCC画面共存均不在本包完成范围。
