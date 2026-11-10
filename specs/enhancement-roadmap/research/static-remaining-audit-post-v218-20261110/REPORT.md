# V218 后十四域静态剩余审计

日期：2026-11-10，Asia/Shanghai。只读研究；唯一写入位置为本目录。引用 `ID:L行号` 的固定快照、完整路径和 SHA256 见 [REFERENCES.md](<E:/muwindown/specs/enhancement-roadmap/research/static-remaining-audit-post-v218-20261110/REFERENCES.md:1>)；全部实际选用来源见 SOURCE-MANIFEST.json。

## 判断

本轮没有确认一个同时满足「现有需求已明确、所需输入/权限/消费者合同充分、尚未实现、可按当前授权做成产品补丁」的剩余小切片。这个结论限定于下表和本轮实际选定来源，不是证明整个产品没有缺陷，也不是取消开放目标。仍有可继续的定点研究、已分派的发行审查以及需要获准运行证据的工作。

与旧审计相比，A 导航质量 CLI、B 日志隔离证据工具都已经正式接收，不再列为待开发或重新派发。V217 已本地完整发行；音源跟随、封面同曲刷新、暂停保词 r3、SR 生命周期诊断已有成品。V218 的位置观察 r2 已应用生产并完成静态验证，最终独立复核仍在主线执行，尚不能写成 V218 最终发行或 SR 修复。依据：A:L2–26，B:L2–37，V217:L2–50，MAP:L13，DISPATCH:L7–13。

这次额外追到三类容易被旧“缺材料”描述掩盖的事实：

- 汽水确有 playSessionId，风火轮确有 period/window sequence，当前外部播放器路由也确有真实 MediaController token；缺口是它们与原请求、物理接受实例、逐次 seek 完成及用户/撤销的关系，没有把这些值说成不存在。
- Unity 的对象引用、JNI 保活、队列、listener 最新缓存及延迟逐字段/数组复制的静态链已经闭合；运行中究竟读到哪一代值仍没有观测。
- ROADTEST 的生命周期补丁已在当前代码，权限兼容与换边的未知外部消费者没有随之闭合。

## 当前基线与本轮核验

V217 正式接收记录给出唯一完整构建、最终签名 APK/AEP 与冻结前后检查均退出 0，APK SHA256 为 `0a3ee23328cb69f65fd0c3fb18f7f12bc759c2d58374333200f8c98c6313b7f2`，未装车/发布。V218 的生产验证原文件 SHA256 为 `d00ace1a5153ec31b46e6b52ea8393fdbe9bdf2953c91a4565907d81554060e3`，35 Java/136 功能类、287 组合类、21 输入变化是主线已执行结果；本轮只读有界提取，未重跑生成/构建/审查。选定字段原值见 V218-RECEIPT-EXTRACT.json。V217:L23–50；MAP:L13。

实际做了两项新的当前源码核对：

1. F1/F10 两份权威 Java 的 SHA256 与正式日志合同接收记录相同，见 LOGGER-CURRENT-COMPARISON.json。没有重新编译或重验五个生成类，也未执行隔离场景。
2. 输出归属涉及的 7 个类、43 个选定方法，与已有固定 V215 源码快照做同格式对照：41 个去空白/整行注释/debug 指令后相同；2 个桥方法增加被动 SR 观察。保留寄存器、数值、标签及全部业务指令。完整差异见 OWNERSHIP-CURRENT-SOURCE-DIFF.txt；两处新增没有创建输出快照或更换传输对象。

最先把 V215 最终 DEX 回读文本与源 smali 比较，43 个都存在格式差异，其中含 `.registers/.locals` 和标签命名；不能据此称 43 个语义变化。该原比较保留在 OWNERSHIP-CURRENT-COMPARISON.json/OWNERSHIP-CURRENT-DIFF.txt，后续采用有既存来源绑定的 V215 源码作同格式对照。此举只改本轮调查比较对象，未放宽任何产品验证器，亦未把源码文本对照宣称最终 DEX 等价。

研究期间 map/分工表新增主线接收事实。原快照保留，更新快照另存，SOURCE-MANIFEST.json 的 previousSnapshots 可追溯。新 SR 接收明确：15:36 标准 Java 几何与合成位置失配；18:54 则父卡片本身 left=-582，Java 与合成位置一致离屏；新样本不证明旧触发、持续或恢复。原始 UTC10:54 对应北京时间18:54，不采用早先19:54口述。FRESH:L17–24。

## 十四域要求 → 可核产物 → 剩余工作

下表的“无新增就绪补丁”不等于域关闭；01/02/03/06 仅按工单原定范围关闭，其余工单仍开放。

| 域 | 要求与当前可核产物 | 仍需完成的工作与下一证据 | 本轮静态产品补丁判断 |
| --- | --- | --- | --- |
| 01 范围/采集交互 | 已确认严格防串词、多音源分级、合法广播保持、几何不猜改；独立 F1、默认关、透明可见四态、持久意愿、本地有界。范围决定已 closed。T01:L15–23 | 各功能按本行约束验收；不把范围 closed 或早期 Implementation:not-started 当最新实现总状态。 | 决策已完成；没有新范围补丁。 |
| 02 来源对账 | 三报告、地图/工单已归档，逐建议去留及路由完成；关闭仅代表文档对账。T02:L22–28；SOURCEDECISION | 保留旧截止时间与后续证据，不重开已验日志/状态/基础装车。业务剩余在各域继续。 | 无需重复对账或伪称 merge。 |
| 03 发行/DEX 门禁 | 显式 release-plan、精确变化/方法白名单、Java 全闭包、旧快照保护、最终全 DEX/非 DEX、原厂 SO/身份、签名/AEP 门禁已实施。V217 正式成品接收；V218 静态集成已过。T03:L22–30；RELEASETOOLS:L7–18；V217:L23–50 | 主线已分派 V218 最终独审，后续批准/新冻结/唯一完整发行按主线门禁；ART、反射和功能运行并非静态保证。DISPATCH:L7–13 | 没有发现新的门禁实现缺陷；不重复构建或接管正在执行的复核。 |
| 04 日志可靠性 | 九类隔离合同已接收；当前两 Java 与合同 receipt 同 SHA；B r2 已独审接收，11 次离线 CLI、B-SPEC-001 静态关闭。T04:L13–29；B:L2–37 | UTF-8边界、冲突/回拨、锁、故障恢复、路径竞态、同步 I/O 等真实隔离运行与时延材料；性能阈值尚未知。0 次隔离运行/0 计时样本，不能靠工具通过代替。 | A/B 后不再造验收工具；无实测阈值/新缺陷依据，不猜改 writer、fsync 或路径策略。 |
| 05 广播/换边 | 八命令/副作用及调用入口矩阵已完成；当前 receiver 有保存、同 Activity 释放、注销、旧实例屏障；注册仍为两参。T05:L22–36；RECEIVER:L193–261、L576–609；ACTIVITY:L3657 | 真实 ROM/API/安装 UID、合法工具包/签名/grants 和 shell/按钮兼容合同；setBounds 外部消费者、两向变化及复原。DUMP 只是候选，换边仍未验证。 | 生命周期已做；权限和换边输入仍不充分，不能套 DUMP、删入口或仅加 action 白名单声称鉴权。 |
| 06 OEM 开关/动态 UI | 静态六槽、第五座椅 EP36 门控、当前第五 ADAS、自定义按钮与内容层关系及三方案比较完成。调查 closed；图标一致性已有实现。T06:L19–27 | 若另行决定动态 UI，先定独立小容器的显隐、触摸禁用/竞争、动画中断、布局/车型/生命周期；实车命中与像素仍待。 | 只调查的范围不能自动变开发；独立容器是建议，不是已批准效果。 |
| 07 几何/Unity 合同 | 历史缺陷与 G05 已归因，G05 防护正式发行；35字段/64点外壳、坐标搬运`(-n_y,n_z,n_x)`、M0/M15 OEM分支、NNP属性条件路由及输出引用链均有接收证据。T07:L15–35；ENVRECEIPT:L3–9；EMPTY:L3–9；NNPROUTE:L44–57 | 物理单位/来源坐标、C0意义、有效长度/分段/缺口、NaN/Inf、断流和可靠清空；实际消费者/对象所有权/像素。全零64不是已知清空合同。 | 保留算法边界；没有足以据此改坐标/长度/零值/NaN或SO的合同。当前43方法核对未发现新增所有权隔离。 |
| 08 导航数据路线 | 采集首版已实施；1 Hz、16 KiB、4队列、5×10MB工程预算、显式非原子与无ACK；真实有界尾片43样本/最新会话19中5valid、13overlap已有证据；A已接收。T08:L31–41；A:L2–26；QUALITY；NAVSNAP:L138–154 | 源时间单位/质量、车速与转向角的有效性/语义、可用导航状态、自然场景与全行程代表性、输入/实际消费/画面关联，再决定候选融合。尾片比率不是整程质量。 | 无可据当前数据完成的融合或调度补丁；不能放宽overlap/valid制造通过。A不重做。 |
| 09 持久采集控制 | 四态/持久意愿/重启等待、保存失败、generation/停止屏障、可见入口与有界写入已实施；V213已有enabled_intent、约309秒增量、五卷限额及seq949→950自然续卷。T09:L34–44 | 首次/关闭/重启、实际按钮遮挡命中、停止无后写、第六卷淘汰、年龄清理/低空间恢复及长期负载尚未完整验收。50MB峰值约49分钟，不是三天连续容量。 | 核心静态实现已存在；运行缺证不能重写入口/扩大预算或重复A。 |
| 10 歌词/多音源 | 当前经验词/小卡/诊断/列表/首句预览已有后续发行；V217跟随/封面/暂停保词；严格protocol、QQ guard r2及四音源源端研究在隔离候选。V217:L35–48；T10:L34–50；STRICT:L5–21；QQREVIEW | 严格Owner/真实user-token/业务授权；源实际接受occurrence、原歌词request、原seek完成与同次clock传播；当前版本接合。实际跟随、暂停恢复/切歌、颜色布局/偶发空白待运行。第三方循环/收藏含吒友仅研究。 | 不能将已审guard直接注册，也不把经验词升级严格供词；详见下节。循环/收藏不属已授权开发。 |
| 11 状态/画面证据 | raw→normalized、暂停3、100组合公式与静态矩阵已交付；按钮反馈只覆盖已见范围。当前采集仍input_atomic=false、unity_ack=null/rendered=unknown。T11:L14–24；NAVSNAP:L138–154 | NNP激活/暂停/退出，LCC选项/命名、ADAS常显、切页、关闭恢复与旧色带的实际组合/消费/画面；未自然出现记未覆盖。 | 静态公式/诊断已存在；没有消费者回执合同可直接补成运行通过。 |
| 12 LCC 原厂效果共存 | PILOT/NNP区分、Reset/RemoveColor、对象/属性条件路由、空线/ACC归因及引用链已接收。T12:L15–26、L38；EMPTY:L5–9；NNPROUTE:L44–57 | 原蓝线/车身光圈/NNP色带各自实际场景对象、优先级/材质恢复/renderer清理与共存像素；关闭owner不代表清buffer。 | 不改SO或猜复用/重置协议；07输出归属也不能只靠发送日志修复。 |
| 13 转弯/盲区/侧视 | LCA条件链已对账；11属性/40阶段被动诊断已随V211发行，V213上车，后续保留；声音/侧视/桌面提示独立。T13:L20–38；TURN:L20–39 | 正确运行基线、自然事件、订阅/注册/门控/异步切卡身份、Unity消费者与声音/侧视/像素；当前无同场景闭环，不能沿用“尚未装诊断包”。 | 没有新根因或触发合同可做恢复补丁；不重复诊断实现、不由转弯动作推定LCA告警。 |
| 14 智驾蓝绿小灯 | 两套EP32六FlowLight转向/双闪共享、DRL复用前二；真实状态与增强override已区分；首轮研究及诊断复用对账完成。T14:L10–18；LAMPS:L7–11、L57–71 | 保留全部OEM琥珀流水；色态映射/位置/常亮方式、独立消费者/模型挂点/材质动画所有权和真实像素仍缺。原始来源/代次诊断建议也未自动获准。 | 明确研究范围；不能改整组材质、发未知Unity字段或把独立小灯建议当产品决定。 |

## 严格歌词：为什么不是“把 Owner 接上”即可

当前生产 `LyricProtocol` 是本地/UI线程协议，connect/submit 校验版本、Track 对象、序号、时间单位/年龄；它没有注册导出的传输端点，也没有提供源端原子身份。`NativeLyricAdapter.start` 接收宿主Track而不授予上游权限。当前引擎持有并启动的是 HistoricalLyricProvider；`SelectionGuard.permitsStrictLyrics` 恒 false，Stamp 只有 key/UI号/选择与连接代次。LYRICPROTO:L8–14、L34–70；ENGINE:L35–37、L558–565；SELECTION:L9–17、L66–68。不能因为协议类已存在便称严格provider已在生产。

QQ guard r2 的真实进展是本地主体一致性、显式Owner记录、同步撤销和第二次绑定隔离；独审仅对固定V215候选通过，不对当前V218接合放行。Owner接口要求当前同一记录保持权威事实，任何holder/source/user/token/选择或连接变化换记录、同步通知，旧记录永不恢复。候选只有接口/消费者，真实Owner实现仍未提供。QQCONTRACT:L7–34、L44–54；QQOWNER:L19–51；QQREVIEW 的 sourceBoundary/missingContracts。

本轮专门复核当前 V217/V218 跟随后的变化，避免复述“宿主完全没有token”：

- OEM `source5=oem:qq` 仍是空包/服务/签名的OEM目录项；OEM通知携带controller/sink/id/root，经实际目录与当前mode核验后更新OEM信息，没有发出该user的具体MediaSession.Token。`followOem`不会创建Browser。CATALOG:L24–30、L59–61；RUNTIME:L183–207、L233–238、L314–320。
- app独立路由不同：`followPublic`确实保存实际token，Browser绑定实际controller；显式Browser路线从所选服务取token，销毁/失效有close。RUNTIME:L292–309、L351–365；BROWSER:L51、L68–115、L214–225。这是可继续设计app-only Owner的输入，不能抹掉。
- 但现有业务将包可见UID/签名、选中Stamp、controller token分散保存，未输出满足QQ合同的「holder、真实调用进程用户、该用户具体token、两个代次」权威记录，也没有Owner要求的同步多订阅者撤销发布。SourceAvailability只使用Context的查询用户；Qq guard另行强制实际Process.myUid与Context/服务UID一致。AVAILABILITY:L15–26、L48–67；QQCONTRACT:L15–32。仅在读current时用包名、最近活跃会话、当前Stamp或一个新对象拼记录，均不是上述合同。

因此可把“app-only真实token的用户归属和撤销发布接缝”作为下一定点设计研究，不能在此次材料中宣称已具备完整Owner并注册QQ连接。若未来确认仅app路线可实现，应单列局部进度并保持OEM source5目标开放，不能以只接app路线关闭多音源严格要求。QQ业务授权仍由真实callingUid、QQ策略/正常业务入口决定；signer、exported、descriptor、bind成功都不授予取词许可，`OpenIDAuthController.r`基础分支实际只打印缓存。STRICT:L9–11；PROPAGATION:L17–18。

源端合同也未被后续发现补齐：

| 音源 | 已有正面证据 | 仍缺的具体保证 |
| --- | --- | --- |
| 网易 | 已核61条JNI/Java声明；有条件Sampler、Session接收/重发及诊断候选 | native实际接受源/预取转活动的不可复用实例；原seek接受/覆盖/完成身份；同一owner/锁下的identity/state/position/speed/单调clock/observationSeq；合法真实端点。两getter/Java锁不可补native原子性。NCM:L5–15；NCMRECEIPT:L3–18 |
| 汽水 | requestInfo真实来自队列响应上下文；后来找到队列变更playSessionId UUID | SINGLE循环stop→play不保证新UUID；旧歌词任务未贯穿原instance/request；匿名seek完成不能贴当前UUID；状态/位置/clock仍分读。PROPAGATION:L7–11 |
| 风火轮3.3.7 | Java原队列Bundle可回读；Media3真实period/window序号和进度写者存在 | URI→MediaItem不带原envelope；同index transition被RNTP gate压掉，默认PositionInfo处理空；序号有复用且未贯穿原歌词任务，Promise/累计ack不是逐seek完成，t/s/t不构成整体原子采样。PROPAGATION:L12–16；STRICT:L8 |
| QQ | 已有真实Binder连接/guard候选、带ID业务链和正常鉴权静态证据 | 真实Owner/用户token/同步撤销、当前V218接合、真实业务授权，以及原occurrence/request/seek/atomic clock。QQCONTRACT:L44–54；QQREVIEW missingContracts |

## 输出所有权和 Unity 消费：当前差异没有补出原子帧

已有独立报告从Java共享对象、后台Runnable、JNI GlobalRef、ENVIRONMENT_DATA普通队列、LateUpdate、listener最新cache，追到35字段分别Get和三数组实际复制。GlobalRef保活对象；在延迟Get区间才复制数组；不是发送时冻结帧。当前 `SrUnityHelper.sendSRData`、EnvironmentData全部31方法、task/bridge初始化及envelope选定方法仍与固定源对照相同；桥两处新增只记录request/boundary。OWNERREPORT:L21–31；OWNERSHIP-CURRENT-SOURCE-COMPARISON.json。

NavSnapshot.output当前仍先取得三数组引用、逐点转文、再记outputMs，valid要求sourceAdvanced/input/output/send/worker且无overlap，并明确input_atomic=false、unity_ack=null。NAVSNAP:L111–154。即使worker不重叠，前一帧排队引用也可能在后一帧覆写后才被Unity读；这只是静态允许时序，尚未在车上观测。OWNERREPORT:L33–43。

发送前clone缺全写者共同排斥；只clone三数组遗漏其余32字段；每帧new对象仍共享静态几何/历史；锁clone方不约束OEM写者；全局串行调度又超出当前不改OEM时序边界。完整方案还需清空协议、队列保留内存/拷贝时间预算。已有诊断设计要求不改SO的被动native能力，覆盖真实Get起止/jobject/复制值并联系Java写者；attach/JVMTI/debugger能力与权限尚未确认。本轮不重做native分析/构建，不用Java多记几条日志冒充消费者观测。OWNERREPORT:L41–49。

07/08/11/12后续可推进的输入是消费者可观测能力/ABI和真实所有权，而不是再次证明sendReturned、放宽valid或猜零值清空。NNP属性路由本身已静态闭合，不能继续把“查0x21400844路由”当尚无成果的重复任务。NNPROUTE:L44–57。

## 广播与研究范围的实施闸门

ROADTEST当前在ssInit确实用两参Context.registerReceiver；ssRelease先按Activity归属清owner/receiver再注销；onReceive仅接受当前receiver实例。RECEIVER:L201–235、L576–583。生命周期屏障解决旧实例归属，不构成发送者认证。合法内部按钮、shell和历史外部工具的实际权限集合未齐，现有DUMP候选无法静态证明全兼容。两条swap状态分支仍同样发setBounds(level=3)，本地布尔值不能确定外部语义或双向恢复。T05:L23–30；BROADCAST:L74–78。故没有可据现合同落地的权限/换边行为补丁。

06明确“先评估，再决定”，关闭仅指调查；14明确只研究并保留全部原厂灯效，颜色/状态/位置/消费者尚未决定。已有灯效诊断建议包含尚未补齐的来源/代次和用户可停合同，不能因为Java可插日志就自动称实施就绪或再出包。T06:L14–27；T14:L10–18；LAMPOVERLAP:L7–16。第三方循环/收藏含吒友同样只有调研授权；当前隐藏入口是适配层范围，不能等同软件不支持，更不能自行添加可点击按钮。MUSICCONTROL:L7–38。

## 下一工作与停止条件

本轮不提出产品实现工单；也不重复提A/B工具。以下是仍有价值的后续研究/证据输入，均保持原目标，不改变主线已有唯一归属：

| 待补输入 | 最小下一成果 | 何时才足以转产品工单 |
| --- | --- | --- |
| QQ真实Owner | 定点核当前app所选controller/token的实际用户归属来源、OEM source5真正session拥有者；列出bind/reconnect/detach/remove/session-destroy的同步撤销写者与多订阅者合同。先使用现有材料，不以当前活跃列表第一项或PM查询替代。 | 能从实际拥有者创建不可复活记录、立即撤销，并分别说明app/OEM覆盖；再与QQ正常业务授权及当前版本接合分别验收。缺失时保留unknown，不注册。 |
| 源端严格clock/request | 源owner源码/正式ABI或许可范围内的原任务身份到完成、原seek到原回执及原子采样合同；网易尤其需要真实native实现。 | 所需字段由源原位置产生并贯穿，失效/重播/快速seek有明确规则；不只是宿主给匿名回包贴当前身份。 |
| 输出归属/Unity | 先证明可用且获准的被动消费者观测能力/ABI；已有设计的预算和原SO保持要求不变。 | 能关联实际字段/数组复制与Java写者，定义可靠清空及资源预算，才选择所有权/拷贝方案。没有能力不扩发Java探针。 |
| 广播权限/换边 | 合法调用者安装身份与ROM/grants合同；setBounds消费者的具体语义及双向复原证据。 | 同时保证合法按钮/ADB/工具和调用限制；不凭包名/SDK常量猜鉴权方案。 |
| 运行验收 | 使用已接收工具处理明确范围的真实样本；04隔离行为/计时、08/09质量/停止/卷清理、10跟随/暂停、11/12/13自然场景消费者/像素等分别登记。 | 有具体新缺陷/充分输入再开最小修复；缺样本不制造通过，不在本研究执行设备/故障/压力操作。 |

V218最后审查与后续发行已由主线分派，属于现有交付门禁，不另开“重做V218”工单。最新map记录19:38主线14634输入无漂移，原审查会话在并发限制/429中断后已接续；仍待正式封存独审。SR位置比较与OEM回调分析已有交付，原会话另行接续SR页路由/恢复条件专项；本审计不重复取证或接管该专项。SR整场景恢复、严格供词、全部运行/长期目标仍开放。MAP:L9；DISPATCH:L7。

## 核验局限与交付

本轮只核显式选定来源、快照、行引用和本目录封存；没有声称重审前序所有载荷、全仓代码或最终APK。已有独审/发行数字均归属于原接收回执，本轮未复做。无单元测试、设备、网络、构建、Git、新会话/代理、应用/native/JS执行；未修改生产、共享map/worklog、历史审计或旧封存。

本目录验证脚本只处理文件与文档数据。VERIFY.json记录实际检查结果；SEAL.json/SEAL-RECEIPT.json绑定最终载荷。当前来源漂移检查与历史快照完整性分别报告；主线若继续更新map或生产，应以本报告固定快照边界理解结论，不能反向要求旧状态保持不动。
