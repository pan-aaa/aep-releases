# V220之后的卡片持续观察修复调度

2026-11-12最新发行说明规则：每次对比紧邻上一版，V222对比V221；1109-1433只保留历史累计参考。见`release-comparison-policy.md`及`media-v222-v221-comparison.md`。下文固定1109-1433的表述是历史要求，已被本次更新替代。

## V222磁盘恢复后的实际分工

以下为最新职责，后文旧阶段分工保留作历史，不据此重复派工。V222已生成四成品，但最终核验因磁盘满失败，尚未正式接收；旧失败审计保持不动。已将旧临时载荷完整迁C并保留原路径，E恢复约2.49GB。

| 会话 | 当前独占任务 | 交付边界 |
| --- | --- | --- |
| root | 生产/Git唯一写者、续验driver审阅与验封、正式接收及逐版说明 | 当前V222冻结不变，主对比V221，无装车或远端发布 |
| b023 原出包会话 | 等待获审的V222同成品续验driver；随后唯一执行原完整verify和AEP结构核验 | 原build仅一次，不重建、重签或补造原entry-result |
| 53de 原独审会话 | 独占`v222-same-artifact-recovery-review-20261112`准备driver、合同和静态封存 | 不自行运行续验，不改生产/旧失败审计 |
| bfc3 原严格供词会话 | `strict-app-owner-followup-r3-20261112`最小修正N1空选择诊断分类 | 引用固定r2，保留身份/撤销行为，后续版本候选，不注册QQprovider |
| d99d 原车2断词取证会话 | `car2-lyric-gap-followup-plan-20261112`细化空行/清屏/纵向过渡方法级方案 | 只读和方案，不恢复已撤回候选、不写实现、不连车控制播放 |

Owner r2独审F1/F2已关闭，root验53载荷通过，仅N1/P3；不能据此宣称严格供词完成。d99d缺两次文档及精确位置关联，不能把缺纵向动画视为偶发空白唯一根因。各会话不得互相覆盖未完成事项。

## 最新接续：V221融合独审通过，准备新冻结

2026-11-12，原b023已完成融合代码与实际V221发行清单独立核对，当前空闲等待新冻结。固定融合独审RESULT `be1d7e71d3a4667dd3b40e28bba970e02a0224df8864a3fe5604c03d0d959a06`，MANIFEST `91b0482a98f3d2b485a190fbdb7f916ca76e186283c50ca187afe19dd81d0186`，SEAL `c2085a19aeba96a4baf4ff390e196b00cf9219d9b53545e43fdbb31d59eedd06`；规范/规格及融合阻碍均0。当前实际生产融合198文件、169生成类、12宿主类，累计210发行覆盖项；最终全APK/AEP尚未构建。主线负责批准、精确提交和新冻结，原b023继续独占完整构建。

候选不唯一现由主线实际取证：车2request72在15:00:12搜索3项、2项合格且最小时长差并列，选ID前失败，健康采样document=0。具体专辑/版本缺证；经验搜词消歧没有实现，不计入V221修复，证据见 `patches/search-ambiguity-root-receipt-20261112/REPORT.md`。原歌词会话未有效执行此项，不再把投递记作完成。车2滚动原报告保留；其后误启动诊断候选已撤回，未并入生产。以下旧状态为历史检查点，以上述最新接续及实际冻结收据为准。

## 当前接续：候选通过、生产组合验证完成

以下为2026-11-12最新状态，后文候选待交、生产未改为历史检查点。持续观察r2两P1已由原53de增量独审关闭，规范/规格/阻碍均0；主线重算4外部摘要并实际 `seal_review.py --verify` 退出0，32文件338358 bytes。固定REVIEW `d47c56702a63f7495f24558f04ce7be0017dc6268f113be9859c748bf76ecb49`、RESULT `22e31bc67c98c109b4adad791418d2d688afde03129f64dfa14dfc6843a1dca0`、MANIFEST `7af18b1d30f87ed325c69cada9b7adf33aac86943fd82081c47c5e8c08b7efd7`、SEAL `47167e11b6ba6f9f39dd6fc152449479721ab758ab18e3df09cc706cf6fec821`。r2候选主线实际验封0：1569固定文件、原5520、158生产输入、11251原宿主匹配。

吒友按钮独审已完成，规范/规格0阻断；主线核20载荷83886 bytes通过，RESULT `fcfc962a45dbf06368ecc589a0c1c27ff2b5dbee99d17ff173367ee46cf05deb`，MANIFEST `c3661f04ee0b235cad065b834eef7fa3079ec1fae19cf216eafa96c2457d313e`，SEAL `b59f14b8a82a8a2c746b38d1eec4c4e91898dcb9b3003cc316b9cf4aa2898deb`。源端切歌非原子竞态继续披露，真实新诊断样本0。

主线在新独占 `patches/media-candidate-fusion-preflight-20261112-r2/` 重做前像与方法融合：11动作仅handleClick有实际文本冲突，保留r2 holder/View租约和explicit观察责任事务，只增加按钮分支。精确前检与应用均0；29手工源/配置/接线文件已合入生产，唯一过时SourceRuntime$6按固定前像备份后移除。宿主通过最小差异块应用并核结果摘要，未用旧候选覆盖其他变更。

统一 `regenerate_features.py --install` 实际0，169生成类，报告 `.work/feature-generation-iq7s0ufs/report.json` SHA `71720209f4a144c6d4e1fd1654262b25b88bddefc14100d6ec2686a87f6f65bc`。组合实际11274宿主定义、6270SDK、181选定类（169生成+12宿主）ABI/API28汇编/严格回读全部通过，报告SHA `0262788a3e037499c126e816b280c8097f0d61fb0096d6000faf8565852d1ea3`；DEX `92beab20fd4e3057bd54ef5d9b7e6e21ed6c315707bcebabb621b5f98402c7ff`。合并导出器重放真实旧日志，8输出字节一致，报告SHA `3cc8b0eaae5df742e4c8000448ababb0fdb5ac03882a21b5afbc0d3e19407ee9`。新v5及neta_control实车记录仍0。

绑定198生产文件的 `INTEGRATION-SNAPSHOT.json` SHA `6525805f0ea67ec1ba4b3338398f8a7c059d5e67ecc4858e81d6268b02a790f5` 已交原b023，在 `patches/media-combined-integration-builder-review-20261112/` 做融合增量独审。其首轮因服务器overloaded流断开终止，已核终态并沿原会话恢复，不重开或重复构建。release-plan已撤旧reviewed批准，原计划完整备份；新发行依赖、准确增删、版本、最终复审/提交/冻结及唯一完整包仍待推进。V220旧成品和旧冻结保持，尚未产新AEP。

车2取证确认挂载V220，与此前车1未部署记录分开。滚动异常报告已收到：ROW_EMPTY存在清空邻句路径，复看前有新歌词请求，缺文档/行位置证据不能闭环偶发原因。已沿原会话追加新独占诊断候选任务 `patches/car2-lyric-gap-diagnostics-candidate-20261112/`，不写本轮已绑定生产。用户15:01:23候选不唯一样本沿原“歌词模块并行开发”会话接续，旧消歧方案仍未实施；首次仅确认无执行，已要求实际取证，不将派发当完成。

## 已交付基线

V2.0.20（1112-1100）已完成离线APK/AEP检查并接收，未装车。用户更新对比继续固定1109-1433（V2.0.14），见`media-v220-v214-comparison.md`。已交付三修不重复实施，新方案不追写旧包或旧冻结。

## 本轮唯一分工

| 任务 | 原会话 | 当前实际状态 | 下一接收条件 |
|---|---|---|---|
| 卡片detach后持续观察、被动交还、初始化副作用和旧holder隔离 | ff85 | 完整实现候选已封存，主线实际验封通过；生产未改 | 等固定实现增量独审，按精确前像串行合入 |
| 上述设计和随后固定候选独审 | 53de | phase-02合同阻碍0；已收到完整固定实现候选，启动实施终审 | 规范/规格双轴及B1/B2/K1实际实现结论，不把合同通过当作实现通过 |
| 吒友公开metadata及通知歌词链研究 | b023 | 0.0.4静态研究完成，主线复验并接收；无可合入实现 | 当前0.0.9交新按钮会话核查，旧研究不重复派工；不阻塞紧急包 |
| 生产应用、累计验证、提交、冻结、成品接收 | 主线 | 等待候选和独审；无新生产改动 | 精确应用、统一生成、必要门禁和新冻结后交唯一builder |
| 完整APK/AEP | b023 | V220已完成；下一包未启动 | 仅在主线交新冻结后执行唯一入口 |
| 严格供词app-only身份权威与同步撤销接缝 | bfc3，沿用“主流音乐严格供词接缝落地” | 恢复后再次429终止；主线已补固定输入预检，待限流后续接；不是卡片观察owner | 固定V220生产证据、真实创建/撤销写者及最小合同；有充分事实才给独占候选，不启用QQprovider |

原有持续观察和出包职责沿用原会话；用户新增吒友按钮需求另开会话，见末节。b023此前压缩接续误读旧截图导致的只读切源复查已经纠正，未发生生产/设备/冻结写入。

## 设计接收

目录：`patches/selected-observation-lifecycle-followup-20261112/`。

- SEAL：`9faa1ca4a9db603133e7fbbb1164fdf9fdb56722e885e100e3405ddff5ed4e88`。
- MANIFEST：`47e05ef029828957267e76e3df851a84af32ccd64cbc5019f082ea37680aefbc`。
- REPORT：`70ebc5db694759b40adc29cc1985474e18460c12d68cdc05fee375fc8640898e`。
- 主线实际`verify_delivery.py --verify`退出0：86载荷、61输入快照、49调用方文件、518调用点、13生命周期接线、362方法。唯一地图状态文档漂移有原/新快照和差异说明，生产调用方无漂移。
- 首次遗漏`--verify`参数的调用在参数读取处退出1，没有写文件；补正确参数后只读复验通过。

explicit、automatic、restored三类当前选择都有持续观察责任，发布资格仍按原各自门槛。无卡片时不以10/30秒超时放弃责任，沿当前Activity租约和有界兜底运行；不启动/暂停/控制播放器，不以宽松匹配或保留旧词替代身份证明。专用有界本地诊断和离线兼容必须同批交付。

## 实施前阻碍（独审预报，正式封存待交）

1. 旧holder的后置render/select/click拒绝不足：helper的soundItemSelect/setCurrentSource先执行beforeSelect；构造中的helper.init、setMediaHolder和McLyricEngine.bind也早于SourceRuntime.bind。原作者须补副作用前的捕获租约与最早入口校验，不能只读取singleton当时的root。
2. automatic/restored的已验证暂停token不能直接交给空的新follower：原boundToken/watch已在close中清空。须有当前Proof约束的被动seed/reconcile与完整重校验，失败继续由owner等待，不升级explicit、不发播放命令。
3. 新增v5阶段时，旧v2解析的开放尾切片必须固定在36..40，防止跨schema误接收。

正式复核位于`patches/selected-observation-lifecycle-design-review-20261112/phase-01/`，REVIEW摘要`b0fa20ebd118d87d0a71bf30da2f7afa145df4e1db0b0c514d07a8b0dfe07c32`，MANIFEST摘要`276dba3e31cc128810cff272d7afb405ce9602bc100523ce7d99f972ccfe5f9e`，SEAL摘要`b25715045a811198e10e3b5512e64c3254fce1e79236e8f4eefcfeb3fc348e73`。主线实际重算四个外部固定摘要及15载荷均通过（退出0）。B1/B2是两项聚合阻碍，日志K1作为同批接收门禁。

以上已投递原作者的新独占候选，不修改旧封存。作者已返回新方法合同，原独审正在增量复核；主线另要求证明观察器detach注销后正确重注册、拒绝构造保留的本地初始化没有共享副作用、setCurrentSource禁入不误伤合法调用方，以及被动seed不能借read(true)触发recoverSelected。均为静态设计阻碍，不冒充实车复现。

## 车1只读日志基线

12:07（Asia/Shanghai）实际ADB列表确认车1在线；只读取现有文件，没有安装、重启或更改播放。快照保留于`.work/car1-music-readonly-20261112T1203/`（目录标签不是采样时刻，准确时刻以capture.json为准）。公共两tag快照179151 bytes，另回收事件252713 bytes、健康272933 bytes；合并导出退出0，560条music_diag、732条music_follow、旧解析拒收0。health需其专用导出器解读，不能因通用导出器返回0就声称已经解析健康记录。

当前进程10370的留存健康末条为11:39:46，选中吒友，metadata=1、playback=0、document=0、rows=0；留存follow均为NO_PLAYING，不能由此认定正在播放时仍不跟随或复现了用户此前故障。事件/健康为历史窗口，不验证新持续观察，也不验证未装车V220的新日志。没有要求用户切歌或点击卡片制造样本。

## 尚未证明

新持续观察候选已封存，但尚未完成固定代码独审、主线合入、完整出包或实车验证。无卡片歌词预取、跨连接整词缓存、无公共授权的Browser-only路线及OEM持续供词不能据此宣称完成。SR沿用户反馈已恢复，根因仍未证明。其他第三方循环/收藏仍只调研；吒友本轮获得新增实施授权，见下节。设备导入和桌面重启须确认当次驻车状态，不能沿用V218的历史驻车答复。

## 固定合同增量接收

phase-02位于 `patches/selected-observation-lifecycle-design-review-20261112/phase-02/`，合同SHA256 `f2d4c87c3412472d853fc914fc7508efc3c462754e75af7c7301161889172476`。主线实际重算REVIEW/RESULT/MANIFEST/SEAL四项外部摘要和6载荷47146 bytes，退出0。B1/B2在合同层已回应，K1明确为实际候选接收门禁；合同阻碍0，不另开设计轮次。观察器部分注册失败回滚、seek起始View/租约/时序及detach取消、旧异步连接门槛、最终调用方矩阵及日志全链仍须检查实际候选。

旧版吒友研究及当前0.0.9公共APK已接收，版本边界与后续职责见 `neta-public-interface-research-receipt-20261112.md`。当前APK和原始车机日志未随文档提交。

## 固定实现候选接收前检

候选 `patches/selected-observation-lifecycle-candidate-20261112/` 已由作者停止写入。REPORT SHA256 `6e75efa9aec64027ac4d5befc28d2c668d9dac6b7d18f075a52b5e9e1ed11745`；INTEGRATION `556dbacaac48598124fe50df1ef4f9c622d72c4bc479f94136e519a5d3e89035`；MANIFEST `ed86aa0ab7ccc26f6e194545eefabd48c848c5a936fcca5fb65177fc27c9a69f`；SEAL `0ecc770f150cfae1dd8b050b0eb23749d94277d4c131b07390a6619eda9fec41`。

主线本轮实际运行 `seal.py --verify` 退出0：5520固定文件、158生产/生成输入和11251宿主文件匹配，最终生成/ABI/170类汇编严格回读/合同/诊断/旧日志回执有效。24手工文件、158类生成闭包、50生成字节变化和唯一旧 `SourceRuntime$6.smali` 删除清单均纳入固定证据。此为输入与回执完整性前检，独立实现审查尚未通过；未改生产或出包，无真实v5运行行。

已交原53de在新独占 `patches/selected-observation-lifecycle-implementation-review-20261112/` 做实施增量终审。B1/B2/K1、完整事务异常回滚、观察者注册回滚/重入、seek实际View与租约、旧异步代际、OEM调用矩阵、生成残留清理及诊断全链均需检查。审查通过后主线再精确合入并更新发行依赖和冻结，原b023仍是唯一完整builder。

## 用户新增：吒友循环与收藏按钮适配

用户提供`docs/吒友爱听对外广播接口 (1).md`并明确要求单开会话适配，覆盖此前仅调研限制中的吒友两按钮部分。已创建“吒友爱听循环与收藏按钮适配”（`01a1ce06-f368-7290-8fac-0075fc9a9dfe`），同项目本地执行，唯一独占`patches/neta-mode-favorite-adaptation-20261112/`。

方向：复用现有按钮，定向CONTROL广播执行真实用户点击，以合法同包MediaSession首次快照及metadata回调持续同步；收藏未知与未收藏区分，模式和随机分别解码，旧选择/连接/曲目回执拒绝。模式不套收藏的必须有歌曲门槛。接口文档先与现存合法静态安装件核验，文档示例不作为设备命令执行授权；不增加点歌、不做其他播放器适配。操作回执不作为永久状态或身份授权，广播缺预期song_id的切歌竞态明确披露。

新会话不写生产/Git/冻结、不完整出包或设备操作；不重做ff85 owner/lease/跟随，41..45诊断阶段保留给原持续观察候选。候选需最小前像补丁、专属有界诊断及离线兼容、实际SDK/ABI/严格汇编回读和待验清单，由主线串行融合。已通知ff85保持边界；此新功能不阻塞紧急修复包，完成且独审通过后再安排同批或下一批。

吒友候选现已封存，主线实际 `seal.py --check` 退出0：14447文件、195978581 bytes；MANIFEST SHA256 `edc4aa5c4ef6378fe805d8b453b29c1430c565fdec9cd9382784783ac368a7b2`，SEAL `4f8816fbc133f02c92bf39f8d4ec02612d81c1bf47f3178931c52c49385c87e8`。最终载荷仅认 `integration-r2/METHOD-PATCHES.json` 和 `validation-candidate-r5/REPORT.json`；三个既有共享类需按方法与前像融合，新增三Java/一导出脚本，不能复制其旧共享类整套生成输出覆盖持续观察修复。

已交原“歌词搜词诊断独立审查”会话bf9f，仅在新独占 `patches/neta-mode-favorite-independent-review-20261112/` 做本候选规范/规格审查，与53de持续观察实现审查分开。重点核无歌模式、未知收藏、点击与显示快照一致性、回执不能授予权威、源无expected-song时的剩余竞态、旧OEM按钮及诊断兼容。主线验封不等于独审通过，尚未合入或出包，新neta_control真实样本0。

后续实际核对发现bf9f连续两轮仅回复日期，无工具或审查产物，不能视为有效审查进展。已通知其停止此任务，改派当前空闲的原b023，在新独占 `patches/neta-mode-favorite-builder-review-20261112/` 审固定吒友候选；审查完成后仍沿原职责等待新冻结出包。53de继续审持续观察，不重复派工。

主线另实际完成只读融合前检 `patches/media-candidate-fusion-preflight-20261112/RESULT.json`：11处接线中3个替换方法前像与持续观察候选不同，分别为BrowserSession.attach/close、SourceRuntime.handleClick，必须三方逐方法融合；其余新增方法锚点匹配，字段锚点唯一。该前检只清点冲突，不实施合并或代替语义审查，生产与两份封存候选均未修改。

进一步区分精确字节与文本差异：两处Browser方法仅CRLF/LF不同，换行归一后相同；实际文本冲突只有Runtime.handleClick。更新前检保留原字节摘要，分别记录exactPreimageRebaseCount=3、threeWayMethodCount=1，不因显示归一化放宽应用前像检查。

## 实现独审新增P1，原候选暂缓合入

53de已完成固定实现独审：规范发现0，规格发现2，均为P1，结论changes_requested；B1/K1未发现额外阻断。主线已交ff85在新独占 `patches/selected-observation-lifecycle-candidate-20261112-r2/` 最小修订，原封存保持。

1. followUnavailable退休当前Browser时没有归还已delegated的观察责任；随后同key自动跟随被selectedIntent挡住，owner弱watchdog也不读session，可能永久ATTACH_WAIT。只在有效当前路由失效时明确交回，不能盲改所有closeBrowser的切源/销毁语义。
2. 同key真实explicit升级使旧continuation proof过时，却未解除delegated；旧Browser随后失效的returned又被新origin/epoch拒绝，可能失去观察责任。真实点击升级必须是明确交接事务，旧proof退休须唤醒当前owner或重接UI，被动挂接不得升级explicit。

这两条未修复前，不把已验封或编译通过当作可合入。r2需对最后变更重新生成、ABI/汇编回读并补实际静态路径证据，随后交原独审增量复核；尚未改生产、出包或装车。

正式独审目录 `patches/selected-observation-lifecycle-implementation-review-20261112/`；REVIEW SHA256 `ff4580f3732445d136b69f45c14a411d1d377ffa54e9c41831d456c1e4f8964f`，RESULT `c032c3aad00596f7998f37e1ccaa75c5938994d2110deec45167774cd94ea928`，MANIFEST `d16b67165960ab02647320534eadf01cd98d17ef6588683683bc00b0653bbfdb`，SEAL `c92758602de44203b7db0448b86ed7a44b073e4644b36c2e7357ed37202a58b3`。主线已实际核对四项外部摘要及31载荷，退出0。独审重放8份旧日志输出字节一致，新v5实车样本0，不能据此宣称实车恢复。

本轮再核对原会话仍在运行：r2已修改三个Java文件，重生成12份smali字节变化，作者的静态归一比较显示其中三个主类执行内容变化，其余为调试信息差异；尚未封存，不能接收为新冻结。b023继续独审吒友候选，完整构建仍未启动。

## 用户新增：车2歌词滚动断续取证

按用户要求单开“车2歌词滚动断续诊断”（`01a1ce70-d99d-78c2-a7b4-6fcd028740e1`），已核对会话运行中。车2为 `10.66.10.10:35555`，视频 `docs/824cc8ddbe50f94b752c2a6b7f78212b.mp4`，约14:14:20–14:14:30两句歌词衔接缺少连贯滚动。独占 `patches/car2-lyric-scroll-discontinuity-20261112/`，原始取证置对应.work目录。先核包版本、设备时钟、日志和视频帧，区分数据时序、歌词替换与动画重置；当前没有根因结论，不提前归入持续观察修复。

只读连车，不控制播放、不安装/重启；截图和抽帧先检查1048576字节上限，超限压缩后才查看。该会话不写生产或Git，不与已有候选交叉修改。

## 原严格供词会话恢复

主线实际读取bfc3最后两轮，终态为网络流中断；更早任务还遇到并发限制。不能将其当作已完成或仍在运行。现沿原会话恢复“真实app媒体token的用户归属和同步撤销接缝”，唯一新输出 `patches/strict-app-owner-followup-20261112/`。旧SR调查、已接收QQ guard r2独审及四软件既知源端缺口均不重做。

该任务研究严格供词的身份授权记录，与ff85保证卡片暂时移除后持续观察的责任owner不同；不得覆盖后者实现。要求核真实创建者和holder/source/user/token/selection/connection各变更写者、多订阅同步撤销、不可复活和OEM source5剩余合同。不用最近活跃列表或包可见性拼造权威，也不因app-only局部进展关闭OEM/完整严格供词目标。若缺实质合同则提交精确锚点及缺口；若可实现，先交独占最小候选和实际静态证据，由主线后续接收。该线不阻塞当前紧急修复包。

恢复轮次实际以429 Too Many Requests终止，当前不是运行中，不连续重试。主线已补 `patches/strict-app-owner-followup-20261112/root-preflight/`：5份生产源码逐项匹配V220冻结、6快照/59锚点，collect退出0；明确单订阅Invalidator、reconnect无该订阅通知、Stamp缺holder/user/token与实际Browser真实token并存。该材料只固定下一步输入，不是完整Owner实现。待现有两路候选收束后再沿原会话恢复，不新增重复会话。
