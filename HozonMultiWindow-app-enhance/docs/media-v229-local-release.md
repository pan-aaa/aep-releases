# V2.0.29 本地实车测试合包交付

2026-11-21，Asia/Shanghai。用户授权“交接给主线，让他完成手里现在的任务后进行合包。”后，先完成V2.0.28接收，再接入车1播放跟随诊断候选，生成本版。车1针对吒友爱听切歌后卡片不跟随、点击卡片后恢复的现象补充诊断，根因尚未证明，未宣称修复；车2保留V2.0.28暂停歌词修补，效果仍待实车验收。

发行ID：multiwindow-05.33.33-20261121-002804813。产品V1.3.1、增强V2.0.29、哪吒L（EP32）、系统05.33.33；作者、增强身份、VIN模式和兼容条件保持。HEAD a408675059e501f1da202edaec21b0cd45ce7ce0及未提交工作区输入冻结，没有新提交。工程与正式构建均保持物理E盘原目录。

[AEP导入包](</E:/muwindown/HozonMultiWindow-app-enhance/out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1121-0028.aep>) · [最终APK](/E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261121-002804813.apk) · [驻车验收要点](/E:/muwindown/HozonMultiWindow-app-enhance/docs/media-v229-vehicle-acceptance.md)

| 成品 | 字节 | SHA-256 |
| --- | ---: | --- |
| out/multiwindow-05.33.33-20261121-002804813.apk | 207464454 | `9932cb1219f720f6c11938b6e936cf8f0cec0a5b7fda8699b101da0f3db92066` |
| out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1121-0028.aep | 207491532 | `0fa06b1a53a55e7a90241d969a33182d4393265babdd993d94332ed06d091352` |
| out/multiwindow-05.33.33-20261121-002804813.json | 2180172 | `26daba7ad9bdb6a1872448b0f5fb44b60c666f6943f33d65991006d1ec96d2d2` |
| out/multiwindow-05.33.33-20261121-002804813.aep.json | 1228 | `451998b8320addd7237856210b602134f2d8a1dfdf031f7aa4cac22f6a706818` |

候选1468文件封存和V228全部14752冻结输入核对通过，只按精确diff接收7个Java（含新helper）和独立日志导出器。正式52个非logger源编译生成229类，九命令均0，生成类与已审候选逐字节相同；实际11334宿主定义与6270 SDK定义核查、API28汇编、严格DEX回读三命令均0，回读差异0。生产decoded精确43项变化（含5个新增类），累计可信历史合同272项、14历史保护及5宿主overlay保留。车2McLyricEngine摘要保持e5da0da6db9c591bcad14e42004dd8b0e1af44991017ccda71b64c5dd04921a7。

接收审查发现并修复候选漂移绑定缺口；首次实际apply因Git根目录为E:/muwindown、项目相对补丁在子目录运行而跳过全部路径，后续after摘要断言阻断。八源均未变化，只有reviewed撤销被精确恢复；失败脚本、报告、前像保留source-apply-attempt1。随后显式在Git根目录使用--directory=HozonMultiWindow-app-enhance，通过两轴独立复核和实际精确接收。该失败不是构建失败，没有额外完整builder调用。

最终发行Spec/Standards均findings=[]。批准后计划SHA901aad50c9ae2c4dad04f2952ce651b807a4f2dccd612ff48d4dc1c785d6e145；冻结14759输入/76证据，FREEZE SHA b9e8880a8355c9301dabb44b9ca8a5f2ca9dea387b99d7cb37357fe6440ad690。唯一完整入口scripts/build_release.py实际调用一次；build/finalVerification/entry均0，构建后冻结复核0、成品接收0。审计.work/release-20261121T002645410；原构建日志与工作副本保留。未重建或重签既有成品。

最终签名APK完整提取11335类（5503/772/5060），229功能类和静态检查无错误，9原厂SO、运行库入口、签名及16KB对齐核查通过。AEP create载荷/APK签名验证通过；独立structure确认头部/schema，按该范围不验证载荷/信封/APK签名。没有full信封解密或实车验证。最终核验SHA7ff66e115742ad7157fb79e6e3d968a2c984cabf151de81d04adf3ef491ed730。

紧邻V228比较3111个ZIP条目，3107项内容不变，仅classes3.dex及三签名记录变化，无增删；Manifest、资源、assets、原厂SO保持。decoded精确43项变化与接收一致。比较记录SHAab8eef4ebfd33b47a0e30ea2d4d3554c3c955de14cd3d0ccdf8d5c699570ccc6。

最终接收patches/v229-local-release-20261120/FINAL-RECEPTION.json，SHA59986b3a142ec8b98b681be39919e89484264990902353923072897a6cf021fd。交付前再次核对四成品及接收证据的全部摘要和字节数通过。

新增v11 playback_follow日志覆盖真实回调、原getter/validState/await门、Browser发布、Runtime与卡片消费；独立scripts/playback_follow_export.py读取保留日志。没有放宽身份、唯一会话、代次或授权门，没有新增轮询、重连、控制。日志可能因预算/队列/去重/I/O缺行，卡片赋值返回不证明像素绘制。原始state坏值只能通过后续真实日志确认。

未安装、导入、重启、控制播放、运行单元测试、合成事件、提交、推送或发布。installed/vehicleTested/runtimeVerified=false；生成报告的installed=true仅指本地生成类写入target，不代表上车安装。
