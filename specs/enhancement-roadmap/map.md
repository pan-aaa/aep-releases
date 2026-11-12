---
tags:
  - wayfinder:map
---
# 多窗口桌面增强共享决策地图

## 当前推进点（2026-11-12，车1仍V218；三项紧急修复合包推进）

- **11-12三修与诊断补充已合入，r2最终生产独审通过，进入冻结出包。** 当前生产收据 `a26b5761…`：14647输入、56变化、11直接目标；统一生成36源146类，含单宿主147类SDK/ABI/API28汇编严格回读通过，DEX `9aa46292…` 与已审候选一致。最终独审 `final-r2/REVIEW.json` 摘要 `1e38d556…`，三轴0项，主线fresh核8审查载荷及2643证据实际0/7b07a4。自动恢复、暂停保词及旧手动抑制退休新增专属诊断，落盘与导出路径已配套；新阶段真实行仍0，装车后核验。root负责批准/提交/冻结，原b023唯一builder待正式派单；原ff85限流未完成的日志事项已由root接手，不新建重复会话。SR只沿用户反馈恢复；本轮仍未完成整包或实车验证。

- **11-12三修已实际合入，新增日志门槛补充候选完成。** 主线原生产收据`994bade0…`固定14647输入/44改动/146生成类，147类实际SDK/ABI/汇编严格回读通过；最终独审规范0/工具0，因自动恢复、暂停保词、旧手动抑制退休缺专属诊断提出3项修改，未批准出包。root补六文件诊断候选`patches/three-repair-diagnostic-supplement-20261112/`，封存`351a1f9d…`，147类严格回读actual0/489c6c，旧真实日志8份输出byteequal，新阶段真实行0；原53de正独审。原ff85日志审查遇429，root接手，未反复并发重启；原b023完成吒友阶段报告并空出唯一builder，泛供词研究不堵包。r2生产脚本已准备但尚未执行，等待候选审查通过。车1ADB在线，本轮无设备写入或解除增强。

- **11-12用户补充已选音源必须持续观察，沿原任务补齐要求。** 增量规格见[tickets/selected-source-observation-20261112.md](tickets/selected-source-observation-20261112.md)。原b023接续吒友实际供词/曲目身份及候选歧义只读调查；监听恢复、歌词匹配、多会话和全局空state分别取证，不混为同因。当前①②候选补同包被动恢复，③r2已独审通过，隔离146生成类+单host共147类门禁通过，均尚未生产应用/装车验收。最小首null诊断已主线fresh验封actual0/a5416e；真实新增字段样本仍0。V219原成品续验和V218对照已通过，仅内部离线接收，不是三修交付。集成脚本预审发现冻结证据绑定P2，root已修、原53de复审中，生产尚未应用。用户明确现场桌面正常，卡片或歌词仍有问题，不按救机处理。

- **11-12首次三修隔离合编通过，暂停独审拦下一条遗漏分支。** 五份Java生成146类，SDK及147类（含单宿主）实际ABI/汇编严格回读通过；原生产未动。③独审`LYRIC-PAUSE-NATIVE-001`指出native短词优先可阻止整词暂停退休，随后30秒仍空白，已退原b023在新目录补修，旧候选不按完整修复接收。①②封存主线验封0，原b023独审；①只修旧MANUAL抑制，不能解释当前reason9，原ff85继续同源空state诊断调查。V219唯一原成品续验08:19实际启动，08:28建立新审计，尚未接受；不交诊断包代替三修合包。详见工程`patches/three-bug-combined-20261112/CHECKPOINT.md`。无设备写入。

- **用户已明确确认三项一起修、一起出包验证。** ①切换音源后卡片跟随、②吒友爱听清理重开后状态和歌词自动恢复、③偶发歌词空白及网易云暂停约5秒消失。原ff85处理①②，原b023专职③，原53de准备V219同成品续验的r2比较/driver合同；root负责生产串行集成、Git及最终接收。已有诊断候选不计业务修复，旧封存保持，优化和其他地图事项排在紧急bug后。

- **11-12车1取得当前只读证据，纠正目标进程查询。** 实际目标包`com.hozonauto.multiwindow`为PID10370，`com.hozonauto.netahome`的3173是另一进程，不能用于增强桌面判断。挂载APK SHA仍`2395cecf…7a00e`（V218），查询退出0。07:31窗口当前进程有18条歌词健康、45条事件、70条跟随记录；跟随全部reason9，表示遇到空播放状态后的提前返回，playing只是扫描前缀计数。吒友同窗既有曲名不匹配，也有随后匹配、文档接收和绘制回调，不能概括为播放器不存在或完全没有歌词。现场不覆盖原网易暂停故障，不宣称像素或修复通过。精确收据见工程`patches/music-follow-integration-preflight-20261111/CURRENT-CAR1-OBSERVATION-20261112.json`。本轮无设备写入。

- **r2完整前检已通过，三项合包修复继续。** 实际读取独占driver终态`ACTUAL-PREFLIGHT.json`（ca81e9）：exit0、14645输入/16794保护文件，原session52520句柄已丢失，不重复启动。未运行最终签名成品续验或V218比较，不等于发行接受。生命周期组合独审正式changes-requested，主线验封0（fa337c），开放P2 LIFECYCLE-EXPORT-001为合法日志恢复后缀被导出器拒收；Java/ABI核对不构成业务修复。三执行会话均实际遇到429或账户并发限制终止，仅先恢复原歌词作者，root继续跟随链只读排查，其他队列保留。以下“前检仍运行”属历史阶段。

- **用户确认三项修复合一包验证。** SR当前按用户反馈已恢复，不宣称根因修复已证。三项为切源卡片跟随、吒友清理重开后自动跟随、歌词偶发空白含网易云暂停约5秒消失；前两项原ff85、第三项原b023，root合并和验包，53de独审。诊断候选不算修复完成，V219不再单独交诊断包。r2工具已主线check/apply实际0，新freeze `4e6ab426…`，完整validate session52520在运行，尚未终态；当前ADB无设备。任务记录工程`patches/music-follow-integration-preflight-20261111/THREE-BUG-DELIVERY.json`。

- **r2具体gate候选已主线验封，原独审正在审查。** 主线实际只读终态0（c66dcd），manifest `c4fbbcfc0e049b5d7e156f81b6fe8db55687387f63c1c1ea2ed41dece642980b`、seal `173365318478bdb2a2ee284e7dd31689c345d556dad729af201a9c31ea8724f3`；23载荷、1253历史逻辑证据、14保护交集通过，旧70条最终包断言不变。仅固定候选，不代表完整validate或最终包通过，生产仍r1、原失败及四成品保留。原53de上轮实际因用户并发超限failed，沿原会话恢复后已有工具执行；优先收束r1复盘并审r2应用/冻结合同，生命周期组合审查保留其后队列。原ff85已恢复组合诊断集成准备；原builder固定交付已completed/idle，暂不再启动比较器开发。接收见工程`patches/music-follow-integration-preflight-20261111/R2-GATE-RECEPTION.json`。以下“尚待固定封存”是历史阶段。

- **生命周期＋缺state组合候选已主线验封，进入独审与隔离集成准备。** 固定seal `b9650b090f217533a1bba2912d6e87e462172dc8522c642cf87819e65ff19040`，主线实际--sources退出0（84121/098450），3016载荷/112328877B、151来源；combined 38功能Java/154类是作者已封存生成结果，不替代独审。原53de接组合独审，原ff85另目录准备精确集成工具、统一生成及导出器部署，旧封存不改。主线旧missing适用性预检实际退出0（79e6a9）：38Java当前精确一致、4直接目标、4生成变化/4新增无冲突。仍未应用生产、不进原V219冻结、0实车新标签正样本，不称恢复修复。

- 本轮实际会话检查发现b023最新轮interrupted、53de网络解码失败，均沿原会话接续；恢复后必须以新实际执行进度为准，不把notLoaded单独当进程失败。r2已存在具体reverify候选和真实1253证据映射验证，尚待固定封存/独审，不运行旧失败gate或新完整入口。原r1复盘确认旧工具独审漏掉真实数据合同，P1 GATE-CONTRACT-001重新开放。

- **新验证冻结实际前检失败，未启动完整续验。** session88631/chunk70472e终态1，validate_v219第412行报`V219 fixed evidence changed: scripts/reverify_release.py`。实际检查原baseFreeze.evidence与inputs交集9项，其中reverify原before摘要被合并后错误地用于检查已获审after；新冻结evidence与inputs不重叠。不是业务漂移证明，也不能跳过门禁。保留869bb6d工具、原/新冻结、全部失败证据；原b023另目录修最小gate及比较器绑定合同，原53de独立复盘并排r2独审，不重复运行旧gate。前检失败回执`patches/verify-const16-v219-20261111/PREFLIGHT-FAILED.json`。以下前检“进行中”为历史阶段。

- **缺state诊断候选独审正式接收。** 主线实际verify_review --check-current-sources退出0（76676/97ee24），manifest `ecde2e86c14584f23d83cd70e6f8a0cb79f06174d29c7510302226e69d9b4c9b`、REVIEW `d1942f50d5fc6d4aaacd538e48d30e0dab32958c2f8bd2c25576de60927e4bb1`，三轴0项。候选仍未应用、不进原V219冻结；0真实正样本，不覆盖成功空列表或证明重启恢复。原作者另目录继续空返/生命周期关联候选。下方待独审描述为历史。

- **两工具独审已正式接收并精确应用，新的验证冻结已建立。** 主线实际verify_review --check-current-unapplied退出0（session89649/4452ae），固定manifest `ab386c236d774cde50eb089abb8c27ed0f1780ab2ec0dd16188362e9d21bf0f1`，448载荷/54396213B，三轴0项。实际apply_and_freeze退出0（session66234/65cdb7），14645输入中恰好verify_release/reverify_release两文件变化，与独审虚拟库存精确相等；业务输入不变。新验证FREEZE摘要 `bc7dacb3b4c1aa0aec2565eea00e5021c9191adda9d815316c834fc1f615f2f8`，inputset `553ca46ea1b8bb5c5c70a3c88f861c84ddc74d07049c40610f28cd144fd85828`。实际完整gate正在执行；尚未完整续验或放行V219。下方未应用/独审中描述为历史阶段。

- 比较工具候选另目录已封存manifest `3a5fa860801735fa4f96964921e9414b8aa42c3de5a69566715cd6dd00aed0b5`，待主线独立验收；尚未执行实际V218→V219比较。53de工具独审收束后接续缺state候选独审。吒友原ff85补证轮因网络解码错误终止，主线实核后沿原会话接续；无新交付不计完成。

- 车1只读补证已正式复核纠正：主线实际verify.py --sources退出0（2527f9），补证seal `c9ce95f87cd18daaa75f56f6f9406482e97ad13e09d1644d7640d680d24bc44f`，21载荷/26来源、483行一致。过滤请求两卷但17:57卷已不存在，483条全部来自18:45卷；媒体会话命令19:31:42开始，早于末行19:33:31，不能称全段之后快照。保留行均reason4、sessions/playing/tokens0，与当前实现一致时意味着本次成功返回空列表，不是同次首null路径；无法归因ROM过滤/用户/实际播放。源0不是用户选源0，独立dump无io.neta.music不能倒推故障。原缺state候选不覆盖成功空返，原作者已接续另目录最小空返/销毁→发现→重绑关联诊断；不改既有封存或冻结，不要求用户制造故障。

- **V219两工具候选已固定并通过主线实际验封，正式独审进行中。** 候选manifest `20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2`、405载荷/16627183B；主线session32156实际exit0（2dbe7c），184类1631方法/18差异关闭、其他行不变，生产输入0漂移、原22517文件audit树保持。只读验证不代表应用；生产两个脚本未改，未新验证冻结、未同成品续验。53de正式审此固定版本；b023转另目录准备实际V218→V219比较工具候选，不运行未来比较。

- 原c7b8诊断独审再次只回复旧方案、未创建新审查目录，主线已停止其派单，不计独审完成。缺state候选b3304e86…的实际独审排给原53de，在当前工具独审闭环后接续；原候选与紧急故障保持开放，避免同一会话同时覆盖两项未完成审查。

- **同次缺state诊断正式候选已接收验封，待独审，不是修复完成。** 原ff85交付seal `b3304e86c35cc319a1fc4ad981c884906075549cbe0df28a2b27ba17a25606ba`；主线实际verify --sources终态0（session38416/2b5393），2265载荷/73746674B、来源保持。基线36Java/144类，候选37Java/148类真实SDK/D8、ABI、汇编回读通过；原failclosed/首null立即返回不变。独立music_follow_missing日志及导出器尚无真实正样本。已交原c7b8独立审查新目录，原作者本阶段交付收束；不进V219冻结，不宣称吒友恢复。

- **V219失败独审正式接收。** 固定清单`1de5ca9b95f571f78dc3c440543ac4a00faebd17ff5970e28ddec3365f36c7d0`、REVIEW `b31363b4…`；主线实际验封0（session63382/7d69a2），547载荷/96378981B。Standards/Spec在证据范围无新增问题，Tools开放P2 CONST16-001；原53de已接续两工具候选预审，等正式固定候选摘要再出终审。不是成品放行。

- **主线V219失败封存核验已终态通过。** 原session88947实际exit0（080e42），固定失败清单`a80ee43a…`、56538文件/2824361690B通过；本轮未带check-current-inputs，不能冒充当前生产复核。V219仍releaseAccepted=false；候选两工具改动尚未应用。原ff85诊断基线/候选javac、D8与反汇编命令已实际0，仍待ABI/汇编回读和正式封存。

- **V219失败诊断有独立阶段证据，尚未最终接收。** 原builder封存56538文件/2824361690B，固定失败清单`a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19`；主线只读验封session88947仍运行。原53de以自有DEX reader独立复核184类1631方法，确认5方法18处合法signed16同值拼写差异；组合DEX1613方法/46462指令/16payload无解析差异，18启动方法缺组合二进制覆盖。阶段工具问题CONST16-001待正式封存；没有改验证器或放行。原builder在`patches/v219-const16-verifier-candidate-20261111/`准备实际`verify_release.py`及`reverify_release.py`两工具候选，尚未应用或续验。原ff85已在缺状态诊断独占目录生成EDITS/候选实施，真实SDK/D8/ABI及封存仍待，不把候选文件等同实施验收。

- **车1新增复现场景归入原音源跟随故障，沿用原作者会话。** 用户反馈：吒友爱听经手动内存清理后，重新打开并播放，卡片不跟随播放状态且无歌词；点击卡片后恢复。具体时间尚未知，不预判是缺状态或会话重绑根因。已交原ff85跟随作者，与旧会话失效、新会话发现/回调注册、点击刷新链及歌词生命周期一起核对；保留原缺状态诊断任务，不另开重复会话，不改V219冻结。包名和媒体接缝以实际代码/现有证据确认，不凭软件名猜测。

- **11-11用户反馈车1当前SR正常；恢复根因尚未确认。** 18:06只读复核挂载SHA仍为V218的`2395cecf…7a00e`，PID仍14055，与昨晚导入后相同，本轮无推包/重启/输入。V218增加位置诊断，没有直接渲染恢复改动，V219未上车。同期屏幕ON，但截图实际为守护页，不能替代用户所见桌面SR像素验收；不将守护页倒推为此前空白根因。保存现场`.work/car1-sr-normal-20261111T180645/OBSERVATION.json`、Surface/进程/受限日志尾；完整pull超时，零字节占位不作日志证据。SR保持开放，正常反馈可用于后续故障对照。

- **V219唯一完整发行已终止于最终验包失败，尚不可交付。** 原驱动实际终态退出1，构建0、最终核验1，前后冻结检查均0；buildId `multiwindow-05.33.33-20261111-022802529`，未重建或重签。首个失败方法为 `MainActivity$10.lambda$onSrCardSwitch$0$MainActivity$10(Z)V`，目前文本差异为两处 `const/16` 的 `101/102` 与 `0x65/0x66`，二进制全方法覆盖核对和失败封存仍由原出包会话继续；不能据此宣称整包等价或绕过门禁。现场见工程 `patches/v219-sr-routing-diagnostics-release-20261111/{DRIVER-RESULT.json,FAILURE-DIAGNOSIS.json}`。车1仍V218，SR恢复未证；以下已派发与生产通过均为此前阶段记录，不代表最终验包通过。

- **会话规则继续生效：新需求新对话，首条说明目标、范围、必读文档、交付物；原有未解决问题延用原会话及上下文。** 本次V219失败仍由原builder处理；音源缺状态诊断仍交原歌词诊断会话，在 `patches/music-follow-missing-state-diagnostics-20261111/` 交实施候选及实际隔离验证。该线前两次仅交方案，尚不能算实施完成；主线已明确纠正交付要求，不混入V219冻结。

- **V219最终生产独审接收、批准与冻结完成，唯一完整发行已派发。** 主线实际最终验封含live0（a12257），REVIEW `b4f3badc…`/seal `abb1a07f…`三轴0；approve0（da28c5），受审生产证据提交`8ed1172`。freeze0（69b2c7）/完整check0（dde711），FREEZE `fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e`，inputset `ccb280ca…`，冻结提交`7eeedcd`。已明确派原b023唯一完整build_release正常入口一次，交付目录`v219-sr-routing-diagnostics-release-20261111`；尚未最终APK/AEP接收或装车。车1仍V218，SR恢复未证，音源补诊断候选不混本次冻结。

- **V219真实主线集成与生产验证已通过，待最终独审。** 唯一runner session21658实际exit0（b2d61c），36Java/144生成类/完整DEX集合通过，组合静态错误及未解析继承成员均0；22项输入变化，库存14645。实际production-verification摘要`a7a64c849405a6e6fa17deb2285121e53d70260e1f628f96f9705a02f3bb3c3a`，生成report `302346f2…`、组合report `16d2ec7b…`、pointer `a62fce7c…`均固定。已派原53de新目录`v219-production-independent-review-20261111`审实际生产，期间生产停止写入；reviewed=false、未批准/冻结/完整出包。以下runner进行中为历史。

- V219工具r3正式独审0发现，主线实际验封0（0870b7），review seal `4e610773…`、candidate `719d0431…`；原001/002仅静态工具范围关闭，历史失败不改。主线唯一runner session21658已完成前检与8direct真实应用（4db679），36Java/144类完整生成及组合验证正在进行；reviewed=false，未批准/冻结/整包。接收工程`patches/v219-tool-review-reception-20261111/R3-ACCEPTANCE.json`。车1仍V218，下一诊断不是SR恢复。

- V219路由/父链诊断生产执行尚未开始。工具候选`264cc9ee…`只读前检通过后，独审发现P2：approve/freeze未重核production-verification绑定的combined报告摘要，且空artifacts与evidence重采覆盖可漏过。主线已阻断候选接收，原封存保持，原builder另目录r2返修、原独审继续正式封存。记录工程`patches/v219-tool-review-reception-20261111/BLOCKED.json`；不是已应用生产的回归，不影响车1已挂载V218。

- **车1已于2026-11-10 23:59:31成功启用V218。** 用户明确确认安全驻车、立即启用；主线唯一广播，增强成功终态与buildId匹配，挂载APK摘要`2395cecf…7a00e`，PID10410→14055，导入自动重启、无额外强制重启、沿用已有凭证。11-11拉回两份根日志及两个现有歌词文件，新PID有sr_display17/music_follow23等记录，本窗口sr_position0，待分析不据此定根因。实际power=Asleep/Display OFF，黑图不作SR无渲染或恢复证据。接收工程`patches/car1-v218-deployment-reception-20261111/`。SR/歌词等bug优先，优化与地图随后；新需求新对话交代必读文档，原未闭环需求沿用原会话。

- **V218同成品续验及主线接收完成。** 原唯一构建不重跑；最终核验、后置冻结、入口、V217差异比较均0。主线实际独立验封退出0（session17037/chunk8ee86d），59649不可变文件/1830567188字节，manifest `d2e7ebe0a90c2043e256f781a18ab2230e30956a4335f19ae7c905243c77e5d9`。原失败封存保持；旧cache目录漏封问题通过26项明确传递证据完成比较，另留工具修复待办。本包新增5类、既有变化8类，资源/Manifest/10SO不变。见[通俗更新说明](../../HozonMultiWindow-app-enhance/docs/media-v218-package.md)及工程`patches/post-v218-release-reception-20261110/FINAL-RELEASE-RECEPTION.json`。尚未装车，SR恢复、偶发歌词空白和严格供词仍开放。

- 后续SR路由观察r2独审已正式通过并由主线实际验封0（960725）：seal `6ddc8fdb952a82ac8c5fddea5e68c33782196698b189f1a0d9332a080fee8296`，仅静态关闭SR-OBS-001，不证明画面恢复。最小集成清单seal `ae97740b59b35bc919097eceeeee7b608cdc0d6ec468df09d24abdd8cbd94736`主线实际核5载荷0（d4db5e）；8项源码/离线脚本当前前像或新增缺席全部匹配（5854af），生成闭包/跨DEX唯一性及后续完整生产验证仍待执行。尚未写生产，不包含在V218。以下条目均为此前阶段历史。

- V218验证专用冻结的完整只读前检已真实退出0（session41822/chunkd89d7a）。主线提交`ed113f6`正式派发原唯一builder同成品续验；builder已于22:48:47实际启动session23923，仍用原buildId/四产物，仅`build_release.py --verify-existing-audit`，尚待新audit/最终entry成功终态，不重build或重签。SR观察r2按独审SR-OBS-001仅返修consumer/schema/generator，宿主及Java不动。车1get-state找不到设备，尝试connect报10060超时（命令进程虽0但连接失败），本次未补取安装身份/日志或写设备；证据工程`patches/post-v218-release-reception-20261110/CAR1-CONNECTION-UNAVAILABLE.json`。

- V218验证器r2独审已正式接收：主线实际验封退出0（d1caa0），三轴0项，70独审载荷/14634投影输入/81证据。两脚本精确应用并核实际库存仅两项变化，提交`48f6cd3`；Git暂存换行转换曾被原字节检查拒绝，按精确两路径`-text`与renormalize恢复到已审摘要，未改候选或应用。验证专用新冻结`d0f3d19`，SHA`0e447f595fa4a112f18778c88685fa8ef214d17431c5977b0dadb62d2242b2ed`，inputset`69eaa971…`；完整只读validate正在运行，未启动续验。SR新观察候选独审有SR-OBS-001/P2：EP32页返回a24日志被自己的导出器拒收，已退回新r2目录修订，生产未合入。原厂对照/进程重建方案仅静态文件，尚未执行，SR恢复仍未证。

- **V218唯一完整构建已完成，但原最终验包失败，暂不可交付。** build `multiwindow-05.33.33-20261110-204843727`，build0/final1、冻结前后0。主线实际核验失败封存退出0：25260不可变文件/1179874236字节/14634当前输入一致，失败证据提交`aaeb76c`，接收见工程`patches/post-v218-release-reception-20261110/FAILED-RELEASE-RECEPTION.json`。原失败audit全树与四成品保持。独立调查在175类1579方法内仅发现三处`const/4`十进制/十六进制写法差异；两验证脚本r2候选待最终封存和独审，尚未应用或续验，不重做完整构建。SR诊断另线继续补远父链与显式请求关联，SR空白尚未修复。

- **V218最终总审已接收、批准并提交冻结，唯一完整发行已派发。** 主线实际`verify_review.py --sources`退出0：2639载荷/2148来源/14634输入一致，三轴0项；REVIEW `69698770…`、seal `91afefad…`。approve退出0，生产提交`68b96de`；新冻结提交`4c19b56`，FREEZE摘要`d0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018`，inputset`77cc03bc…`，主线实际check退出0。原唯一builder已接完整发行任务，尚未成品交付。当前位置诊断符合原有界规格但只存三层、无上游因果ID，不称SR恢复；c7b8另目录`sr-routing-observation-next-20261110`补这两个已知诊断缺口，不改冻结输入。

- SR页路由专项正式接收：主线实际`verify_delivery.py --manifest-sha256 4cb1963b…`退出0，122载荷/35源快照/286方法索引/65完整摘录；故障清除已有条件返回，另有告警/PDC、尺寸、滚动与适配刷新入口，未证明本案实际触发或最小恢复缺陷。V218位置只存Surface和两级祖先，已知更远父卡不在三项内，且无上游异步来源ID/SF回执，已交总审核范围边界。未来一次进程重建/原厂对照验收流程已写但未执行，设备仍只读。接收工程`patches/v218-dispatch-recovery-20261110/SR-ROUTING-RECEPTION.json`。

- V218规范轴正式passed/0项，主线实际`check_standards.py audit --sources --expected-seal b8a3847d…`退出0，564载荷/536来源一致，未批准发行。14域剩余审计正式接收，主线实际`verify_audit.py audit --expected-seal 7df4a693…`退出0，162载荷/135来源/428检查；未发现合同充分且未实现的新静态产品补丁，不关闭运行、严格供词、Unity/SR等开放目标。两线已交付收束，b023第二次并发中断后串行恢复规格/工具/汇总，不再等待已终止的规格子代理。接收见工程`patches/v218-dispatch-recovery-20261110/STANDARDS-RECEPTION.json`与`FOURTEEN-DOMAIN-RECEPTION.json`。

- V218最终审查接续：主线实际快照确认b023因账户并发上限、53de因429限流终止，已向原会话接续且新快照均active、有完成工具调用，不重建工程或新开代理。19:38主线库存复核退出0，14634输入与送审回执精确一致、0漂移，reviewed仍false；待正式独审封存。接收记录工程`patches/v218-dispatch-recovery-20261110/`。ff85继续唯一SR页路由/恢复条件分析，c7b8继续14域静态剩余核查；不把恢复审查会话算SR恢复。

- 主线已接收新旧SR位置对照：实际只读验封退出0，seal `ee9d443ca1d4115867c023427d9638e58791981566edf3a99da8c166787ff02e`，59载荷/2228273字节、50来源/2364属性原字节/64行SF一致。15:36父卡片首屏而SF左偏582的不一致保持；18:54父卡片本身left=-582，普通几何与SF一致离屏，另一`fault_root_layout`在窗口位置，不凭名称判定故障页。新样本不能证明旧失配持续、根因或SR恢复。时间原始UTC10:54=北京18:54，纠正主线早先口述19:54。车1挂载只读摘要仍匹配V215，未导入/重启；接收工程`patches/post-v217-sr-position-preflight-20261110/FRESH-COMPARISON-RECEPTION.json`。

- **V218已实际应用并完成生产静态验证，待最终独审。** SR观察r2正式独审三轴0项已接收；主线按5宿主15方法精确应用，保留未选方法原字节，补3份真历史前像。统一35份Java生成136类，与已审闭包逐项同摘要；新增生成前缀内23个OEM util宿主逐项钉住。287类组合汇编、1662方法/11978调用检查及finalize实际退出0，21项生产输入变化；接收工程`patches/v218-mainline-integration-20261110/`，production-verification摘要`d00ace1a5153ec31b46e6b52ea8393fdbe9bdf2953c91a4565907d81554060e3`。已交原唯一builder在新目录最终生产/工具独审；reviewed仍false，未批准/冻结/完整构建/装车。V218只增加被动位置诊断，真实sr_position正样本0，**SR恢复仍未证明**。以下“r2独审中/尚未应用”均为历史阶段。

- OEM回调来源分析主线实际`finalize.py audit`退出0，seal `ecf4ce153129147843988c9c707b910b418edbdf0635f04a0520615ec072d90d`。已有structural byte refs包含两回调完整指令字及偏移并绑定原JAR；不能继续称完全没有方法体。严格SHA1异常、异常handler独立核验和现场回调/事务时序仍缺；不能把带异常的静态解码当运行根因或修复。作者另目录更新14域静态剩余审计，不与V218审查/生产交叉。

- 已准备SR观察r2的9直接目标应用副本，5宿主15方法严格按方法替换，保留未选方法原字节；作者候选的全LF换行不直接覆盖生产。准备首次断言失败及修订核对原样记入工程`patches/post-v217-sr-position-preflight-20261110/APPLICATION-PREPARATION-NOTES.md`，实际准备最终退出0，仍未应用生产。OEM回调降级取证主线实际核82载荷/28稳定来源/27快照退出0，4次严格SHA1失败保持；缓存先写、同值早退及lost空Surface路径可作假说，未证明现场触发/恢复。r2独审仍进行中。

- SR位置观察r2已固定，主线实际`finalize.py audit`退出0：seal `89874752c40ea956f61d54ca9a0261220d6fbe37b777d382efcf7b9655dece42`、240载荷3034515字节，174基线+542返修检查，原449载荷不变。当前生产只读前像预检退出0：22来源/5宿主匹配、8新目标不存在；已交原独审者新目录审查，尚未生产应用或新冻结。接收工程`patches/post-v217-sr-position-preflight-20261110/`。修订只纠正诊断缺失值协议，不是SR恢复；真实OEM回调另路分析仍保留checksum异常与严格reader拒绝。

- B日志隔离r2离线工具正式独审三轴0项，主线实际`seal_review.py audit --sources --expected-seal-sha256 0d438134…`退出0，57审查文件/188225字节/112显式来源通过，已接收可复用工具及使用说明。`B-SPEC-001`仅按静态数据流关闭；11真实CLI，0隔离运行/0计时，行为和性能仍未验证，04保持open。接收见`evidence/logging-isolation-r2-mainline-20261110.json`，说明见工程`docs/logging-isolation-offline.md`。工具不进入APK、不因此重出V217；原r1失败保留。

- SR位置观察r1正式独审已failed（规范0/规格1 P2/工具0），主线实际`finish_review.py audit --sources`退出0，550审查文件/25来源，完整性通过不等于候选接受。`SRPOS-SPEC-001`：未读取的页码/状态以-1冒充有效数值；真实page/override的合法-1不得全局归空。已拒绝并入，作者独占新r2返修，旧失败保持。正式接收见工程`patches/post-v217-release-reception-20261110/SR-OBSERVER-R1-INDEPENDENT-REJECTION.json`。SR恢复仍未证明，V217成品不受影响。现有另一分析线仅在明确校验异常降级标签下核真实OEM回调，不放宽严格reader或发行门禁。

- **V217 已完成完整出包并由主线接收。** 唯一完整构建、最终签名 APK 核验、AEP 独立结构检查及冻结前后检查均退出0；主线实际独立验封退出0，28157文件/1193160765字节，seal `83a8674ab1aeae63aef7ad1de0e5397682749ae7bf6f1723c048109ad925db93`，4成品摘要一致。buildId `multiwindow-05.33.33-20261110-170916058`，APK `0a3ee23328cb69f65fd0c3fb18f7f12bc759c2d58374333200f8c98c6313b7f2`，AEP `aeeea55a4031ca4cab0278ede33f9a6ce647f8f7bbca1641114cc82ee90a4261`。已包含音源跟随、封面顺序、暂停保词r3和SR生命周期诊断；**未包含SR恢复及后续位置观察候选，未装车/发布**。接收见工程 `patches/post-v217-release-reception-20261110/FINAL-RELEASE-RECEPTION.json`，易读交付见 `docs/media-v217-package.md`。以下“尚在验包/待冻结”均为阶段历史。

- 后续唯一分工：SR位置观察候选固定seal `34161ba0…` 正在独审；原作者续查真实OEM位置回调内层的来源/数据流，不猜写坐标或强刷。B日志工具r1独审规格P2失败已保留，r2固定seal `78865269…` 主线实际核42载荷/279655字节退出0、已交原builder独审；工具不关闭04。QQ guard r2固定V215独审三轴0项，主线实际核1189载荷退出0，但没有当前V217接合证据、真实Owner及source5授权合同，不并本包或称严格供词完成。接收见工程 `patches/post-v217-release-reception-20261110/PENDING-REVIEWS-RECEPTION.json`；A离线导航CLI已接收，08/09仍open。

- V217 已批准提交43aca25、新冻结提交94f8943，freeze摘要08d81b0c724d14ca711b1e63cce2ec5baee2c74552e4d9f0993fec7e7245aef0，14626输入/inputset61e76d97…；主线冻结检查退出0。原唯一builder已实际启动完整发行，buildId multiwindow-05.33.33-20261110-170916058，审计.work/release-20261110T170833840，尚在最终验包。A导航质量CLI独审规范/规格0项、24真实CLI符合预期；主线实际核150审查载荷/145候选/41来源退出0，已接收可复用离线工具与使用说明，见evidence/nav-quality-cli-mainline-20261110.json；不将工具接收当导航质量/Unity显示通过，08/09保持open。

- V217 最终生产独审三轴0项，主线实际 `seal.py verify --sources` 退出0，核68载荷/42来源/14626输入/122不可变证据；REVIEW摘要834a50ed3ffade83510bbc6b335e06c7831d1a7ff2343f5327b3a61499bb09f2。主线已执行批准退出0，批准回执2c3cfca8f89a20762c8006675e4df4c5e18d3db559db2219b99d0d352f8d07ed，仅将reviewed置true；下一步精确提交与新冻结、原唯一builder完整出包。SR机制报告主线实际核12来源/19方法/3449 code units/23载荷退出0，已有最小位置观察候选另行实施，不纳入当前固定V217；恢复未证明。

- V217 最终生产独审已因原 builder 网络协议错误转交现有独审会话，恢复目录 `patches/v217-production-independent-review-recovery-20261110` 已生成重定位检查脚本及固定来源清单，实际只读审查进行中。原 builder 仅保留后续唯一完整构建；生产及接收回执保持固定，尚未批准/冻结。SR 唯一机制分析已转交现有保词作者，`patches/sr-position-recovery-analysis-20261110` 已落盘机制报告；原动画已有布局请求，不能把补 requestLayout 当作确定恢复。A 导航离线 CLI 作者封存已由主线验完整性，独审排队；B 日志证据工具已唯一派给空闲累计作者，仅离线准备、不改 writer/生产或执行故障场景。详见分工表。

- V217累计独审正式passed，主线实际复核1186载荷/16574来源exit0（manifest94ebb459…、REVIEW8d523df4…）。主线接收19目标、8宿主精确差异，保留26旧历史前像并补4份真历史前像；统一34源码生成131类逐项等于已审候选，280类平台/汇编检查exit0且DEX58aa5a…与作者/独审相同；finalize实际exit0，14626输入中75变化、14551保持。production-verification摘要001b12891d21f516538fab4027f88ffa396e9091011de1df33a25fb45eeea4ac；已交原builder最终生产/工具独审，reviewed仍false，未冻结/完整构建/装车。SR恢复未包含。
- 车1 15:36只读编码View树与相邻Surface采集4命令均0、PID前后27122。专线实际解出249个View/160属性名，SR到窗口10级祖先scroll/translation/rotation为0、scale/alpha为1，SR局部首屏，Surface仍左偏582且有效可见面积0；已排除普通祖先滚动解释，继续追RT/Surface位置更新，触发根因仍未证实。用户15:36红框截图405278B已先检大小后查看，确认车模/道路/环境整体空白。证据工程patches/sr-desktop-clip-analysis-20261110/analysis/encodedviews-r2/CORRELATION.json；总体14票审计已实际核111引用，后续离线导航质量CLI另派独占研究，不重复紧急生产开发。

- 用户再次纠正当前为正常桌面，主线已续派原 SR 专线查 `sr-desktop-clip-analysis-20261110`；该线实际活跃，正在补同刻子页位置/当前页/父裁剪，当前横向零宽和空可见区尚不足以确定根因。最终 r3 累计主线实际只读 verify_seal 退出0（16407载荷，seal 2d59cf0b…，34源码131生成类280检查类），原出包会话已开始 finalaudit；未应用生产或启动完整包。生产 ABI wrapper 准备工具已将 Python/JSON/框架声明移出汇编清单，保留在 watched 摘要监测中，语法检查通过，交既定工具审查。

- 用户确认当前已正常桌面后，主线约14:45—47新取只读现场；完整截图848241B先检大小/IEND再查看，确认分屏桌面左上SR区域空白、音乐歌词正常。完整SurfaceFlinger目标SurfaceView有buffer，但geomLayerBounds横向[582,582]退化且translateX=-576；已交SR专线优先核父层裁剪/显隐/布局恢复，尚未证明根因或修复。首次截图timeout不完整已保留，不作视觉证据。暂停r3固定476载荷/48输入及r2的2040载荷主线实际audit通过（e73ea5c2…），已交新独审及另目录累计，不改旧r2失败。见工程patches/post-v216-follow-preflight-20261110/SR-DESKTOP-BLANK-OBSERVATION.json。
- 暂停r2正式独审已failed_spec_requires_r3_revision：Standards0/Spec1 P2（首次退休前主线程卡顿后的迟到同值事件覆盖sample）。主线实际audit --sources退出0、951载荷/11337来源，完整性通过不等于候选接受。r3另目录已修订并验证中，独审新目录复用r2固定基线、不读可变源。已有follower+cover+SR格式备用接收634载荷主线实际verify退出0，seal345aaba6b48b711ceb7fc6af51613c47f446923c9c4a93ec8fe6bf9d6541f333，不含保词、不算生产批准。V217生产finalize/approve/freeze入口仅准备及语法检查，未执行；原V216冻结主线再次实际check通过。见工程patches/post-v216-follow-preflight-20261110/PAUSE-R2-INDEPENDENT-REJECTION.json。
- 暂停保词最终r2主线实际audit --sources退出0：2040载荷、43来源重核，manifest 67df96770eb70c1f690c59388a2ce0b216a2693ae2c4b3acf164814f31aa52f6；已交正式独审及累计作者接入，未生产应用。车1约14:15只读新窗口8命令均0、PID前后27122，存在目标窗口/SurfaceView；随后截图实际为乾坤守护摄像头配置切换失败红屏，未操作，不能当SR像素验证或根因。截图41419B先检查模型大小再查看；原件留本地。见工程patches/post-v216-follow-preflight-20261110/PAUSE-FINAL-RECEPTION-AND-SR-WINDOW.json。
- 用户最新优先级为SR不渲染、切换音源卡片跟随等重要bug，优化逐步进行。主线核对实际会话状态和材料后建立[唯一分工与未闭环表](research/25-dispatch-ownership-20261110.md)：SR紧急根因线恢复原严格供词会话，QQ r2独审明确排队；保词作者、保词独审、累计集成、最终独审/唯一builder各守当前阶段。音源跟随已有独审候选但未进入新包；SR仅诊断与条件补救分析，未报修复。新派单不得覆盖旧待办；制品仓本地资料已完成但远端凭据/索引合同仍缺，不重做盘点或阻塞故障包。
- V216+follower组合已封存，主线实际verify_seal退出0：51350文件、33源码120生成类/148组合类，SDK/OEM/反射与汇编回读通过，已交原builder独审；封面扩展另建组合。车1本轮只读连接成功，PID27122、挂载摘要仍V215；framework.jar完整拉取并比对拉前/本地/拉后摘要，实际SurfaceView确有public blacklist setCornerRadius(F)V，不能据此证明hidden API运行调用或SR像素。12:30:44 Unity日志报告51批/5s且车道408全invalid，已交SR责任线对照分析，不归因历史故障或修改valid。接收工程patches/car1-sr-framework-readonly-20261110/及post-v216-follow-preflight-20261110/FOLLOW-COMPOSITE-RECEPTION.json。
- QQ guard隔离切片主线实际verify --sources退出0：1432文件、11433来源无漂移，18候选/112固定V215组合类通过，原94生成类保持。作者自审不替代独审，已交封面独审原会话接续。生产Owner、source5真实user/token映射及QQ业务授权仍缺，严格provider未完成，不直接并入V216或正在运行的组合。接收工程patches/post-v216-follow-preflight-20261110/QQ-GUARD-CANDIDATE-RECEPTION.json。
- 封面r2独审主线实际verify_review_seal退出0：964审查载荷、498候选，规范/规格均0，SPEC-001仅在静态范围关闭；待V216+follower组合验证后另建封面组合。SR导出独审主线实际audit --sources退出0但结果failed：SPEC-01/P2真实NUL/ADS输出路径错误，已交作者另建r2修订，旧失败封存不动；不接收该失败工具入生产。接收见工程patches/post-v216-follow-preflight-20261110/POST-V216-REVIEWS-RECEPTION.json。
- 用户明确第三方循环/收藏只调研给结论，尚未要求适配方案实施；research/24与工单10已更正，原“待实施”措辞撤回。既有歌词与音源跟随开发范围不变；不能据总体静态落地目标扩大本项授权。
- 主线实际执行SR当前前像预检exit0：5宿主19方法及TurnDiagnostics Java均与已审候选原像一致，新增方法/字段尚不存在。已交原SR作者做V216隔离集成，补齐真实编译ABI并完整生成/汇编；导出器独审转交原出包会话，封面独审优先r2。音源跟随作者上一轮429失败，但原捕获PID27460仍实际存活，已发原会话续接同一进程，不重启。循环/收藏缺口已核实并记录research/24：第三方当前直接隐藏、无命令适配，不能据此认定软件不支持；未修改生产或重出包。
- 严格供词材料正式复审已由主线实际verify --sources接收：1903审查文件、1710作者文件、13834前序文件、648固定输入及87方法28类通过，规范/规格0项；严格provider仍未完成。已交隔离QQ真实Binder主体与撤销guard切片，不以source5/UI或PM推断代替授权。封面r2主线实际重算498候选文件及17091依赖通过，SPEC-001仍待独立关闭；V216+follower捕获进程已实际开始，旧“用户暂停”检查点由新增恢复记录明确更正为调度优先返修，原凭据不改。
- V216之后隔离增量：封面r1独审规范0/规格1项P2（同曲重复metadata取消唯一newSong=true通知），主线只读重算924文件接收failed，作者另建r2修订；不合入失败候选、不归因现车空白。V216+已审follower隔离组合仍在准备，原两Java/两宿主前像预检通过。SR导出候选主线实际audit通过126文件/10固定输入/9实际CLI，真实0正样本边界保留，已交独审。严格供词新增材料复审仍在封存，不把源码研究当严格provider已完成。
- V216完整本地发行已完成并由主线实际接收：build104404634唯一构建、最终核验及入口均0，主线只读重算31291封存文件/815831655字节通过。最终APK摘要c5597a6eda441f7445f4538eafde816c0dd4f3d2182da65dfdac67f457255e0f，AEP摘要755936ce629ef7049a2686445f83de1ca15126ae34ed5aa01081d3469d2e300a。相对V215仅classes3.dex及签名条目变化，资源/Manifest/10个SO保持；18既有类变化、7新增，11182既有类保持。未装车/发布，偶发无词根因仍未知。接收工程patches/post-v216-follow-preflight-20261110/FINAL-RELEASE-RECEPTION.json，交付及驻车步骤patches/v216-health-release-20261110-r1/。
- V216最终生产独审规范/规格/工具均0项，主线实际重算170文件、4095证据及14591输入绑定通过。批准提交7d6369f，冻结提交8883168，FREEZE摘要93452d3a84be01f8b9a59551376cad653bd20954a738ca74be16a0c352b17520；已交唯一原builder完整APK/AEP构建与最终核验。未取得成品终态前不称已出包，未装车或远端发布。
- 用户已创建公开免费GitHub制品仓pan-aaa/aep-releases，并明确新开「制品仓部署与项目空间归档」（01a1c350-1ddb-7e61-a0f0-350ebd59e447）处理部署、项目索引、上传/推送及整理流程。该线独占artifact-deployment-20261110，不能改动当前冻结生产/evidence或活跃候选；代码推送与清理先核验范围，APK/AEP正式发布另按成品接收和用户范围。此前仅有Gitee代码远端与制品调研的描述为历史。
- SR Java诊断候选独审规范/规格0项，主线实际只读重算606审查文件、424候选文件及41固定来源通过，尚未集成。持续满额最早1020秒耗尽且缺终态记录，原导出器不识别sr_display；专用离线导出候选已交原SR线补齐。此限制与像素未知保留，不阻塞V216。
- R7完整合成候选正式复审通过，主线实际verify_review重算3122审查文件一致（REVIEW SHA1cd53e2d82e08f6260f6c4e913672b931c015bd8853596675cc5ab6c958572fa）；五集成工具独审亦通过。主线精确应用10目标、真实统一生成101功能类，完整宿主组合验证及finalize均exit0：763方法、5386调用，43生产输入变化、14548保持。最终生产独审已交专职发行会话实际启动；尚未批准、新冻结、完整出包或装车。证据工程patches/lyrics-health-r7-next-20261110/production-verification.json。
- 出包调度边界：歌词健康诊断阶段包不等待SR、自动音源跟随、封面竞态或严格供词全部完成；仅等待本包最终生产独审、批准、新冻结与完整发行验证。最终构建只冻结本包确定输入，其余会话在各自隔离目录继续研发。R7合成inputset b722eaade296bc42b14bf1ef2df904a53f0931ad4d57bf248a8e93f3bc84b972已通过正式candidate-review-02并应用生产；后续旧描述为阶段历史。
- SR最小Java显示生命周期诊断候选已封存，作者报告实际javac/D8、13类汇编往返通过且41来源保持；主线已派独立双轴复核，尚未接收集成，不宣称历史SR故障已定位或修复。封面竞态候选继续隔离验证。健康正样本、长期落盘与实车像素仍待验，不以静态集成通过推导偶发无词已根治。
- 健康诊断首版正式独审已复现101功能/124组合类静态检查，但发现新导出器恢复后缀校验及输入枚举/stat失败处理缺口，已返作者新修订，尚未合入生产；旧封存与接收保留，不以编译通过替代完整审查。见工程patches/lyrics-health-next-20261110/REVIEW-FOLLOWUP.md。
- 2026-11-10续推：六目标V216阶段独审规范/规格/工具问题均0，主线接收并提交5464584；仍非最终发行批准。歌词健康诊断候选已封存，主线与独审各自只读重算2973文件通过，输入集9369b13b48012dc30936e0e11fef4b7f15d15aafd6f7677efcf709235356410b；正式独审进行中，尚未应用生产。健康/事件分别2×1MB，重复成功与失败合并，30秒机会采样不保证静默期间持续心跳。SR独立会话继续核查Unity校验、消费及相机显示条件，未判根因或修复。
- 2026-11-10用户仍报偶发无词，要求诊断不足则出诊断包。车1新只读窗口仍为V215/PID27122，两卷F10共10262078B无music_diag，当前汽水暂停、故障时刻未知，不据此归因。V216六目标阶段暂不发行，另派低频健康快照及有界留存候选和独审，最终追加集成通过后统一冻结出包。见工程patches/music-followup-next-20261109/STABILITY-SCOPE.md及patches/lyrics-stability-mainline-20261110/RECEIPT.json。
- 三会话中断原因已读实际错误：发行审查与SR为429重试耗尽，严格供词为503。恢复任务已发原会话并见新工具执行；严格供词后续双审仍遭429、仅检查点未终审，其余诊断研发/独审/发行阶段审查继续。不改模型/路由规避限流，不把消息送达当完成。
- 电脑端最新成品为V2.0.15，唯一完整发行、最终签名APK/AEP核验和主线独立接收完成。2026-11-09 23:08—23:13（北京时间）新只读取证确认车1挂载实际为V215；安装时间及执行人未知，本轮未导入/重启。此前车1V213状态保留为历史快照。
- V214/V215全11200最终类对比仅三歌词类变更，SR链、资源和SO保持。车1回收7份既有日志63.7MB、4665个样本；重叠与长Java处理区间及Unity消费仍待独立分析，不能据发送返回或无崩溃标记报SR画面通过。证据：工程patches/sr-release-impact-20261109/RESULT.md。
- V215已实现首句前居中等待及下一行预览首句，覆盖前导空时间行、第三方入口；保留原始文档时间戳和休止，未新增严格原生供词。实车片头、主题及生命周期待验。
- 下一增量四Java搜词诊断＋修复导出器、SourceBar六目标已受控集成进入待审V216：三个研发隔离输入集逐文件重算通过；95功能类统一生成，组合704方法4868调用、ABI错误/未解析均0，20生产输入变化。独立集成审查进行中，尚未批准/冻结/出包/装车。真实v4样本仍缺；证据工程patches/music-followup-next-20261109/production-verification.json。
- 播放音源自动跟随最终隔离候选已交独立审查：OEM权限回退、同包token更替、只读getMediaInfo(0,source)恢复接缝已静态实现。独审已重算17091封存文件并独立生成30类/124组合类ABI和回读通过，最终两轴结论未接收；尚未纳入V216，不计实车完成。
- SR独立日志复算确认当前状态符合gate_off零数组分支；短窗Unity自报10秒平均16.7/16.8fps及一次Count>10告警。缺少V214同条件对照及逐帧消费归属，不能排除运行影响或归因歌词。专项继续最小可执行诊断方案，其他固定快照研发继续。
- “原经验歌词试用包”专职发行；“主流音乐严格供词接缝落地”继续汽水/风火轮及网易/QQ缺口；导航采集输出归属独立核查。用户已授权必要新会话，原no-new-threads属于早期阶段约束。
- 04/05/07/08/09/10/11/12/13/14的未证实要求继续保持open，不以出包、诊断或静态枚举代替运行/合同/像素证据。整体目标未完成。

### V213上车后的阶段快照

- 当前车1运行 V2.0.13；13:04:11 导入成功，挂载摘要已核验。后文 V212、未出包、未上车均为带日期的阶段历史，以本节和最新证据为当前状态。
- 工单10优先：已复现《左转灯》循环片头约15–16秒空白，返回LRC首行15.86秒；命中缓存时同样出现，当前证据支持首行前清空逻辑，不归因冷却。真实原生片头供词尚未接入。
- 下一增量两个独立候选：首行前显示等待状态；OEM/第三方经验搜索统一固定失败原因。4源组合SDK/D8/隔离汇编回读通过（22类125方法783调用），生产冻结未改，独立审查进行中，尚未装入V213。
- V213只读运行验收继续：小卡未见进度条；当前匹配失败提示已出现在歌词框。采集持续写入和续卷已有证据，有效样本质量、PID换代原因及日志覆盖仍待正式回执，不由写入增长推导导航效果通过。
- 网易/QQ/汽水/风火轮严格源端播放实例、seek与原子时钟合同仍有具体缺口。旧研究已接收，新增派单若未实际使用工具/生成文件，不计在研实现成果。无新增会话或子代理。



2026-11-09 音乐实车跟进：风火轮10:19后artist_mismatch/候选歧义与汽水共用经验搜词链，已[收据](evidence/car1-music-monitor-20261109.json)。10:28 myMusic使用Media3被旧发现条件漏扫；原厂强映射方案已按用户纠正撤销。主线[音乐UI增量](../../HozonMultiWindow-app-enhance/patches/music-ui-next-20261109/ACCEPTANCE.md)完成小卡隐藏进度、状态移歌词框、Media3/已授权会话发现、实际列表音源管理（原厂只备注），94类生成与104类ABI/汇编通过；未完整出包/上车。汽水及风火轮严格供词继续各自原会话调研，10保持open。

## 目标

2026-11-10 最终发行格式接缝已前置关闭：主线实际用未改的V216最终`canonical_class`及`normalizedSource`重比新鲜汇编回读279类全部相等，无数值比较补充；37条整数const只对齐写法，DEX与封存SR累计仍逐字节同。真实最终签名包尚未生成，收据`FORMAT-STAGE-INDEPENDENT-MAINLINE-CHECK.json`不能替代最终APK核验。当前V216生产冻结14591输入和证据重核仍通过。暂停保词首轮又定位同曲同位置重复暂停回调误清保留文档的可用性缺陷，作者已修订，重新验证及独审接续；不得取未封存源码合包。SR导出器r2独审0/0及主线611载荷/43来源复核已通过，最终配套工具登记，真实SR正样本仍0。QQ r2独立候选1849载荷/11463来源主线核验通过但未独审，不抢入生产。

2026-11-10 现场取证纠错：下段13:00:52的PID/安装路径补采误指定`com.hozonauto.netahome`，不能证明多窗口进程。主线13:48:54改为实际`com.hozonauto.multiwindow`重新只读采集，前后PID27122、挂载SHA匹配V215；两次目标日志均仅60字节缓冲头，没有暂停清词完整事件链。此前独立挂载核验仍有效，旧误采材料保留。收据`patches/post-v216-follow-preflight-20261110/PAUSED-CAR1-TARGET-CORRECTION.json`。

2026-11-10 暂停保词现场与累计组合接续：用户确认车1网易云暂停约5秒后歌词消失。静态发现HistoricalLyricProvider对暂停样本同样施加5000ms新鲜度，observe拒收后close→Session.close→McLyricEngine.disconnect清providerDocument；这与时间吻合，但当前现场缺目标诊断行，尚未证明实车命中路径。独立会话在paused-lyrics-zhayou-research-20261110核对已签V215/V216和保词候选；“吒友爱听”加入按钮消失调研，控制适配仍无实施授权。主线13:00:52只读保存PID/安装路径，13:00:53目标日志仅缓冲头，未控制播放或重启。

QQ guard独审完成但候选不通过：Standards0、Spec1/P2，第二绑定构造时可能误撤销有效首连接。主线实际verify_review.py --sources退出0，核13852审查文件及11433来源，材料完整不等于候选通过；收据QQ-GUARD-INDEPENDENT-REJECTION.json，不接生产。封面与音源跟随累计候选统一34源生成126类、155类组合汇编回读通过，仍待封存及累计独审。SR已形成CAR1-SR-DECISION.md故障/补救决策表及实际车1框架声明补证，根因和像素修复尚未证实；导出器r2交独立复审。整体目标保持开放。

汇总2026-11-06本会话全部尚未实现需求及另一worktree分析建议，逐项核实、确定范围与验收契约，形成可交接的实施路线。地图建立不等于功能实现；关闭决策工单不代表代码或设备验收通过。

## 备注

- 2026-11-09 用户最新优先级为各方歌词适配，先核实诊断，再改代码。车1部署前只读连接并回收两卷共16340780字节F10；当时APK摘要匹配11月8日17:18旧构建，尚非V212，原始日志及离线导出均0条music_diag。旧包DEX无相关标记，V212最终DEX包含连接/元数据/细分匹配/布局/网易可用性标记，见[实际接收收据](evidence/car1-music-boundary-20261109.json)和[分音源支持边界](../../HozonMultiWindow-app-enhance/docs/music-source-support.md)。用户确认安全驻车后，V212于09:35:15.562导入成功；远端AEP与挂载APK摘要均匹配发行件，桌面PID22944→24756。新进程F10已输出11条music_diag（通用7、网易可用性4），0拒绝。当前网易选中、汽水可用，风火轮被系统用户停用（enabled=3）；尚无第三方连接/歌词像素验收。见[上车终态收据](evidence/car1-v212-deployment-20261109.json)。生命周期增量已在歌词两路调查期间完成四输入生产合入及104类组合检查，仍未批准V213发行，优先级降于歌词，不以旧SR日志推断三方失败原因。

- 2026-11-09 歌词主题色快速修复已正式出V2.0.12：高亮句复用歌名当前文字色，其余歌词复用歌手当前文字色，初始化与preDraw同步。完整94类生成、102类SDK/OEM ABI/隔离汇编及累计精确发行合同通过；新theme-next审批、源码b65ff35、冻结a4b8b31已提交，旧media-next审批保留并被取代。唯一build multiwindow-05.33.33-20261109-081722089的构建/最终验包/入口/前后冻结均0；主线重算四件产物、最终取色接线及14580冻结输入通过，见[交付说明](../../HozonMultiWindow-app-enhance/docs/media-v212-package.md)和[evidence/media-v212-release.json](evidence/media-v212-release.json)。首次本地交付时未装车；现车1导入及诊断结果见上条，像素及完整歌词场景未验，工单10及其他长期功能域继续开放。

- 完整需求与验收约束见[多窗口桌面增强整合与长期优化规格](spec.md)。规格可交接不代表待决接口已经确定，也不改变本地图的工单状态或授权边界。

- 2026-11-07 实施授权更新：用户已明确要求先完成长期采集并出包，再继续静态地图工单；implement 要求提交当前 main。已批准本地实现、编译、完整 APK/AEP 核验与本地提交。以下 2026-11-06 的“仅规划/未实现”描述保留为历史，不能覆盖本次授权；设备操作、实际启用、推送与外部发布仍未执行。
- 本轮建立[多会话分工](parallel-20261107/plan.md)及[会话清单](parallel-20261107/threads.json)：主会话独占生产代码、发行和集成；各线只写各自交付目录。账户并发限制后，最新用户调度明确“调度不算，可三路任务进行”，采集出包、歌词和独立验收三线并行，广播/UI及几何/LCC继续排队；不创建子代理或新会话。下列认领表示文件归属，不表示全部会话均运行。

- 建立记录：2026-11-06T22:06:27.187+08:00。主区 E:/muwindown，工程 HozonMultiWindow-app-enhance；本地备份提交 cf6dc7a。源worktree main-b59b4972只读，未提交分析不能通过普通分支merge自动带入。
- 当前基线：Pan 1857发行，产品V1.3.1／增强V2.0.3。最终APK核验、AEP检查、车1导入和基础稳定性、F10落盘、亮屏后的SR发送与F1落盘已有证据；用户反馈按钮正常，已进入长期验证。不重开已闭环事项，不把基础通过写成所有算法、UI、可靠性均通过。
- 主区证据：工程 .work/pan-release-20261106T185718025/final-verification.json、.work/car1-v203-20261106T192201427/car1-result.json、.work/car1-lit-20261106T2009116140800/result.json；历史分析的1804发行和V2.0.2装车状态不得覆盖这些后续事实。
- 本地图仅规划、调查和决策。新构建、设备操作、采集启用、发布、推送不因地图自动获准。没有自动监控或正在采集。
- app-enhance流程优先：Java权威源受控生成smali，宿主逐方法修改，原输入及reference只读，凭据不入库，最终签名APK全DEX核验。不新增或运行单元测试；不降低断言。发现异常先系统化取证。
- 工单在 tickets/；开放且未认领、其Blocked by全部closed者为前沿。认领后再调查。不得因材料未到或未测试直接判失败。
- 来源：另一worktree的《经验交接差异报告-20261105》《最新差异与合并方案-20261106》《验证执行清单-20261106》及experience-gap-analysis三张决策工单。[原字节快照及索引](sources/README.md)已合入；[逐项采纳对账](research/01-source-reconciliation.md)区分旧材料与本轮核验，未复核部分继续待定。
- 本地图不替换既有[功能验证地图](../enhancement-functional-verification/map.md)、[迁移地图](../ep32-multiwindow-migration/map.md)、[增强复盘地图](../aep-enhancement-replay/map.md)，后续核对重复项，避免并行冲突。

## 推进顺序（2026-11-06用户确认调整）

采用“采集先行、静态任务并行、数据分批闭环”，不是工单编号顺序执行。

1. 首先推进[最小数据盘点与长期路线](tickets/08-navigation-data-roadmap.md)的首版部分及[采集交互契约](tickets/09-collection-control.md)：只核查必要字段、时间关联、预算和不遮挡的临时入口，不等待完整原厂UI复刻或融合算法研究。
2. 契约明确后单独进入采集实施与发行阶段：最小采集、四态按钮、持久开关；原则上保持导航线算法和LCC显隐不变。若发现严重稳定性或误导风险，先处理阻塞并记录。
3. 完成最终APK/AEP核验，再按明确授权驻车装车，检查短样本的字段、时间、真实落盘及停止恢复；样本质量合格才开始自然用车积累。地图本身不授权执行这些动作。
4. 数据积累期间并行推进经验对账、换边、原厂开关、广播、构建门禁和歌词材料分析；采集不等待这些事项全部关闭。工作与设备会话仍协调唯一执行者。
5. 分批回收检查质量，按代表场景推进导航线及LCC共存研究，不等全部数据收齐；日志不代替Unity消费或画面证据。

## 已作出的决策

- [确认本会话范围与采集交互边界](tickets/01-confirmed-scope.md)：用户已确认推荐路线及持久采集按钮方案；后续首版已实现并出包，真实交互与样本仍待设备验收。
- [对账并合入另一worktree的有效经验](tickets/02-source-reconciliation.md)：2026-11-06文档对账完成，7份来源保存摘要并逐项路由；旧1804/1411进度不覆盖Pan1857后续证据。关闭不等于算法/视觉/可靠性通过。
- [构建参数化与最终DEX门禁](tickets/03-release-and-smali-gates.md)：2026-11-07本地实现、完整发行及独立静态终审完成；关闭仅指该工单的构建工具与门禁范围，不代表ART、实车或全部功能验收。
- [原厂开关与动态UI方案评估](tickets/06-oem-switch-ui.md)：2026-11-07静态调查与三方案比较完成；当前保持布局并修复图标，完整动态显示另待契约。关闭不代表动态UI已实现或EP32座椅功能已开启。

## 当前推进点（2026-11-09）

- 2026-11-09 V215首句预览已完成生产集成静态检查，独立集成复核中。首轮候选发现前导空行、第三方入口两处遗漏，保留失败审查；修订候选规范/规格复审均0发现。三份Java合入，94功能类生成及104类694方法4778调用真实SDK/OEM检查、隔离汇编通过，9生产输入变化、14572保持。首句时间前中心显示“等待歌词开始”，下一行按普通歌手色预览首个非空歌词；到时间后正常高亮，保留原始时间戳、空行与休止。当前未审批、冻结、出包或装车；车1仍为V213，最新已接收本地包为V214。预览位置、主题切换、切歌残留与暂停/拖回开头仍待驻车验证，严格源端供词和搜索消歧未完成，工单10保持open。证据：HozonMultiWindow-app-enhance/patches/intro-preview-next-20261109/production-verification.json。

- 2026-11-09 V214正式出包及主线独立接收完成：build/final/entry与前后冻结检查均0，构建multiwindow-05.33.33-20261109-143339633；最终11200类、126类源/成品一致、94功能类和9原厂SO检查通过。相对V213只classes3.dex及签名归档变化，两音乐布局保持。主线重算22封存文件、37项证据、14581冻结输入及四制品摘要，收据patches/lyrics-v214-received-20261109/RECEPTION.json。新包尚未装车；只含片头等待和取词失败细分。用户新增首句预览已实现隔离候选，未入本包；候选3类42方法357调用SDK/D8/隔离汇编通过，36继承引用固定SDK解析，独立审查接续中。

- 每次出包需按[易懂交付说明约定](research/22-release-feedback-contract-20261109.md)反馈修复、剩余问题、验证步骤及待办，主线核对实际版本差异后给用户结论。

- 2026-11-09 V214独立生产集成审查通过（规范0/规格0），主线重算14581输入及517项不可变证据一致，审查回执SHA256 b7f1ffeb859892c06222721ae961b5d110ba8612ce8b3db0a738aa5a3c2acc0a。当前release-plan已批准，唯一变动为reviewed标志；审批收据绑定审批前后完整输入，提交后新冻结并交原唯一builder完整出包。真实片头提示像素、完整供词及长期稳定性仍未验。

- 2026-11-09 V214四源集成已完成：片头首句前在歌词框显示“等待歌词开始”，原厂经验供词补齐既有细分失败原因；不生成片头元信息，不放宽曲名/歌手/时长/歧义匹配。94功能类生成、104类693方法4756调用SDK/OEM ABI与隔离汇编通过，17生产输入变化、14564保持；独立候选规范/规格审查各0发现，当前生产集成审查由原builder只读执行。V214仍未审批/冻结/出包/装车，严格原生供词、查询形态及候选数诊断尚未完成。证据：HozonMultiWindow-app-enhance/patches/lyrics-next-20261109/production-verification.json。

- V212之后逐域复核见[静态实施前沿](research/21-static-frontier-20261109.md)。新[空线/ACC边界接收](research/20-unity-empty-boundary-receipt.md)完成165文件及33当前输入核对，原139项保持；7方法与V211规范化一致，不把全零当清空协议或条件越界当实车已发生。前轮网易同实例时钟和Unity NNP属性路由已交付，网易缺源端原子合同、Unity163项交付及前轮165封存已接收，条件静态路由闭合但运行消费未证；当前两路原会话推进汽水严格合同及风火轮3.3.7新版合同。ROADTEST生命周期已按候选审查完成四输入生产集成，104类/679方法/4555调用真实ABI及隔离汇编通过；见[集成记录](../../HozonMultiWindow-app-enhance/patches/lifecycle-next-20261109/ACCEPTANCE.md)。历史V212冻结文件与成品保持，当前生产已进入未审批V213准备态，尚未新冻结、出包或装车；不新会话/代理。

以下为本次接续期间的历史推进快照，V212正式终态以上方备注及接收收据为准。

- 主线按最新用户指令接续调度，核对现有会话终态后恢复三条执行线，不新建聊天或代理。汽水小卡五源已精确合入生产，93类受控生成、98类真实ABI和隔离汇编通过，见[生产接收收据](../../HozonMultiWindow-app-enhance/patches/media-next-20261108/SODA-PRODUCTION-CHECK.json)；下列“生产未合入”为此前候选阶段。网易标记诊断已完成候选编译与ABI/隔离回读，尚待封存接收；制品仓研究和Unity环境消费者继续收尾。统一包预留V2.0.12，发行审批仍为false，尚无新APK/AEP或实车通过；工单10/13及全地图保持开放。

- 主线已[接收第二阶段静态及车2证据](research/17-static-followups-receipt.md)：319项封存检查、1896项Unity合同检查通过；车2标记后来读到1但写入者和卡片/语音恢复仍未证。当前三路接续汽水候选收尾后制品存储调研、网易标记链有界诊断、Unity环境监听器后消费；[下一统一包计划](../../HozonMultiWindow-app-enhance/patches/media-next-20261108/PLAN.md)先合并汽水小卡与网易诊断，不以研究报告重出包。

- 用户新增“分析汽水无歌词、修后并入地图，后续合并一起出包”授权：已交付[汽水小卡修复候选](parallel-20261107/lyrics/soda-card-repair-20261108/RESULT.md)及[统一合并清单](parallel-20261107/lyrics/soda-card-repair-20261108/INTEGRATION.md)。日志确认截图歌曲未通过经验匹配，另4次已取词却停在布局检查；当前582×324布局按可见进度路径仅余80px，旧90px门槛会拒绝。候选仅外部小卡改75px下限，并追加匹配/布局细分诊断和配套导出器；22Java/80类、501方法/2852调用真实ABI、18类隔离汇编回读均通过，5310条真实旧日志导出无损。生产未合入、未出包/安装，23:17边界为非活跃控件保留值，实际修复像素与截图歌曲具体匹配拒绝项仍待验。主线后续按摘要/方法接收五文件，与其他已通过候选串行融合、完整再生成和唯一发行；不恢复/唤醒故障聊天，不单独出歌词包，工单10继续open。

- Unity七目标方法绑定已由主线[接收](research/16-unity-method-binding-receipt.md)，102项当前输入、重定位、原字节和宿主快照检查通过。原几何会话继续新目录定点追踪action分派、Java字段键、ADASSignal搬运与间接目标；07/12保持open，未改原厂SO或几何算法，未将静态入口认定实际消费。

- 用户已授权主线接替调度，按[具体派发](parallel-20261107/mainline-dispatch-20261108/dispatch.json)安排三个现有会话推进网易严格同实例时钟、车2网易选项缺失只读取证、Unity消费者结构化绑定。QQ正式带ID端点保留检查点排队；原三方研究线连续两次复述旧结论无执行，已转交原builder。主线统一接收集成，无新会话/子代理；仅用户指定车2 10.66.10.10:35555允许目标日志/公开包/相关设置只读，未授权安装、切源或写设置。已有编译候选、公开接口和发送返回不当严格供词/消费者完成。

- 最新：V2.0.11已完整发行并由主线接收，构建/最终核验/入口/前后冻结均0；四产物、V210旧成品及14578冻结输入重新核对通过，见[成品说明](../../HozonMultiWindow-app-enhance/docs/diagnostics-v211-package.md)与[收据](evidence/diagnostics-v211-release.json)。下列未启动、等待授权、待发行均为历史；工单13及实车仍开放。调度尚无成功恢复回合，记录已备份，见[恢复取证](../../HozonMultiWindow-app-enhance/docs/coordinator-recovery-status.md)。

- 工单04[日志边界与隔离合同](research/13-logging-isolation-contract.md)已正式接收：两个源与五生成类保持到V210已验证成品和V211冻结，九类隔离场景及判据明确；[接收收据](evidence/logging-contract-20261108/receipt.json)通过。未执行故障场景、性能或实车试验，04保持open，不改本次冻结输入。

- 用户已明确授权主线直接交原builder，V211具体发行任务已发送；原“等待直接派发确认”已解除。后续以实际进程和完整终态记录，不把消息送达当作出包成功。

- V211已准备完成，发行交接遇调度工具协议错误，原builder仍idle、未启动新包；已询问用户是否允许主线直接交原builder。见[交接状态](../../HozonMultiWindow-app-enhance/docs/v211-release-handoff-status.md)。此为会话派发问题，不是代码/门禁失败；保持冻结，不重跑候选或另起构建。

- V2.0.11诊断增量已本地提交287ca0c并冻结7033e17，14578输入复核通过，已向调度交付真实摘要和[唯一发行交接](../../HozonMultiWindow-app-enhance/patches/diagnostics-next-20261108/BUILD-HANDOFF.md)。正在衔接原builder；完整新包及实车尚未计通过。新增[日志读取说明](../../HozonMultiWindow-app-enhance/docs/turn-diagnostics-reading.md)说明各分支记录的证据边界，下方“待冻结”及“候选未合入”均为先前阶段记录。

- V2.0.11[诊断增量](../../HozonMultiWindow-app-enhance/patches/diagnostics-next-20261108/PLAN.md)已统一合入：工单13九宿主16方法、TurnDiagnostics及采集NavCollector/NavSnapshot。92功能类统一生成；组合106类674方法/4547调用真实ABI及隔离组装0错误0未解析。25生产输入变化、14553保持，原音乐/图标/NavLogStore/五日志类不变；正在新冻结与唯一发行交接，尚无V211最终包/实车通过。V210冻结和成品保持，13仍open。
- 工单14首轮研究已交付，主线已[对账现有诊断与缺口](research/15-model-light-diagnostic-overlap.md)：原六FlowLight转向/双闪共享、DRL复用前二，不能无证整组改蓝绿；独立附加灯为研究方向，消费/颜色/视觉仍未定。研究不阻塞V211，灯效功能保持open。

- 新增[车模蓝绿色提示灯可行性研究](tickets/14-model-adas-light-feasibility.md)，现由专用「车模智驾蓝绿灯可行性」会话（01a1bae4-15a6-7811-8a67-d5bc7e401f45）静态核对材质/动画/Unity接缝与真实智驾状态；原广播聊天未执行该新研究，已替换归属。必须保留全部原厂灯效，尤其琥珀色流水。颜色映射、位置与常亮方式待设计。研究不改生产、不接管13、不因研究重出V2.0.10；如需诊断由主线统一合入下一包。
- 工单13[逐段被动诊断候选已可审](../../HozonMultiWindow-app-enhance/patches/turn-diagnostics-20261108/RESULT.md)：11属性40阶段、九宿主16方法，Java/D8/真实ABI/隔离汇编和完整13类回读通过。原有订阅、注册、属性表、门控、切卡与桥调用只增观察；异步切卡身份明确unknown，不把时间邻近冒充因果。首轮DEX字节差异失败及类型列表重排精确解释均保留。生产和V2.0.10保持，未合入、出新包或装车，13保持open；下一步顺序审查已封存的采集worker诊断候选。

- V2.0.10完整包已于18:55:55完成：build ID `multiwindow-05.33.33-20261108-184140876`，构建/独立最终核验/入口/前后freeze均0，四件成品摘要一致。见[交付入口与范围](../../HozonMultiWindow-app-enhance/docs/media-v210-package.md)。包含＋、持久诊断、三方条件会话连接和经验卡内歌词；88功能类进入最终APK，原厂SO/身份及历史成品保持。源码31c6941、冻结2f8d063；runtimeVerified=false，未由本线安装，本包实车仍待验。全地图、严格源端供词和工单10/13继续open。

- V2.0.10集成记录：按用户“目前已实现全部功能合一包”要求，已合入＋音源管理、分层能力、持久音乐诊断/离线导出，以及第三方真实会话经验搜词到卡片、已有授权下的唯一同包系统会话兼容连接。三方最终9改2新Java精确接收，旧plus-only未启动发行且审批作废留档。完整88功能类统一生成、5日志类同字节复验通过；组合95类626方法真实ABI/隔离汇编通过，原九采集/图标类不变。导出器31 stage/26 reason与车端一致。见[本包验收](../../HozonMultiWindow-app-enhance/patches/mainline-media-next-20261108/ACCEPTANCE.md)、[生产收据](../../HozonMultiWindow-app-enhance/patches/mainline-media-next-20261108/production-verification.json)及[唯一出包交接](../../HozonMultiWindow-app-enhance/patches/mainline-media-next-20261108/BUILD-HANDOFF.md)。最终APK/AEP现已通过，本包实车尚未验；后续官方接入调研不阻塞此包，不纳入新SDK。
- V2.0.9的1718完整入口、最终核验及前后freeze均0；运行APK摘要与成品一致，两张网易卡内三行图已取得。用户确认首次无操作等待后自行显词，早期因果日志缺失；最新要求先放下偶发空白，后续复现再查。V2.0.10三方条件连接和经验供词已合入，汽水授权/唯一会话、像素与严格源端供词仍未验或缺合同，工单10/13保持open。
- 后续排查先核实目标边界是否已有有效诊断；缺少音乐连接/供词/绘制等日志时，先补有界诊断并阶段出包，不反复回收无关历史日志或无证据推断根因。新增候选应包含对应诊断接线；日志有无不能替代实际能力与像素验收。

- 用户要求统一主工程并先交阶段包：在 `HozonMultiWindow-app-enhance` 实际合入原经验供词、四布局及第三方音源候选，统一预留V2.0.8。生产22Java/62生成类、9宿主53方法（11共同方法语义合并），真实ABI与隔离汇编通过；2676资源条目中仅两布局变化，原9采集/图标生成类、G05/故障卡及其他14429既有文件保持。见[主工程阶段合入](../../HozonMultiWindow-app-enhance/patches/mainline-lyrics-20261108/PLAN.md)和[实测边界](../../HozonMultiWindow-app-enhance/patches/mainline-lyrics-20261108/ACCEPTANCE.md)。完整发行/新包装车尚未完成；严格11源保留候选，未知Sampler不阻塞已授权经验包；“＋添加已安装音源”另待增量。V2.0.7已有车端挂载摘要证据，旧“最新仅V2.0.3”属历史。工单10/13继续open。

- 工单10继续严格原生路线：新增[网易 Session 接收与同实例重发候选](../../HozonMultiWindow-app-enhance/patches/native-lyrics-first/integration/NETEASE-SESSION-CONTRACT.md)，桌面十一Java/50类、播放器五类/四宿主七方法完成候选编译/ABI/隔离汇编。已实现事件接收、身份/签名校验、条件绑定、失效/销毁关闭和缓存重发；真实user/token选择、源端同实例状态/位置及生产注册仍缺，没有严格新包或运行通过结论。沿用三路文件归属，不更改协调目录待投递状态，不新建/唤醒其他会话。

- 用户新增自然转弯无提示反馈，确认侧视画面、盲区声光告警、车模周边提示三类都查。新增[工单13](tickets/13-turn-blindspot-paths.md)及[分支调查](research/14-turn-blindspot-paths.md)：从四个 APK 新提取相关 DEX，对比26类、当前387方法；LCA分支条件可达，但显示门控在实时切卡前，另有故障卡优先条件，均来自原厂。V2.0.7在本范围与V2.0.6一致；没有实际事件证据，不能认定此次根因或运行通过。旧 `.work/ref-decoded` 在本范围3类8方法不同于原APK，不作纯OEM基线。13保持open，本轮没有设备操作或生产代码修改。

- 严格歌词主线新增[共用集成候选](../../HozonMultiWindow-app-enhance/patches/native-lyrics-first/integration/README.md)和[网易请求源头补丁](../../HozonMultiWindow-app-enhance/patches/native-lyrics-first/netease/README.md)：共用35类、网易五类及各宿主精确方法编译/ABI/隔离汇编通过，未接生产。QQ候选已交付，共用包装接缝已合并；两源仍缺可信播放实例的状态/位置及合法端点，10保持open。[独立经验试用V2.0.7](../../HozonMultiWindow-app-enhance/docs/historical-lyrics-v207-package.md)已在另一副本构建并完成该线离线验收；主线复核入口终态及成品摘要，仍可能串词、未实车验收，不与严格主线混称。

- 用户已确认歌词保持严格防串词，并授权连接指定车机调查网易、QQ、汽水、风火轮。已完成[四音源及原车媒体服务取证](research/12-lyrics-device-interfaces.md)：五包验签、十六DEX定点分析、二十一份方法原字节证据；QQ带ID查询入口与权限检查已定位，网易/风火轮发布前的身份重新绑定缺口已定位，汽水当前仅确认可选标题替换路径。随后设备断连，远端摘要复核未完成；没有安装、启用采集或播放操作。10继续open，生产与V2.0.6保持；下方“未设备操作”描述为此前阶段状态。

- 当前可交付为[V2.0.6采集包](../../HozonMultiWindow-app-enhance/docs/collection-v206-package.md)，build132746239完整入口13:45:46正常exit0；主线及[独立最终验收](evidence/g05-v206-independent.json)完成。G05仅一方法三指令、其他11114类语义保持，旧九生成类及载荷不变；主线规范/规格增量均0项问题。可安排首次驻车设备验收，真实入口、样本、停止与持久化未验，08/09保持open；其余静态工单不阻塞此包交付。

- V2.0.4的1119采集版与V2.0.5的1223图标版保留各自构建和独立静态验收通过事实；旧包含G05，已由1327新包替代。V2.0.5仅修复ADAS恢复初图和保存入口后的四按钮图标同步，[独立摘要](evidence/ui-v205-independent.json)确认一新增类、两宿主六方法、旧八采集类保持。1034更早候选已被配额修复替代，不上车。
- 几何/LCC恢复后完整调查已交付，155文件与72链接封存、28类281方法绑定冻结1119包，见[正式集成](research/11-geometry-lcc-integration.md)。G01—G04/G06—G09及坐标、Unity消费者合同继续保留；100组合仅为公式枚举，蓝线/光圈/色带共存未验，07/11/12保持open。G05单独闭环，不扩成算法修复。
- 广播/UI[调查](research/08-broadcast-ui-integration.md)完成八命令、六槽和三方案评估，06仅调查closed；05仍缺真实ROM权限、合法工具与换边消费者证据，未应用DUMP候选或关闭换边。完整动态UI尚未实施。
- 歌词候选的[主线复核](research/05-lyrics-integration-review.md)完成：OEM歌词/进度无曲目身份和事件顺序；后续已按用户严格路线取得四应用真实安装基线和上游缺口。外部供词权限/传输及源头补齐仍待实施，暂不接入生产，10保持open。来源文档漂移及原校验失败保留。
- 12:35左右的平台拦截已在用户明确授权后于原会话恢复，几何调查与V2.0.5独立终审均已完成；[阶段记录](research/09-interrupted-static-status.md)保留历史，不再作为当前阻塞。V2.0.6独立封存成功后的429限流不改变已落盘终态。无新增会话、单元测试或设备操作。
- 采集保持独立开关、四态、持久意愿、停止屏障和有界本地JSONL；首次关闭，近期有效样本真正落盘才“进行中”。5×10MB峰值约49分钟，3天仅追加时年龄上限，须分批回收。valid及发送返回都不能证明Unity画面；本轮未装车或实际启用。

### 2026-11-06 历史推进点

- 08首版已有[字段、时间关联和分批质量方案](research/02-collection-data-contract.md)；本轮只读核对最终APK三个DEX及当前10类221方法，证据见[evidence/collection-baseline.json](evidence/collection-baseline.json)。完整长期研究继续open。
- 09已有[四态、持久化、停止屏障、预算及临时入口草案](research/03-collection-control-contract.md)，等待预算与位置决定；建议参数不作为用户已确认或实测通过。现有F1不改，新采集尚未实现或启动。
- 下一步：定09首版预算和入口后进入独立采集代码切片；不等待06完整动态UI、08融合研究或10歌词材料。最终APK/AEP、装车与短样本按独立范围依次取证。
- 本轮用户显式调用implement要求提交到当前分支；这覆盖旧记录的“未获提交授权”时间快照。仅提交本轮文档/证据，不构成远端推送、构建、设备或发布授权。

## 尚未明确

- 长期导航线效果可能暴露新的场景差异；算法候选和量化阈值须等数据契约清楚后再细分，不能先承诺融合效果。
- 歌词历史材料已提供，当前音源清单为网易、QQ、USB、蓝牙，新增汽水和风火轮；严格防串词路线已确认。现存来源缺口、供词权限和实际运行证据继续逐项补齐。
- 车模、音频胶囊、VIN迈速界面的材料和产品范围不足，仅保留后续需求线索；VIN激活不代表迈速界面。native改动不预设必要性；原厂SO保持，待证据与单独范围决策。

## 范围之外

- 车辆转向、制动控制，注入或伪造ADAS状态；为了凑验收制造驾驶场景。
- 未授权设备故障注入、磁盘写满、删除历史日志、触发座椅折叠或其他车辆动作。
- 读取其他应用私有缓存、绕过权限、自动上传数据或使用未经确认许可的歌词接口。
- 仅为合入报告重复出包装车，远端推送和未经批准发布。

2026-11-09 用户进一步明确：原厂不要强映射，加入状态以桌面实际列表为准，原厂仅备注、各项可增减。前述喜马拉雅包映射/云听强制保留方案已撤销，旧23输入收据封存为superseded-for-actual-membership。改为实际iconList判断，原厂/应用独立展示，OEM明确增减持久化，移除不被默认补回；当前新生成和组合核验记录见music-ui-next-20261109。（阶段性限制，现已取消：列表可清空，空状态和单项宿主支持已补齐。）未出包/未上车。

2026-11-09 实际音源目录规则修订：以桌面iconList判定加入，原厂只作备注，不按包名映射。十二Java及SoundIconViewHelper精确方法处理0/1项、7/9保留、空目录无QQ回填、8号能力变化；小卡进度与歌词几何独立。94功能类生成、104组合类真实ABI及隔离组装通过，38生产输入变更；历史收据保留，独立复审跟进中，未完整出包/上车，工单10仍open。证据：HozonMultiWindow-app-enhance/patches/music-ui-next-20261109/production-verification.json。

2026-11-09 V213音乐UI/实际列表增量独立复审完成，Standards/Spec均0未关闭阻碍。主线已执行批准门禁，REVIEW-RECEIPT.json绑定当前输入，准备提交、冻结并交唯一原builder完整构建；汽水/FHL严格原生供词未完成，经验消歧方案已另派原会话，工单10不关闭。

2026-11-09 V213唯一完整出包生成APK/AEP，但最终发行检查RoadTestReceiver类规范化失败（build0/final1），暂不可交付。真实差异仅字段声明顺序，13方法/10字段定义相同且DEX无encoded初值；失败证据保留music-ui-next-20261109-build。仅验证器两脚本修正候选在verify-fields-v213-20261109，126实际类对照通过，待独立审查和verification-only冻结后续验同成品；未改应用、未上车、未重构建。

2026-11-09 V213同成品完整续验已通过：唯一build_release.py --verify-existing-audit入口exit0、finalVerification0，未重构建；原build0/final1失败审计保留。三DEX共11200类、126类源/成品一致，94特性类、25实际变化类、9原厂SO和身份兼容检查通过。主线重算接收封印及APK/AEP摘要一致，接收证据patches/music-ui-next-20261109-reverified/。V213可供交付，尚未装车；汽水/FHL严格原生供词与搜索消歧生产实现不包含，工单10保持open。

2026-11-09 13:04:11.490 +08:00 车1 V2.0.13 已由唯一builder按用户明确授权导入成功：唯一广播1次，包信息、解密、完整性及挂载摘要通过，APK为a1bd11c9039167078ae4c09f777e8dbb61385c625a8b5079247d0dbd9f8cda2a。部署流程自身于13:04:11.633启动新桌面PID27321，旧PID4721此前歌词循环诊断属于V212；后续按新进程独立分析。13:06:10短窗口PID保持，无目标FATAL/ANR/crash记录；不代表长期稳定、歌词缺失或布局已验收。原激活凭据沿用，无额外重启、改播放/设置、清数据、整机重启或远端发布。主线核验部署回执seal通过，证据patches/car1-v213-deployment-20261109T125632617/。

2026-11-09 V215首句预览已完成独立生产集成复核（规范/规格0项），主线重算14581输入、653证据及124封存文件一致；审批后提交e86ff20，冻结提交b8ceb16，冻结前检通过并已交原唯一builder完整出包。当前尚未取得最终APK/AEP成功终态，未装车。三项实车问题继续按progress-v213-followup的userCarFeedbackQueue推进，不包含在本次首句预览冻结范围。审批前误覆写已绑定准备收据被门禁拒绝，原收据按历史及封存摘要精确恢复，失败记录保留APPROVAL-ATTEMPTS.json。

2026-11-09 17:16 V215唯一完整发行与封存完成，主线重算四成品/40证据/24封存文件/14581输入/658冻结证据通过。最新本地成品为V215，车1最后可证仍V213，未自动装车。详情见工程docs/lyrics-intro-v215-package.md；源跟随研发与搜词诊断独审已新开独立会话并实际执行，用户授权覆盖此前no-new-threads阶段约束。整体目标仍未完成。

2026-11-09 后续候选接收：搜词诊断独审检出无效v4记录污染旧拒收统计的SPEC-01/P2，主线仅修离线导出器并提交cc439e5；独立复审Standards/Spec均0项未关闭问题。两卷真实日志1840条回放，四旧输出逐字节一致；真实v4运行样本仍缺。主线重算272项审查绑定证据，并核对14581生产输入仍为V215冻结；四Java＋修复导出器、SourceBar候选合计六个目标已正式接收，尚未生产合入或新出包，见工程patches/music-followup-reception-20261109/RECEPTION.json。音源自动跟随的OEM权限及同包token替换两项预审问题已由作者修订，显示恢复和导出边界仍在补查。原“原经验歌词试用包”会话专职发行；另开“主流音乐严格供词接缝落地”开发会话优先继续汽水/风火轮源端身份与时钟接缝，不把匿名信息或诊断当作严格适配完成。导航输出归属核查同步进行，07/08/09/10/12等工单保持open。
