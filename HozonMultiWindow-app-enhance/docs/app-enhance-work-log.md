## 2026-12-17 车一 L121 AEP 广播增强

用户明确授权清除误传 APK，并对 `10.66.40.10:35555` 使用 app-enhance 广播增强。复用已验收的 L121 `multiwindow-full-stock30814-20261217-joint-121-r1` AEP，未改源码或重建。容器本地及车端 SHA256 `c4796fb231aebd27686a28294f760860c6fd7c31ed41d0b790acd7e7b13c24ce` 一致；仅一次 IMPORT_AEP 广播，设备21:18:41记录增强成功。短暂断联后独立读回原系统目标 APK 完整 SHA256 `bca1eb6f3f45210186ff29e0531dcfdf76c74f173b59c5098ab948fd0e493b1d` 匹配，新PID20813输出本轮buildId；广播、挂载与实际新进程身份均有证据。误传 APK 和本次车端临时文件已精确删除，保留美式的生效增强与原数据。未作页面、行车功能或整机重启验收，不据此开放其他包或发行签发。前置脚本失败、ADB掉线、退出码和原始证据见[车一设备回执](../../日志/车1/261217-aep-joint121-r1/结论.md)。

## 2026-12-16 原车 TSR 灯态按属性保持

用户授权同步修复原车右转绿灯被桌面 5 秒有效期清除及关联恢复路径。L 1.2.1/1.3.1 共用 TrafficSignals 取消原车超时，原车回零或属性不可用时清除；地图换路口、清屏和断流不再改变原车资格。TrafficPanel 复用原厂共享车服务的公共监听，在挂载、卡片返回、重连时后台重读实际属性；按连接代际及各方向修订号拒绝旧读取。断连清原车、卸载移除监听，原有地图相位/断流/倒计时规则独立，新增诊断沿既有 sr_lights/ZIP 保留。既有未提交改动保持，猎装源码未改。

修复前业务断言已复现。最终 `.work/srl/vehicle-261216-final1` 属性/面板/原始日志共 233 项，L 与 S 各 127 项灯态解析回归和各 256 组宽度检查通过；Android SDK 编译、原生探针、各实际子进程及外层均退出 0。完整命令、输入摘要、首次失败和诊断判据见[验证记录](../../specs/sr-traffic-light-source-countdown/verification.md)。事故回放在 16:11:33.953 保留右绿，16:11:37.699 收到实际回零才清除。未生产 APK/AEP、安装、发布或修改 CURRENT；真实属性/绘制和像素仍需两版实车验收。无本轮生产进程或锁，源码写窗已完成。

## 2026-12-16 三包歌词完整公开主流程接入

10:50 续接：开关布局采用三行各48dp最小高度和上下4dp留白，panel双版各49类冻结已接收。车主反馈第五档缩小/双字，准确维护源 LccIcon.draw 的0.68缩放和LCC覆盖已定位，同执行者获新窗 panel/mode-icon-r1 叠加修正，保留全部歌词/间距底稿及原回执。车3旧joint15只读日志已收，车主确认LCC分支，未覆盖该次第五档绘制的日志不能否定该反馈。导出异常只读定位已另交独立可见会话，详情沿根[三包接入记录](../../docs/三包歌词接入-261216.md)。本轮新包尚未生产、安装或实车验证。

用户授权以固定提交 7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5 的完整搜词流程替代仅调整评分的旧主路，额外方案只在主路终态未命中后串行兜底。双 L 执行写窗为 src/music 必要歌词/导出与根 .work/build/l-adapt/lrc16，主线统一验收和后续串行出包。保留 joint15 的 SR、第五档、采集和已有歌词接入。合同、责任、包内状态与实车观察项见[三包接入记录](../../docs/三包歌词接入-261216.md)。本节接收时未运行新整包或设备操作。

## 2026-12-16 哪吒 L 双版套餐一联合测试包

本批以 12 月 15 日早间红绿灯测试版为装配基线。相对 12 月 13 日正式版的更新见[三版测试说明](../../docs/三版桌面联合测试-261215.md)。两版保留原厂清单，最低 API 28，目标 API 30。原厂未声明 CAR_POWERTRAIN，实车读挡权限和同帧数据可用性待验。

批次位于 `.work/build/l-adapt/joint15`。生成器初次语法错误和第二次日志路径错误由 r3 在新桩目录恢复。首次继承解析缺少 BroadcastReceiver 声明，补入同版 SDK 后两版通过。121 首次调用路径转义失败，未进入生产，改用完整路径。两版各实际构建一次，原入口 launch.ps1 依次执行 build、run_verify，最后执行 deliver。生产、验包、探针及外层均退出 0。原始日志与冻结见各版批次目录，过程见 HANDOFF.md。

1.2.1 于北京时间 00:13 构建，回读 11,895 类。1.3.1 于 00:25 构建，回读 11,417 类。每版各 61 个变化类匹配，创建时载荷与 APK 签名检查通过，独立 AEP 检查限于结构与签名。未验证完整信封、安装或发布。版本目录以硬链接保留四件，见[交付记录](builds/261215-joint15/delivery.json)。六处中间目录已在批次 CONSUMER-RELEASE.json 中释放，未执行清理。

## 2026-12-15 哪吒 L 双版 SR 红绿灯测试包

用户授权本地 AEP 打包。以 12 月 13 日套餐一两版已验包输入为基线，接入 `9f5e378` 的红绿灯选源、读秒与设置。保留原作者、VIN 激活和各自的底包兼容要求。旧采集入口改为第五项「设置」。地图灯态需要地图增强实际供数。当前地图构建号及设备表现待验。

两版原入口均只运行一次。批次为 `E:/muwindown/.work/build/l-adapt/261215`，按 `launch.ps1` 依次执行 `prepare`、`stage`、各版本 `build` 和 `run_verify`、`deliver`。探针、执行器、生产和验包子进程、PowerShell 均退出 0。1.2.1 于北京时间 07:17 出包，回读 11,871 类。1.3.1 于 07:35 出包，回读 11,393 类。每版 18 个变化类逐一匹配，签名、载荷和独立结构检查通过。两版包内说明、时间、版本、四件大小和摘要已核对，见 [交付记录](builds/261215-lights/delivery.json)。版本目录和原生产路径指向同一份文件。

两版锁均可获取并已释放。本批 `CONSUMER-RELEASE.json` 列出不再使用的临时文件和保留项。未安装、未发布、未更新 CURRENT 或发码台账，未验证平台完整信封。

## 2026-12-13 哪吒 L 双版桌面正式包与车验要点

两个完整包均通过本地构建、签名、AEP 创建自检、独立结构签名核验和最终同件验包。`docs/builds/261213-adapt/delivery.json` 记录版本目录下各四件的实际字节、摘要和原生产路径。V1.2.1 发行时间 20:00:56，11,860 类、56 项类变化。V1.3.1 发行时间 20:25:58，11,382 类、70 项类变化。时间为北京时间。原 `launch.ps1` 依次执行各版 `build` 与 `run_verify`，生产、验包和外层均退出 0。`deliver--r1.shell.json` 执行及外层 0。直接读取 AEP 头部与独立验包摘要、审批正文、实际发行时间和型号逐项对照通过。原生进程已结束，字节锁已释放。未做平台端完整信封验证、实车安装、远端发布或 CURRENT 及台账变更。

用户审定精简公告，授权本地制作 V1.2.1、V1.3.1 套餐一正式包。产品名为哪吒 L 多窗口桌面增强，公告正文在 `metadata/l-full-announcement.txt`，每包另加本版本号和实际发行时间。原作者、增强 ID、VIN 激活及各自底包兼容条件不变。批次根 `E:/muwindown/.work/build/l-adapt/261213`。旧 `metadata.paused.json`、`freeze.paused.json` 保留，`announce--r1.shell.json` 和 `freeze--r2.shell.json` 探针、执行、外层均 0。核对两版新旧冻结记录，仅本批 metadata 引用变化。

- 沿原入口生成，首次工具引用不匹配后按实际历史入口固定摘要。`generate--r2.shell.json` 成功，74 类汇编回读一致。前两次接口核对漏解析 SDK 继承方法和构造器，补查真实声明后 `prepare--r3.shell.json` 通过。`generation/report.json`、`manifest.json` 及各版 `assembly.json` 对应源、工具和实际变更。1.2.1 基于已验收音乐跟随包，1.3.1 基于已验收 SR 包并补齐自动跟随。未重做已通过的装配。
- 蓝牙播放端须发送可识别的曲目信息及连续变化的歌词标题。核对播放、暂停、切歌、换源和断开，导出 `bt_title` 对照实际画面。用旧日志通过导出只证明兼容旧格式。
- 环境采集首次默认关闭，读取原有选择。SR 第二页点采集并确认保存，分别观察智驾和色带关闭、打开和暂停时是否仍有环境回调。诊断需查看输入时间是否推进、采集状态及缺片。驻车长按查看彩虹预览，区分近期轨迹和示意图。行车色带保持原显示。
- 车 1 旧记录见 `日志/车1/261213-sr-1300/适配建议.md`。车灯候选信号有变化和回零，语义、车模应用及清除尚未证实。桌面初始化接入 `sr_signal` 诊断，独立于环境开关。下一次实车按同一车机时钟对照智驾待机、激活、暂停和退出，与左右转向及双闪分开，导出 `MWEnhance` 相关事件并比对同期 SR 画面。需先确认信号含义和显示入口，再验证点亮、熄灭和旧状态清除。本批未启用小蓝灯，红绿灯保留原显隐和灯图，地图读秒未接通。

## 2026-12-13 蓝牙歌词滚动标题根因补记

用户确认助手会把逐句歌词写入蓝牙媒体 title。唯一车机 `10.66.40.10:35555` 的当前只读查询确认 `com.android.bluetooth` 播放中、桌面诊断 `source=oem:bluetooth package=none`；Bluetooth 回调中 title 多次变化而 artist/album 稳定，同一时段桌面 `track_epoch` 从1133到1139，并重新启动 provider 搜索。静态链路精确定位在 `LyricHost.track()`、`LyricProtocol.Track.sameSong()`、`McLyricEngine.refreshTrack()`：title 属于完整曲目比较字段，title-only变化会执行 `clearTrack(7)`、清文档/视图并按新 title 重搜。`SourceCard` 亦直接显示原始 title/artist。这可以解释“歌词写进歌名栏”和反复搜索的机制，但该采集的 title 回调、epoch与14:46:58截图不是原子配对；当前截图未显示歌词行，不能声称歌词文档曾成功提交后被清除。完整逐句字段值不写入项目文档。

ADB命令限定只读且显式绑定该serial；设备列表、get-state、media_session、进程、logcat及截图native均0。截图保存在 `E:/muwindown/日志/车1/261213-bt-current-r1/screen.png`。截图显示挡位D和64 km/h，与驻车确认不符，故立即停止进一步ADB；未触碰播放、系统设置、安装或车辆控制。logcat通过终端过滤查看，未持久化完整raw，边界见同目录 `结论.md`。后续静态修复将滚动歌词文本与稳定曲目身份分离，避免单纯title变化清除/重搜；涉及真实切歌、文档提交、歌词绘制与清除的实车闭环必须在安全驻车后完成。

## 2026-12-13 SR修复双包远端同步收尾

沿用户此前源码与制品提交推送授权，本批30路径提交fbc13a048b1941554c2a52b0361c8d6e76a8df74，commit/push均实际0，远端main读回一致。其余工作区修改未并入。L121/L131新AEP原字节沿既有Draft Release归档，releaseId分别479619970/479621110；每版AEP、schema2索引、说明、SHA256SUMS共8附件，上传第三轮native/wrapper0，再次API逐件state/size/digest复核全部一致。不重生产、不重复大件hash或全量下载，未公开发布或改latest，未安装/车验/发码/CURRENT/台账。

上传首轮误将32字节前导算入headerSha256，辅助脚本1，远端未写；第二轮错误把Gitee源码SHA作GitHub制品仓target，HTTP422/child1，未上传。仅读原协议确认头摘要仅JSON元数据后，第三轮按制品仓默认master作标签基点，源码提交写说明。原失败与真实gh raw/exit保留.work/build/l-srfix/261212/remote、remote-r2、remote-r3。原顶层失败只有工具转录及注明来源摘录，不冒充直接捕获raw。离线整理另有PS空管道解析1、null方法1和补丁格式拒绝；未触发产品执行。

小记录与远端实际地址位于docs/builds/261212-sr，8个受影响源码pin和提交内容核对一致。JSON冻结记录用局部.gitattributes保留原字节及CRLF定义，后续文档回执提交补齐首次文本规范化的差异；本地受pin硬链接未改。该补充提交仅含本批记录、公告及本节，不并入其他会话工作树变更。构建终态6.3GiB为当时观察，后继余量已变化，本会话未清理或宣称空间回收。全部本批producer/verifier已在原释放回执关闭，上传完成无本路持续任务，不宣称全局空闲。

## 2026-12-12 SR环境采集修复双包完成

用户明确授权同步出最新修复双包。app-enhance流程沿原build_aep.py，原工具/作者/签名/平台资料与两版资源合同复用；本批短控制槽E:/muwindown/.work/build/l-srfix/261212，实际工作audit沿原入口合同为本工程.work/release-srfix-{121,131}-261212。读取当前整理状态与规则，未复制整工程/工具，未改变共享target、binding或旧decoded。E盘启动两次构建实测均过max(8GiB,4.5GiB峰值+3GiB)门槛；最终余量约6.3GiB，后继大构建须先由原清理者沿释放回执核销并重核预算，本会话未清理。

四个改动Java族按限定生成编译，D8/API28反汇编19类及受影响静态检查通过。NavCollector直接与实际新RoadTestLog同批编译，不安装旧logger stub；新observeEnvironment宿主在原门前调用。两版独立装配各保前版全部输入，20个变更类加包内identity，共享采集/日志族及版本专用宿主的before/after实际绑定。L121原producer16868、L13111060各仅运行一次，实际native及PowerShell wrapper均0。发行时间取取得构建槽后的实际入口北京时间：L121 2026-12-12 22:14:24，L131 22:45:26；buildId分别multiwindow-full-stock30814-20261212-sr-environment-121-r1、multiwindow-full-053333-20261212-sr-environment-131-r1。

原入口回编译/签名/最终APK检查/AEP生成自检/独立structure均0。补充同件最终验包复用原check_apk提取的DEX，核最终owner/分区全集、20变更类规范化后像、logger新增ABI/宿主、完整非DEX资源差异与identity、原作者/激活合同、四件大小摘要及原byte锁加解。121终态15768/native0（wrapper0），13129544/native0（wrapper0）；11855/11377类分别匹配。非DEX非签名载荷只允许identity变化；没有改变正式色带几何算法或启用小蓝灯生产。

原始失败保留：只读PS管道语法1；fast-preflight首次2因kind误写，修为原schema后0；构建前Python缺tzdata导致准备1、producer未启动，改明确UTC+8后仅续启动。121补充验包首次1为抽取函数漏导入outside_methods，第二次1为误定位摘要到外部类（实际位于TurnDiagnostics$1），均未重跑producer；最终同件验包0。另只读活动byte锁读取被锁拒绝、定点误路径/缺历史文件的查询1，不作产品失败。无单元测试、设备操作、发码、提交或推送。

四件已按out/{1.2.1,1.3.1}/full归位并逐件读回，原producer路径以同文件硬链接保持历史定位，无第二份载荷。未提交CURRENT/正式台账，不能把本地取包等同原归集事务成功。小构建记录docs/builds/261212-sr（与原冻结为同文件），交付delivery.json；公告docs/SR环境采集更新公告-20261212.md。实际消费者查询无匹配，原byte锁两处均加解关闭，释放清单为控制槽CONSUMER-RELEASE.json；本批已完成builder随机工作树、sign-work与temp无剩余消费者，原清理者可按该精确范围接续，当前装配输入、四件、源码及失败小记录保留。新包未安装、未实车验证、未公开发布。

## 2026-12-12 工作区整理与归集路径接通

用户已授权按工作区整理计划实施。主线完成五批已释放生成物清理；本产品旧provider、当前联合121-r2/131装配与最新四件、首次Errno28失败/复制恢复保持。十件小构建记录中的本产品五件归`docs/builds/261212-01`，旧路径保同文件硬链接；原字节和CURRENT未改。

原retention保显式current与测试例外，测试不计正式两成功窗口。三原账适配器迁到发码中心程序并核摘要，现有Python/Node/module依赖接通；正式台账未写。原空草稿槽按release_staging释放ACTIVE，control/provider保持；新L131三包managed槽接`.work/build/l131-<包型>/<短批次>`，增加8 GiB最低门，保原隔离和完整buildId/冻结语义。三包只读解析、14相关选择pin、原retention/发码--check、launcher GUI smoke通过。没有构建、签名、发码、ADB、安装、提交或推送；旧freeze不以当前配方替代。执行事实见工作区`.work/e-disk-space-audit-20261124/cleanup-1212-report.md`及`cleanup-1212-normalization-result.json`。

## 2026-12-12 SR环境独立采集与诊断优化源码候选

用户同意优化诊断采样及版本标识，并明确环境采集不得依赖色带/智驾开启。已定点核实际双版宿主：原canSendData2Unity只看SR页面/暂停，不是智驾开关；但采集依附该发送许可，新增原门前observeEnvironment候选补齐原始环境旁路。保留已有采集意图、每秒上限、有界复制/队列、原显示与发送逻辑；新environment样本与旧输入/输出sample区分，输出未知不伪称64点已生成。

用户说明前段未开智驾后，撤回由117条gate_off推导缓存异常的方向。追加获准180秒只读对照，19:04:23—19:07:23实际PID3644，177条generated完整非全零轨迹，分片缺失0，均proposal_only；未操作车辆/界面。collector及工具0，logcat23900到期受控terminate实际1且reader退出，原始证据C:/muwindown-evidence/car1-sr-20261212-transition-r1/。

新增高频OEM属性有限摘要与普通map独立2条/秒预算，原OEM/共享总额不变；原导出器严格兼容新摘要。共享logger后台一次读取真实包identity并缓存，NavCollector初始化新增ABI调用。完整说明docs/SR环境采集与诊断优化-20261212.md。最终C盘validation-r3全部10个child及wrapper0，19类Java/D8/反汇编及受影响静态检查通过，121/131宿主副本汇编0，原1178条真实日志导出拒收0；r3增加两采样路径共享的一秒节流，前r1/r2回执保持。无单元测试、产品运行、APK/AEP构建或安装；原target/binding/decoded和正式包保持。新方法ABI与宿主候选须在后续原构建流程原子接收，不把源码通过当车端生效。E盘空间不足，材料均保存在C:/muwindown-evidence/car1-sr-followup-20261212-r1/。

## 2026-12-12 车1自然行车色带与智驾诊断只读回收

用户授权读取车1现有及自然行车诊断，唯一serial为10.66.40.10:35555。复用本批导入摘要回执，桌面PID3644前后相同；未操作界面、开关、播放或车辆功能。设备时间18:26:34至18:28:36完成120秒SR采样，保留1921条相关原始行；turn原导出器实际0、1178条观察、拒收0。117条色带产点均gate_off并清除shadow，三组64项坐标逐项全零；120条缓存gate均pilot=1/nnp=-1，不能当作真实智驾激活或评价优化几何。485条ego probe包含236次接口调用和236次正常返回，但display_default/rgb_default_configured/consumer_bound均false，实际灯效与像素仍未证。OEM旁路965条map中958条集中于0x2160064d，诊断限流累计增加351，缺阶段不能判成产品未执行；原0x26400826已有helper/queue/bridge及页面接缝记录。

本轮误据历史collection-package文档查询旧nav-collection目录，ls实际1使首collector外层1，原失败保留；当前NavLogStore实际源pin命中generation-r2，已调用MWEnhance/module=nav/event=navcollect，不再写旧目录。仅对该观察入口补采35秒，collector0，未见nav记录，开关及原因未确认。两次live均到期受控terminate，ADB真实1、reader已退出，非产品崩溃；原retained与逐项查询0。E盘只余约4MB，完整raw/逐命令exit/源pin/分析及报告保存C:/muwindown-evidence/car1-sr-20261212-r1/。finalize实际0，精确4个本路logcat PID查询均不存在；无本路采集继续或产品锁。不改产品、不构建或安装，不宣称Unity渲染成功。

## 2026-12-12 车1广播导入L121联合修复包

用户明确授权使用app-enhance技能向车1 `10.66.40.10:35555` 上传并广播导入L121本批新包。按device-validation流程仅连接该serial，确认车型code5、固件05.30.47、Android30、目标com.hozonauto.multiwindow底包versionCode30814及原挂载摘要`2cdda2590ada935e74af062f1ed2130f3a383b2f52e4d55337bf14723ce9e464`；美式245／5.3.3-BETA-1211_1749已运行，CarDrivingStateService报告Current Driving State:0。初次冗余`su -c id`因本机su不支持-c退出1，而此前ADB shell id已经uid0；未上传／未广播时保留原失败，仅沿已核root shell续接兼容性检查native／wrapper0，没有重连或切换设备。

上传17:39的V1.2.1套餐一AEP到唯一设备路径`/data/local/tmp/l121-lyrics-joint-20261212-1739-car1-r1.aep`，push及设备端sha256sum均native0，AEP摘要`f19a201335959a43b23cf29daa97e9f97fc664f13e11f2d9dbe20d823d1ef6a0`与离线接收一致。预先监听MAIN后仅发送一次IMPORT_AEP广播，复用原有合法激活凭证，不读取／签发／传输激活码，delete_after_success=false。唯一源路径对应开始与18:11:16.655“增强成功”终态实际捕获；session81726工具／native／wrapper均0。am result0单独不作成功依据。

后续只读核对系统路径`/system/priv-app/HozonMultiWindow/HozonMultiWindow.apk`，实际SHA `584d8d66c4a3e4986fee1a248aeefb9efd6cca23025ba1fcef4a9635f48a1b2e`精确等于本批最终签名APK；挂载条目存在、桌面新PID3644，原PID23098。verify实际native／wrapper0，设备源包继续保留。本轮未手动force-stop／重启、切歌、清理或更改设置，歌词命中率、同步、间奏像素及长时表现仍待验，不能由导入和摘要确认替代。

证据根`E:/muwindown/.work/l-joint-lyrics-20261212-r1/car1-import-r1/`，含逐命令raw／真实exit、preflight、broadcast-result、verification。verification.json SHA `4f6f8828b92b8b681a2a059bf6177491b7d08092d16c50c85b02cbe50fa1bd9d`，broadcast-result.json SHA `e5ae960e6a557e6c1eb6a1f0a78b6e890ea8b9b48e1c48c86de26ce86683caaa`。本路logcat17264终态由collector主动停止native1并已wait回收；收尾历史PID查询一度命中已复用的powershell，随后精确身份查询空，未触碰该进程，不把PID复用当作残留adb或全局空闲。release-identity.json保留观察。本次不改离线accepted-artifacts的原deviceTested=false历史事实，新设备接收另记verification.json。

## 2026-12-12 歌词实车反馈修复与联合双包

用户授权完成歌词识别、切歌提示及空白当前行修复，并将已接收OEM回调诊断与音乐变更联合制作L121/L131完整包。主线b8b3ed04-dee9-4eb0-8bb7-1c6a0f925fdc/local；本批外部证据根`E:/muwindown/.work/l-joint-lyrics-20261212-r1`。维护源沿用main诊断提交bcc084f9b7b18bc569f36b6b8dee731f0495f8f6，歌词四Java在工作树增量修改；未提交或推送本批音乐变更。

修复包含受控标题/歌手兼容、完整艺名alias、1秒/3秒/8秒范围排序、专辑优先及同分服务端顺序、网易Web搜索入口、最近8首成功timed内存缓存、空行REST弱色“间奏”及保留原时间轴、状态文字简化和稳定门到期调度；网易plain同源瞬态补查资格不再丢失。没有新增逐字高亮，也未改变原总体请求/重试上限。实际覆盖与实车表现待新包验收，不以候选评分或有字代替同步成功。

原regenerate_features入口的本批r1编译child1，因新增POST正文误传String而非byte[]；原stderr/失败report保留。仅修该调用类型后，新generation-r2的9个命令均0，56维护源/268生成类、无未解析引用、静态错误0、inputsUnchanged=true。未新增或运行单元测试。

从两版已接收decoded及各自expected map构建本批独立副本，所有继承前像逐项核对。每版27个指定生成叶，其中实际26项变化含正式宿主onChangeEvent五点hook及新identity；当前宿主前像与隔离旧候选不同，使用已接收生成器按本版实际方法重基，未整类覆盖。两版受影响宿主静态检查通过，未写共享target/active binding。沿用原build_aep、专用stock/metadata/framework/签名工具与既有凭据，在新配方冻结完整argv/environment、输入及工具pins。

L121首轮PID25320实际17:22:16启动，17:28:47 producer native0／外层wrapper0；原实际byte锁加解关闭，限定PID及直接子进程0。但发行时间误取17:15:11准备时间，AEP标签又遗漏包型“一”，故仅保留候选，不作为本批交付。修正范围限121-r2身份／元数据与新隔离工作根，不重复Java生成；131首次正式入口于17:32:08冻结发行时间、producer29664于17:32:09启动。旧材料、原raw与准备／启动时间前后像均保留。原描述末尾旧“本批发行时间”改标“历史批次发行时间”，本批时间另列当前首段；其他兼容与身份字段保留。最终报告写入本批`出包报告.md`，成功前不预填验收。

实际收尾：L131原producer native／wrapper0，最终验包r4 native／wrapper0，11,377类及分区集合一致、25个变化类canonical一致；AEP为`多窗口桌面-哪吒 L（EP32）-V1.3.1-一-2026-1212-1732.aep`，207,632,339B，SHA `a0d08992ceb0a7281b546cb7a6ef35001d6216eb84902eeb5d4253136630c968`。附加验包原r1残留dex变量NameError、r2漏列入口安装的RuntimeInjector、r3遗漏既有locals/registers等价规范化，均保留脚本pin/raw/native1；定点复用原build-baseline完整normalizer、唯一runtime bundle全文及全owner门后r4通过，没有重生产131。成功r4脚本另存且摘要精确匹配该次recipe，不以之后121恢复分支的脚本字节冒充原执行字节。

L121-r2于17:39:23正式入口冻结时间，producer26564的runtime／apktool-build／apk-sign／apk-check／aep-create／aep-check六阶段原日志均0，但复制最终输出时Errno28空间不足，实际producer native／wrapper1且原buildSucceeded=false保持。仅迁移本批废弃121-r1四件到`C:/Users/W/.t3/release-recovery/l-joint-lyrics-20261212-r1/superseded-121-r1`，逐件核字节摘要；首次恢复因57,671,680B半截AEP存在安全拒绝，原native1保留，将半截件精确迁同C根partial-121-r2后，`recover-copy-121-r2-check2`实际native／wrapper0，只复制原已验四件并逐件比对摘要，没有重编译／重签名／重封AEP。随后final verifier22632实际native／wrapper0，11,855类及分区集合一致、25变化类canonical一致。最终AEP为`多窗口桌面-哪吒 L（EP32）-V1.2.1-一-2026-1212-1739.aep`，188,931,616B，SHA `f19a201335959a43b23cf29daa97e9f97fc664f13e11f2d9dbe20d823d1ef6a0`。不把copy恢复0改写为原producer0。

两包AEP create载荷及APK签名自检、独立structure检查均通过；envelopeVerified=false如实保留。最终比较复用同次check_apk已保留DEX并核摘要，非DEX／签名载荷对上次已接收包仅身份资产变化。两版27个公共生成叶路径与摘要全等；机器四件索引`docs/releases/l-joint-lyrics-20261212/accepted-artifacts.json`及本批`出包报告.md`实际生成0，用户公告已补实际取包地址。17:55收尾仅查本批明确PID及直接子进程0，两实际byte锁加解并关闭，不宣称全局空闲；`final-release.json`保留。本地观察曾误指维护根下不存在的增量规则文档，随后仅更正工作区精确路径；该非终止读取失败不记产品失败。

本轮未执行设备安装/播放控制/清理、发码、CURRENT/台账/归集或远端发布；EgoLight未启用，SR仍未修。离线成品检查及用户公告已分别交付，不把本地出包成功称为实车修复成功。

## 2026-12-12 双版本源码及制品远端同步授权

完成补记：源码50项实际变更已提交为 `502e9352d3fb69917fc8ebe31419fa39789ea0cc`，Git commit、push均native0，远端main与本地一致。两版AEP及各自schemaVersion=2索引、说明、摘要共8个附件均上传成功，脚本native／工具0；再次GitHub API实读均为uploaded且大小／服务端SHA-256匹配，未重复本地大件hash或整件下载。L121 releaseId `479053355`、L131 `479054826`，均draft=true，不公开发布或改变latest。机器回执 `docs/releases/l-common-baseline-20261212/remote-receipt.json` SHA `65067fff56548e5490e49c5c2389df6f9edf6f25122562ac597d7a7ed0e55cc1`；原始Git与gh stdout/stderr、分码保留主线 `remote-push-r1`。本次同步记录随后以独立文档提交回推，不改变制品来源快照与字节。无关工作区改动、正式产品归集／CURRENT／台账／发码停止边界保持。

用户另行要求提交并远端推送源码和制品。沿既有私有 Gitee 源码仓、GitHub 制品仓分工执行，GitHub 延续 Draft Release 归档，不扩大公开范围；仅上传已验 AEP、schemaVersion=2 索引、说明与摘要。原 APK、作者凭据、VIN、台账及实车日志保持本地。

本轮按已接收 source manifest、两包 producer tools 和本批 source delta 核对当前小件 pins，再纳入必要的 Python 直接导入依赖及交付文档。50项实际暂存变更包含前置公共实现，不等同于50项本批新功能；无关工作区改动保留。历史临时编译配置与桩另存可维护副本，冻结输入不改、副本未运行。原生成和出包结果继续复用，没有重生产、重复大件摘要、设备操作或新增单元测试。两包仍为离线验收通过、实车待验；正式归集、CURRENT、台账及发码预览继续停止。远端真实提交与上传回执另记 `docs/releases/l-common-baseline-20261212/`。

## 2026-12-12 L131 首次终检失败：版本标签合同接缝

session48551已取回真实工具1；final entry24656／runner33176、PowerShell native／wrapper均1，03:23:56结束。stderr定位原`verify_release.py:518`调用`release_contract.verify_versions:325`：runtime plan产品版本为`V1.3.1`，实际metadata文件标签为按包型命名的`V1.3.1-一`，描述首行仍为技能要求的`V1.3.1`。原函数要求这三处完全相同，触发`Product version differs`；没有final-verification.json。原退出码、raw与提取成果保留。限定两PID及直接children0，真实byte lock加解关闭，失败释放helper native／PowerShell0，回执`l131-final-execution-r1/release-receipt.json`。

主线仅准备final-label-r2恢复候选：冻结原包、metadata、plan、binding、12tools和实际发行时间均不改；在内存helper中精确核原plan/meta全值及`V1.3.1-一`标签，只向原完整版本检查传入标签字段的deepcopy投影，仍执行其全部条件。另用fresh VERIFY_AUDIT隔离输出，原AUDIT输入来源不变。129条原断言相对已审变换表达式及顺序全保留。静态准备native／PowerShell0，subject seal `1a1eea74c2d3dbbf5b28ed6fed5c40d8302ba2b0dda70a18705c9d0fd7c3c04f`，已交原可见独审，仅核该接缝、必要runner及接收路径；尚未重跑final，不生产新包、不删除旧失败。

## 2026-12-12 L131 生产接收成功，同件独立验包阶段记录

session81715真实工具0；builder18988、entry31424／runner4316、PowerShell各层均0，结束02:59:17。`receive_131_stage.py producer` native／PowerShell0，限定三PID及直接children0，真实byte lock加解并关闭，生产写窗释放。四件已生成，L131 AEP为`多窗口桌面-哪吒 L（EP32）-V1.3.1-一-2026-1212-0245.aep`，207632042B／SHA `64e3eca0c5f24cedd3cff300b2446b48a552256ef22cd910cf04752f15a9462f`；APK 207599850B／SHA `b0c274df5fa0de10bda72ae791f0fdb1c871cc034e9999ec9781d34f2fd35f4d`。只读取同次AEP小记录，不另做大件hash。主线接收为`l131-producer-reception-r1.json`。

随后按当前freeze单次final授权启动原已审`verify_131.py --execute`，session48551／entry24656，仅同件final-only。保留原verify来源与四处受审内存变换，不称原字节未变直接执行成功；最终报告、独立结构退出码及四件接收仍待真实终态。未重生产121或131，未执行归集、设备、发码、清理、Git或远端操作。

## 2026-12-12 L131 r5 已接收，原完整入口阶段记录

主线实际读回r5独审报告`6c54733952daf49f286cd22cd7bad0040a46299151d241c9c9c551623d8a38f2`与四事实全SHA，blockingOpen为空。新授权绑定当前freeze，session81715／entry31424／runner4316。实际发行时间为2026-12-12 02:45:41；TEMP三写probe、process-preflight18428、argv-probe26472均通过，冻结输入核对结束后才启动原builder18988。原stdout已依次记录runtime、apktool-build、apk-sign、apk-check、aep-create、aep-check完成；截至本记录尚待builder真实终态与输出回执，不能把阶段日志代替接收成功。未运行final、归集、设备、发码或Git操作。

## 2026-12-12 L131 启动 r2：精确 audit 路径恢复

r4 四份独审事实已由主线接收。02:37:12 启动的 entry27492／runner34368 均真实退出1；process-preflight29948、argv-probe32636均0。失败在 `producer_outputs.load_contract` 的原 audit 名称门：buildId允许点号，但audit只允许`release-[A-Za-z0-9_-]+`，因此含`05.33.33`的audit被拒。尚未启动原builder，未回编译、签名或生成APK/AEP。限定四PID及直接子进程查询0，build-work及真实锁未产生。原raw及runner终态保留在主线 `l131-producer-execution-r2`；外PowerShell finally使用不兼容的`Split-Path -LiteralPath/-Parent`，工具退出1且原powershell-exit未写，另存startup-failure-receipt，不补造成功回执。

最窄r5保持buildId、identity、metadata、已装配37叶和所有源码不变，只将audit改为`release-multiwindow-full-053333-20261212-lyrics-feedback-131-full`，loader精确绑定同一binding及唯一新路径，原producer输出门不改。同步work/sign/receipt/TEMP及必要工具／合同引用；r4事实、runtime、started、launch-time与execution全部保留。材料命令native／PowerShell0，新freeze `1631feddb3d781895a80ceca05da1f4dab4afc7e8b3de18b719a3f10a73afa92`，交原可见独审仅核该路径增量及四事实。未重装配、重生成或重生产L121；此处尚不签未来131出包成功。

## 2026-12-12 L121 终检接收与 L131 候选主线接管

L121 `final-identity-r4` 独审已实际接收，唯一终检 session93469、verifier392／runner32160 于02:02:18真实成功，工具、verifier、runner与PowerShell各层均0。修正仅投影旧 plan 中身份资产 after 摘要，再调用原完整归档算法，原产物与计划保持。主线 `receive_121_r4.py` native0，接收四件与三DEX共11,855类，报告SHA `2e7a1c9a45946a3a09fa89e8d21d3e6307a442289796397d1174182d8dec5d5f`；限定两PID及直接子进程0，原byte锁真实加解并关闭，写窗释放。旧失败及各层退出事实保留，不重生产121。

L131 原准备会话因两次 PowerShell 辅助错误停在合同模板及空 run 目录，主线撤回其写窗后接管。主线两条材料命令实际 native0，生成37叶装配合同、51功能叶、新身份与131专用完整 argv／env、launch/final 入口。首轮 freeze 为 `2b72715464e4f0fdb262e392596a202f6e628b4a6a3e8026fa05d0d5d7576f5c`；它是静态候选，未安装、load、构建或验包。原独审可见会话已接收，首 blocking 为 required 中 direct121 工具与实际131工具 pins 不闭合；冻结原件待有限审核收口，未造 accepted。121释放前不改两项维护Java。

本次接续另有三项定点只读路径错误：维护根不存在 AGENTS.md、生命周期 choice 漏了文件名中的 l131 前缀、consumer-map 误放 package-prep 查询。错误原输出保留，准确父目录与已知绝对路径修正后继续；这些不是产品、builder 或 verifier 失败。未设备、归集、发码、Git或远端操作。

121释放后主线仅应用既审两Java生命周期patch，实际hash等于候选SourceBar `6870ca…fc45`、Runtime `416d34…218`，沿25类逐方法生成接收不重生成。首次行内Python摘要观察因Windows argv双引号丢失发生SyntaxError native1，随后只替换受影响观察为PowerShell原生Get-FileHash精确比对，wrapper0；不是产品编译失败。接收见主线 `lifecycle-source-applied-r1.json`。131静态首轮另发现capture文件名仍为direct121、原R7后继读取direct131，已通知独审一并收口，未提前运行候选。

131 r2两blocking关闭，r3仅补描述V1.3.1首行及易读更新，原历史正文与其他字段保留；独审实际CreateNew四事实，主线读回全SHA后接收。`assemble_131.py --execute` 实际native／PowerShell0，37叶（36类+identity）有前像保留，51功能叶核对通过，新loader864fa…已安装；parent active binding原SHA保持。未重复OEM解包或全量生成。

131首启动entry13656／runner33020于02:24:45各层真实1；process-preflight30864为0。未到capture、argv-probe或producer，started、runtime、launch-time不存在。根因是PowerShell预检自动创建尚不存在的audit/temp，随后audit.mkdir拒绝。唯一隔离最小观察`launcher-diagnosis-r1/result.json` child0、明确before不存在／after仅temp，未运行候选。限定三PID及直接子进程无匹配；build-work与锁从未产生。原空audit与execution移动保存r3-preserved和execution-startup-r1，四旧facts原字节保存；不删除失败。r4仅移动原预检调用至显式audit/temp创建+probe之后，冻结及必要事实链同步，交原独审做该增量，未自动重启。一次事实存在性只读命令误将foreach直接接管道而ParserError1，修正仅该观察为先赋值再管道0，不属产品失败。

## 2026-11-26 三包本地流程验证接收与维护数据收尾

音乐包同成品验包10:17返回0，完整包12:15返回0，均只构建一次且builtAgain=false；独审与主线接收已落。完整3DEX共11,364类、258功能类、305允许输入变化，308canonical比较通过；音乐3DEX共11,340类、238功能类、26精确排除及21公共F10类通过。原签名、16K对齐、运行库/native及AEP检查通过，runtimeVerified仍false，保留54/88外部继承提示及平台/信封边界。SR沿用此前已接收实包与统一流程验证，不重复构建。

音乐/SR模板缺失历史类外字段与旧摘要已定位为数据缺口；唯一writer12:21精确安装三文件，22字段、6pins、scope新增nav脚本provider及2模板SHA随动，原historical SR5/music6与全部有效绑定、false/pending拒绝检查通过。未合入暂停启动跟随修复，不改src/decoded/工具算法/身份/密钥。音乐、完整四件已分别登记台账，无新发码。详见docs/three-profile-local-validation.md；清理实际结果随后追加。

## 2026-11-26 音乐包本地完整验证接收，全量验证继续

音乐构建 `multiwindow-music-enhancement-05.33.33-20261126-091503145` 仅构建一次，底层六阶段完成后按75交接，同成品原resume于10:17:11返回0，未重建。主线接收与独立窄审均通过：三个DEX共11,340类、238功能类、257项canonical比对、40项允许decoded差异、26排除类无引用、21公共F10类保留，原签名、9个native库、运行库注入与AEP自检和独立结构检查通过。54条外部祖先成员解析提示、AEP信封未解密及runtimeVerified=false保留。音乐增强ID与历史full不同，因此identityAndCompatibilityUnchanged=false；作者、签名、兼容和VIN模式另有保持证据。未合启动跟随修复，未设备、发码或远端发布。接收：`E:/muwindown/.work/profile-validation-20261126/control/music/MAINLINE-FINAL-RECEPTION.json`。

实际发行输入修订仅补音乐历史六宿主缺少的12个outside字段和刷新3项已审实际摘要；工具与源字节未改。维护music/SR模板的数据补齐与scope行刷新须待当前消费者结束再由唯一writer统一完成。full原prepare零裁剪，14,689个decoded声明与V234基线逐键完全相同；独审发现计划声明的nav_collection_report脚本未进入scope，当前安排44,692字节精确补充及显式阶段重绑，不删绑定、不重装配、不把声明缺项称为已发生构建失败。full真实生成与最终验包仍待后续实际结果。

## 2026-11-26 真实音乐与全功能包验证启动

用户明确授权继续实际验证。唯一执行会话按 music→full 串行使用原 prepare/materialize/日志生成/功能生成/完整构建/同成品独立验包入口；本轮不重出 SR，不合入暂停的启动跟随修复，不操作设备、不发码、不远端发布。独立审查已通过音乐 prepare 的精确声明、18 覆盖文件、41 功能变化、F10 保留与采集排除范围；主线批准一次原隔离装配，当前尚未签生成或发行批准。实际记录在 E:/muwindown/.work/profile-validation-20261126/control/music。runtimeVerified=false；完成事实以后续各原报告与主线接收为准。

## 2026-11-26 音乐独立包稳定身份配置

用户继续确定三包后，主线将音乐稳定增强ID固定为 `com.hozonauto.multiwindow.music-enhancement`，full和SR沿用原ID、作者及签名，Android包名与兼容条件不变。原唯一writer按精确12项维护修订安装，主线核对实际后像接收；40项实际安装合同检查和5原CLI帮助检查通过。发行检查AST除身份常量外不变，音乐名称/说明已去除完整包采集历史。受影响scope及工具引用同步，三个profile仍reviewed=false、releaseReady=false、runtimeVerified=false；错误/缺失音乐ID及待生成报告仍拒绝。首次安装核查把profile_name的(key,slot)误当字符串比较，12项实际全部回滚；修正核查脚本、重核原前像后按同一批准清单安装成功，失败回执保留，未改变生产门禁。凭证见 `.work/four-profile-closure-20261125/MAINLINE-MUSIC-IDENTITY-RECEPTION.json`（工作区根下）。

激活按作者公钥、增强ID、VIN分别校验，跨包码不通用，同包普通更新复用有效码。台账仅更新包型身份和验证副本已清理说明，所有产物及授权/激活值保持；本轮未生成、构建、发码或操作设备，未合暂停的音乐启动跟随修复。三包同Android包名的车端替换/回退/凭据保存仍未验证，不承诺叠加或自动迁移。

# APK 增强工作记录

## 2026-11-26 三包维护入口实际接收

按用户继续整理和有限包型选择的授权，主线审查一次统一安装清单，唯一功能整理会话于00:59:13完成367项维护接入（10修改、357新增、20,489,656字节）。INSTALL SHA256为5f10c8260c3d6095eee5bc49e76592bf6c9404b59cceb158896ec265e29fc962；主线逐项核对实际安装后摘要一致。原共享构建锁持有到8项必要检查结束后释放，56份维护Java及生产decoded/out/.local、已可用SR成品没有由安装改写。可查询凭证为 E:/muwindown/.work/four-profile-closure-20261125/MAINLINE-MAINTENANCE-RECEPTION.json；实际前像、回退与安装记录在 workspace-sr-first-validation-20261125/control/production-install。

正式维护选择为full（完整增强＋采集）、sr（规范键sr-sample、无采集）、music（规范键music-enhancement、无增强SR/采集但保留原车行为与F1/F10）。没有独立collection第四包。共用原scope/日志/功能生成/完整构建/最终验包入口，外部control准备只写草案；按精确宿主前后态装配，不将音乐或SR后态覆盖进full维护target。实际源选择full54、SR4、music48，日志2另计；SR/music装配后另加固定Timing辅助源为5/49。两个现有身份与授权不变，音乐身份尚未批准，ready=True明确拒绝；所有新计划reviewed=false、待新真实生成报告，不复用旧审核/authority。

有限检查为32项真实文件/拒绝例、6CLI，实际安装后源选择/三profile/5原入口help/367after核对均过；日志producer/consumer精确5项溯源含scope_source一致。曾发现目录创建次序、overlay顶层白名单、日志列表接线问题，同批修正并留最小失败原因。主线审查脚本最初把集合推导当字面量解析而报错，修正只读AST提取后通过，不是工程生成/构建失败。未运行本批新JVM/生成/构建，不将有限检查当成三包APK证明；音乐41候选与OEM语义接缝已接收，后续实际交付仍需独立身份决定和按包新生成/验包，runtimeVerified=false。

本次SR流程验证构建 multiwindow-sr-sample-05.33.33-20261125-222052792 已按主线接收回执补入本地《产物与授权台账》的产物一行及四附件摘要；三包指南同步，原授权及激活码值核对不变，没有重新发码。该验证包不是升级，不替换已可用SR，不占永久回退名额。临时输入、producer、提取及重复成品在执行者解除实际消费者、保留小报告后交原清理会话精确收尾；不能按旧freeze引用永久保留载荷。

本轮精确收尾已实际完成：outputs/sr-sample-first及旧integration两assemblies全部删除，共95,177文件、逻辑3,445,755,510字节；E可用空间17,939,005,440→21,591,891,968字节，净增3,652,886,528字节（卷差与逻辑量分别记录）。19件必要证据33,617,649字节保留在run/control/retained；1490保护文件size/mtime不变、原SR/维护decoded/凭据/音乐暂停材料锚点存在，原共享锁释放。回执 E:/muwindown/.work/e-disk-space-audit-20261124/THREE-ROOTS-CLOSURE-RESULT.json。台账该验证构建更新为二进制已清、两份记录保留，其他产物与全部授权码值不变。旧验证receipt的绝对路径仅为历史证明，不承诺临时根清理后原实例可续跑。

## 2026-11-13 最终媒体组合与V223发行准备

最终审查接收与构建授权：原53de RESULT32f7cb99…/SEAL840d7c10…双轴0，21载荷2563219B，root fresh接收b43ed8退出0。已审driver approve10883终态0/dff3a8，14714inputs、REVIEW-RECEIPT86410fc5…；生产及必要证据324paths提交116f88d，三处既有无关dirty保持。freeze1890退出0/f728f4，FREEZE a6a9f353…；冻结记录另提交ff623b7。root check78009退出0/646541。原b023已正式获授权固定Python/原build_release.py本地唯一完整新构建一次，必须同freeze前后核验、保存实际审计及四产物，完成V223/V222最终比较；失败停止报告，不自动重跑。不授权部署、重启或远端发布。构建终态及实车效果仍未确认。

后续终态：物化57292和应用89841均实际退出0，仅两metadata变更，238累计合同通过；APPLICATION b6eb4bf7…、完整FINAL-RELEASE-INPUTS4fc7e193…与247业务FINAL-PRODUCTION-SNAPSHOTf41c81e6…已固定。新freeze候选17载荷177543B由root只读seal --check实际0/143612，driver e2127a1b…/SEALaa95a9db…；原53de静态工具审0开放项。root最终19项pins e26bb3cb…已交原53de一次整版双轴审，reviewed=false，所有生产及绑定证据保持。原b023等待审查接收、root批准/提交/新冻结和明确构建授权。尚未完整构建、部署或push。

沿用户授权继续本地集成、独审与出包，未获本轮安装/重启或远端推送授权。Car2修复生产已提交fa7fc49。吒友合法包更新恢复及identity导出、跨应用route最终r2均在独审后精确串行合入；45源197类统一生成206a192a…，原54903真实SDK/11302宿主/API28严格回读终态0，DEX e8b77b167703df7ccb348a4987588090e56d885ce85aaca8841943950986c545。40旧日志输出一致，新增identity/route正例仍0。原74180收尾终态0，集成收据c0682005…及247业务快照9c04ac3a…固定。静态API/实际宿主解析不等于完整反射、Binder/ART或实车通过。

原b023准备29载荷验封通过；实际业务绑定2d5b7f31…后，metadata物化原57292终态0，238累计白名单，V223对比V222、1857累计门禁保持。候选release-plan66fc54ef…、aep306a51a5…，reviewed=false。root apply_metadata原89841正核实际前后库存及原发行合同，尚待终态，不重复执行。原b023只在v223-release-freeze-20261113准备新三阶段冻结驱动候选，生产/Git只读；最终实际收据与驱动将统一交原53de审查，未提前批准/冻结/完整构建。独立网易→返回吒友切源故障、经验候选歧义、严格供词及全地图仍开放，不将诊断增加计为业务故障已修复。

## 2026-11-13 歌词修复生产验证与车1包更新候选接续

后续核心恢复正式独审RESULT9ee7be90…/SEAL9d8606b0…已接收，14载荷226429字节重核、五旧前像及两新文件精确，root实际receive_and_apply --apply退出0。五Java和两新Python已应用，其他Car2受审字节保持；统一生成session81375终态0，45源197类，报告 .work/feature-generation-vjxllsu5/report.json SHA7d1e32ce14d5237087a558b14ef2f95192711047d4a1267eb0a9da3f11403fc9。两组旧日志40输出不变，已装identity导出器对两份真日志1129B与原r2一致，新诊断真阳性0。原session33181执行SDK/宿主/API28验证，5汇编/反汇编命令0，最终一致性及完整宿主不变尚待终态。route原候选完整独审仅R1未扫记零/R2负source覆盖两项，原作者新r2已修待固定封存，原1925封存不变，route未应用；不把诊断或静态通过称跨app已修。Car2本项已本地提交fa7fc49，后续恢复尚未提交/整版批准/冻结/完整包/上车。

本项正式生产独审已交付16载荷2506370字节，规范/规格0开放项，F1/F2实际关闭。root receive_production_review.py实际退出0，固定RESULT30cedc22…/SEAL00672acb…及247项生产快照重核；允许本项提交及后续最小融合，未批准整版发行。原53de接续吒友恢复核心和导出器r2正式审查。

车2r2原独审F1/P2、F2/P2关闭。root重核1052作者载荷和19审查载荷，以固定de22cb30…的真实前像收据实际应用10源，未重放作者监控脚本错误新增行。唯一统一生成exit0，45 Java/197类，报告 .work/feature-generation-jp96nx70/report.json SHA4277e91b8d70dc594d7dcea20b1f91dc45d3581d12aa5c16173d16560bbbeee4。两组真日志40输出与已审作者相等，无真实v8正样本。原session21921实际终态exit0，11302真实宿主/6270SDK成员解析无错误，API28汇编及197类strict回读相等，DEX43b8177bf79dc91b880718b4c93707e570a29cc78b79c78f8c9d716fb44392f6；报告1e524e50…与作者DEX相等。收尾session43793重核完整宿主不变及生产源/生成字节，成功固定快照后交原53de正式生产独审，不提前批准整版。

用户确认此前切网易为独立应用，之后切回吒友。实际V221已有OEM回调接线，F10可定位UID10028的STATE_MISSING；未记候选包的NOT_JOINED不能命名网易，缺入口→pending→提交→metadata/Holder运行关联。此链与吒友更新旧时间锚点问题分别推进。原ff85已封存合法包更新候选2322载荷，SEAL0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a；root实际session28948退出0，67321542字节及五Java当前前像精确核验，未应用。原53de预读发现导出器无限读取E1/P2与拒收F10合法恢复后缀E2/P2，已交原作者新独占r2增量，原封存保持。随后独立music_route诊断接续，不能把诊断当跨app行为修复。

严格供词策略原作者60载荷增量，root实际verify_delivery.py --seal退出0，完整7策略方法/34锚点及原DEX异常保留；实际token getter权限仍开放，无QQ provider注册。生产reviewed=false、未启动新完整APK/AEP、无设备写入/推送。下一包对V222，三项实车故障尚未验收，全地图目标开放。

## 2026-11-12 后续修复主线集成及车1只读取证

主线已实际接收并融合 Owner r3 的 12 项来源，执行前重算 r2/r3 manifest、独审结果和 V222 的 14679 项冻结输入。前像、差异及实际脚本保存在 patches/strict-app-owner-mainline-20261112/，生产 reviewed=false，尚非新发行。统一生成 .work/feature-generation-7ou7p3ud/report.json 退出0，44 Java/194类，SHA256 5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd。实际11299宿主定义与6270SDK定义ABI无错误或未解析成员；194类API28组装及严格回读相等，组装DEX22c8d0565ae81fede52f43f04f4910c93e5042f002057d7be475f66964438df0。实际旧日志回放14既有事件输出和健康输出字节一致，新v7实车0，原53de独审实际生产差异。未注册QQ provider或操作其服务，严格供词仍未完成。

车2空行及180ms过渡由原bfc3作者在 patches/car2-lyric-gap-implementation-20261112/ 独占实施，尚未接收或合入；不把计划或中间源码当修复交付。下一包主对比为V222，原b023仍为唯一完整builder，尚未启动新完整包。

车1 10.66.40.10:35555 只读连接/拉取歌词目录成功，保存 .work/car1-bug-followup-root-20261112T2103/。事件导出1287、旧搜索53、健康614/拒收1，新v6候选0。15:34:58两个候选全部通过旧筛选并歧义；19:31与20:23曲名不匹配、20:15搜索空，不能混为显示故障。健康原文件偏移369162有3574个NUL，车端od只读16字节亦全零，未定原因，不放宽导出器认作有效行。分析与SHA在CAR1-READONLY-RECEIPT.json、CAR1-ANALYSIS.json。未部署、重启或操作播放器。

## 2026-11-12 逐版对比规则、V222磁盘满及同成品续验准备

V222最终本地接收：原恢复session75640实际exit0，19:52:25.374—20:20:41.612；新审计.work/reverify-v222-recovery-20261112T195225251417-44604，原verify/freeze前后/AEP独立结构均0。RECOVERY-RESULT 191e3868e60f5d597d49c4776b834117c9c7e980b5042567c7f547ba81f19341。root receive_recovery.py actual0/89c134重核四件V222+四件V221及最终ZIP、正式接收f8526078e5e588472408d1073a0f313d46f5e963586b474e5e3aa3cee35729d4；主线封存17载荷3359410B，MANIFEST353330ee9e905d86853407f17a5fd75328c9c51a674451e01380bc9281e8a3e9。一次原build+一次续验，无新build/重签，原未知exit/缺失结果保持；原失败审计及out未变。用户V222-V221比较4f4c5f9744f0413afb1badcbbe032b11e9712f28b558bcabd307f435e6bd0440确认仅classes3及3签名条目变化，Manifest/资源/SO/身份一致。AEP b8256566…/207366438B，正式说明docs/media-v222-v221-comparison.md；未部署/推送/完整信封解密或运行验收。

Owner r3作者1102载荷12926409B root验封0，原独审9载荷30332B root重核0/26cb4f，RESULT57c820946e64e448140fa0a98f41a6fbbad9686ae3b73f382da2662faebe5f4c，N1关闭/规范规格0，仅后续版本串行融合，严格供词及QQprovider仍不可报完成。车2原取证会话两次无新增方案工具/文件，root未认领完成，已接手方法级PLAN与五份冻结V222源锚点，patches/car2-lyric-gap-followup-plan-root-20261112；当前仅计划，不混入V222/不恢复旧撤回候选。全地图目标继续开放。

后续实际进展：原53de同成品恢复准备封存11载荷9839149B，主线receive_preparation.py actual0/506ef7验封通过；MANIFEST9ecfc67fd8c34b75f16567bd4f55458bbcb8bdd9e53ddc13ed7c9da8b2867ea1、SEAL41ade564fe6f05624181dcb9c41c9f927a1b63128a33e80ca9dbf2974d9a7e7c、合同47692dc58519d454681eac83a086ab2fb04876e95d1e863969a5a028fe9763bd、driver598b6912348166b4000b0bfad4a3d67df7878118e780611f7ed0c6b9f55891ca。外置开始授权SHA3d54da91e5aa5fc4cf87a4782ef2d3ff5e588c5e7856173b7127db6f6823f028已交唯一b023；实际session75640、root直接查到driver PID44604存活，当前前置只读校验，尚未最终verify终态或正式接收。仍同一四成品，原缺失entry/未知exit保持；不重build/sign/设备/推送。严格Owner原作者r3处理N1，车2原取证会话续交方法级方案，均不改本包。

用户更新每次出包与紧邻上一版对比，本次V222对V221；1109-1433保留历史累计参考。已更新调度说明并新增release-comparison-policy.md、media-v222-v221-comparison.md；新比较脚本只准备，未把失败入口当成功。

V222唯一完整构建build阶段实际0，四成品已生成；最终verify_release.py:201反汇编上一累计基线DEX时E盘Free=0失败，原入口写entry-result亦OSError28。外层session59789实际终态1，原入口及verify精确退出码未知，原entry-result/final-verification缺失，不补造。APK e80da0359c1c33142e4658749861147eb4a81758736e73813c217158d59b8210，AEP b8256566af0fd8bccdf78a8b0c8146762271ecd24f773c880b2b86fd9ddbdefa，仅属生成成功而非最终接受。原只读freeze后检session76277实际exit0，14679输入/freeze b7809ef7…不变。

root将12份旧aep-build下aep-create临时载荷完整迁至C:/Users/W/.codex/build-cache/muwindown-aep-payloads-20261112，156文件2487412766B逐文件SHA校验后以原路径junction保留；恢复约2.49GB。当前失败构建、源码、冻结、out及审计未迁移或删除。初始整目录预哈希因耗时在复制前终止，C目标空，未有源更改。收据patches/storage-recovery-v222-20261112/RESULT.json。原53de准备独占同成品续验driver，唯一b023等待正式委派，不重build/签名/覆盖旧失败审计。

严格Owner r2独审53载荷442455B主线重算actual0，RESULT a633506cfc8d7bff5aef0399ca0f898256e203beef1413a13eb9dd2fbbf5402b，F1/F2关闭、仅N1空选择诊断分类P3。仅允许后续版本串行融合，V222不变；QQprovider和完整严格供词仍未批准。主线接收见strict-app-owner-root-reception-20261112/R2-REVIEW-RECEPTION.json。所有地图目标保持开放，无设备写入或远端推送。

## 2026-11-12 V222正式批准与新冻结

用户随后直接澄清当前为“桌面正常，仅卡片或歌词异常”。本线不按桌面无法使用或救机处理，不执行解除增强或额外重启。V222唯一实际构建18:43:33启动，PID37952、记录器41860，实际build-id multiwindow-05.33.33-20261112-184419814，审计.work/release-20261112T184333282；尚未终态。

原b023最终生产独审封存78载荷，root实际finish.py --check退出0；RESULT7a67046e374312123af8274f3939d3285f3beffa56d1fa6d58ceac423b5482eb、MANIFEST140079c2b54433419d60c306f09a76d568dfa041f68e865fb0c291c8d1515e05、SEALb364e2c42c5a0200aef1a9c7ec1a013c2ccce15f5da05b226a7557b22bd0cc6f。规范/规格0，批准只改reviewed。批准收据6c041f08f8de8f1c363b9d41496dd1941f3d9169a508a32ed98b543f80e13fd8，源提交5a6ac68；新FREEZE b7809ef7a9bfe4662951b8b9613969213cf5c8e194d6d8b74136f08efe8619d6绑定14679输入，主线freeze/check实际exit0，冻结提交f13e8f1。已交唯一原builder完整构建一次；暂未成品/装车/推送。严格Owner修订隔离保持，877载荷23658327字节root重算通过，53de增量复审，未计产品功能或混入V222。

## 2026-11-12 V222候选诊断主线集成

r2独审95载荷root实际验封通过，RESULT 6d81e19f27640f14450bfe4d4df2534b6cb90be07ad481addbbfb2919170e9d0；规范/规格无未关闭项，仅批准诊断增量。主线串行应用3Java/2离线脚本并统一生产生成171类，逐字节等于已审r2；实际当前11276生产定义+6270 SDK、ABI/API28汇编及严格回读通过，DEX4fc52fcf388e02bd02e536f74784b4c62ccd4ab70513ad5d767cb594cb89689b。生产导出两份保留真实event/health日志exit0，12旧输出byteequal，真实v6仍0。新V222元数据reviewed=false，212累计覆盖项；集成封存573载荷、14679生产输入，相对V221精确16变更。最终集成/发行合同独审已交原b023；未批准、冻结、完整新包、推送或部署，不宣称歧义已修复。首次apply前检把无单独before快照的既有exporter误当新增，在第一项写入前中止；后依已核冻结SHA检查前像通过，失败记录保留ATTEMPTS.json。

严格Owner作者候选1495载荷及接收时V221 14675输入root逐项验封通过，独立收据strict-app-owner-root-reception-20261112；原53de接续固定实现审查。未混入V222、未注册QQprovider、未证明真实token用户权限/源端原子时钟。

另一会话人类授权转入救机诉求，主线请求明确当前车辆与具体现象，未自动解除增强或重启。17:54车2只读pidof/dumpsys activity/crash-buffer三命令exit0：当前PID29493、MainActivity resumed；缓冲中存在13:15旧PID26139的reportSizeConfigurations ActivityRecord isExiting异常。此证据不证明当前闪退或该异常由增强导致，也不覆盖像素；原始本地日志在集成目录car2-status，不上传或完整提交。

## 2026-11-11 V218车1部署与故障优先接续

用户授权推送车1并确认安全驻车立即启用。初次connect10060失败，用户告知上线后连接成功；保全V215挂载摘要和PID10410及日志。主线将固定V218 AEP传入唯一设备路径，校验207297798B及完整SHA一致后仅发一次IMPORT_AEP，沿已有合法凭证。11-10 23:59:31.459取得增强成功，buildId匹配；挂载APK摘要2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e，PID自动换为14055，无额外force-stop/启动、无重发。原AEP留存。采集结束只停止本次创建的adb日志监听器。

拉回两份根日志及两份现有歌词日志。新PID计数sr_display17/music_follow23/lyric_health6/music_diag298/turn_diag1，本窗口sr_position0，交原问题会话分析触发门及证据。截图10608B经大小检查后查看为全黑；实际power报告Asleep/OFF，不能据此判断SR空白或恢复。场景像素、音源切换、暂停保词仍未验。部署接收与证据摘要存patches/car1-v218-deployment-reception-20261111/；原始审计.work/car1-v218-install-20261110T235538/。

后续SR路由诊断准备独审主线实际verify_review exit0（52d37a），seal07dd189a4e662149021ee590cddcdd8e5a66365ef6e70d3fd108191a6a6d0ee5，142载荷8091785B，4宿主21方法/114未选保持/21生成族源声明核查。仅准备通过，生产未写，二进制DEX/完整新包仍待。用户新规则写入分工文档：新需求新对话并交代文档，原未解决问题延用原上下文；紧急bug优先，优化及地图随后。

## 2026-11-10 SR新旧现场对照接收

本次证据暂存后的全范围git diff --cached --check退出2：原始javap输出及SF转储含原生尾空白，原始字节受seal保护，不能格式化原证据消除。未执行提交；后续只对本次人工维护说明/脚本/接收JSON执行空白检查，并独立核全部原始证据的Git index字节与工作树相同，不改变任何发行校验条件。

主线18:54:26–31只读6命令均0、PID前后27122，encodedviews8771298f…/SFc2d517b6…；已有decoder定义解析新252View并逐字节重建原成员。新SR父卡片left=-582，与SF position(-576,6)及窗口原点(6,6)相符，不能把新离屏解释倒填旧15:36父卡片首屏/SF左偏的不一致。当前挂载sha256sum实际exit0，7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65仍V215。19:05有限目标页日志exit0/29B/0关键词匹配，不证明历史无切页。

ff85新独占比较已封存；主线实际verify_evidence.py --expected-seal ee9d443ca1d4115867c023427d9638e58791981566edf3a99da8c166787ff02e退出0（ea3674），59载荷2228273B、50来源40快照81选中记录2364标量字节64行SF均一致，verifierWrites=false。另一卡片fault_root_layout位于当前窗口仅为几何/标识结论，不能据此称用户面对错误页。触发根因、间隔事件、RT缓存/最终事务、内部场景及SR恢复仍未证明。主线先前口述19:54为换算错误，已更正北京18:54并保留原始UTC时间及纠正记录；没有改原COMMANDS或旧封存。接收FRESH-COMPARISON-RECEPTION.json；没有设备写入/新包部署/修复或单测。

## 2026-11-10 V218位置诊断实际生成与生产验证

接续ce7ec15后的已审r2逐方法应用，实际9直接目标/5宿主15方法（7替换8新增），保留所有未选方法原字节。保留原30历史前像并补3份真历史前像；新增sr/util生成范围固定23个OEM宿主，未覆盖其原字节。V218保持reviewed=false，仅新增被动位置诊断，不是SR恢复。

实际regenerate_features.py --install会话16396退出0，报告.work/feature-generation-bwgs2wk8/report.json摘要5383d34eb582ce4f7322016fd66fce9e9f4c7fbccf67ca7ee72e6f49f05560a4，35Java/136类逐项等于已审闭包。prepare_tools.py退出0，固定旧V217验证链并准备新目录工具，282宿主检查范围；verify_combined.py会话51444退出0，总287类/1662方法/11978调用，静态错误及未解析继承成员均0，真实组合汇编DEX1599e7f9556c42a45a624bd5b63b2dc72310b407cb35842135e60fd90ec6b0bb。finalize_production.py会话92984退出0，21生产输入变化，收据patches/v218-mainline-integration-20261110/production-verification.json摘要d00ace1a5153ec31b46e6b52ea8393fdbe9bdf2953c91a4565907d81554060e3。仍未批准/提交新生产/冻结/完整构建/装车，0真实sr_position正样本，无设备写入/单元测试/远端操作。

已正式交原b023会话在新独占目录v218-production-independent-review-20261110最终生产及工具三轴独审，完整构建继续等待新批准/提交/冻结；c7b8接新目录14域剩余静态审计，已完成A/B不重复。OEM回调来源分析此前主线实际finalize.py audit退出0，seal ecf4ce153129147843988c9c707b910b418edbdf0635f04a0520615ec072d90d，既有structural refs完整指令字绑定原JAR；仍缺严格SHA1认证、异常handler独立核验与现场时序，不能称SR恢复。

## 2026-11-10 V217累计生产接收

最终累计独审1186载荷与16574来源由主线实际复核exit0，规范/规格/累计工具0项。主线固定接收19目标、8宿主按精确文本差异应用（唯一新增long字段另核），26旧历史前像保持并补4份真实历史前像，隔离local-tools不接收，生成类不手工拼接。实际34源码统一生成131类与独审候选逐项同摘要；280类平台/汇编检查及finalize均exit0，组合DEX与作者/独审同为58aa5a246f8af7347b5f63a37ae7b7658acaac77be39b46c2b918732224f5e30。固定收据`patches/v217-mainline-integration-20261110/production-verification.json`摘要001b12891d21f516538fab4027f88ffa396e9091011de1df33a25fb45eeea4ac，14626生产输入中75变化、14551保持。已交唯一原builder最终生产及5接收工具审查，reviewed=false，未冻结/完整构建。包含音源跟随、封面顺序、暂停保词r3及SR诊断；SR恢复、严格原生供词、第三方循环/收藏未完成或未授权实施。

车1目标Activity客户端dump与编码View树均实际取回，编码249View/160属性；相邻Surface和PID记录保留。祖先标准scroll/translation/rotation=0、scale/alpha=1，View首屏但Surface左偏一页且可见区空，继续由SR专线追位置更新，不能报根因闭合。图片均先核1048576B限制，无配置写入/切页/重启/日志清除。

本文件记录工具、环境与排错过程；功能行为、发布状态和实车结论只在对应功能文档或项目进度中维护，并在此处链接。

## 工具清单

| 工具 | 命令或路径 | 版本/探测结果 | 本任务用途 | 状态 | 首次确认会话 |
| --- | --- | --- | --- | --- | --- |
| Java | `C:\Program Files\Microsoft\jdk-17.0.18.8-hotspot\bin\java.exe` | openjdk 17.0.18 LTS | apktool 回编译 / AEP / apksigner | 已使用 | 2026-11-04 rebuild |
| Python | `C:\Users\W\AppData\Local\Programs\Python\Python314\python.exe` | 3.14.5 | 摘要/AEP/静态对账脚本 | 已使用 | 2026-11-04 rebuild |
| Android build-tools | `C:\Users\W\AppData\Local\Android\Sdk\build-tools\36.1.0\` | aapt/apksigner/dexdump 36.1.0 | badging/验签/dexdump 对账 | 已使用 | 2026-11-04 rebuild |
| apktool | scoop shims（`apktool`） | 安装中（2026-11-04） | 解包/回编译 smali 与资源 | 已使用 | 2026-11-04 rebuild |
| Git Bash | PATH 需内联补 `/usr/bin`、工具目录 | 环境异常：默认 PATH 缺 /usr/bin | 全部命令 | 已使用 | 2026-11-04 rebuild |

## 已处理问题

| 日期/会话 | 现象和关键错误 | 确认原因 | 修改或处理 | 复查结果 | 状态 |
| --- | --- | --- | --- | --- | --- |
| 2026-11-04 rebuild | Git Bash `ls`/`which` 等全部 command not found | 本会话 PATH 缺 `C:\Program Files\Git\usr\bin`，也无 java/python | 每条命令内联 `export PATH="/usr/bin:..."` | 命令恢复可用 | 已修复 |
| 2026-11-04 rebuild | scoop 安装需 PowerShell | shims 调 powershell.exe 不在本会话 PATH | PATH 内联补 `/c/WINDOWS/System32/WindowsPowerShell/v1.0` | 待复查 | 已知限制 |
| 2026-11-04 rebuild | GitHub/Maven Central 直连超时（curl exit 28），scoop 卡死 | 网络环境不可达 GitHub | apktool 2.11.1 改从阿里云 Maven 镜像下载（31,750,238 B），`java -jar` 验证通过 | 2.11.1 可用 | 已修复 |
| 2026-11-04 rebuild | javac 报 GBK 不可映射字符 | 本机默认编码 GBK（延续既有经验） | javac 加 `-encoding UTF-8` | 编译通过 | 已修复 |
| 2026-11-04 rebuild | d8 报 Invalid output: logdex | d8 输出目录必须预先存在 | 先 `mkdir -p logdex` | d8 成功 | 已修复 |
| 2026-11-04 rebuild | baksmali 独立 jar 无主清单属性且缺依赖 | org.smali 瘦 jar | 改用 apktool 内置 shade：`java -cp apktool.jar com.android.tools.smali.baksmali.Main` | baksmali 成功 | 已修复 |
| 2026-11-04 rebuild | apktool b 报 aapt2 "failed to open directory"（中文路径）+ smali 语法错 | aapt2 Windows ANSI 路径无法处理 `车机项目` 中文目录；ssLogGeom 插入时误删 sCleanupSR 的 `.method` 头 | ①`subst X: E:\W桌面\车机项目` 后走 `X:\muwindown\...` 纯 ASCII 路径构建；②补回 `.method private static sCleanupSR()V` 头 | 重建中 | 已修复 |
| 2026-11-05 v2 | aep.py create/verify 报 `ModuleNotFoundError: aep_protocol` | **技能于 2026-11-05 07:39 整体更新**：AEP 格式升级 v2（schemaVersion=2），新增 aep_protocol/aep_license/aep_runtime/build_aep/check_apk/install_runtime 脚本与运行时注入库要求 | 重读更新版 SKILL.md 与 references，改走新流程 | 新流程跑通 | 已修复 |
| 2026-11-05 v2 | build_aep.py 的 aapt dump badging 报 "Illegal byte sequence"（subst X: 也无效） | aapt.exe（原生工具）内部按 UTF-8/ANSI 处理路径，中文真实路径必败；且 build_aep.py 对全部路径参数做 `Path.resolve()`，subst/junction/短路径均被还原为中文长路径 | 建 `C:\aep-build` 纯 ASCII 构建镜像（robocopy 全量 + input/metadata/.local 拷入），在镜像内跑 build_aep.py，产物回拷 | 构建通过 | 已修复 |
| 2026-11-05 v2 | build_aep apk-check 失败：RuntimeDex javac 报 Opcodes 构造器/classSection 为 private | Maven Central 的 `apktool-cli-2.12.1.jar`（32.9MB，阿里云可下）与官方 GitHub 发行版 `apktool_2.12.1.jar`（25.9MB）捆绑的 smali API 不同；技能固定要求官方发行版 | 经 ghfast.top 代理下载官方 `apktool_2.12.1.jar`，RuntimeDex 编译通过后重跑 | 全链通过 | 已修复 |
| 2026-11-05 v2 | 新 APK 证书 SHA 与前日不同（30bf7974 ≠ 7b3ed7c8） | 镜像 `.local/` 未带签名 keystore，sign_apk.py 在镜像新生成 | 旧 keystore 保留为 `.local/app-enhance-signing-v1-legacy.keystore`；新 keystore 回收为正式 `.local/app-enhance-signing.keystore`（v2 线稳定身份） | apksigner 复核 30bf7974 | 已修复 |

## 会话记录

### 2026-11-05 07:40 Asia/Shanghai - AEP v2 重新出包（VIN 模式，新技能流程）

- 触发：用户要求"V2 版本的包/重新出包"。发现 **app-enhance 技能已于 2026-11-05 07:39 更新**：AEP v2（schemaVersion=2）、运行时注入库强制接入、VIN 激活模式（`--activation-mode vin` + `aep_license.py` 发码）——用户最初"VIN 模式 AEP 产物包"目标在新技能中获得确切含义。
- 授权范围：同前（离线构建/签名/AEP/静态验证；不安装、不连车、不发码——发码需用户提供实际 VIN，私有通道）。
- 实施要点：
  1. 运行库接入：`RuntimeInjector` 经 `install_runtime` 流程进 classes.dex；入口按技能认可的 attachBaseContext 形式接入 `com.hozonauto.commonbase.base.BaseApplication;->attachBaseContext`（framework super 之后、initCommon 业务之前；App 类无自定义 attach，继承链审查见 `metadata/entrypoints.json`）；Manifest 原包已为 `extractNativeLibs=false`，零变更。
  2. 作者凭据：`aep_keys.py author --id muwindown --name muwindown`（一次性，`.local/aep/`，公钥指纹 `8c553b9f…efe2`）。
  3. 元数据：`metadata/aep.json` 重写为 v2 模板格式（enhancementId=com.hozonauto.multiwindow、activationMode=vin、产品版本 V2.0.0）；entrypoints 审查矩阵同目录。
  4. 构建：`build_aep.py`（vin 模式，apktool 官方发行版 2.12.1，arm64-v8a）——详见已处理问题表的路径缺陷与官方 jar 两条。
  5. 构建环境：`C:\aep-build` 纯 ASCII 镜像（构建后已删除镜像内重复的作者私钥）。
- 产物（`out/`）：
  - APK `multiwindow-05.33.33-20261105-0752.apk`：207,665,158 B，SHA-256 `bb1fe176…4b040`，v1/v2/v3 签名+16KB 对齐（zipalign16K），证书 SHA-256 `30bf7974…ccdb0f`（v2 线新 keystore，见已处理问题表）。
  - AEP `多窗口桌面-哪吒 L（EP32）-V2.0.0-2026-1105-0752.aep`：207,672,090 B，SHA-256 `379ab2a9…cbfc`，**formatVersion=2，activationMode=vin**，hostMinVersionCode=228（车端加载器最低版本要求），authorKeyFingerprint `8c553b9f…`。
  - 发行记录 `multiwindow-05.33.33-20261105-0752.json`（target ep32-2.0.0，不可覆盖）。
- 验证：
  - build_aep 内置全链：runtime/apktool-build/apk-sign/apk-check/aep-create/aep-check 全部"完成"；apk-check（`audit/evidence/build-v2/apk-check.log`）：allDexScanned=true、入口 BaseApplication.attachBaseContext（classes2.dex）verified、runtimeClassVerified、libaep.so ZIP_STORED+16KB、签名 verified。
  - 独立 `aep.py verify --mode structure --include-header`：headerVerified/loaderSchemaVerified=true（scope=structure-signature-only，payload 检查由 create 生成自检完成=true）；认证头解析留证 `audit/evidence/authenticated-header-v2.json`（name/description/compatibility UTF-8 无损）。
  - 重提取对账（本工程 audit/ 口径）：`check_expected.py` **24/24 PASS**（预期更新为 +RuntimeInjector（classes.dex）、+BaseApplication.attachBaseContext 修改、zip 新增仅 META-INF+lib/arm64-v8a/libaep.so）；`classify_artifacts.py` **CLEAN**（构建工具保值差异同前口径）；`native-diff`：libil2cpp.so 仍 **0 字节变化**；complete_audit 通过（20 类/81 方法 = 业务 78 + 运行库）。
- 边界：离线构建结果；未安装、未连车、未做设备导入验证（runtimeVerified=false 如实记录）；激活码已发放 2 码（见下节）。
- 关联：`metadata/entrypoints.json`（审查矩阵）；旧 v1 格式包 V1.4.0（2026-11-04）保留为历史产物（新格式加载器 hostMinVersionCode=228 起）。

### 2026-11-05 08:10 Asia/Shanghai - VIN 激活码发放（2 码）

- 交付方私有渠道提供 2 个车端身份（VIN 不入本日志，存 `.local/aep/vins-20261105.txt`，gitignored）。
- 发码：`aep_license.py issue --aep out/多窗口桌面-哪吒 L（EP32）-V2.0.0-2026-1105-0752.aep --vin <文件读取> --author-key .local/aep/author-private.pem --license-id <id> --output .local/aep/licenses/<id>.txt`；随即 `verify` 双向核验。
- 结果：`lic-20261105-01`（VIN 掩码 LUZFGBJC****547）与 `lic-20261105-02`（VIN 掩码 LUZFGBJC****558），均 ISSUE_OK + VERIFY_OK，退出码 0；码文件 491/492 B 存 `.local/aep/licenses/`（私有目录，gitignored，不入 out/ 不打印）。
- 绑定说明：码绑定作者公钥（`8c553b9f…`）+ enhancementId（`com.hozonauto.multiwindow`）+ VIN，**不绑定** releaseId/APK 摘要——同范围更新复用原码；换作者公钥/增强 ID/VIN 才需新码。
- 边界：未在设备导入/输入激活码（需 L2 设备授权）；发码机访问限制由交付方自行管控。
- 关联：构建与验证见上一节；使用说明见 `docs/spec-acceptance.md`。

### 2026-11-04 00:30 Asia/Shanghai - EP32 增强重建（spec：specs/ep32-enhancement-rebuild/spec.md）


- 授权范围：离线读取/解包/修改 smali 与资源/回编译/签名/AEP 生成与静态验证；不安装、不连设备、不连实车（L2/L3 未授权）。
- 工作目录：`E:\W桌面\车机项目\muwindown\HozonMultiWindow-app-enhance\`（app-enhance 技能默认 WORK_ROOT；按 `input/ reference/ target/ out/ .work/ docs/` 组织）。
- 输入与基线：`input/original.apk`（拷贝自仓库根 `HozonMultiWindow.apk`），SHA-256 `28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811`（与原 AEP 认证头 stockApkSha256 一致——同一 stock 基线确认）。versionName `3.10.25.1411.534eb14.P`（待 aapt 复核）。
- 参照物（只读）：`.aep-verify/enhanced-payload.apk`（原 V1.3.1 增强包解密载荷，SHA-256 `ffe17329…0af95f6a`，与认证头一致）——F1–F7 smali 移植参照；`docs/ep32-enhancement-audit/`（REPORT/EXPERIENCE/evidence）——方法级证据；`specs/aep-enhancement-replay/tickets/`——验收标准。
- Git 状态：`main` @ `49ec8d2`；本 WORK_ROOT 为新增未跟踪目录（`*.apk` 已被 .gitignore 排除）。
- 决策（spec 决策 8 / 工单 08 已关闭）：**native il2cpp 补丁本轮不复刻**——最终 APK 的 libil2cpp.so 必须与 stock 字节一致；AEP 元数据必须如实声明全部改动（含 native 未改动这一事实与原因）。
- 新实现（无原包对应）：工单 10 统一滚动日志 `/sdcard/Download/Mutwindown/`（双文件轮转、单份 10MB、全功能域埋点）。
- 任务相关工具：见工具清单。
- 调查与实施：
  - 00 基线核对：stock 解包 11095 类，与原审计一致；stock SHA-256 与原 AEP 认证头 `stockApkSha256` 一致（同一基线）；12 个接缝类全部存在且从参照增强载荷（`.aep-verify/enhanced-payload.apk`，SHA `ffe17329…`）解包对照无签名漂移——参照包与 stock 的 smali 差异恰为 12 个预期类 + 5 新类 + R$drawable，其余 41 文件差异均为 `= null/= false` 静态字段初始化器表示性伪差异（apktool 回编译丢冗余初始化，语义等价）。
  - F1–F7 移植：12 个改动类 smali + 5 个 roadtest 新类（classes2）+ 13 个新资源（9 XML + 4 PNG）+ public.xml，从参照解包整体复制；Manifest 与 stock 零差异。
  - F10 新实现：`RoadTestLog`（Java→d8→baksmali 生成，10 方法）落 classes2；12 处接线：RoadTestReceiver（onReceive/ssApplySwap/ssInit/ssNextNamingMode/ssRefreshAdasIcons/4 个 ssSave*）、SrUnityHelper.sendNnpStateOverride→ssLogGate、EnvironmentData.sAppendSR→ssLogSR、setEnvironmentData→新增 ssLogGeom()V（1Hz 节流读私有静态字段）。
  - 回编译：aapt2 中文路径问题经 subst X: 解决；apktool 2.11.1（默认 aapt2）构建成功 out/unsigned.apk。
  - 签名：`sign_apk.py` v1/v2/v3 + 16KB 对齐，`out/multiwindow-05.33.33-20261104-0104.apk` SHA `f66185a9…c61`，207,042,497 B，证书 SHA `7b3ed7c8…1f7`。
  - AEP：`new_aep_record.py`（target ep32-1.4.0）→ `aep.py create` → `多窗口桌面-哪吒 L（EP32）-V1.4.0-2026-1104-0104.aep`（SHA `cacaa37f…42a`，207,045,128 B）→ `aep.py verify` 三项全 true exit 0。
- 错误处理：见已处理问题表。
- 验证（重提取对账，audit/ 目录复用 EP32 审计口径脚本）：
  - dexdump 双包 3 DEX → `audit_package.py`：类 11095→11101（+6：5 roadtest + RoadTestLog），42+1 处既有类方法变化，字段变化与参照一致；`native-diff.json` **changed_bytes=0**（红线达标）。
  - `complete_audit.py` + `classify_artifacts.py`：资源 +13 ID、0 删除；构建工具保值差异全量机器归类（1084 颜色标签同值 + 1 attr 掩码 + 328 XML 别名/5 颜色标签 + 39 `$→ss_` 别名 + 7 个九宫格 PNG 重编码——后两者与已验收 V1.3.1 同款，PNG 层 918/918 条目与 V1.3.1 载荷字节一致）；结论 **CLEAN：零功能变化**。
  - `check_expected.py`：**24/24 PASS**（类/方法/字段/native/资源/XML/PNG/Manifest 语义/权限/zip 层级）。
  - apksigner 复验 `Verifies`，仅 v3 true；badging 包名/版本与 stock 一致。
  - 工具链考古记录：颜色类型标签 0x1d→0x1c 为 apktool 2.10/2.11 解码信息丢失（参照包由本仓不可复得的工具链变体构建），已按保值差异声明口径处理，详见 `docs/spec-acceptance.md`。
- 未完成：设备/实车验证（L2/L3）未授权未执行。
- 关联功能记录：本目录 `docs/domains.md`（功能域实现与验收）、`docs/spec-acceptance.md`（spec 逐条验收声明）、`docs/baseline-and-seams.md`（工单 00 交付物）、`audit/`（脚本与 evidence/）。

### 2026-11-05 15:59:29.000 +08:00 - 当前工作区构建目录与授权边界调整

- 目标：将今后的构建环境根目录切换到当前工程，不再使用工作区外构建镜像；同步交接约定及项目记忆。
- 授权：用户明确允许在 `E:\muwindown` 内执行构建、对账、Git、文档等项目操作；任何工作区外操作均须事前获得明确批准。旧 `C:\aep-build` 例外撤销，本次不访问、不迁移、不删除旧镜像。
- 当前 WORK_ROOT：`E:\muwindown\HozonMultiWindow-app-enhance`；输入、源码、元数据、凭据、临时文件与产物均使用工程内对应目录。原始输入、参考基线及已发布记录仍保持不可覆盖约束。
- 会话开始 Git：`main`，`git status --short --branch` 显示干净。版本基线沿用现有 V2.0.0 交接记录；本次不修改 APK、AEP、签名身份、作者身份，不重新计算发布摘要。
- 工具：已执行 Git 状态检查及工程内路径检索；未调用 Java、Python、apktool、Android build-tools 或外部服务，未安装工具。
- 初步检查：受版本管理的工程配置中未发现独立构建入口；旧路径出现在历史日志/交接及不可覆盖的发行记录中。历史发行记录保留原始路径以维持可追溯性，不作全局替换。
- 验证边界：本次为构建位置与授权规则调整，不代表已重新构建、对账或实车验证；后续首次构建需先确认工程内工具/凭据齐备、AEP v2 工具链兼容，缺失时不得自行从工作区外取回。
- 完成：交接文档已更新当前工作区、构建根目录及撤销镜像例外；规则固化至 `.workbuddy/memory/MEMORY.md`（仓库根目录下）并追加当日日志。历史发行记录和原构建证据未改写；未发现需调整旧镜像路径的现行受版本管理构建脚本。

### 2026-11-05 17:53:02.000 +08:00 - 全功能静态审计与实车清单

- 用户确认：源码与现有V2.0.0成品证据核验，重点四按钮与两色带问题；仅调查和文档，不修改业务代码、不出包、不连接设备、不安装、不发码。
- 开始状态：main；前序文档与记忆改动保留，另有用户新增交接文档未触碰。输入版本沿用V2.0.0发行记录，未重写任何发行摘要。
- 方法：两个只读调查分支分别追踪按钮/状态/Unity边界和其余功能；协调者复读NNP映射/回写、日志append、清理与网格分支；原spec位于仓库根specs而非工程子目录。
- 工具：Git状态/差异检查，文件读取/检索。PowerShell内置摘要与ZIP检查尝试被安全检查在Add-Type处阻止，未绕过，未取得本轮APK重提取结果。未调用Java、apktool、Python、ADB或外部服务。
- 结论与证据：见 `docs/functional-roadtest-20261105.md`。左二存在NNP状态域混写；右一存在激活/暂停组合条件但渲染不可静态证实；另有几何、日志保留及ADAS关闭保持的确定反例。
- 交付：测试手册含静态证据表、广播速查、36项主测试（T01–T13、B01–B08、G01–G06、L01–L09，共36项）及12组合命名子检查、结果回填模板、安全边界；本地地图与工单记录执行范围。
- 未完成：最终APK本轮逐方法对照受限，沿用历史证据但不计本轮通过；未做ART/设备/Unity/实际文件写入验证，runtimeVerified=false。不修改历史PASS记录冒充覆盖业务语义。

### 2026-11-05 19:42:32.000 +08:00 - 日志容量修复与状态诊断实施准备

- 用户授权日志修复及状态诊断：F10固定两卷各10,000,000B；F1单卷5,000,000B、总100,000,000B、最长7天；不增加低空间停写阈值，不更改其他业务逻辑，不出包、不连接设备。
- 补充：记录动作时的真实状态、状态来源、判断、结果与未知边界，不仅记录调用了什么；统一毫秒时间戳。覆盖时长等实际车端日志返回后测算。
- 已读取现有Java源 `.work/logsrc/com/hozonauto/multiwindow/roadtest/RoadTestLog.java`，确认时间格式为yyyy-MM-dd HH:mm:ss.SSS、轮转只append且会删除目录其他条目的根因；源码生成类须改Java后重新生成，不能只改产出smali。
- Git状态保留前序文档与用户文件；本轮尚未修改产品代码。下一步先失败验证，再修复并验证；JDK/Android工具在工作区外，按授权约定须先请求本会话限定使用许可，输出、缓存和测试文件限定工程.work目录。无需安装或下载。
- 2026-11-05 19:47:37.000 +08:00 用户批准本会话限定使用现有JDK17/Android build-tools；Java17.0.18实测可用，未修改安装目录。并行任务遇429/524，检查未产生代码变更，转为协调者直接实施。
- 2026-11-05 19:59:01.486 +08:00 隔离失败验证：原日志源码仅重定向目录和缩小常量至512B，运行30条中文记录及超长记录后两卷为11120/2082B，bounded=false，unrelatedPreserved=false。验证全部在.work/log-verification；无车端/真实用户文件参与。首次验证脚本局部变量java遮蔽包名导致编译错误，重命名sourceFile后才获得上述有效失败。
- 2026-11-05 20:03:52.112 +08:00 新权威源码target/java/com/hozonauto/multiwindow/roadtest/RoadTestLog.java修复F10写前UTF-8预算、旧卷截断、无关文件保护和超长记录有界截断；同一隔离验证两卷510/424B，bounded=true，unrelatedPreserved=true。此结果仅覆盖这些场景，不代表并发、多进程、I/O异常、迁移全覆盖。
- JDK --release 8编译及D8 --min-api 28生成独立DEX通过，未包含编译桩类。官方apktool JAR的baksmali.Main没有main入口，javap确认实际API后用工程内Disassemble.java调用Baksmali.disassembleDexFile成功；输出仅在.work/log-verification。未触碰被拦截的历史APK读取。
- 当前阶段：新Java与独立DEX已有F10基础修复，尚未替换宿主smali；F1容量/七天清理、独立时间节流、状态诊断和全面验证仍未完成，不作完成声明。
- 2026-11-05 20:47:23.198 +08:00 继续实施：新增target/java/.../SrLogStore.java，有界UTF-8记录、F1严格命名文件管理、写前单卷/总量预算、7天淘汰、文件锁及异常隔离；隔离缩小512B/2048B连续60次写入通过，逐次检查单卷与总量、过期测试文件清除、无关备注保留。该验证尚未覆盖多进程/磁盘故障/超长输入及所有历史命名迁移，不能声明完整通过。
- F10 Java补充开关动作对应状态快照、source/observed_at、pending/returned/consumer=unknown区分；gate/srfile改用System.nanoTime单调1Hz。发现并修正并发残留修改造成旧计数字段引用编译问题，当前两个Java源--release 8编译通过；20:40:17.910的F10容量复查仍通过510/424B且保留备注。
- .gitignore原先忽略整个target，已仅放行target/java权威源码，仍忽略decoded及构建产物。注意所有新增Java尚未接入宿主；F1现有两条直接写入路径未替换，新增状态来源方法也未接线，当前APK不受影响。接下来必须完成宿主接线、生成全部内部类smali、寄存器/异常区间审查和DEX验证，再报告完成。
- 2026-11-05 20:51:43.000 +08:00 继续接线：EnvironmentData.logSRFull删除直接FileOutputStream/PrintWriter，所有分段输出改SrLogStore.append并清空StringBuilder防累计重复；采集异常catch后限频记录，不中断后续SR；sAppendSR改走同一存储，sSrFrameTick采样改ssTick单调时间。旧清理/路径方法暂留但不再处于这两条写入链。
- 新日志Java及SrLogStore$1内部类完成D8与API反汇编并接入smali_classes2；首次命令双引号导致$1展开丢失，D8重复类失败，改单引号完整路径后成功，无桩类入DEX。DrivingStatusHelper增加NNP原始/Pilot归一化来源日志，AdasNnpView增加归一化回写日志；不更改原业务状态映射。
- 当前未决：宿主smali修改后尚未完成独立汇编检查；apktool JAR中尝试的Smali API类不存在，需要核实真实汇编入口，不能视为通过。F1单条数组序列化上界、其他print链节流、geom采样、Unity/SR前置及ADAS生命周期来源等诊断仍需补齐；多进程/磁盘失败测试待执行，未出包。

### 2026-11-05 21:42:55.664 +08:00 - 日志序列化上界与调试入口采样

- 补录此前宿主验证：通过官方JAR的SmaliBuilder/DexBuilder API完成classes2/classes3完整分区汇编；geom改独立1Hz，sendSRData补未初始化/null输入跳过原因。只证明汇编，不证明ART或实车运行。
- 当前EnvironmentData.logSRFull的30处数组遍历经源码结构检查先失败（30处裸array-length、无保护），随后统一调用日志专用sLogArrayLimit(Object,StringBuilder)：每字段最多记录256项，输出count/recorded/truncated；null记录missing=true且该字段循环零次，不修改业务数组。源码接线检查通过；这不是大数组/null运行行为测试，也不称完整TDD。
- printLog投递前增加独立env_print_sample单调1Hz：先确认旧入口无门控，再检查门控位于Runnable创建之前。只能限制投递速率，不能证明队列绝不积压。
- printStaticObjs原检查动态id而遍历s_id，已最小更正为检查s_id；修改前后源码断言分别失败/通过。关联数组判空、长度一致性和异步混帧问题仍待处理。
- 21:41:58.457 +08:00全量classes3汇编退出0、stderr空；其后单行s_id修正于21:43:18.141 +08:00再次全量汇编退出0、stderr空。首次重启汇编因Assemble.class缺失失败，重新编译现有Assemble.java后成功，未更换或下载工具。
- 未完成：旧四个print明细循环的上界/关联数组保护、完整状态来源/回执、锁竞争与I/O诊断、并发/故障场景、可重建补丁纳管；未出APK/AEP，未访问被拦截历史APK，未安装或连接设备，runtimeVerified=false。

### 2026-11-05 22:49:04.186 +08:00 - 并行日志修改集成

- 用户要求多agent并行；按文件独占分工完成旧打印链、状态来源和F1存储诊断。一个存储分支遇并发额度失败，未计产出；后续独立分支完成修改，协调者读取实际文件并统一生成。
- EnvironmentData四个print入口改共享有界序列化：最多扫描256行、文本预算16384字符，捕获数组引用，逐字段记录真实长度、null/short和截断统计；输出atomicFrame=false。保持明细字段顺序/过滤/浮点格式，不改业务数组；仅普通异常隔离，不承诺VM错误或跨字段同帧。
- RoadTestLog保留Pilot/NNP raw/normalized四路最近值/来源/时间，未观测明确unknown；值变化即时、相同值1Hz；gate比较排除观察时间避免逐帧误判变化。DrivingStatusHelper补Pilot raw，RoadTestReceiver公共返回点补结果接线，明确effect_applied/rendered未知。
- SrLogStore补锁竞争累计/限频摘要、清理文件与字节累计/失败回执、创建最多32次冲突、目录/追加/删除canonical检查；容量与七天规则不变、不加低空间停写阈值。F10自身写失败仍不可见，不能称全链诊断完成。
- Java --release 8编译、D8 --min-api 28、API反汇编成功；当时仅集成RoadTestLog、RoadTestLog$StateObservation、SrLogStore、SrLogStore$1四类（后于2026-11-06发现漏合成类RoadTestLog$1，已改全五类；不能视为当时闭包完整），确认编译桩RoadTestReceiver未入生成DEX。完整classes2在22:48:41.767、classes3在22:49:04.186汇编退出0，stderr空。
- 未新增/运行单元测试；本轮源码/编译/DEX证据不等于运行验证。剩余F10错误可观测、SR暂停/生命周期/帧关联诊断、故障并发验证、补丁纳管及手册修复状态更新，runtimeVerified=false；不出包不设备操作。

### 2026-11-06 07:40:31.486 +08:00 - 故障后备与SR状态最终离线集成

- F10新增失败/锁竞争累计、阶段分类、毫秒时间戳1Hz非递归android.util.Log.w后备；恢复记录预留UTF-8预算附累计摘要，完整资源关闭后确认已报告。经现有SDK android-36.1/android.jar编译、D8及反汇编成功，当时仍仅接入四个生成类（后续已纠正为全五类，见08:30:55.520记录），无编译桩混入。
- SrUnityHelper及$2已补回调入口、paused/current_sr_false/allowed前置原因、初始化/销毁/setter状态和Unity发送调用正常返回；固定键1Hz，consumer=unknown/frame_link=none。独立审查发现纯日志方法缺异常边界，已对sObserveSR增加Throwable捕获，保护区不包含业务逻辑。
- 最新完整classes2于07:39:34.940、classes3于07:40:31.486汇编退出0且stderr空。此前后台任务记录失效未计为成功，以本次实际输出为准。汇编不等于ART类型验证或运行验证。
- scripts/snapshot_log_methods.py与metadata/logging-method-snapshot.json已保存6宿主44完整方法和SHA256；新增显式--refresh后刷新并--check通过。快照apply_ready=false，不含可信preimage/完整字段骨架/依赖，不能宣称可独立自动重建APK；文件仍未提交。
- functional-roadtest-20261105.md追加新源码修复状态，保留旧包审计风险；新包尚未生成，实车结果未填。git diff --check通过。
- 仍未完成：多进程/锁竞争/磁盘故障及恢复等运行验证、严格同帧关联、完整可回放构建补丁。同步文件I/O和类监视器仍可能等待，不能宣称完全不影响SR时序。没有扩展到异步队列架构或业务算法，不出APK/AEP、不设备操作，runtimeVerified=false。

### 2026-11-06 08:30:55.520 +08:00 - 完整生成闭包及宿主受控恢复

- scripts/restore_log_methods.py和patches/logging-hosts保存六个当前完整宿主、manifest；metadata/logging-generation-dependencies.json保存Java/工具摘要、ABI桩、生成步骤。restore只向显式独立副本创建缺失文件，已有异版、链接、真实target拒绝；matching副本复核6宿主44方法通过。首次误用不存在的decoded子目录被拒，查实际目录后用matching成功，零覆盖。
- scripts/regenerate_logging.py在全新.work输出分离ABI桩、递归收集全部Java编译class、D8、反汇编、内部/宿主引用核验；两次生成的5 class/1 DEX/5 smali共11产物逐字节一致，独立报告保存于.work/logging-generation-qhzt5zl2。
- 纠正前序“四类已完整”说法：旧产物方法描述符实际引用RoadTestLog$1，但手工D8输入遗漏。全新生成含五类、日志内部引用无缺项；协调者接入全部五类，更新依赖清单及脚本期望集合。08:30:55.520完整classes2汇编退出0、stderr空；原先仅汇编成功不能证明引用类完整。未读取历史APK，不能据此断言旧发行APK缺类。
- 旧隔离探针不计当前并发/恢复通过：LogBehaviorProbe仍使用SrFileLog旧名，另缺Android Log编译/运行依赖；未重跑。另一个恢复分支曾报告3项行为测试，协调者未将其计为产品验证；后续不新增/运行单元测试。
- 本轮无APK/AEP、无设备、无Git提交。受控恢复仅覆盖保存的当前宿主和日志生成链，不构成原厂增量补丁或完整独立APK工程。Android Logcat/权限/多进程/磁盘满及恢复/同步I/O性能仍无运行证据；/sdcard别名、硬链接和检查操作竞态保护边界需目标环境验证，runtimeVerified=false。

### 2026-11-06 09:18:56.577 +08:00 - 日志修复版出包前置核对

- 用户要求出包并进行实车验证，进入构建阶段；本次仍仅日志修复，不修左二/右一色带业务。沿用当前WORK_ROOT、既有作者身份、增强ID及VIN模式，不覆盖历史发行。
- 核对唯一完整入口build_aep.py及签名流程；原APK、decoded、既有keystore、作者私钥/profile、官方apktool、已获准JDK17及Android build-tools均存在。凭据只核对存在性，未打印内容。
- 前置阻塞：当前skill/assets/platform-config.json指向platform-public.pem，但该公钥不存在；工程文件名检索及.local精确范围核对亦未发现平台配置/公钥。未运行完整构建，未生成新APK/AEP；不自行生成替代平台公钥，不访问旧镜像，已请用户提供原文件或具体路径。
- 当前metadata/aep.json仍是V2.0.0旧发行说明，正式构建前需以准确日志修复说明准备新发行，不延用“导航线稳定显示”等未经实车证明的表述。独立只读审查另发现patches/logging-hosts/manifest.json说明仍称四类，实际生成依赖清单为五类；尚未修改，该文字不作为类集合依据。
- 实车连接/驻车及手动导入或ADB操作范围尚待用户确认；未执行adb devices、网络连接、安装、导入或广播，runtimeVerified=false。

### 2026-11-06 11:28:42.806 +08:00 - task42 五类生成与六宿主最终离线集成

- 本次授权仅继续源码集成和静态汇编；禁止单元测试、设备、历史APK读取、轨迹算法/线程池改造、出包及提交。已先加载app-enhance、核对task42/task50与真实文件；当前无Java/Python构建进程，生成与最终汇编另行核对输入未并发变化。没有覆盖前序RoadTestLog.java已同步的新source与r3=3。
- 核实Helper在回调前发布normalized sNnpState、View仅更新本地状态不反写、EnvironmentData和SrUnityHelper的r3均为3，ssLogDecisionPts具固定键1Hz/Throwable隔离；轨迹计算和线程池未改。override已有初始化skip/null skip/桥接返回，consumer=unknown/rendered=unknown/unity_ack=none，非消费ACK。补缺仅将sendSRData两个直接日志skip分支复用已有sObserveSR的1Hz/Throwable隔离，并补发送返回unity_ack=none/rendered=unknown；业务调用不纳入日志catch。
- 阅读scripts/regenerate_logging.py和metadata/logging-generation-dependencies.json输入校验；先更新RoadTestLog源SHA/大小，再刷新6宿主47完整方法、patches/logging-hosts六份完整源码与manifest摘要；restore说明不再硬编码44方法。旧四类记录已补漏项纠正，不改历史事实。
- 全新生成：.work/logging-generation-q2b34gvc/report.json。获准JDK17/SDK只读，工具SHA验证后javac --release 8、D8 --min-api 28、官方apktool API28反汇编，11条命令全部exit=0。审查5类无增删，仅RoadTestLog.smali变化（新source/枚举/r3/开关边界和调试行号）；其余4类字节一致，已将全部5类显式集成target/decoded/smali_classes2并更新generated_smali摘要。更新后清单再次在全新.work/logging-generation-fov7kgyf生成，全部5类与target逐字节一致，11条命令全部exit=0。
- 引用闭包：两轮new_closure缺失日志类/未解析本地及receiver成员/外部类、DEX类型、6宿主到日志成员均为空，编译ABI桩未入生成DEX。边界仅日志及直接宿主成员，不声称全工程OEM/JNI闭包或ART通过。
- 使用既有.work/log-verification/Assemble.java（复制至本轮.work/driver，未改其API28逻辑）编译exit=0。最终留证.work/logging-generation-q2b34gvc/integration-report.json：Assemble classes2与classes3各exit=0、stderr=0；snapshot --check exit=0（6宿主47方法）；restore --decoded .work/logging-generation-q2b34gvc/host-check --check exit=0、零写入，未对真实target恢复。首次误将patches/logging-hosts作为check目标被脚本路径保护拒绝，未写入，随后按允许的.work独立副本执行；该拒绝属校验脚本路径规则，不是工具权限拒绝。
- 最终classes2：772类，2,037,324B，SHA256 5bc6ae6bee31af2c277e0b157527e978f89e89dea737f7f76131b761d81bf9af；classes3：4831类，5,170,152B，SHA256 7de31c08339c778f3360ddcfafea20d41a9e29c927ed3ddd6c2913378b254286。两分区无重复类，5日志类均在classes2，5605个去重监控文件摘要未变。git diff --check exit=0，仅既有LF/CRLF提示；以上编译/DEX/日志/校验副本输出均在.work，未修改外部安装目录。
- AEP历史阻塞保留：09:18记录的平台公钥缺失当时未解决。本轮11:26只读存在性核对发现技能assets/platform-public.pem已出现（625B，LastWriteTime=2026-11-06 10:01:12）；未读取正文、未复制、未验证来源/真实性/有效性，不能继续断言当前文件缺失，也不据此启动出包。若未来获准出包须重新核实。
- 完成范围是本轮源码/生成/快照/完整分区汇编；未新增运行单测、未读旧APK、无APK/AEP、无签名/设备/提交。runtimeVerified=false。右一LCC真实颜色、Unity消费、下一有效SR帧刷新、跨线程非原子快照/严格同帧、同步I/O性能、多进程及磁盘故障恢复仍需后续授权与设备证据；不宣称色带实车已生效。

### 2026-11-06 12:58:48.751 +08:00 - 车1只读验收补记

- 用户已手动上传并人工确认色带和四开关生效。只读连接10.66.40.10:35555成功，系统05.33.33/code5/API30/ARM64；shell既有uid0，未执行提权。系统目标APK SHA256=bc70e8dc2fce38fffac6bf9b9161e315b55c2ad05e70a33f7b5aa54a351f2231，与V2.0.1一致。
- 12:56:11.678至12:58:12.459窗口首尾PID均21713，目标过滤Logcat无观察到FATAL EXCEPTION/Fatal signal；实际仅26秒有26条输出，窗口非全系统崩溃/ANR证明。maps未见具名libaep（存在APK直接映射），不能推断未加载。
- F10两卷不存在，Logcat反复lock_path_redirect（末次累计7443）；readlink确认/sdcard->/storage/emulated/0。源码getCanonicalFile与getAbsoluteFile比较把合法根路径别名当重定向，在锁创建前拒写，已取得运行证据。F1没有本通道sr_full_log，只有非本通道crash_ring/lyric_ring文件，未读取或处理；F1目录保护同类静态风险，开关未知不能宣称运行根因已确认。
- 未改设备状态、未重新导入/广播/重启。两分钟摘要留.work/car1-readonly-20261106-1255.json。日志落盘未通过，不能计算容量覆盖时长；用户视觉确认与本轮自动核验分开记录，runtimeVerified不泛化true。

### 2026-11-06 12:08:27.851 +08:00 - task41 V2.0.1 全链检查及真实收尾阻塞

- 用户明确沿用已有出包授权继续task41，含task42业务及日志修复；WORK_ROOT=E:/muwindown/HozonMultiWindow-app-enhance。先加载app-enhance并读取SOP/aep/signing/metadata/smali。JDK17/SDK只读执行沿用本会话批准，不安装下载、不写外部、不访问旧镜像；未执行单元测试、设备、提交、发布或历史APK读取。
- 元数据已更新V2.0.1：归一化NNP权威状态、View不反写、两处业务r3=3、日志容量/保留/后备/边界说明，移除“稳定显示”断言；enhancementId=com.hozonauto.multiwindow、VIN模式、包名、compatibility与原厂约束保持不变。仅末尾空白在构建后清除，JSON语义及构建快照metadataSha256一致性已核对。
- 平台公钥实际为合法RSA-3072 SPKI PEM，配置用途是AEP内容密钥RSA-OAEP封装，并非作者签名或VIN发码。公钥SHA256=0b7d0f33f20790d228189a571f8f07f8b609c0fe31bad94e68ea4e24ac32ec6f，配置SHA256=728ba0552b632c90b7a0cf3ca8283c048257c3199a8c09e0c797e29af72ece41，均与历史发行JSON一致；这证明连续性，不新增独立来源认证。作者profile摘要与历史一致，作者id=muwindown，指纹8c553b9f000d535826d398c326dc26ca2b9488ae90a0d0d28d01ce608381efe2；公私钥配对签名核对通过，未打印私钥/VIN/激活码。既有keystore存在且证书SHA256=30bf79743710d8e97bd6837b789cfa0cd8fe8048e37a3ef9fde6ed0275ccdb0f，与历史一致，无身份重建。
- build-id=multiwindow-05.33.33-20261106-113532507，取真实系统时间2026-11-06T11:35:32.507+08:00；target=ep32-2.0.0，读取out/multiwindow-05.33.33-20261105-0752.json（不读取旧APK），不按新标签改变稳定target。
- 唯一完整入口C:/Users/W/.workbuddy/skills/app-enhance/scripts/build_aep.py，从WORK_ROOT后台运行，参数为--decoded target/decoded --original-apk input/original.apk --metadata metadata/aep.json --build-id上述ID --build-time "2026-11-06 11:35:32" --target ep32-2.0.0 --activation-mode vin --runtime-entry "Lcom/hozonauto/commonbase/base/BaseApplication;->attachBaseContext(Landroid/content/Context;)V" --apktool-jar .work/apktool-official-2.12.1.jar --abi arm64-v8a，并显式传入已批准java/javac/apksigner/aapt/zipalign和工程out/.work绝对路径。完整命令及环境保存在.work/multiwindow-05.33.33-20261106-113532507-evidence/invocation.json。TMP/TEMP/TMPDIR、java.io.tmpdir、user.home限定工程.work，禁用Python字节码与JVM perfdata写入；skill保持只读。
- 运行库安装、apktool2.12.1回编译、16KB对齐/签名/验签、最终APK runtime检查、AEP create生成自检、structure独立检查六阶段均完成；最终三DEX=5503/772/4831类，allDexScanned=true，RuntimeInjector位于classes.dex，BaseApplication早期入口位于classes2.dex、在framework super后/宿主初始化前/宿主catch外。libaep.so摘要及JNI/ARM64/ELF与ZIP16KB/ZIP_STORED检查通过。机器报告allOriginalComponentsReviewed=false，不伪改为true；人工入口范围沿用metadata/entrypoints.json，非本轮实车证明。
- create：headerVerified/loaderSchemaVerified/payloadVerified/apkSignatureVerified=true、envelopeVerified=false、scope=author-create-self-check；structure：headerVerified/loaderSchemaVerified=true，payload/envelope/apkSignature=false、scope=structure-signature-only。未执行full信封私钥解密检查。
- 真实阻塞：完整入口finally清理.work/aep-build-q4tyrrfx时触发[safe-delete][SAFE_DELETE_BULK_CONFIRM_REQUIRED]，count=10017、threshold=50；后台KILTXO最终exit=1（开始11:36:05，结束约12:02:06）。安全拒绝发生于六阶段完成、四个out文件独占创建和日志复制之后，不是编译/签名/载荷校验失败。已加载systematic-debugging读取完整日志定位，未重试清理、不换工具、不改skill、不绕过门禁，保留工作副本及安全拒绝。task41仍in_progress，task52跟踪收尾阻塞；不得记作整条命令退出0。
- 最终out产物（新文件，不覆盖历史；历史文件大小/mtime未变）：
  - APK：out/multiwindow-05.33.33-20261106-113532507.apk，207038470B，SHA256=bc70e8dc2fce38fffac6bf9b9161e315b55c2ad05e70a33f7b5aa54a351f2231。
  - AEP：out/多窗口桌面-哪吒 L（EP32）-V2.0.1-2026-1106-1135.aep，207045595B，SHA256=5be47621807ec326ef6b3b999e3660a7130b3f92bf496a1e7c04375a1025ac47。
  - record：out/multiwindow-05.33.33-20261106-113532507.json，2141731B，SHA256=c8ef3491f06a99dffbd72ec81e1df36a776370e7e1fe92c347420c2c459d461e。
  - create结果：out/multiwindow-05.33.33-20261106-113532507.aep.json，1228B，SHA256=4c16083fecb780b28b3b794f2f576fafe0aaf6c4182aca7d6385dab7389bcd29。
- 最终DEX证据：复用check_apk.py实际最终签名APK反汇编临时输出，在清理前保存五日志类+六宿主+BaseApplication/App共13类至.work/multiwindow-05.33.33-20261106-113532507-evidence/final-apk-smali，不以源码代替最终载荷。API为同一官方apktool2.12.1/Opcodes(28,-1)，原始输出保留；比较使用技能canonical_smali，补寄存器声明等价换算、同址标签按指令边界归一、仅return后switch payload前不可执行对齐nop归一；指令/寄存器/常量/分支/异常范围不忽略。13类176方法与构建输入一致，122条日志方法引用均解析。两业务及日志r3=3、Helper在callBackState前发布normalized sNnpState、View无反写，证据已检查。首次预检误读profile.publicKey（实际author.publicKey），另一次取证脚本误写回调名/Windows路径键，均定位为本轮核对脚本假设错误；只修核对脚本，未改产品或检查门禁，最终exit=0。
- 12:07:53.749+08:00最终核对报告：.work/multiwindow-05.33.33-20261106-113532507-evidence/final-dex-verification.json；最终out APK ZIP全条目CRC可读、APK/AEP/record摘要大小与记录一致，保存DEX摘要与最终out一致，五日志类齐全（含RoadTestLog$1），原厂SO逐项SHA保持不变，全部当前smali仍与构建记录输入摘要一致。classes2 SHA=7a7c35c6815d084144d9692f15a1f314dd68dfac1cdef9fa1110e08729ba985e，classes3 SHA=82bb152ef822e14e62703df2957075de996c0212df5360022b1ab2d718668c7c。检查日志位于.work/multiwindow-05.33.33-20261106-113532507-logs，完整入口日志/返回码位于同ID-evidence。
- git diff --check最终exit=0，仅既有LF/CRLF提示；保留原有.gitignore/交接/用户文件改动，未提交。runtimeVerified=false；蓝束稳定显示、LCC实际颜色、Unity消费ACK、下一有效帧刷新、ART、磁盘故障恢复/多进程/同步I/O性能/非原子快照/严格同帧均未验证。不将本轮离线检查写作实车通过。

### 2026-11-06 12:27:47.303 +08:00 - task53 车1广播导入验收：连接层阻塞，广播零次

- 用户确认车辆驻车P挡，明确仅授权车1 `10.66.40.10:35555` 连接、V2.0.1 AEP导入启用、必要日志采集与必要目标桌面重启；禁止卸载/pm clear/整机重启/改车属性/行驶/解除旧增强/直接mount或umount/adb root/安装美式，不自动重发、不猜激活码、不清理既有构建安全拒绝现场。已加载app-enhance，完整读取device-validation.md与SOP，保留既有工作区修改。
- 使用用户本次批准的既有 `C:/Users/W/AppData/Local/Android/Sdk/platform-tools/adb.exe`，实测ADB 1.0.41、37.0.0-14910828；没有安装工具。12:26:34.163由系统时间建立 `.work/device-validation-20261106-122634-163`。执行进程TEMP/TMP/TMPDIR、ANDROID_USER_HOME/ANDROID_SDK_HOME/HOME/USERPROFILE均临时指向该目录，不写永久环境、不修改外部安装目录或既有ADB服务配置。所有非connect ADB命令显式 `-s 10.66.40.10:35555`。
- 实际执行：`adb -s <车1> version`；仅一次 `adb connect 10.66.40.10:35555` 返回cannot connect、TCP错误10060连接超时；随后get-state和shell id均返回device not found。PowerShell组合执行不能将version或最后命令的状态误认为连接成功，以逐条实际报错为准。
- 已加载systematic-debugging，先读错误再做单次只读边界诊断：12:27:41.614对同一IP/端口进行一次TCP连接检查，5000ms超时；未扫描其他地址，未修改路由/防火墙/车辆配置，未尝试替代端口或升级权限。证据只定位到连接层不可达/未响应，不能区分车辆监听、网络或防火墙根因。
- 12:27:47.303本地Get-FileHash完成：本次AEP SHA256=`5be47621807ec326ef6b3b999e3660a7130b3f92bf496a1e7c04375a1025ac47`；最终APK SHA256=`bc70e8dc2fce38fffac6bf9b9161e315b55c2ad05e70a33f7b5aa54a351f2231`，均匹配用户期望。未改源文件。
- 设备基线全部未取得：不能确认系统05.33.33/car.code=5/ABI、目标包及美式版本和运行能力、当前ROOT、当前APK SHA及挂载。备份未执行：设备不可达而非已证实权限不足；没有覆盖input，也未导出无关私有数据。设备不可达，未启动MAIN监听、不能确认其他导入是否存在，未push，广播发送次数=0，没有本次路径、开始或成功/失败终态；不是AEP增强失败结论。
- 未重启目标，未检查原入口、实际挂载最终SHA、2分钟PID/崩溃、车端日志写入和新诊断；崩溃计数未知不能记0。色带/Unity/行车条件均未验证，runtimeVerified=false。原增强和源文件未主动改动，但远端状态因不可达不能确认。未读取或输出VIN/激活码，未触碰构建清理安全拒绝。
- 本轮结果证据：`.work/device-validation-20261106-122634-163/result.json`。task53保持in_progress；task54跟踪指定端点可达性阻塞。等待用户确认电脑至该端点可达后，才可继续基线、受限备份、先监听、唯一路径推送/摘要核对及仅一次无码广播；不转为其他车辆或自动重发。

### 2026-11-06 15:07:07.246 +08:00 - V2.0.2 两路统一新目录、重新出包及车1单次导入验收

- 按最新授权，两路统一 `/storage/emulated/0/Download/zq-log/Mutwindown/`。协调者已修改两Java DIR，本轮仅补目录注释、准确metadata和依赖摘要；不删canonical保护，不改业务/容量/作者/增强ID/VIN模式/compat。metadata明确新目录，不再称本次为别名算法修复，不承诺Unity显示或全场景通过。
- `.work/logging-generation-ilcbwxee/report.json` 全新Java→全部5 class→D8→5 smali，类集合无增删、ABI桩不入DEX、日志及receiver/外部/宿主成员闭包无未解析。全部五类显式集成；严格逐字节替换比对证明仅RoadTestLog和SrLogStore的DIR字段及写入方法路径常量变化，其余三类字节相同。六宿主/47方法快照SHA未变，`snapshot_log_methods.py --check`通过；依赖和patches说明已同步，未伪刷新宿主。集成证据 `.work/v202-zq-log-20261106-140816109/integration-result.json`。
- 14:11:08.834真实系统时间生成build-id `multiwindow-05.33.33-20261106-141108834`；target从13:09历史发行JSON读取 `ep32-2.0.0`，未读取历史APK。既有平台公钥/配置/profile摘要连续、keystore存在；最终作者指纹和APK证书保持。唯一完整入口为只读skill `build_aep.py`，由WORK_ROOT执行，全部temp/cache在工程.work，既有JDK17/SDK只读，不安装下载或修改skill，out历史大小/mtime未变。
- runtime/apktool-build/apk-sign/apk-check/aep-create/aep-check六阶段完成；create载荷与APK签名自检true、envelope=false，structure仅结构/头签名检查通过。完整入口14:39:16.359真实exit1：finally删除 `.work/aep-build-ymceo0tp` 触发SAFE_DELETE_BULK_CONFIRM_REQUIRED（10017/50）。未重试清理、不绕过，旧拒绝现场同样保留；task41/52/61保持收尾阻塞，不能称整链exit0。
- 新成品均在out，独占创建不覆盖：
  - APK `multiwindow-05.33.33-20261106-141108834.apk`：207038470B，SHA256 `6353b939b9855133f38999cecde71a7327817f2bf8238ee92afa7a4f468bec52`。
  - AEP `多窗口桌面-哪吒 L（EP32）-V2.0.2-2026-1106-1411.aep`：207044864B，SHA256 `c9aeceeda8663e49758d9dbd878b270a154852fcdf2e33e7a3744e9be5b80fcf`。
  - record `multiwindow-05.33.33-20261106-141108834.json`：2141659B，SHA256 `be7ac25aecc13f0c42c639716665395713dbc2c89b2516ca6843ee8fe18f89af`。
  - create结果 `multiwindow-05.33.33-20261106-141108834.aep.json`：1228B，SHA256 `7dc7664043297ca4ab697a6b1c1f14533921e24e61c0143a23f3528f128e1a31`。
- 14:59:43.310独立最终APK核验通过，证据 `.work/v202-zq-log-20261106-140816109/final-verification.json`、`final-extracted/`：三个真实DEX全部提取反汇编（5503/772/4831类），保存DEX摘要对应最终APK；五日志类、六宿主全方法指令/寄存器/分支/异常等价，新目录在两日志类DIR与写入方法中均确认，无旧/sdcard路径，canonical保护保留。Helper先发布normalized再回调、View不反写、两处r3=3不变，SO/作者/签名/兼容不变。首次核对脚本漏导入canonical_smali报NameError，仅补导入并复用已保存本次全DEX输出（逐DEX摘要和class_defs集合重新核对），没有重复大反汇编或降低检查。
- 本次设备基线先只读确认：车1 `10.66.40.10:35555`，05.33.33/code5/API30，已有shell uid0未提权；实际当前已是13:55导入的旧目录V2.0.2 SHA `c6f7e53b7110da2f70d0d884055ee68c1254ec77040d316e999bab2f031a8360`、PID6943，而非更早V2.0.1。旧包/旧广播脚本未重跑。MAIN监听存活，近期开始/终态链无未结束导入；该观察不冒充内部锁证明。
- 唯一新远端 `/data/local/tmp/aep-v202-zq-log-20261106-150028710.aep` 先确认不存在，push后SHA与新AEP完全一致；15:03:17.133仅一次无码IMPORT_AEP广播，delete_after_success=false，复用既有凭证，无重发。开始日志epoch1793948596.205匹配唯一源；终态epoch1793948604.858：`【车机增强】【AEP广播】增强成功`，本机收到时间15:03:26.467+08:00。系统 `/system/priv-app/HozonMultiWindow/HozonMultiWindow.apk` SHA为新APK `6353b939…bec52`，目标挂载表对应新摘要；控制器正常升级内部记录旧挂载切换，本轮未另发解除或直接mount命令。进程自然换为12699，无手动重启。
- 新目录导入前无本通道文件；F10 `mutwindown_1.log` 在15:03:28.315为5355B，15:05:29.932为68481B，增长63126B；新目录canonical与配置相同。实际行有毫秒时间戳，state/sr_callback/sr_gate/初始化等新诊断，保留consumer=unknown、snapshot=non_atomic；观察中paused=true、current_sr=false，不声称Unity消费或发送业务已跑通。
- 两分钟窗口15:03:28.748至15:05:29.638，120.891秒、25次PID采样均12699；目标PID及目标事件过滤未观察Java fatal/native fatal/am_crash/am_anr，非全系统故障穷尽证明。F1原状态从新F10读为srlog=false，本轮未发送任何F1开/关命令，无sr_full_log文件，F1实际写入未测，不把两类静态目录核验说成F1运行通过。
- 设备证据同审计目录 `car1-result.json`、`main-listener.sanitized.json`、`target-faults.sanitized.json`、F10脱敏首尾采样及单次发送marker；保留新增强及远端AEP，未删旧日志/清数据/卸载/整机重启/车辆属性写入/提权/直接挂载。无单测、历史APK/旧镜像读取、提交或发布。最后git diff --check通过；同步I/O、TOCTOU、多进程/磁盘故障/轮转及7天保留、色带人工复验、行驶/Unity消费仍未覆盖。

### 2026-11-06 19:06:31.085 +08:00 - 专用工具本地化、V2.0.3来源验证与Pan最终发行

- 授权与范围：继续已授权离线构建交付，工作根目录 `E:/muwindown/HozonMultiWindow-app-enhance`；原件/reference/宿主/凭据/历史out保护，保留所有旧失败和中断现场。不运行单元测试，不进行设备/推车/安装/发布/提交，不修改外部skill。
- 工具迁移已生效：专用scripts/assets（运行库/平台公钥/公开配置）位于 `ROOT/.tools/app-enhance`，原始只读来源副本在其upstream；apktool `ROOT/.tools/apktool/apktool-2.12.1.jar`，SHA256 `66cf4524a4a45a7f56567d08b2c9b6ec237bcdd78cee69fd4a59c8a0243aeafa`。Python固定 `E:/WorkBuddy/resources/vendor/python/python.exe`（3.13.14）；JDK17 `C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot`、SDK `C:/Users/W/AppData/Local/Android/Sdk` build-tools36.1.0仍外部只读。未迁移Python/JDK/SDK，未改永久PATH；子进程temp/cache/home限制ROOT/.work。
- 长期入口：`scripts/build_release.py` 和 `scripts/verify_release.py`，从ROOT运行、读 `metadata/local-tools.json`；前置身份和保护条件保留，完整build_aep六阶段保留。此前本地适配仅对精确Manifest收尾AccessDenied、完整unsigned及同摘要Manifest允许一次同目录增量重试，具体占用根因未确认，不声称根治。完整工作副本默认cleanup retained。新加本地aep.py create/verify `delete=False`，保留其临时目录，不改变加密/签名/载荷自检/结构验证逻辑，upstream和外部skill保持原样。
- 来源发行 `multiwindow-05.33.33-20261106-180404674`：`.work/release-20261106T180402867/build-result.json` 18:28:50.606 exit0，runtime/apktool-build-incremental/apk-sign/apk-check/aep-create/aep-check六阶段真实完成。来源APK 207054854B，SHA256 `2122a71fc593939a59c12016e7bae66917c91b78cb3f138f1796a81f77f65aac`。旧AEP 207061836B，SHA `97a5070e31bf537aa782316842f1a456ca3aca9fc97b9396bed8e3904eef6fd5`，其作者显示名仍muwindown，仅作历史基线。
- 来源独立验证：真实读取 `.work/verify-20261106T183614985/final-verification.json`，18:48:18.060 exit0、structure exit0，三DEX5503/772/4831类、五日志类/闭包、六宿主/早期入口、两日志路径/命名/容量/三天规则、业务保留、原SO和签名/身份兼容通过。第一次额外verify中断留下final-extracted只是中断现场，不能解释为包坏；不删除或覆盖该现场。
- 作者用户指定为Pan：`.local/aep/author-profile.json`仅name由muwindown变Pan，id=muwindown、公钥、contact/homepage/activationMode等保持。新profile SHA256 `2cba9f5fb32ab6a9e59af805ff99bcff74472033f5dc507ed67af6cc9974383b`；精确回退姓名后SHA恢复原完整基线 `7074b57c5e236cb8ca81ceab622c9b9878b0f14d1980f9e587f7761d9eb89871`。build_release.py改为新profile摘要、Pan/id及回退旧摘要三重身份门禁，metadata/build-baseline.json同步；verify_release.py增加profile/包头作者完整比对，未直接删除原断言。
- 已读取技能references/aep.md并按支持的已有最终签名APK分步流程执行。新build-id `multiwindow-05.33.33-20261106-185723972`，记录时间18:57:23，完成19:05:19.793；独占复制来源已签名APK为新同ID APK，逐字节SHA完全一致，未重新编译或重签，不假称本轮重新完成apktool。发行record明确sourceBuildId/sourceRecord/sourceFinalVerification及继承检查，旧发行不覆盖。
- 本轮真实命令（完整参数在审计command.json）：固定Python `check_apk.py` → `new_aep_record.py` → `aep.py create --activation-mode vin` → `aep.py verify --mode structure --include-header`，四项及整体均exit0。check_apk重新反提取全部三DEX、运行组件/early entry/16KB/证书，通过且各DEX摘要/类数与来源最终验证一致。create真实载荷解密自检和APK签名验证通过（payloadVerified=true、apkSignatureVerified=true、envelopeVerified=false）；structure的header/schema=true，payload/envelope/apkSignature=false，范围仅结构与头签名，不伪称full。
- 新包真实头 `author.name=Pan`、`author.id=muwindown`，完整公钥保持，指纹 `8c553b9f000d535826d398c326dc26ca2b9488ae90a0d0d28d01ce608381efe2`；enhancementId=com.hozonauto.multiwindow、vin模式、target ep32-2.0.0、V1.3.1标签/增强V2.0.3、原厂兼容条件保持，APK证书 `30bf79743710d8e97bd6837b789cfa0cd8fe8048e37a3ef9fde6ed0275ccdb0f`不变。未读取/打印完整VIN或激活码，普通同范围更新原码复用。
- 最终交付（均ROOT/out）：
  - `多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1106-1857.aep`：207061828B，SHA256 `24e3f17b825e386c1319d837ebd392ae4a38ab9d33418072c0df2170b29649f3`。
  - `multiwindow-05.33.33-20261106-185723972.apk`：207054854B，SHA256 `2122a71fc593939a59c12016e7bae66917c91b78cb3f138f1796a81f77f65aac`。
  - `multiwindow-05.33.33-20261106-185723972.json`：2142938B，SHA256 `edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f`。
  - `multiwindow-05.33.33-20261106-185723972.aep.json`：1228B，SHA256 `0a3cc72b6966e805133a4e64fb3d6b51fe760c2b01b63f485bf1d08efcfcba76`。
- 审计 `.work/pan-release-20261106T185718025/`：invocation.json、四步command/stdout/stderr、check-apk.json、final-verification.json、entry-result.json，整体exit0、cleanup=retained；生成/结构/DEX反提取临时目录同样保留。历史out大小/mtime与受保护宿主摘要不变，旧失败断言和清理安全拒绝未被绕过。
- `scripts/record_toolchain.py`已更新变化说明；19:06:31.007刷新 `metadata/toolchain-inventory.json` exit0，24项原始/本地SHA、diff与断言数量留证，inventory SHA `1448b32bd4fa2b982d547a2472b01459d3ac97a4ec443c4bcef8130efc0b6610`。外部skillModified=false，公钥/运行库/配置/JAR来源副本摘要连续。版本清单复用18:04已观测原始证据，不冒充本次重查版本。
- 验证边界：本轮仅离线最终APK/AEP检查，不等于ART/设备/Unity/全组件多进程/轮转/磁盘恢复/时间回拨/冲突耗尽/生命周期/同步I/O性能验收；TOCTOU、跨线程非原子快照等既有风险保留。未单测、设备/实车/推车安装发布提交、AEP full信封解密，runtimeVerified=false。长期记忆已明确Pan及新默认工具路径。


## 2026-11-06T19:27:48.656+08:00 - ?1 Pan V2.0.3?????????

- ???????1???????????serial 10.66.40.10:35555???05.33.33???code5??????????????/data/local/tmp/aep-v203-pan-20261106-192201686.aep?19:25:01.125?????????
- ??APK SHA?6353b939b9855133f38999cecde71a7327817f2bf8238ee92afa7a4f468bec52??2122a71fc593939a59c12016e7bae66917c91b78cb3f138f1796a81f77f65aac??185723972??APK?????PID10421?30323??force-stop?120.62?25?PID?30323?????Java/native fatal?am_crash/am_anr?0????????
- F10??mutwindown-20261106-1925.log?1198???67751B??????????????????????F1??????????????????F1???10MB??/??/????/3???????SR???frame?gate reason=paused?initialized=false/current_sr=false????Unity????????
- ??.work/car1-v203-20261106T192201427/car1-result.json???MAIN/??/F10?????????????/??/????/????/??mount??????????????????

### 2026-11-06T19:45:22.703+08:00 - 车1扩展驻车验收与原值恢复

- 本条补充可读记录，保留上一条既有编码损坏现场。沿用用户自主驻车验收及临时应用页面/日志开关授权，先加载app-enhance、device-validation及Android UI技能；黑屏/唤醒未生效先加载systematic-debugging取电源、显示、活动边界证据，不改代码、不出包、不运行单元测试。
- 证据目录按真实系统毫秒创建：`.work/car1-extended-20261106T193407211/`。固定Python `E:/WorkBuddy/resources/vendor/python/python.exe`，ADB为已授权SDK/platform-tools/adb.exe，每条显式`-s 10.66.40.10:35555`。只读既有uid0身份，未执行root或提权；系统05.33.33/code5/API30/ARM64保持。
- 本次未push、未发送IMPORT_AEP，保留19:25已成功导入的Pan V1.3.1/增强V2.0.3/build185723972。系统实际APK与本地最终APK SHA256均为`2122a71fc593939a59c12016e7bae66917c91b78cb3f138f1796a81f77f65aac`；本地三DEX摘要与此前最终APK反汇编证据一致。四轮目标PID和开关前PID均30323；只读缓存/有界窗口未见目标Java/native fatal或am_crash/am_anr，非全系统或全部时间无异常保证。
- 原逻辑前台为user0 MainActivity/task77008/ActivityRecord cdea666，但不可见，截图全黑；PowerManager明确Asleep，Display OFF。只发一次KEYCODE_WAKEUP，退出0但未唤醒；按Manifest原MAIN/LAUNCHER请求MainActivity，投递同一既有实例。19:38:09.180记录setUnityPaused=false，但后续仍paused=true/current_sr=false/initialized=false，未见init_finished或allowed。失败仅指本次唤醒目标未达成，不能据此确证SR产品故障；未扩大车辆电源、车辆属性或绕过休眠操作。
- 精读RoadTestReceiver后确认ROADTEST为动态注册，cmd=srlog_on/off只切应用内存字段；缺cmd路径只记当前静态快照并ignored_missing_command，不执行开关。19:39:19.661精确当前回执srlog=false；19:39:20.665临时开启后true。开启前无F1真实日志，避免触发既有容量/过期淘汰；约32秒自然观察（末20秒有界Logcat）后仍无sr_full_log文件，SR gate关闭且写链在gate及初始化之后，所以秒名/内容/增长记条件不足，不记I/O失败、不伪造帧。finally发送srlog_off，19:39:52.994独立空命令回执false；lcc=true/nnpIcon=true/adas=true/naming=0/swap=false前后保持。
- F10真实文件mutwindown-20261106-1925.log：19:35:13为321149B，19:40:49为504414B，19:42:21为552010B，分钟名、毫秒行时间、诊断实际写出。直接exec-out采集554162B正文，优先于shell可能截断/空行的尾部；从19:25起本通道1005条callback/1004条gate，未见F10失败恢复摘要、lock_contention/lock_busy/lock_path_redirect/sr_error/sr_lock；目标Logcat未见RoadTestLog后备警告。仅证明自然窗口未观察到，不代表主动故障注入、竞争及恢复通过。
- 静态规则复核：F10每卷10000000B/最多2份；F1每卷10000000B/最多5份/秒级文件名及同秒序号/AGE259200000ms（3天mtime），清理在append内，不是独立后台定时保证。未制造容量/过期文件、未删除车端真实日志、未调时钟；运行轮转/淘汰及覆盖时长留自然观察。
- 恢复核验：末态仍同一MainActivity/task77008、Asleep/OFF、PID30323、同APK SHA、F1=false，未有待用户代为恢复的本轮开关。无清数据、卸载、force-stop关键进程、整机重启、直接mount、车辆属性/时间写入、驾驶/辅助驾驶触发；无关日志未读。
- 合并结果矩阵：7通过、1失败（唤醒尝试）、4条件不足、2人工确认。报告`.work/car1-extended-20261106T193407211/acceptance-report.html`，机器结果`extended-result.json`，另有commands.jsonl、f1-result.json、static-evidence.json、前后状态/截图、F10及目标日志脱敏证据。
- 一次性人工清单：正常驻车由原车合法方式亮屏后目视真实SR页/加载/四钮可达和卡片恢复；SR已初始化且当前页自然放行时补F1秒名/内容/增长及原值恢复；自然积累复核轮转/3天mtime及覆盖时长；确需动态颜色/激活暂停/轨迹障碍才由乘员在合法安全环境观察，驾驶中不ADB。范围非全覆盖，未证Unity消费ACK、严格同帧、故障注入、多进程/长期I/O性能、冷启动/整机重启及全部车型。


## 2026-11-06T20:10:24.672+08:00 - ?1??????SR?F1??

- ????????????????Pan??PID30323?20:06???initialized=true/paused=false/current_sr=true?gate=allowed?ENVIRONMENT_DATA????returned?unity_ack=none/rendered=unknown??????????
- 20:09:11.615?F1??false????F1?????srlog_on???sr_full_log_20261106-200915.txt?403B???48492B???1500B???????20???????RoadTestLog???fatal?20:09:38.559?????????srlog=false??????PID??????????????????????????
- ????/????????????/??/????/3??????????????normalized nnp=2???????????????????????????????????????ADB/?????.work/car1-lit-20261106T2009116140800/result.json?


## 2026-11-06T20:13:23.896+08:00 - ???????????????

- ?????????????????????????????????????Pan V1.3.1/??V2.0.3 build185723972??????SHA????????SR???/????/?????F10?F1?????F1????????????????????????
- ??????ADB???/???????????????????????????10MB???F10??/F1????????F1??3?mtime????????????/???????????????????????????????/??????F1??????????????????????????????
- ????Pan????????ID/??/??ID????????????/?????????????/????/?????????


### 2026-11-06T23:43:52.785+08:00 - enhancement-roadmap 来源对账与采集首版契约

- 本轮用户请求“按 map.md 继续推进，遵守同目录 spec.md /implement”。按地图采集先行，先完整读取来源三报告、地图和三决策工单，源worktree只读。显式implement要求本轮完成后提交当前main；不推送，不扩大新构建/设备/采集/发布范围。
- 源材料7份原字节归档至 `specs/enhancement-roadmap/sources/` 并保存SHA；主区对账将历史0752/1804/1411描述与Pan1857及后续车1证据分开，逐项分类路由。02只关闭文档对账；08首版字段及时间关联有产物但长期研究开放；09四态/持久化/停止屏障/有界预算及临时入口仍为待决定草案。
- 只读取证脚本 `.work/roadmap-20261106/capture_evidence.py`：重新读取1857最终APK三个DEX摘要，与保存的最终反汇编输入一致；当前10类221方法及字段按既有normalized规则对账通过；`snapshot_log_methods.py --check` 六宿主47方法通过。报告已入库 `specs/enhancement-roadmap/evidence/collection-baseline.json`，完整输入摘要、方法位置和验证边界可查。没有重新反汇编或伪称本轮完整发行核验。
- 发现并修正对账口径：当前F1主dump已改一秒单调节流，print追加另计；SR源timestamp单位未知；车速有0x2160064d读取/回调但单位与质量需留证；转角未找到应用读取链；TBT_STATUS是浮卡UI组合，不是导航路线。新增采集不得用SrLogStore.append的void返回作为落盘成功，也不修改F1。
- 本轮取证脚本首次在保存报告时失败：子进程默认GBK输出、父进程按UTF-8读取，导致UnicodeDecodeError及stdout为空。按systematic-debugging验证子进程编码为gbk、显式-X utf8为utf-8；只修改临时脚本子进程编码并核对已有归档后接续，重新执行退出0。未修改产品/校验断言、未删除失败现场。
- 业务Java/smali/资源、metadata、原件/reference、工具链及历史发行不变。无新增/运行单元测试；本轮纯文档无类型检查对象。完成前另做Markdown链接/来源SHA/当前diff检查及code-review双轴审查，结果记录在路线图研究目录；未执行的构建/设备/持久化/UI/资源故障边界一律不称通过。
- 本轮code-review双轴完成：Standards 0硬性违规/0坏味道，Spec 0项发现；报告 `specs/enhancement-roadmap/research/04-review-and-verification.md`。7份源快照与Git暂存blob摘要均相符；本地Markdown链接、JSON、差异空白检查通过。结论仅覆盖本轮文档和只读证据。


## 2026-11-07T10:41:37+08:00 - V2.0.4 独立长期采集实施与发行过程

- 用户已授权按 enhancement-roadmap/map.md、spec.md 和 implement 实施，随后明确采集先出包，后续地图工单后置。本轮使用 implement、app-enhance、系统化排查、code-review 和完成前验证；不新增或运行单元测试。implement 要求提交当前 main；未推送、未发布、未执行本版 ADB/装车/实际采集。
- 新增 collection 四份 Java：NavCollector、NavSnapshot、NavLogStore、NavCollectionButton。独立偏好首次关闭；四态与成功落盘回执、generation/门控许可/停止复制和写入屏障、一条写线程、1Hz/16KiB/4条队列/5×10MB、追加3天清理及100/150MB低空间迟滞。采集已有SR白名单和同次输出，不添加车辆订阅、VIN、账号、位置或路线，不上传。完整契约与限制见 docs/collection-package.md。
- 宿主仅 MainActivity 三方法、DrivingStatusHelper 两方法、SrUnityHelper 与 SrUnityHelper$2 各一方法；新增八类置于classes3。原五日志类、六宿主历史快照、原厂SO、Manifest/资源、身份/证书/兼容条件、normalized暂停态3、原导航算法与LCC语义保留。
- 发行参数与精确差异合同改为 metadata/release-plan.json；新增受控全闭包生成、寄存器/布尔/invoke宽值/成员静态门禁，最终签名APK重新读取所有DEX及上一发行、所有非DEX载荷并核对原SO。不得自动更新允许清单掩盖差异。源码与修改方法已逐项审查，工具仍不证明完整ART数据流、反射实际运行或UI效果。
- 双轴审查发现的并发共享输出、停止复制边界、辅助字段缺失、父触摸矩形、门控旧回执以及交错callback许可归属问题已修正。最后一项通过 observeGate 返回同次long许可、getData局部宽寄存器传递给wrap解决；开关与入口/门控失效推进epoch。原executor与Runnable异常语义保留。规格轴最后增量独立复核0未决；规范轴因用户收紧并发中断，协调者按同一发现复核，未伪称独立终审通过。
- 09:56首次完整构建中断，只留下runtime阶段完成；用户报告安全系统Potentially unintended activity，现场未记录更具体触发项，未绕过控制。10:18第二次构建因已证实callback交错缺陷由协调者停止本人构建进程及已核对子进程；保留 .work/release-20261107T095604933 与 release-20261107T101843926，后者有coordinator-interruption.json。
- 修复后固定Python执行 regenerate_features.py --install 退出0：.work/feature-generation-uqkpx0rx/report.json，SHA256 55dc1905db524e72b70fb082a0c2b722c5584935c83c5540ec335372b9244924。四Java/八生成类、全部8命令退出0、无编译桩混入/未解析类型，输入未变。发行前85方法/902调用/123布尔字段/358宽操作数检查0错误；34继承诊断均为已核对的Android View/TextView成员。
- 当前唯一完整入口脚本 scripts/build_release.py 正在构建 multiwindow-05.33.33-20261107-103420406，审计 .work/release-20261107T103323557；最终包终态、路径、大小与SHA在完成后追加，不用已完成编译/签名阶段冒充整包通过。
- 用户要求多会话并行后遇到账户Concurrency limit exceeded；最新调度仅保留本采集线与歌词独立候选线，其他三线暂停/失败排队，禁止再派子代理。本线活跃规范复核代理已停止；歌词不进入本次生产生成目录。全局map/tickets已记文件归属，后续获名额串行验收/集成。

- 10:43完整打包六阶段完成，原build-result为exitCode0、历史out与保护输入不变。其后verify_release全DEX后处理期间工具宿主会话失效；10:53重新检查原session37892已缺失，本机无原build_release/verify_release/对应Java进程，原目录无entry-result/final-verification，不能宣称原完整入口正常退出。
- 按同产物恢复核验：.work/recover-collection-verification.py先核对同次四产物大小/SHA，复制原invocation与build-result原字节至 .work/release-verify-recovery-20261107T105419879，再调用原 scripts/verify_release.py。没有重新构建/签包，没有改校验器或允许范围；原现场保留。恢复entry将明确entryKind=recovered-final-verification、originalCompleteEntryExitCode=null，最终结果另记。
- 只读检查已暂停独立验收线RESULT/CHECKPOINT：该线仅完成83项输入快照，没有完整源码或最终包通过结论，没有新的已确认代码缺陷；继续保持排队，未唤醒。暂存20份源码/生成类/元数据的Git blob原字节与工作区一致，防止换行归一化破坏摘要。文档链接检查首次临时正则多写括号而失败，修正临时读取命令后35项链接存在检查通过；未改产品代码或验证断言。

### 2026-11-07T11:09:20+08:00 - V2.0.4采集包交付终态
- build-id `multiwindow-05.33.33-20261107-103420406`；产品V1.3.1/增强V2.0.4，原构建exit0；恢复原验证器最终exit0，at=2026-11-07T11:07:45.694+08:00。原完整入口后处理被宿主中断，退出码未知，恢复记录明确标注；未重新构建。
- `E:\muwindown\HozonMultiWindow-app-enhance\out\multiwindow-05.33.33-20261107-103420406.apk`：207071238字节，SHA256 `288c12a9a424cde237066dfc4c6327551ebc23f199547e1c10113c28c0a1ade0`。
- `E:\muwindown\HozonMultiWindow-app-enhance\out\多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1107-1034.aep`：207077778字节，SHA256 `5b763aab0a3f5c37e37a8ab05330357c538b658bd9263f50efccb0c7f340e6eb`。
- `E:\muwindown\HozonMultiWindow-app-enhance\out\multiwindow-05.33.33-20261107-103420406.json`：2143039字节，SHA256 `4eff783c46b0bd8205db69a41bb4938becb7bbf3693423b92e1f4bb227dd5ce3`。
- `E:\muwindown\HozonMultiWindow-app-enhance\out\multiwindow-05.33.33-20261107-103420406.aep.json`：1228字节，SHA256 `4b3c7d41f1684a8c4fd406c92752acea0c5fd158bd3f9fce6a5cc410a56edeea`。
- 三DEX11114类，原类全部保留且分区不变；仅八新增采集类及四宿主七方法变化，源/生成/最终DEX一致。非DEX/签名外ZIP载荷零差异；原SO、身份/兼容条件、旧日志与历史快照通过。最终85方法静态检查0错误。AEP create载荷/签名自检与独立structure通过；未执行full信封解密或设备运行。
- 摘要证据 `specs/enhancement-roadmap/evidence/collection-v204-release.json`；完整恢复审计 `.work/release-verify-recovery-20261107T105419879/`。交付说明列首次上车入口、真实样本、停止和持久化检查。独立验收会话及规范轴最后独立增量仍有调度停止边界，已提出缺陷已修复且规格轴复核通过。
- 本轮交付只完成采集切片与必要发行链；歌词及后续静态地图工单未称完成，完整目标保持。按最新调度采集版交付后结束本轮，不自行唤醒排队线。
- 最后调度更新：用户明确“调度不算，可三路任务进行”，采集、歌词与独立验收三线获准，其他线仍排队。本采集版文件与最终通过状态已公开在collection-package.md，不等待独立会话终态才给出文件；后续实际验收结论另行追加。

- 后续独立验收发现快照预算P2，协调者复核成立：monitored.run在complete编码/入队前减少outstandingCaptures，调度间隙可留下额外未完成快照。原1034包脚本核验通过事实保留，但撤销其上车交付资格，摘要另存collection-v204-1034-superseded.json。仅修改NavCollector，将配额释放移至complete后的finally，覆盖active=false、成功、提前返回和失败路径，原Runnable异常继续传播。重新生成ey_v2t9k报告SHA dba7835e7357a8082ea2c6afba68e7cb4ef731fc18e57e0876b1c508d5e59666，8命令退出0、8类、静态0错误；两个生成类变化仅为finally路径与对应synthetic accessor/行号。宿主未再修改，待新完整构建。

### 2026-11-07T11:44:19+08:00 - 修复快照配额后的最终采集交付

- 最终有效build-id `multiwindow-05.33.33-20261107-111940565`，原唯一完整入口正常exit0，buildExitCode/finalVerificationExitCode均0；审计 `.work/release-20261107T111852811/`。旧1034候选保留被替代证据，不上车。
- `E:\muwindown\HozonMultiWindow-app-enhance\out\multiwindow-05.33.33-20261107-111940565.apk`：207071238字节；SHA256 `7e239ecc32fc8160b6706aa97d9baaee0a3c46747baa964237aedc4eeb45bc2b`。
- `E:\muwindown\HozonMultiWindow-app-enhance\out\多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1107-1119.aep`：207077779字节；SHA256 `657d9b53dfc8f6886b3329851ff8c1e3f3c0fbf6aee132033ab664cb91578697`。
- `E:\muwindown\HozonMultiWindow-app-enhance\out\multiwindow-05.33.33-20261107-111940565.json`：2143039字节；SHA256 `2c065ed85099e23211c8287fdefdc31db5a01a5dac0523d7fb8823f7fd54199b`。
- `E:\muwindown\HozonMultiWindow-app-enhance\out\multiwindow-05.33.33-20261107-111940565.aep.json`：1228字节；SHA256 `cb92f6c2a77a86405fc2fa621887aeb4c6ef08e07ecb160ad522190437b22fe8`。
- 三DEX11114类，85相关方法/908调用静态0错误，八新类及四宿主七方法精确对账；原类分区、资源/Manifest/其他非签名载荷、原SO、身份/证书/兼容、旧日志与历史快照保留。AEP create/structure各自范围通过，未执行full/设备/单元测试。产物与源摘要再次直接核对一致。
- 独立源码验收已关闭配额P2，生成合同通过，成品终审尚在进行；LCC状态/车道/输出部分覆盖，valid不证明几何意义，send_returned不证明异步完成，Unity蓝线/光圈/完整ADAS_SIGNAL未采，已写明。歌词候选及调度目录不纳入本次提交；完整路线图目标未完成。


### 2026-11-07 - 采集包独立验收闭环与歌词集成复核

- V2.0.4采集实现已提交本地main：967008e。有效交付仍为111940565/1119 AEP，未修改生产源、生成类、元数据或发行产物，未再次构建。独立验收于11:54:54出具终态、11:59:02完成证据封存，源码/生成/最终全DEX及签名、原SO、旧日志、AEP结构范围通过，配额P2在最终DEX闭环。主线读取报告并核对清单/关键报告摘要；没有重复独立线21,977文件复算或整包验证。摘要位于specs/enhancement-roadmap/evidence/collection-v204-independent.json。
- 工单03构建参数化与最终门禁的静态实施闭环，关闭该工单；04/08/09的故障隔离、性能、真实入口/持久化/停止及样本质量等仍保留未验证。LCC只有部分状态、车道和输出记录，valid及发送返回均不能证明蓝线/本车光圈显示。
- 工单10主线完整审查五Java、十四方法差异及协议/验收材料，11,423项来源对账中仅两份调度/进度文档漂移。原候选验证器退出1保留；在独立线11:25快照找到与原SHA精确匹配的两份文档，确认差异只涉及轮换/巡检规则和采集完成记录。候选200件产物、11,113宿主ABI及十四方法输入均匹配，没有改候选manifest或验证断言。详见research/05-lyrics-integration-review.md及evidence/lyrics-integration-review.json。
- 歌词尚不接入生产：OEM歌词/进度接口不携带曲目身份和序号，不能证明切换后才到达的旧词归属；外部供词传输、调用者授权、source映射及曲目写入未定。同进程核心不冒充完整外部协议，候选编译不替代严格防串词。保持已批准规格，不默默放宽要求。按当前调度未新建会话或代理，本轮为主线串行规范/规格复核。
- 本轮仅回写文档与证据；不新增/运行单元测试，没有ADB、安装、启用采集、故障注入、上传、推送或外部发布。歌词候选、原材料与其他工作线目录保持原归属，不纳入本次文档提交。

### 2026-11-07 12:40之后 - V2.0.5图标修订与静态阶段归档

- 本地main前序提交7ef41df归档V2.0.4独立验收和歌词审查。随后采纳广播/UI完整报告及候选，新增Java权威模块ShortcutButtonIcons并受控生成一类；MainActivity初始化/销毁和RoadTestReceiver四保存方法共六方法增量。修复ADAS恢复初图、广播及其他既有保存入口后的四快捷图标同步。保留原图标、位置、点击、apply语义、采集八类、旧日志、车辆调用、权限、几何、LCC和原厂SO。详细方法与生命周期审查见research/08-broadcast-ui-integration.md。
- 生成35wbj58q：五Java/九类，报告SHA256 0412b2a3f5a7a10ef65b72f3855a94b9d174af7770cf12c59e62552891116cbe；旧八采集类逐字节一致。精确差异合同以Pan1857为累计基线，九新增类/五宿主十一方法，历史快照未弱化。12:23稳定交接后未再改变生产输入。
- 固定Python执行唯一完整build_release.py；build-id multiwindow-05.33.33-20261107-122326148，审计.work/release-20261107T122255725。12:40:35完整入口正常exit0，build/finalVerification均0。最终三DEX11115类，97相关方法/969调用静态0错误；九原厂SO、非DEX非签名载荷、身份/兼容/证书、旧日志和六宿主历史快照保持；AEP生成自检与structure工具通过。未执行full信封解密、ART、单元测试或设备验收。
- APK 207071238B，SHA256 818634375d7c1d4e15b984876bd4890f74647a2188c625be8127fd5188fc3fc5；1223 AEP 207078178B，SHA256 1a88630ab751f21d089001fe2bae2ae2c5f466c1645bb6ca5b10436f9b8e81dd。发行记录2143190B，SHA256 bbc3c250b18a2811477a0e6eba4dff824d3c1b0b4439a2320a2ffe927ab98a2d；AEP索引1228B，SHA256 8af6a47f7774b8bd5d50e84ca534c61c4fcfb41592b0ffbf58dc939eb25d8a3d。四产物直接复算和10项冻结输入摘要一致，见evidence/ui-v205-release.json和docs/ui-v205-package.md。
- 广播/UI八命令矩阵、六槽与动画/触摸/布局链、三方案比较已整合。06只关闭静态调查和评估，不代表完整动态UI实施或EP32座椅启用；05因真实ROM权限/合法工具及换边外部消费者缺证继续open。不直接应用DUMP候选、不禁用未验证换边。
- V2.0.5独立线只完成103项输入记录、10项摘要匹配，几何/LCC只完成28类281方法、100组合公式及草稿；两线12:35左右收到平台“This request was blocked by our safety systems. Reason: Potentially unintended activity.”并停止，具体被拒动作未知。按协调指令不自动重试、不转派、不补跑被阻断调查，只归档现有阶段材料，07/11/12保持open。主线原发行入口继续完成，不能称独立终审通过。
- 几何草稿提出G05空静态数组诊断读取疑点，主线已看到s_x/s_type无长度保护读取[0]，完整触发链与影响未终审。1119与1223均保留此旧几何方法；暂停推荐长期启用，保留原包通过事实，不以门禁代替逻辑闭环。未修算法或原厂SO，未装车、启用采集或制造信号。阶段原字节与摘要归档至sources/interrupted-20261107及evidence/interrupted-lines-20261107.json。
- 本轮规范/规格主线串行自审沿用批准切片，不新建代理；V2.0.5独立复核未完成。源码、生成、发行配置与精确文档提交当前main；out、.work、用户歌词材料和parallel大目录不纳入。文档补丁一次因地图整行上下文不匹配而拒绝，确认未应用后按精确原文重做；只读路径/输出探索失误不作产品或门禁失败。

- 本轮上述25文件已提交main的2d5c9f5；所有暂存blob与工作区原字节相符，10项冻结生产输入在提交后再次一致。仅用户歌词资料与parallel目录保留未跟踪。
- 后续用户明确要求尝试一次恢复。协调者向原独立验收、原几何/LCC各发一次正常接续；主线wait_threads确认两线active并已有成功工具调用。此前平台拦截及“不重试”是该授权前的历史，当前结果待出；没有另建/转派，若再次拦截不连续重试。G05暂缓建议和原包冻结仍保留，后续终审结果另行增补。

### 2026-11-07T13:54:13.591386+08:00 - V2.0.6 G05防护与长期采集包交付

- 旧两线按用户授权恢复后均完成：V2.0.5独立源码两轴/成品终审封存5847文件，几何/LCC完整调查封存155文件、72链接，28类281方法绑定冻结1119包。主线完整读取并归档关键报告原字节；G01—G04/G06—G09及坐标/Unity消费者继续待定，07/11/12保持open。歌词候选未接生产，完整动态UI未实施。
- G05根因是诊断对非null空静态数组读取第0项，条件性中断发生在采集输出/ENV排队之前；未证明设备已触发或进程必崩。独立候选审阅通过null/空/非空九组合及单类组装回读；主线仅在EnvironmentData.makeDecisionPts增加两if-lez和一array-length，locals15、其余30方法和类外字节保持，不改算法或SO。
- 发行合同精确增加一方法overlay，元数据升级V2.0.6，产品V1.3.1。五Java/九feature生成类及35wbj58q记录未变，历史宿主快照不改。9项冻结交接输入和四产物主线复算一致。
- 固定Python的唯一build_release.py入口，build-id multiwindow-05.33.33-20261107-132746239，审计.work/release-20261107T132722926。原session86803于13:45:46完整exit0，构建和finalVerification均0。期间会话被报告429限流，接续后确认原命令持续并正常结束，未重启构建/核验、未改同次审计或降低断言。最终三DEX11115类，98方法/1004调用静态0错误；相对Pan1857九新增类、六宿主十二方法；原九SO、非DEX非签名载荷、身份/证书/兼容、旧日志、历史out保持。AEP自检/structure通过，未做full信封解密。
- 四产物：multiwindow-05.33.33-20261107-132746239.apk：207071238B，SHA256 e453b1e25f8ea1695b6e6111a958185be16dfa7787bb2f7ad2c7921ab1af89a0；多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1107-1327.aep：207078465B，SHA256 0c518a1ddc448a9671bf7bdd88bdbadb16fb00328ec679031b07e068d9c1dd30；multiwindow-05.33.33-20261107-132746239.json：2143190B，SHA256 8312a94bcb5fc69f682575b4ae3dcda8f7831ad337452f2c1eec72c280341db2；multiwindow-05.33.33-20261107-132746239.aep.json：1228B，SHA256 a6d11d87778fe77c6465f30cf84f9b9e8215e8845f6d3e5a70fa30b935ff35d1。
- 独立最终终审完成并封存，见specs/enhancement-roadmap/evidence/g05-v206-independent.json。相对1223包仅EnvironmentData一个方法三指令，其他11114类语义保持，九生成类不变；主线规范/规格增量均0项问题。主线读取完整报告，核对关键证据和封存摘要，归档小报告原字节，没有重复整线验证。G05发行阻塞闭环，可安排首次驻车设备验收，不称长期运行或全部算法通过。
- 最新说明docs/collection-v206-package.md列包SHA、四态、持久/停止、目录、短样本验收与全部卷回收。5×10MB峰值约49分钟，3天仅追加时年龄上限。本轮未ADB、安装、真实采集、广播/重启、车辆动作、上传、推送、发布或单元测试。按implement将本轮生产及精确文档提交当前main；out/.work、parallel大目录及用户歌词材料不纳入。
- 独立线13:51:43完成4974项封存，seal_outputs.py真实exit0，清单SHA efa23733a0a161ca63c9ea7ecaea3d70d2f67aa8e280ff5bee26718c36cb67e3；随后最终聊天回复遇429限流。主线核对原命令回执及正式报告摘要，保留会话错误记录，不把成功封存改记失败，也未重跑验收。

### 2026-11-07 歌词严格路线与四音源只读取证

- 用户选择保持严格防串词，授权连接 `10.66.40.10:35555` 查网易、QQ、汽水、风火轮；此项更新此前无设备授权的阶段边界。主线执行只读包信息、媒体会话及已安装APK拉取，未启动/播放/广播/安装、提权或读取私有缓存。
- 本地证据目录 `.work/lyrics-device-20261107T141239/`。网易6.2.81、QQ3.16.0.2、汽水1.1.35、风火轮3.2.101-car、原车MediaServer1.1.77；五包apksigner验签exit0，十六DEX定点分析、二十一方法片段归档。包/DEX/证书摘要与限制见 `specs/enhancement-roadmap/evidence/lyrics-device-interfaces.json`，结论见同地图 `research/12-lyrics-device-interfaces.md`。
- QQ按歌曲ID查询的上游入口和OpenID权限检查已定位；网易异步加载检查后跨主线程丢弃原ID、风火轮整词消息缺ID而发布当前元数据，均不足以直接宣称严格防串词。汽水仅确认蓝牙歌词标题替换路径；其完整供词能力继续调查。
- 远端SHA复核时设备已不在ADB列表；重连10060超时。保留拉取/本地验签事实，远端摘要记未验证，不能把缺设备解释成摘要不一致。检查器首次CLI/编译错误均先按真实API定位；原QQ检查handle缺失且进程终止后从未完成DEX续做，未重启完整发行或修改任何门禁。
- 当前生产基线仍为78a1d3f的V2.0.6采集包；本次没有新的APK/AEP、没有歌词生产接入、没有单元测试或实际采集。当前新增仅调查证据/决定记录，继续完整地图目标。

### 2026-11-07 严格歌词共用增量与网易请求源头补丁

- 按已确认严格路线续做，原 common/historical/strict 七份输入及十四方法原字节保留。新增 integration 九Java：共用生命周期、Session ingress、HzMediaInfo不可变快照、QQ原两源及QqNativeAdapterBinding；语义合并QQ两处失效hook。源头EndpointProvider仍明确未接，没有默认成功返回。
- 最新 .work/strict-lifecycle-j8r75o_o/report.json：SHA256 1b127999160a0d53360eb3a1a4a8f5143bcfcb0fb8b56fae0f13f4f8ef357673；35类、192方法、1236调用、四宿主十四方法编译/ABI/汇编通过，5命令均0。首轮gy77xqil在三项旧宿主ABI摘要变化处失败，已证明对应78a1d3f中V2.0.5/V2.0.6已提交原文，精确登记旧/新/提交blob摘要后再验证；原失败报告保留。
- 网易 patches/native-lyrics-first/netease：1 Java/5类，三宿主六方法；h0原入参创建播放代次、stop/reset失效、vc.j.t请求包装、真实loader网络/缓存起点确认，MediaSession发送仅含请求身份的结果事件。共享旧任务不确认，getId不一致不供词，未提供虚假进度/播放态。stub对安装DEX公开ABI验证且未进DEX。
- .work/netease-request-x9yhp6eh/report.json：SHA256 01c8c2c8993bd2b03071b9e2c9e774b6237d9a5bfef951409884445e6bd7caf5；28方法、224调用门禁及六方法隔离汇编通过，6命令均0。准备脚本CRLF及非唯一move-result匹配失败后按实际字节/调用点修正，未删断言。原厂SO、播放器安装件、权限、凭据均未修改。
- 深入已有DEX定位到j0.N的hash+bitrate进度、匿名t0/s0和无身份状态队列，及NCMAudioPlayer分离native getter、先改Java数据源再调用native和预加载路径。无原子实例快照证据，不将当前ID轮询写成严格适配。仍缺网易可靠状态/进度及合法接收/重发、QQ授权/用户会话选择/同实例采样、最终生产/设备验收。工单10保持open。
- 主线串行code-review规范轴0待修、规格轴3未完成，见patches/native-lyrics-first/INCREMENTAL-REVIEW.md，非独立终审。已回写地图与接缝，报告原字节归档。新增独立经验试用包获准在另一副本使用V2.0.7；主线不改其文件，严格版后续使用不冲突修订。
- 本轮无单元测试、业务执行、设备写入、安装、播放、采集启用、远端推送或发布。主线target/metadata/out保持冻结1327，候选不能当作可用严格歌词包；本地实现按implement提交当前main。
- 提交前复核共用/网易报告及701项输入摘要一致；按已有实车观察纠正桌面媒体会话权限说明，不能因Manifest未单列权限判为缺权。共用接缝时态及九源生产步骤同步；调查快照增补Git原字节规则。风火轮sendBroadcast辅助方法实为显式服务投递，补存原方法与来源摘要并纠正研究称呼，不改原二十一方法索引。
- 独立经验V2.0.7已生成165913849包，17:11:35完整入口、构建、最终核验均0。主线复算APK SHA256 55029b943dfa4938ac5ea701f2b29a5d10d71116b74055c0f148df09097a8dab、AEP SHA256 8756d5096fde656476e9dcb41d6d7272deb8fefa7c3843ab2b3ebb27390026ec，并保存docs/historical-lyrics-v207-package.md索引；未重复构建/完整终审，保留可能串词、未实车验收及工具增量待回收状态。

### 2026-11-07 转弯侧视、盲区告警与车模提示调查

- 用户反馈自然转弯无提示，确认三类都查，随后询问分支路径能否正常执行。沿implement/systematic-debugging继续本地根因调查；未重连设备或执行任何车辆/应用动作。上次19:59重连10060超时不等于当前版本已确认，最新有证据的装车记录仍为11月6日V2.0.3。
- 新增research/14-turn-blindspot-paths.md和工单13；定位Unity动态订阅→CarService注册→属性回调→显示门控→LCA切卡→主线程页选择→属性队列→Unity发送。LCA area1/4且值1时分支可达，但门控先于切卡，故障卡可阻止自动切换；恢复会重放最后缓存值。注册返回未检查、连接回调未显式重放列表为待运行证实线索，未修改阈值或门控。
- 固定Python执行evidence/turn-alert-20261107/compare_paths.py，核四APK SHA并从classes2/3重新提取，26类/当前387方法，exit0。OEM→V203本范围3类18方法变化，V203→V206两类4方法变化，V206→V207及当前target均零类变化；原厂已有门控和LCA切卡。旧.work/ref-decoded在本范围3类8方法不同于原件，改用真实原APK新提取目录为基线，旧目录不修改。
- 辅助Java编译首次因Windows编码失败，UTF-8诊断编译成功后脚本沿用发行编码重跑通过；不改原工具或断言。对比不代替完整回归、实际订阅、声音归属或Unity消费。现有采集首版尚无完整BSD/LCA边界记录。
- 按现有调度限制主线串行执行code-review规范/规格复核，不新增代理；本轮只提交调查、证据和地图，生产target/metadata/scripts/out保持，无单元测试、设备写入、安装、采集启用、推送或发布。工单13保持open。

### 2026-11-08 严格原生歌词：网易桌面 Session 接收与缓存重发

- 接续工单10及原主线严格选择。实现NeteaseSessionWire（显式user/session选择、安装签名、process/song/playback/request校验、事件/失效接收、nonce重发响应、超时销毁）和NeteaseNativeAdapterBinding（独立Run、可信采样前置、4秒采样、关闭生命周期）。未提供默认EndpointProvider/Sampler，源端同实例状态/位置仍缺，不注册生产、不装静默严格包冒充功能完成。
- 网易桥新增单份当前结果缓存与begin/end失效事件；vc.g$b.onCommand原入口加一条静态调用，原六方法字节不变。只处理固定重发命令和已知当前身份，不重发网络请求或播放控制；响应保留原请求/完成时间，不以新响应时间冒充进度。现为四宿主七方法/五生成类。
- 第一份共用50类检查通过ufzecb7w；自审发现定时采样异常应在新增Runnable边界隔离后再检查，最终mkw6xhgn报告SHA 8b6de42415d641f2d094dc139d73233ba50781fe283e228159a0565bfa0e0863：250方法/1455调用、11113宿主ABI、四宿主十四方法及5命令exit0。网易zimgeibm报告SHA 64809d716236d4a245461f70eb0150dfa4b6e4d6c178aca7ea9c5e35bcbec47a：33方法/313调用、四宿主七方法及6命令exit0。stub不入生成DEX，报告原文另存evidence/20261108-session-report.json。
- 读取既有网易N(JIJ)、匿名s0/t0及NCMAudioPlayer分离native getter/preload证据，未将前后ID相同当原子快照。合同登记可信提供方签名、明确选择、状态/seek代次与时间/顺序字段、最小驻车合法验证和曲目信息回退。技术API检索未返回正文，本轮编译/ABI结论以本地android.jar及已取证实际DEX为据，不称在线文档已核实。
- 主线串行规范/规格复核：本切片0项待修，网易可信端点/状态、QQ授权与采样、生产/实车仍三类缺口。审阅经验1659的两份工具diff，发现release_contract默认plan的previous绑定需补正，未直接复制应用。主线target/metadata/scripts/out未改，不新建/唤醒会话，不把dispatch待投递改成已执行。
- 本轮无单元测试、应用执行、ADB、实际媒体命令、安装、播放、车辆动作、采集启用、上传、推送或外部发布；候选与精确文档按implement提交当前main。新代码编译不等于严格端到端可用，工单10保持open。

### 2026-11-08 统一主工程阶段合入（V2.0.8预留）

- 按用户最新统一主工程与阶段包要求，唯一生产和发行根保持本工程；不再新建工程/工作树。原经验供词候选接入 target/java，严格十一源继续留patches，未伪造源身份或Sampler，未新增产品模式。旧V2.0.7已有车端挂载SHA证据；更早日志中的“仅V2.0.3已确认”不覆盖后续事实。
- 四布局、第三方8源和供词8源已合入；主线新增固定诊断LyricDiagnostics，选择第三方时歌词render/refresh退出、Native/State队列捕获选择Stamp，SourceCard显式恢复标题/歌手可见。9宿主53方法逐方法写入，11共同入口执行顺序及原文/diff见patches/mainline-lyrics-20261108/SHARED-METHODS.md及hosts.json。字段/其他方法保持。
- 生成器明确固定同包58个OEM宿主，拒绝生成家族冒充宿主、缺失、未知旧类和摘要漂移。release_contract绑定实际传入plan的previousRecord。固定Python生成报告.work/feature-generation-3uug10s1/report.json通过并安装62类；生产22Java。
- 组合门禁.work/mainline-lyrics-check-typ2ujtm/report.json：71类隔离汇编，480方法/3446invoke，实际Android及宿主ABI错误0/未解析0。原9采集/图标生成类字节不变；除明确媒体宿主与两布局，原14429文件保持，包括G05、四态采集/有界落盘、故障卡、状态逻辑及SO。未改变采集等待状态判断。
- 资源专用编译/链接后核2676条，精确差异仅两XML，资源表/Manifest保持。初次缺cache目录、第二次错误要求资源表变化的失败报告保留，新resource-link-audit.json记录真实后验。未生成完整APK或签包；不是另一完整工程。
- V2.0.8由本工程统一预留，发行计划含79项精确源输入差异及两项编译XML摘要。完成短审、提交和冻结后仅由既有原出包会话从本工程执行唯一入口；冻结期间target/metadata/生成脚本暂停写入。“＋音源管理”、严格词及实车可见链均未计通过。无单元测试、设备动作、安装、发布或推送。
- 独立规格短审发现缺标题时歌词守卫吞原车进度[P2]；已修为同选择/ingress下identity与track均null时仍执行原任务，onProgress无track仍返回、不制造供词样本。最新生成feature-generation-xazotd1j（62类）和组合mainline-lyrics-check-sxymgg4t（71类、480方法/3446invoke）重新通过；资源未改。旧短审及首次报告保留，需以最新verification.json作为冻结验证指针。


### 2026-11-08 18:55:55 — V2.0.10 当前已实现完整功能包交付

- 用户最新指令将尚未启动的仅＋/诊断阶段扩为当前已实现完整功能。主线保留旧检查与审批到patches/mainline-media-next-20261108/pre-third-party，撤销旧审批；按三方DELIVERY精确9改2新Java和原始before/编译摘要语义合入，没有用closure或旧DEX覆盖生产。新增官方接入调研独立推进，不作为本包前置或临时加SDK。
- 实际范围：＋发现/增删/持久化，启动/连接/控制/经验歌词四层能力，后台有界音乐诊断与离线导出；Browser失败后已有MEDIA_CONTENT_CONTROL授权下选中包唯一系统会话，真实token元数据经验检索到现有卡内视图。请求代次、切源/切歌/重连/seek/detach取消和PlaybackState原始时钟保持；不消费匿名LYRIC/LYRICS正文，不宣称严格源端供词。
- 主线修复导出connection分组、保留externalSelected早返回、动态源额外64稳定包键/超限计数、SourceDiscovery空服务补发现；导出器追加三方3stage/9reason，31stage/26reason与生产Java同序精确对账。日志五类同字节再生r85lmcjf；完整功能生成n8whspmm为88类，组合mbpplu2l为95类626方法/4319invoke/290boolean/1672wide，ABI0错误0未解析且隔离汇编0。原九采集/图标类保持，82输入变化/14490既有保持。
- 本地源码提交31c694124fb138cc8f62359f5e0b8b115795cc78、冻结提交2f8d0631c5ddc944ab71e6d46418743a2b9e9219；14572冻结输入，FREEZE SHA5cc401348415b4ffab523f158480625d3c7bc3d2b94370e70d2d94e644d23274，inputSet3e7abc5b84c9fe8421eb40c49d55033f230276674a395d683116bc92744628db。主线串行规范/规格复核，无新增代理或单测。Git whitespace报告13处均为原始unified diff空行上下文标记，原字节保留；全部非diff证据与生产检查0，收据whitespace-check.json。
- 原唯一builder从本工程执行一次build_release.py，PID4776，18:41:24.200至18:55:50.225；build ID multiwindow-05.33.33-20261108-184140876，audit .work/release-20261108T184124351。build/finalVerification/entry均0，前后freeze均0，18:55:55.359完整终态。最终三DEX、88功能类、五日志类、精确方法/两资源差异、九原厂SO、身份/兼容/签名、运行库及AEP自检/独立结构核验通过，历史out保持；未做full信封解密。
- APK207185926字节，SHA3df95623075f4a962a91ebd3ac15f841cfacaa6ed09ef1dfcc561efb8685f8e4；1841 AEP207194696字节，SHA6913dc7914162994ce7a95c3597c52f4af0b9229e3be1cafbd7b9cb67fdb945e。发行记录与AEP索引同次摘要均匹配，路径/摘要/验收入口见docs/media-v210-package.md。协调确认终态释放生产锁，冻结证据与成品原件继续保留。
- runtimeVerified=false，未由本线装车、播放控制、注入信号、启用采集、执行单测/ART、远端推送或发布。汽水授权/唯一token、风火轮/汽水实际卡内像素、控制回执和稳定性待同包验收；view_draw不当像素证明。网易首次等待缺早期证据按用户要求暂缓。盲区分支静态条件可达，订阅/门控/声音/Unity实际闭环仍缺，10/13及全地图未完成目标保持open。

## 2026-11-08 工单13逐段诊断候选与灯效研究登记

- 用户追问分支是否正常执行，沿既有implement及“缺诊断先补”要求，基线27fbcab；本轮仅候选，生产target/scripts/metadata、V2.0.10冻结与成品保持，无设备操作、单元测试或远端推送。
- 新建patches/turn-diagnostics-20261108：独立TurnDiagnostics Java、九宿主16方法精确观察增量、固定40阶段/27字段/11属性、后台64队列与16条/秒预算、去重与丢弃计数；不新增车辆订阅/门控修改，不把异步无身份切卡或桥返回当因果/渲染。F10系统诊断与用户导航采集意愿分别记录边界。
- prepare_hosts退出0；verify_candidate最终.work/turn-candidate-check-6hwd_lo_/report.json状态passed，SHA256 22266fc65bd479325218589e7c163567bc06048cc4081fd191be4a578c42e6b3，9实际命令全0、4生成类+9宿主，39方法335调用9布尔70宽值0错误0未解析，完整13类回读一致。audit_candidate退出0，16方法去观察还原原文、Python语法/导出40阶段27字段/11 SDK常量及冻结摘要一致。
- 初版e2r208dt报告失败保留：8命令全0但DEX字节往返不同。已精确证明两单参数type_list存放顺序与prototype引用偏移互换，24摘要字节随之变化；120解析后prototype、其它body字节及13类完整回读相同。后续检查逐完整回读并另核所有二进制差异范围，不过滤指令/debug/分支/载荷，不改生产发行断言。
- 主线串行规范/规格复核，无新代理/会话；检查结论仅候选，工单13保持open。实际事件/门控/重连、Unity画面、声音、侧视及诊断耗时仍未验。可审入口RESULT.md/SCHEMA.md/REVIEW.md/audit.json。
- 顺序审查几何线采集候选：115封存文件摘要一致，manifest 6278bcd3f57146f2785d6ddf28080376ba74d165f927ece99319d2b55923131f；最终7类79方法、10命令全0，原采样/停止/valid/健康公式保持。两Java候选可进入下一轮统一集成，本轮未接生产；记录COLLECTION-REVIEW.md与collection-review.json。
- 登记新工单14车模蓝绿色提示灯静态可行性，归专用聊天01a1bae4-15a6-7811-8a67-d5bc7e401f45；必须保留全部原厂灯效尤其琥珀色流水，颜色/状态/位置/常亮待设计。研究未当作灯效实现或本诊断覆盖完整，生产SO/材质不改。

## 2026-11-08 V2.0.11诊断增量统一生产集成

- 在345c0c0候选提交后，按既有诊断先行与阶段出包要求，将工单13九宿主16方法、TurnDiagnostics与离线导出器，以及采集候选最终NavCollector/NavSnapshot统一合入唯一主工程。16项源/配置/宿主输入留有before快照；不复制候选DEX，旧V210冻结与成品原件保留。
- 固定Python实际执行regenerate_features.py --install，报告.work/feature-generation-mhz5rtqt/report.json SHA256 99b3097591958b5bcaed45c39c382b035a3e85678e1b7c1c539ad3d18e8ba634，92功能类生成安装通过。新增3个OEM编译stub仅供编译，不进入产品；真实Android和OEM ABI参与解析。
- 组合报告.work/diagnostics-integration-check-hfatr7ig/report.json SHA256 1738ee9925973ef94ae6c4b682671f9202e9964943d8f58d7aea268280b5c382：106类、674方法、4547调用、311布尔字段及2169宽值检查0错误0未解析，隔离汇编退出0。finalize.py复核实际生产范围、历史逐方法差异、生成闭包、六历史宿主及版本身份通过，25生产输入变化、14553保持；音乐、图标、NavLogStore和5原日志类不变，未改生产门禁程序。
- 工单13记录原始属性、门控与Java调用边界，异步无身份事件和真实消费始终unknown。采集阶段保留原valid/worker_overlap/停止/健康语义；固定环、活动槽、丢失/覆盖/截断计数及写后收据用于解释样本，不能据worker重叠直接判共享对象冲突。诊断初次初始化和线程启动仍有成本，静态检查不证明无性能影响或完整ART安全。
- 主线串行规范/规格复核完成，无新代理、单元测试或设备操作。灯效研究78份交付文件已实际重算大小/摘要全匹配，manifest SHA256 71f255c570ae4e490630f5518825ecac16f21a3b1c8e6f1a6c2e32442f1f179b；诊断覆盖与缺口见research/15-model-light-diagnostic-overlap.md。保留原厂琥珀流水、转向/双闪/DRL与其它灯效，不改材质/SO或发未知Unity字段。
- 新发行保留产品V1.3.1、VIN模式，增强版V2.0.11。发行说明同步反映V210已有的三方条件会话与经验歌词；严格源端身份/时钟继续待验。当前仅源集成与离线组合检查完成，待新审批、提交、冻结及原唯一builder完整APK/AEP发行；未声称已出包、装车或盲区修复。工单13/14和全地图保持open。

- 后续审批和冻结已实际完成：源码提交287ca0caf66f814eb76e20a81d55d8dfe0ff0542，冻结提交7033e17；14578输入，FREEZE SHA256 92c6c8a7efc1449314f677a507cd80ca0b097a59364b218987583642ec4545a1，inputSet 1f31c0d48735d9736786a70c699d46004bd213f6b3ce870911450413e0ce536f。--approve/--freeze/--check均退出0，生产及冻结目录保持。Git原始95条空白报告逐项确认为unified diff单空格上下文，非diff检查0，原diff未改。已向调度交接原builder，尚未计完整发行通过。
- 新增docs/turn-diagnostics-reading.md，将订阅/事件/门控/切卡/桥调用的可证明边界、计数、时间与缺行说明交付；15处本地文档链接核对无缺失，相关文档空白检查通过。静态调查的旧target/未实施描述已补阶段说明，避免历史结论覆盖V211现状。文档不修改冻结输入。

- 发行派发暂未完成：调度连续两轮遇到function_call_output/call_id协议错误，原builder仍idle，未观察到V211构建启动；不是产品失败或审批拒绝。已按用户原分工向调度反复交接并保留真实冻结摘要，随后向用户确认可否由主线直接派给原builder；回答前不另起构建。详见docs/v211-release-handoff-status.md。生产/新旧冻结保持，最终包与实车不计通过。

- 用户随后明确回复“直接交给原出包会话（推荐）”，主线已直接向唯一builder发送冻结V211的前检→一次完整发行→后检任务。确认只改变派发路径；不解冻生产、不等待QQ或远端制品方案、不重复候选检查。消息发送成功，实际启动及完整发行结果仍需以builder进程/终态取证。

## 2026-11-08 工单04静态日志契约接收

- 等待唯一V211发行期间，将先前未跟踪的research/13-logging-isolation-contract.md逐项回读当前RoadTestLog/SrLogStore权威源后正式纳入地图。覆盖文件预算/白名单与旧卷、mtime排序/年龄、32次冲突上限、UTF-8整行预算、进程内同步/跨进程tryLock、失败恢复、路径检查边界及F1/F10无fsync；九类隔离场景只有合同，没有执行。
- receive_contract.py实际退出0：两个源码和五生成类SHA均同时匹配V210/V211冻结；V210最终报告SHA、五日志类最终DEX对账、当前成品APK摘要重新核对匹配；既有生成报告摘要保持。收据specs/enhancement-roadmap/evidence/logging-contract-20261108/receipt.json。不重跑生成、完整包、单元测试、故障注入或设备动作。
- 主线串行规范/规格审查：仅文档及静态接收证据；没有降低发行断言，没有把tryLock当无阻塞、canonical当消除TOCTOU或导航fd.sync当F1/F10保证。静态合同完成，性能阈值/隔离故障/长期运行缺证，工单04保持open。V211生产和冻结目录无写入。


## 2026-11-08 V2.0.11完整发行接收与调度恢复取证

- 原唯一builder执行一次正式入口，21:02:58至21:17:55，build ID multiwindow-05.33.33-20261108-210319721；构建/最终核验/入口/前后冻结均0。主线重算四件产物、V210四产物及14578冻结输入全部通过，最终报告SHA256 0e3a6b72f2637aa710d92cce4b55c31100302ad1af66042ce0d58a068df09095，接收收据evidence/diagnostics-v211-release.json。
- 接收脚本初版照搬旧收据字段matchesBuildRecord与外部父类必须空的假设，分别按真实路径/大小/摘要集合精确相等及固定SDK逐项解析纠正；不改产品或发行门禁。最终报告70项继承成员全部解析到Android公开实例声明，逐项结果与SDK摘要留档；不声称最终报告原本0未解析。此前组合106类0未解析仍为独立事实。
- 成品说明docs/diagnostics-v211-package.md；VIN及稳定身份保持，未装车/启用采集/播放/注入/单元测试/推送/发布。13仍open，诊断出包不等于盲区修复或全地图完成。
- 调度最新回合仍failed，idle状态不能证明恢复；已完整备份原rollout，源不改。工具缺少单会话compact入口，Computer Use初始化重置仍失败；当前codex.exe生成协议有thread/compact/start，但本地proxy默认控制socket不可达、目录不存在。未另起服务或修改SQLite/rollout/provider，未新建聊天。详见docs/coordinator-recovery-status.md。

## 2026-11-08 Unity七目标入口接收与后续派发

- 主线接收unity-consumer-bindings-20261108：102项封存输出摘要、当前输入、metadata token、真实ELF重定位/可执行地址、七段原始方法字节和九宿主快照检查通过。接收脚本与收据见specs/enhancement-roadmap/evidence/receive-unity-bindings-20261108.py及unity-bindings-20261108-receipt.json。原交付不改；接收时地图摘要匹配，随后仅更新地图进度，因此未来复跑会正确报告地图输入漂移。
- 七入口解决名称到方法体地址的定位，未独立证明全部解码语义；action分派、字段键、ADASSignal搬运、虚调用、坐标阈值、材质仲裁与画面仍缺证。07/12保持open，原几何会话已获新目录定点接续任务；无生产/原厂SO/发行输入变更，不为报告重出包。
- 车2只读复查2026-11-08 22:03:39 CST，当前user0，System.netease_cloudmusic_installed仍null。现有F10摘要没有安装标记写入记录，未确定历史writer或语音同因；用户已获ADB shell写1及回读命令，本线没有执行设置写入。车2唯一执行会话继续有界取证，不操作车1。
- Git首次暂存自动转换换行，56项封存文件索引核对发现25项摘要不同。已为该交付目录增加.gitattributes -text并精确renormalize，第二次从Git索引原始字节重算56项全部匹配；封存文件本身没有修改。独立验收会话已获规范/规格双轴审查任务，包含本接收及网易Sampler候选，未启动新会话/代理。


## 2026-11-09 调度接续与统一包集成

- 用户再次要求主线以调度身份检查全部进度、继续按工单合入出包。三个原执行会话此前429/503终止，已各正常恢复一次；本轮wait_threads确认全部inProgress，网易诊断与制品研究已有命令执行标记。最多三worker，不新建会话或代理；独立验收排队。
- 汽水小卡五源已按582项候选封存和V211输入精确接收，93功能类受控生成通过；98类660方法4360调用的SDK/OEM ABI与隔离汇编通过。生产收据SODA-PRODUCTION-CHECK记录16输入变化、14563保持；本轮只确认已有检查，不重复生成。发布审批保持false，待网易诊断后统一检查、独立审查、更新版本和冻结。
- 网易标记诊断候选仍在编译/回读；制品存储与Unity环境消费者尚无最终交付，不以恢复执行计完成。V211成品保留；本轮无设备写入、安装或发布。

## 2026-11-09 歌词主题色快速修复

- 上段为当时快照。后续网易被动诊断已精确逐方法接收，叠加汽水小卡修复完成94类中央生成及102类组合SDK/OEM ABI、隔离汇编，24生产输入变化且14556保持；原出包会话独立双轴复核通过，media-next审批成功，尚未冻结或build。
- 用户实车反馈歌词未跟主题，明确“当前高亮词用歌名色，其余歌词用歌手色，快速修复快速出包”。查证HzTextView.onSkinUpdate调用setTextColor，XML歌名/歌手分别primary/secondary；增强SmallLyricView只缓存资源色，没有关联原厂主题控件。新theme-next保留旧审批与全量前像，精确接收两Java及版本说明、撤回reviewed标记。当前句取title.getCurrentTextColor，其余取subtitle.getCurrentTextColor；创建后及现有preDraw先同步，完整ARGB保持，仅变化时invalidate，无新轮询或宿主改动。
- 固定Python执行prepare、regenerate_features --install、verify_combined、finalize均退出0。新生成.work/feature-generation-jbr0huca/report.json SHA4622db6d071f0dac7993d0afa23c20ea329b228ac1a3287accdd659d1fce6146；组合.work/media-integration-check-mcrr7sba/report.json SHA02991a58344a5de6579a174649f1c87d16976e943efa035f08d1c1bfbd2cd59e。94功能类、102组合类通过，主题阶段7输入变化，累计26输入变化；仅上述源、metadata及生成闭包可变，历史122路径合同精确保持。独立复核、提交、冻结和唯一出包随后按本次新目录继续。
- 不新增或运行单元测试，不安装、不写设置、不推送/发布。静态取色链证实不等于实车效果已验，大小卡、主题切换、暂停、各音源显示仍需最终包实车观察。原厂SO、身份、VIN与兼容条件保持。

- 本次正式发行终态：源码b65ff35、冻结a4b8b31；实际唯一build_release PID4668，build ID multiwindow-05.33.33-20261109-081722089，audit .work/release-20261109T081655588。08:33:47完整入口结束；构建、最终验证、入口、前后freeze及driver六退出码均0。最终94功能类、3DEX、5日志类、9项native、身份及历史产物检查通过。主线receive-media-v212.py退出0，四件摘要/大小、最终颜色接线、SDK继承成员、14580输入和冻结证据全部复核，V211四件保持。builder封存23项摘要和单次构建证据也独立复核通过。
- 正式AEP为out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1109-0817.aep，207212720字节，SHA256 9d5a5907d8efe258428184c43bf47d27962bcffc7872b07fc2e0f93974caafdb；最终APK SHA256 d0be4b34e9c5b2a80aaa983e1ba82642c7cb0b4277d64cb1a5f8184a5bce034e。交付与全部四件摘要见docs/media-v212-package.md；同名.aep.json明确为打包自检回执，不冒充应用中心索引。此次未装车、未发布，主题视觉验收与其余地图工单继续开放。

## 2026-11-09 V212之后的静态推进

- 原广播聊天两次返回确认文字而没有工具执行，主线接手工单05生命周期候选。ROADTEST 原实例注册后未保留、静态 Activity 未释放；在独立 before/candidate 中精确新增 sReceiver、ssRelease，修改 ssInit/onReceive 与 MainActivity.onDestroy，未改生产。保留八命令、两参注册与换边语义；注销失败记录原因，不将框架注销计为成功。
- 固定 Python 实际执行 build_candidate.py，真实 SDK/OEM ABI检查4方法82调用，0错误0未解析；javac assembler与两宿主隔离汇编均0，未选方法原始字节保持。首次候选脚本因比较包含行号的元数据误报，改为原始方法text后通过，失败原因保留在RESULT。CHECK SHA256 c8aa8e2f75a3b122e49ff21fbce05a30cf09bdc8304069624b3f1aa958c71406；候选DEX e77e928aacc4bf37c39aaa974e8d549eed372ccc11b03bea736036fc4084374b，日志与DEX留于.work/receiver-lifecycle-20261109。
- seal_candidate.py seal及audit均0，10项候选文件封存 SHA256 0ddb5910c5e696c86e9d5104ce7c7d134a657e8e8872534b7b48ea6f380a8cca，并重算V212的14580项冻结输入全部保持。原始diff证据含统一diff的空上下文行，git diff --check报告这些格式空白；未修改封存前像或删除检查。候选规范/规格独立审查仍未获得，尚未生产集成或新出包，不将其描述为生命周期运行验收。
- 工单07/12接收165项Unity空线/ACC归因，原139项保持、33当前来源一致；7方法规范化相同。全零64点不是已证清空协议，M0/M15为原厂条件边界，保持生产与SO。严格网易源时钟与Unity属性路由两个原会话当前均有实际工具进展，尚待完整交付。全地图目标继续开放；无单元测试、设备操作或远端发布。

## 2026-11-09 歌词适配优先与车1最新诊断部署

- 用户要求优先汽水、风火轮、酷狗等音源，先确认诊断。主线车2连接10060超时，随后按用户提供的在线车1连接成功；只读远端APK摘要68c369b8037f661695f544f7c4dad86b6c698d6908403c2a43a454cef8350d81精确匹配11月8日17:18旧包。两F10卷拉取共16340780字节，原始文本与现有离线导出均0条music_diag，无输入错误；闭卷远端摘要匹配，活跃卷按当时副本保留。旧包DEX不含相关标记、V212最终包全含，不能用旧SR日志诊断最新歌词。
- 已登记逐源能力与边界，主线接收网易最新169文件、756输入、61JNI声明，最终9命令通过且四失败保留；严格原子播放/seek快照未实现。风火轮车1实际升级为3.3.7-car/356003，原Unity会话完成静态交付后转查新版公开APK，主线负责pull，不读取私有缓存。原广播生命周期候选独立串行双轴审查0发现已到，原封存不变；V213五输入精确预览通过但按用户优先级暂不apply、不另出包。
- 用户随后明确“已安全驻车，允许导入并重启桌面”。车1系统05.33.33、车型代码5，宿主io.github.netamade 5.2.8/241，条件符合；数据卷可用46071352KiB。V212 AEP摘要和207212720字节复核一致；首次手动structure命令因未设置AEP_JAVAC退出1，配置实际JDK17的AEP_JAVAC/AEP_JAVA后structure复核退出0，输出保留.work/car1-v212-install-20261109。未改包或跳过签名/兼容检查。
- 当前唯一上传为adb push -Z，目标/data/local/tmp/aep-multiwindow-v212-car1-20261109-0927.aep；传输进行中，必须车端摘要相同后再一次广播导入，按本次路径核对终态/挂载和新进程，再看music_diag。此处是进行中记录，未计导入、重启或像素验收完成；无播放/切源/设置修改、远端仓发布或单元测试。

## 2026-11-09 车1 V212导入终态及音乐诊断接收

- 承接上条传输记录：207212720字节AEP传输完成，车端SHA256精确匹配9d5a5907d8efe258428184c43bf47d27962bcffc7872b07fc2e0f93974caafdb。仅一次IMPORT_AEP，独立路径/data/local/tmp/aep-multiwindow-v212-car1-20261109-0927.aep；09:35:01.589开始，09:35:15.562增强成功。挂载APK SHA256 d0be4b34e9c5b2a80aaa983e1ba82642c7cb0b4277d64cb1a5f8184a5bce034e，后续只读终态复核仍一致。PID22944→24756并映射目标APK，未额外force-stop或重启。
- 新F10片段525487字节含11条music_diag，通用7、网易可用性4，0拒绝/输入错误。当前网易选中，flag_one/helper_enabled/source8_present正常；汽水availability ok，风火轮disabled。系统PM用户0确认风火轮installed=true/suspended=false/enabled=3，lastDisabledCaller shell:1000只记录当前归属字符串，不能追溯哪位操作者或会话。未执行启用、切源、播放或设置写入。
- 原始日志/进程maps/应用dump只留.work，receive-car1-v212-deployment-20261109.py已实际退出0，收据记录各输入摘要与结论边界；部署前car1-music-boundary收据保持不改。核对自有logcat订阅器PID13132命令后仅停止该进程，没有清空设备日志或停止adb服务。
- 风火轮公开APK3.3.7-car/356003 pull完成17375460字节，车端/本地SHA256 ff73bed40d3a3aa804f57f9c5a2e8b2e4f2723fe0e915bdc1cbb706c72f91956；交原几何会话调查新版合同。原出包会话继续汽水严格源端请求/播放实例/时钟/seek链路；不改冻结生产。第三方连接、歌词像素、主题切换和长期稳定性继续未验证。

## 2026-11-09 ROADTEST生命周期精确生产集成

- 原builder对候选真实静态双轴审查已接收，SHA256 ff7b692660e59bb25a75c5cbd81cc0769f8c096eab41172cb0483f67c3eeeadb；单会话串行两轴，不冒充独立双代理。主线seal_candidate.py audit退出0，10项封存与14580个V212生产输入当时保持。
- 首次prepare.py --apply在Historical method snapshot changed门禁失败，脚本回滚，独立重算14580输入变化0；根因为metadata/logging-method-snapshot.json是logging-hosts/manifest绑定的历史前像，不能刷新为当前。未放宽release_contract或历史manifest；修正准备脚本，以patches/lifecycle-next-20261109/CURRENT-LOGGING-METHODS.json单独绑定当前快照。保留INITIAL-APPLY-FAILURE.json、原五输入preview快照作为历史；新preview/apply均退出0，四输入变化、14576保持，input digest e96ef15e39534fa1179bb40d1402bebd9321fd3362a651df6bd3580064949769。
- 组合检查复用已绑定旧checker并增加两宿主四方法，94功能+5日志+5宿主共104类；679方法4555调用，错误/未解析均0；javac与隔离汇编两命令退出0，DEX SHA256 5d30adcb30f357bd7acffa0f61fb10bf9394ce408c1118d0670b0a51427cbc5b。finalize.py实际退出0，累计122路径差异、SDK/OEM、94功能生成与历史六宿主门禁通过。无Java变化，未重复生成。
- V212成品与冻结原文件保持；当前生产已由本次范围接续解冻进入V213未审批准备态。继续汽水/风火轮歌词专项，未抢占builder出包；新冻结与最终签名APK接线待统一范围确定，生命周期运行未验证。没有单元测试、设备操作或远端发布。

- 同轮主线只读运行Unity NNP route finish_probe.py audit退出0：163项交付、前轮165项保持；独立重算清单全部摘要并接收worker11300静态检查。0x21400844条件路由闭合，初始化/注册/实际消费及像素未证；未改SO/算法，未生成几何补丁。收据unity-nnp-route-20261109-receipt.json，工单07/12继续open。

2026-11-09 音乐监控/UI：按用户自然切源只读采样两轮，风火轮匹配拒绝/myMusic Media3漏扫已记录。八Java/94生成类、104类683方法4587调用ABI和汇编通过，23输入增量，未包/未装车。见patches/music-ui-next-20261109/ACCEPTANCE.md；无单元测试。

2026-11-09 用户进一步明确：原厂不要强映射，加入状态以桌面实际列表为准，原厂仅备注、各项可增减。前述喜马拉雅包映射/云听强制保留方案已撤销，旧23输入收据封存为superseded-for-actual-membership。改为实际iconList判断，原厂/应用独立展示，OEM明确增减持久化，移除不被默认补回；当前新生成和组合核验记录见music-ui-next-20261109。最后一项移除需先添加另一项以兼容OEM非空列表。未出包/未上车。

2026-11-09 实际音源目录规则修订：以桌面iconList判定加入，原厂只作备注，不按包名映射。十二Java及SoundIconViewHelper精确方法处理0/1项、7/9保留、空目录无QQ回填、8号能力变化；小卡进度与歌词几何独立。94功能类生成、104组合类真实ABI及隔离组装通过，38生产输入变更；历史收据保留，独立复审跟进中，未完整出包/上车，工单10仍open。证据：HozonMultiWindow-app-enhance/patches/music-ui-next-20261109/production-verification.json。

补充：独立复审新增首项加入触发播放P2，已切断onPageSelect/open，仅中性选中和只读连接；首次迁移不按短列表补默认，保留实际名称。最终08psqlzt/dayihdxe累计验证通过。车1 11:18:35–11:19:19三次只读快照完成，无解析拒收，首份包含历史事件，后两份无新增目标事件；未安装/控制播放/写设置。FHL原生供词研究确认缺播放实例/请求/seek原始契约，未开放严格接入；继续委派原会话做经验搜词消歧静态方案。

2026-11-09 V213音乐UI/实际列表增量独立复审完成，Standards/Spec均0未关闭阻碍。主线已执行批准门禁，REVIEW-RECEIPT.json绑定当前输入，准备提交、冻结并交唯一原builder完整构建；汽水/FHL严格原生供词未完成，经验消歧方案已另派原会话，工单10不关闭。

2026-11-09 V213唯一完整出包生成APK/AEP，但最终发行检查RoadTestReceiver类规范化失败（build0/final1），暂不可交付。真实差异仅字段声明顺序，13方法/10字段定义相同且DEX无encoded初值；失败证据保留music-ui-next-20261109-build。仅验证器两脚本修正候选在verify-fields-v213-20261109，126实际类对照通过，待独立审查和verification-only冻结后续验同成品；未改应用、未上车、未重构建。

2026-11-09 V213同成品完整续验已通过：唯一build_release.py --verify-existing-audit入口exit0、finalVerification0，未重构建；原build0/final1失败审计保留。三DEX共11200类、126类源/成品一致，94特性类、25实际变化类、9原厂SO和身份兼容检查通过。主线重算接收封印及APK/AEP摘要一致，接收证据patches/music-ui-next-20261109-reverified/。V213可供交付，尚未装车；汽水/FHL严格原生供词与搜索消歧生产实现不包含，工单10保持open。

2026-11-09 13:04:11.490 +08:00 车1 V2.0.13 已由唯一builder按用户明确授权导入成功：唯一广播1次，包信息、解密、完整性及挂载摘要通过，APK为a1bd11c9039167078ae4c09f777e8dbb61385c625a8b5079247d0dbd9f8cda2a。部署流程自身于13:04:11.633启动新桌面PID27321，旧PID4721此前歌词循环诊断属于V212；后续按新进程独立分析。13:06:10短窗口PID保持，无目标FATAL/ANR/crash记录；不代表长期稳定、歌词缺失或布局已验收。原激活凭据沿用，无额外重启、改播放/设置、清数据、整机重启或远端发布。主线核验部署回执seal通过，证据patches/car1-v213-deployment-20261109T125632617/。

2026-11-09 V213后续验证：主线复核独立观察133项摘要。小卡进度隐藏/状态归位当前截图可辨，真实歌词主题切换未验；308.714秒nav+2,980,914B，五卷≤10MB，seq949→950自然续卷。采集尾片去重43条、最新fab4 19条valid5/overlap13，非整行程率，不放宽质量门槛。PID5557短窗保持，27321换代原因缺事件不归因。另两个歌词候选仅隔离目录：片头等待及OEM失败原因对齐，4源22类125方法783调用，SDK/D8/隔离汇编回读通过，生产未改，独立双轴审查中。三条原会话未实际执行新任务，已在调度证据记明，不计在研实现成果。


2026-11-09 V214四源集成已完成：片头首句前在歌词框显示“等待歌词开始”，原厂经验供词补齐既有细分失败原因；不生成片头元信息，不放宽曲名/歌手/时长/歧义匹配。94功能类生成、104类693方法4756调用SDK/OEM ABI与隔离汇编通过，17生产输入变化、14564保持；独立候选规范/规格审查各0发现，当前生产集成审查由原builder只读执行。V214仍未审批/冻结/出包/装车，严格原生供词、查询形态及候选数诊断尚未完成。证据：HozonMultiWindow-app-enhance/patches/lyrics-next-20261109/production-verification.json。

2026-11-09 V214独立生产集成审查通过（规范0/规格0），主线重算14581输入及517项不可变证据一致，审查回执SHA256 b7f1ffeb859892c06222721ae961b5d110ba8612ce8b3db0a738aa5a3c2acc0a。当前release-plan已批准，唯一变动为reviewed标志；审批收据绑定审批前后完整输入，提交后新冻结并交原唯一builder完整出包。真实片头提示像素、完整供词及长期稳定性仍未验。

2026-11-09 V214正式出包及主线独立接收完成：build/final/entry与前后冻结检查均0，构建multiwindow-05.33.33-20261109-143339633；最终11200类、126类源/成品一致、94功能类和9原厂SO检查通过。相对V213只classes3.dex及签名归档变化，两音乐布局保持。主线重算22封存文件、37项证据、14581冻结输入及四制品摘要，收据patches/lyrics-v214-received-20261109/RECEPTION.json。新包尚未装车；只含片头等待和取词失败细分。用户新增首句预览已实现隔离候选，未入本包；候选3类42方法357调用SDK/D8/隔离汇编通过，36继承引用固定SDK解析，独立审查接续中。


2026-11-09 V215首句预览已完成生产集成静态检查，独立集成复核中。首轮候选发现前导空行、第三方入口两处遗漏，保留失败审查；修订候选规范/规格复审均0发现。三份Java合入，94功能类生成及104类694方法4778调用真实SDK/OEM检查、隔离汇编通过，9生产输入变化、14572保持。首句时间前中心显示“等待歌词开始”，下一行按普通歌手色预览首个非空歌词；到时间后正常高亮，保留原始时间戳、空行与休止。当前未审批、冻结、出包或装车；车1仍为V213，最新已接收本地包为V214。预览位置、主题切换、切歌残留与暂停/拖回开头仍待驻车验证，严格源端供词和搜索消歧未完成，工单10保持open。证据：HozonMultiWindow-app-enhance/patches/intro-preview-next-20261109/production-verification.json。


2026-11-09 搜词诊断已形成独立实现候选：四Java与离线导出器在patches/search-diagnostics-20261109，真实SDK/D8/27类140方法739调用及隔离汇编回读通过，0错误0未解析。每次真实请求追加一条19整数形态/筛选计数观察，绑定请求trace，不含元数据原文；不修改查询、候选上限3、匹配规则或网络预算。旧真实两卷1840条导出回放四个既有文件逐字节相同、0拒收。候选封存125文件，尚待独立审查、生产集成及新包；v4实车样本未取得，不计提高匹配率或汽水原生供词完成。原出包会话另收人类截图中的汽水三种失败、音源展开遮挡反馈，主线已协调独立候选归属，避免改写V215待审输入。

## 2026-11-09 V215首句预览冻结与发行委派

独立集成review 63948e2d通过；主线重算14581输入/653证据/124封存文件一致，批准并提交e86ff20、冻结b8ceb16。freeze_inputs --check exit0，唯一原builder已受派运行build_release完整发行，尚待真实终态。不得设备操作。首次审批因主线误覆写bound RECEPTION被拒绝；原收据从历史更新内容恢复并匹配b7a49d95，未修改审查断言，记录见APPROVAL-ATTEMPTS.json。音源列表遮挡、实际播放源跟随、汽水匹配/供词仍待办。

## 2026-11-09 V215正式接收

唯一完整入口、build/final、前后冻结均0；主线独立重算四产物、40证据、24封存文件、14581输入及658冻结证据一致。成品build165052822，接收patches/v215-final-mainline-reception-20261109/RECEPTION.json。相对V214仅3功能类语义变化，归档仅classes3.dex/签名变化，全部资源/原厂SO保持。未装车/推送/发布，真实字体主题及生命周期待验。用户授权后将出包与研发分离，新会话“播放音源自动跟随修复”“歌词搜词诊断独立审查”分别执行隔离候选和独审，生产保持冻结。

2026-11-09 后续搜词诊断接收：独立审查SPEC-01/P2确认无效v4污染旧拒收统计，主线在patches/search-diagnostics-export-repair-20261109隔离修复，提交cc439e5。独立复审原四Java＋修复导出器两轴0项，主线运行原/新verify_seal均exit0并重算272绑定证据，六个候选目标（含SourceBar）正式接收于patches/music-followup-reception-20261109。AST数据流与真实两卷1840行导出回放通过，四旧输出逐字节一致，真实v4仍未验证。14581生产输入保持V215冻结；未集成、未重新生成、未新出包、未上车。音源跟随两项预审已修订，但显示恢复和导出预算仍在核查。用户允许必要新会话后另派“主流音乐严格供词接缝落地”，专职继续源端合同/候选实现；发行会话只接已审冻结。当前整体目标未完成。

## 2026-11-09 V215/V214 SR差异及车1只读回收

主线重新核验两签名APK，并将保存的最终反汇编DEX逐字节绑定到发行APK；全11200类规范化比较仅三个歌词类变化，SR代码、资源、Manifest和全部10个SO保持。车1当前挂载摘要匹配V215，安装时间与执行人未知；本轮未导入、重启或改设置。回收七份既有日志63665332字节，4665样本全部发送返回、Unity回执均未知，3220样本任务重叠，Java输出区间最大643ms。不能据此宣称SR像素通过或性能回归，也不能以无崩溃标记排除历史异常。证据在patches/sr-release-impact-20261109；原始日志仅本地，未提交。

SR独立会话继续本批日志的门控、零输出、异步归属及耗时分析；严格供词和音源跟随独审在固定V215快照上继续，发行会话仅补状态说明。用户指出的图片1048576字节限制已写入docs/agent-operating-memory.md并同步执行会话，查看前必须核对大小，超限先另存裁剪或压缩副本。地图整体目标仍未完成。

## 2026-11-09 V216六目标受控集成

主线check_readiness逐文件重算15311份自动跟随快照、11486份严格供词快照及25份SR固定输入，生产14581输入前后保持。THAW明确只解除六目标集成限制、不证明SR运行通过；prepare精确六目标与未审批发行计划共7输入变化。统一regenerate_features --install通过，95功能类；继承已绑定组合检查真实SDK/OEM ABI及隔离汇编通过，704方法4868调用、0错误0未解析。finalize累计release_contract/历史宿主/版本门禁通过，新增SearchState精确允许项，最终20生产输入变化，尚未批准/冻结/出包/装车。独立审查交原专职发行会话只读进行，准备工具与正式生产双轴结论分别记录在music-followup-integration-review-20261109；未运行单元测试。

## 2026-11-10 偶发无词诊断包及会话恢复

用户仍反馈偶发不显示歌词且不记得时刻。主线只读回收车1当前两F10卷10262078B，原文与既有导出均0条music_diag；当前公开媒体会话汽水state2暂停，挂载V215/PID27122，不能据当前窗口推断过去故障。另有界读取目标logcat/threads/gfxinfo/meminfo，均未reset或改车端；原件仅本地保存，收据patches/lyrics-stability-mainline-20261110/RECEIPT.json。用户要求诊断不足则出诊断包：新增低频健康快照/必要独立保留候选交原研发，覆盖/独审交原reviewer；V216六目标阶段审查继续但暂不批准/冻结/构建，追加诊断需新最终集成回执。

实际确认原发行审查与SR会话429重试耗尽、严格供词503；向原会话恢复后已见新执行。严格供词后续双审仍429，保留87方法28类核验和检查点、不称已终审。主线运行自动跟随独审verify_seal.py退出0，396审查文件/17091候选、两轴0项，未合入。未改模型或供应路由、未新设备写入/导入/重启/出包/远端发布。

## 2026-11-10 V216歌词健康诊断生产集成

首轮健康候选独审两项P2失败保留；R7仅修导出器后，完整组合正式复审规范/规格0项，主线实际重算3122封存文件通过。五集成工具另行独审0项，主线只读重算20文件并保留接收。按精确10目标合入，regenerate_features --install实际通过，30 Java生成101功能类；完整宿主组合检查及finalize实际exit0，763方法/5386调用。生产收据patches/lyrics-health-r7-next-20261110/production-verification.json绑定14591输入，43变化、14548保持；generation报告dac77008617a2d5be8b3548b757aea280b6da0bcb4a99598a1505c191af1aa82，combined报告f2920d94a186212ca41fef782b05e1de8ec8073291f0494c1ddaaacabc678f8a。

最终生产集成审查已交原专职发行会话并确认inProgress；发行仍未批准、冻结或完整构建。健康/事件各两份1MB本地日志，30秒机会采样复用既有回调；静默时不保证心跳。真实正样本、长期保留、存储权限及像素未知，未宣称根治歌词空白。当前包不等待SR、音源自动跟随、封面竞态或严格供词；其他候选继续隔离。SR Java生命周期候选已交独立审查；无新增设备操作、单元测试、远端推送或发布。

## 2026-11-10 V216完整发行正式接收

最终生产独审三轴0项，主线重算170审查文件/4095证据通过，批准7d6369f、冻结8883168。唯一build multiwindow-05.33.33-20261110-104404634于11:10:54完整入口exit0，build/final/AEP结构/前后freeze均0；会话期间429未中断底层进程，主线按原PID/审计观察，没有重复构建。主线实际verify_release_receipt.py --verify在11:23:31返回0，31291文件/815831655字节重算通过，seal0e07e71648cc9fab7b6e570ef8c5373e58fba929ec1bb495d191a11f2059b749。

APK207235078B摘要c5597a6eda441f7445f4538eafde816c0dd4f3d2182da65dfdac67f457255e0f；AEP207247588B摘要755936ce629ef7049a2686445f83de1ca15126ae34ed5aa01081d3469d2e300a。三DEX11207类、133源/成品对照和101特性类通过；相对V215仅classes3.dex/签名变化，18既有类语义变化及7新增、11182既有类保持，资源/Manifest/全部10SO保持。未上车/远端发布，身份及激活沿用。交付patches/v216-health-release-20261110-r1/DELIVERY.md，主线接收post-v216-follow-preflight-20261110/FINAL-RELEASE-RECEPTION.json。布局、健康正样本、长期留存与偶发无词仍待实车，音源跟随/封面/SR/严格供词继续隔离，不关闭总体目标。

## 2026-11-10 V216后SR集成前像预检及控制能力核查

主线实际运行post-v216-follow-preflight-20261110/check_sr_preimages.py exit0。已审SR候选的5宿主19方法与当前生产原像一致，新增方法/字段不存在，TurnDiagnostics.java亦一致，结果SR-CURRENT-PREIMAGES.json。只读取候选及生产、写新增接收记录，没有应用SR或修改V216输入。原SR作者接续独占V216隔离集成，专用导出器独审移交原builder；封面r2与QQ授权守卫保持独立。音源跟随原会话429失败时，实际确认PID27460仍为同一capture_inputs.py，续接该进程而非重复启动。

当前音乐控制核查确认第三方路径直接隐藏循环/收藏且没有对应命令分支；原厂由setRepeatMode/setFavState对接媒体服务，部分音源位置复用列表。能力合同、状态反馈和切源撤销待逐软件落实，research/24-music-control-capabilities-20261110.md记录静态证据及边界。未执行单元测试、设备或远端操作，本次没有新包，不将预检和派发称为功能完成。

## 2026-11-10 V217实际生产接收与独审恢复

最终 r3 累计独审封存主线实际核验1186载荷及16574来源通过。按固定前像精确应用19目标和8宿主，保留26旧历史前像并补4份真历史前像，统一34源码生成131类与已审候选逐项同摘要；280类真实平台/汇编回读退出0，DEX58aa5a246f8af7347b5f63a37ae7b7658acaac77be39b46c2b918732224f5e30与作者及独审相同。finalize退出0，14626生产输入中75变化、14551保持；production-verification.json摘要001b12891d21f516538fab4027f88ffa396e9091011de1df33a25fb45eeea4ac。范围为音源自动跟随、封面事件顺序、暂停保词r3、SR有界诊断与离线导出；没有SR恢复补丁或完整严格供词实现。

原builder生产审查连续网络协议错误后，最终生产/五工具独审已唯一移交现有独审会话，恢复目录v217-production-independent-review-recovery-20261110；原builder只保留后续唯一完整构建。当前reviewed=false、未批准/冻结/完整出包/装车。SR既有实车证据表明View正常首屏但Surface左偏582像素、裁后可见宽度0；原动画已有surfaceViewRequestLayout，RT接管位置更新及缓存触发仍未闭环，唯一机制专线已落盘新报告。不把诊断当修复，无新增设备写入或远端发布。

随后最终生产独审完成，三轴0项；主线实际seal.py verify --sources退出0，68载荷、42来源、14626输入及122不可变证据保持。REVIEW摘要834a50ed3ffade83510bbc6b335e06c7831d1a7ff2343f5327b3a61499bb09f2，seal e78f0b0b31c7c7bf1facb5e1c74212b7fc30113d536ec635c8fa389dc331851e。主线实际freeze_inputs.py --approve退出0，批准回执摘要2c3cfca8f89a20762c8006675e4df4c5e18d3db559db2219b99d0d352f8d07ed，reviewed已true，待精确提交/新冻结/完整包。首轮审查脚本未变依赖可选备份的求值错误及attempt2成功均原样封存；不涉及生产修复或弱化门禁。SR机制报告主线独立重核退出0，23载荷/12来源/19方法/3449 code units，接收SR-POSITION-MECHANISM-RECEPTION.json；最小位置观察候选在新隔离目录续作，未修改本次输入。

## 2026-11-10 V217完整发行接收及后续唯一分工

生产提交43aca25、冻结提交94f8943；14626输入，新FREEZE摘要08d81b0c724d14ca711b1e63cce2ec5baee2c74552e4d9f0993fec7e7245aef0，inputset61e76d971ab7432ad038f58d26d8811677519f13d4421d1b02259e4201eb99e0。唯一完整发行buildId multiwindow-05.33.33-20261110-170916058，审计.work/release-20261110T170833840；完整入口20338退出0，最终签名APK核验0、AEP独立结构0、冻结前后0。167源码类核对，131功能类、静态错误0。实际V216成品差异只在classes2/classes3及签名；资源、Manifest、classes.dex、9原厂SO和增强libaep.so保持。未生成新激活码，原身份与VIN模式保持。

主线原会话17068于17:41:32完成独立verify_release_receipt.py --verify --expected-sha256 83a8674ab1aeae63aef7ad1de0e5397682749ae7bf6f1723c048109ad925db93，实际退出0，28157不可变文件/1193160765字节；四成品大小及摘要逐项匹配。APK207267846B/0a3ee23328cb69f65fd0c3fb18f7f12bc759c2d58374333200f8c98c6313b7f2，AEP207281095B/aeeea55a4031ca4cab0278ede33f9a6ce647f8f7bbca1641114cc82ee90a4261。接收新置post-v217-release-reception-20261110，不改已冻结集成/发行目录。初版自封存日志未关闭失败历史保留seal-generation，本次未掩盖/删除。易读更新说明docs/media-v217-package.md列改动、驻车验证及待办。

本包包含音源跟随、封面顺序、暂停保词r3、SR生命周期诊断及离线导出；SR位置恢复、后续位置观察候选、严格原生供词、第三方循环/收藏不包含。未装车/重启/写设置/远端发布/单元测试，runtimeVerified=false。目标未完成。

SR位置观察独审继续由53de唯一承担，作者c7b8另目录续核真实OEM内层位置回调。B日志工具r1独审P2失败已保留；r2主线真实verify_seal退出0，42载荷279655B，seal7886526900da7da66f5725f1aae759fb2f961aed5d5d8acea45202c4b598e712，交原builder离线独审，不改writer或捏造运行证据。QQ r2独审三轴0项，主线实际verify_review.py退出0/1189载荷，sealabf3e158526bc0fb28993e7642ebbce4c9fb6b26530ce1e2471c3907946c2132；仅固定V215静态候选接收，真实Owner/source5/授权合同及V217接合仍缺，不并本包。

发行证据首次git add遇Windows长路径限制退出1，随后仅本次命令启用`git -c core.longpaths=true add`，原封存字节不改、未更改全局配置，实际退出0。新接收JSON已逐项核对封存发行回执、4成品大小、QQ/B原审查摘要及易读说明边界，退出0；未重复无变化的完整发行或主线验封。待提交范围仅本版发行证据、新接收及更新说明/地图/分工/工作记录；out和原有无关修改不纳入。

发行证据和易读说明已提交275f39da7abb4fb8c07118b84601e03869706296。随后SR观察r1正式独审failed：Standards0/Spec1 P2/Tools0；主线实际finish_review.py audit --sources退出0，550载荷7051174字节25来源，REVIEW e30b385514fb68a4ba936e760b7fa18fe199971209fe750b123d1929acb88ae5、seal25a0cabfa489d5968bcd2012e946ed82aa1f2b7f2e458fab77f73f983009548e。SRPOS-SPEC-001未取得标量编码错误已拒绝合入，作者另目录r2返修，旧失败不改；未影响V217。另一现有会话独占真实OEM回调降级取证，保留嵌入DEX checksum异常/严格拒绝，原工具只读解码不能充当认证或发生过的时序。B独审压缩后出现任务漂移，主线已纠正并要求先封存现有B结果，未修改音源跟随生产。制品仓复核会话只回旧结论、没有新检查点，不能计新验证；主线实际git credential-manager github list退出0且无账号输出，本机GitHub认证仍未证实可用，无push或发布。

2026-11-10 B r2独审正式交回，规范/规格/工具0/0/0。主线实际seal_review.py audit --sources --expected-seal-sha256 0d4381341a329125fc9be212415ce7b913752bc610f127c935bbbdd42c24c277退出0，57载荷188225字节112显式来源，REVIEW b8f010beeb444de28f48386be33977596271b85c9b574dad6d8019bca1711eab。已接收离线工具，新增docs/logging-isolation-offline.md与地图收据；候选及旧失败全部保留原字节并以.gitattributes保护。B-SPEC-001仅静态数据流关闭；11真实CLI/0隔离运行/0计时，不称动态复现、行为或性能通过，04仍open。不改生产/冻结，不因此重出V217。原builder漂移已纠正，无新现场音源问题、无新修复候选或车端操作。

SR位置观察r2已封存交回，主线实际finalize.py audit退出0，seal89874752c40ea956f61d54ca9a0261220d6fbe37b777d382efcf7b9655dece42，240载荷3034515字节、174基线+542返修检查，原449载荷保持。主线新增post-v217-sr-position-preflight-20261110只读准备，实际preflight退出0：22来源/5宿主匹配、8新增目标无冲突。修订只改sample赋值块，保留真实signed页码-1，未取得字段按MIN导出null；5宿主参数宽度、writer/exporter不改。已交原53de独审新目录，尚未生产接收/应用/生成/冻结/新包。真实sr_position正样本0，不称SR恢复。ff85已有原工具降级解出OEM两回调，仅用于带checksum异常标签的假说分析，严格reader失败保持，缓存更新不证明事务提交或现场已发生。

SR逐方法应用准备首次assert失败（e2b1ac），实际核查候选将原混合CRLF/LF统一为LF，导致原字节方法对账误含未改方法。没有改原release_contract或门禁；仅准备工具改为提取声明15方法，7替换8新增，未选方法逐字节与生产一致，所选与候选一致，最终用未修改method_delta核真实应用副本。第二次准备实际退出0（2d3b1c），9直接目标含5宿主、两Java与两离线脚本，所有前像/提议/diff只在新准备目录，未应用生产。OEM回调法证材料主线实际verify_evidence.py --expected-seal 9090652352c99fa632d8a6f2569537fc8e9c1e458f96e8c3bf4eadeddbf6831e退出0，82载荷93409547字节、28稳定来源/3上下文快照/27输入快照、两内层15外层摘录。4严格SHA1失败保持，未修补源/工具或将解码作为认证；缓存先写和同值早退只为静态条件性假说。新发现既有structural byte refs由原作者独立绑定，不能与本轮不提供offset的SelectedDex混同。r2独审继续，V217未变。


## 2026-11-10 V218审查限流接续与主线漂移核验

主线实际wait确认b023因账户并发上限、53de因429重试耗尽终止；已分别向原会话发送接续，后续快照均active/inProgress且有新完成工具调用。沿固定快照继续，不重建、不新增代理、不重复编译。19:38:16主线实际库存/三份回执核验退出0：14634输入精确一致，新增/缺失/摘要变化均0、reviewed=false。新接收patches/v218-dispatch-recovery-20261110/保存机器回执与边界。正式最终审查、批准、冻结、唯一完整构建仍待推进，未计为通过。SR页路由专项与14域剩余审计继续，各守独占目录。没有设备写入、远端推送或发布。


V218规范轴正式交回，主线实际audit --sources --expected-seal b8a3847d5d7db02899b8a6d88796f43f39d37c6820902a5adb3a6bf2c485d679退出0（9c54e5），564载荷/536来源、0项，未写文件。14域静态剩余审计主线实际audit --expected-seal 7df4a6933a921c2b6045b7612d91a26f7e8c44371352c7ce41dbc18e1dc3f016退出0（99a515），162载荷2695174B/135来源/428检查，不关闭开放目标。接收仅固定报告和证据；app-only真实Owner及同步撤销可继续定点设计，OEM/source5/真实源端请求与seek-clock合同仍缺。新增gitattributes保护本轮审计快照原字节。两交付会话本轮结束，b023再次因并发上限终止后现串行恢复规格/工具/汇总，原规格子代理网络错误已终止不再等待。SR页路由阶段已确认退出分支存在，仍无现场因果或恢复证明。未批准/冻结/完整出包/设备写入。

本次全暂存diff --check退出1，仅两份封存原始diff文本的EOF空行；未修剪或改写历史证据。实际逐项验证164个审计目录暂存blob与工作字节完全相同，另对26个非快照作者md/json/py执行暂存空白检查退出0。该检查仅格式与提交字节，不升级语义或运行证据。


SR页路由正式收束，主线实际verify_delivery.py --manifest-sha256 4cb1963bfca6706ff71188aaf7432d409cea5f853a905b280ddeff6a6b68bf86退出0（7ddd2b），35快照/286方法索引/65完整摘录/122清单文件。已确认故障清除有条件返回，告警、尺寸、滚动和适配均有选页入口；尚无现场触发者或最小修复证明。诊断仅保留Surface及两级祖先，不含现场更远离屏父卡，异步无上游来源ID/SF回执；已送b023总审评估固定规格范围，未扩输入。RECOVERY-ACCEPTANCE未来流程未执行、不构成写设备授权。接收SR-ROUTING-RECEPTION.json。

SR路由证据暂存全量diff --check退出1仅原始diff文本的上下文空格；保持封存字节未裁剪。实际124份封存目录暂存blob逐项与工作文件相同，对21份非输入/摘录作者md/json/py检查退出0（556fc7）。


新音源不跟随现场由builder登记交主线。主线2026-11-10 20:27:40后实际只读get-state和挂载APK sha256sum均退出0，仍7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65=V215，尚未运行V217的跟随修复。证据patches/media-follow-live-baseline-20261110/保存原命令输出。不能将此现场认定V217/V218回归或已修复，未作包替换/重启。V218最终独审继续且尚无正式总审回执。


V218总审主线实际verify_review.py --sources退出0（3068e4），2639载荷67700331B/2148来源/14634输入，REVIEW69698770b204d317dac7cca9f415989a53ae958c380d9b219a827e37b6bab674、seal91afefad96aa87373f1b33089df3b29dc95b41b4f431ba5a9ce6e3dea2911d67。approve实际0，批准回执a2b3ff47c31ff59b5d5b4a0bde4b802b9f172faed9102960b787b002925173a3。3255暂存blob与工作逐项原字节相同、193作者文件diffcheck0，生产提交68b96de。新freeze实际0，14634输入，摘要d0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018/inputset77cc03bcd0de4270345bb68f90d01f8913fbfd45054c3990c94cf71e9cc8dd8a，check实际0（77732a），冻结提交4c19b56。已明确派原唯一builder完整发行，并实核新轮active及完成工具；无第二完整构建。现有总审目录全部封存不改。c7b8新接远父链/真实入站本地关联诊断候选，只写独占新目录，不改本次冻结或宣称SR恢复。最终成品验包与实车仍待，目标未完成。

2026-11-10 21:27主线接收V218真实失败封存：唯一完整构建build0、原最终验包1，冻结前后均0。主线verify_failed_receipt.py --verify --expected-sha256 7698ab1ab9b10203065256dbc05be00218480b842142cf83aa0683acbd0a8cdb --sources实际exit0，session44762/chunk8dfd2c，25260不可变文件/1179874236字节及14634当前输入通过。76暂存blob逐字节同工作文件，作者文件diffcheck0，提交aaeb76c。原audit树22505文件摘要a287a12d751d62580451b19c026b6689e487208e06dfb92e3cada8448bd5c903，四成品保持；完整构建仍仅一次、releaseAccepted=false。独立175类1579方法比较仅三处const/4进制写法差异；53de两工具r2候选待封存，ff85待固定seal再正式独审。尚未应用验证器、创建续验冻结或续验；SR根因/恢复和新版实车未证明。设备未写，未推送或发布。

## 2026-11-12 三项紧急修复继续与车1当前取证

用户已确认①切源跟随、②吒友爱听被清理后重开恢复、③歌词偶发空白/网易暂停约5秒消失，必须修后三项合包验证。原ff85恢复处理①②，b023沿原歌词上下文处理③；原53de另新目录准备旧V219同成品续验r2合同，均仅独占候选目录，root生产/Git单写。分工与证据不因上下文压缩丢失，不把已有诊断等同修复。

车1只读命令实际退出0：d4f47c查得目标com.hozonauto.multiwindow PID10370，另桌面com.hozonauto.netahome PID3173，纠正07:24 capture中process查询的目标错误。6ccdef真实挂载APK SHA2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e，仍V218。07:31捕获7命令均0，目录.work/car1-three-bug-current-20261112T073124/；明确命令开始/完成时间、stdout摘要、非原子窗口，无设备写入。root实际分析退出0（da81ef），当前PID18条health/45events/70follow，follow全reason9。该reason为STATE_MISSING，playing不是完整扫描总数。吒友先title_mismatch，后document_accepted并有submit/draw计数，不据此宣称用户所见像素正常或原暂停故障已复现。固定收据CURRENT-CAR1-OBSERVATION-20261112.json SHA4c23d521383cb9efe66991f0c34972c73c994cedb2ef010eda479e041bebb2a1。

①②作者发现显式Browser关闭移除自身监听后，仅剩全局扫描恢复链，会被无关空state持续阻断；准备只延续明确选中包的严格被动恢复，不把自动跟随变为显式授权。另核对A→B→A旧suppressed残留。③继续metadata/host刷新清暂停确认链。以上为当前代码缺口与候选工作，不是实车根因证明、生产合入或出包完成。

## 2026-11-11 V219工具修订正式接收及验证冻结

V219原唯一完整构建成功、最终核验失败，原审计与四件成品保留。失败独审及主线候选验封通过后，主线实际verify_review.py --expected-sha256 ab386c236d774cde50eb089abb8c27ed0f1780ab2ec0dd16188362e9d21bf0f1 --check-current-unapplied退出0（session89649/chunk4452ae），448载荷54396213B，规范/规格/工具0项，正式REVIEW摘要737819a6761465b667e22318cf91a6d38a851da7c69bc805297d87627916cbae。仅为工具独审，不是最终包放行。

主线apply_and_freeze.py实际退出0（session66234/chunk65cdb7），只替换获审verify_release.py和reverify_release.py，14645实际输入精确等于独审虚拟应用库存；历史normalizer、业务源码/宿主/资源/元数据保持。新验证冻结patches/verify-const16-v219-20261111/FREEZE.json摘要bc7dacb3b4c1aa0aec2565eea00e5021c9191adda9d815316c834fc1f615f2f8，inputset553ca46ea1b8bb5c5c70a3c88f861c84ddc74d07049c40610f28cd144fd85828。实际gate在session88631检查，完整续验尚未启动，releaseAccepted=false。实际V218成品比较工具候选已封存，待独立验收，不能用源码方法比较替代签名整包对照。

车1V218用户报告SR正常，未证明根因；只读193141有界F10过滤483条reason4，无同窗io.neta.music媒体会话。证据不是原故障窗口，不归因吒友清理后重开。原ff85补证因网络解码错误systemError，主线沿原会话接续；53de转缺state诊断独审。继续bug优先，不等待全地图完成才阶段出包，无新设备写入/发布/推送。

193141补证正式验封exit0（2527f9），seal c9ce95f87cd18daaa75f56f6f9406482e97ad13e09d1644d7640d680d24bc44f，21载荷/26来源/483行一致。纠正前段口述：只有18:45卷成功返回，17:57卷No such file；会话dump19:31:42开始，早于末条19:33:31，不是全段之后。reason4+sessions0按现行实现说明本次成功空列表，不能证明无实际播放、用户错或权限全面正常；原缺state候选不覆盖空列表。原作者另目录接续有界空返及重绑关联诊断，保持旧候选/生产冻结原样。

比较工具候选主线固定验封exit0（982100），25载荷7555203B；主线独立读全compare_signed及canonicalization/固定合同，三轴0项回执patches/v219-v218-comparison-mainline-review-20261111/REVIEW.json摘要02c4689e32e6fba5da9155dcf293c4e61b4cff4bb184863e910bf3f8d0914979。不是实际签名成品比较结果。883份暂存原字节对账exit0（3355/83f19b），作者文件diffcheck0；工具/候选/审查/冻结提交869bb6d，原无关两文件保持未提交。原builder已收准备driver任务，必须等主线session88631完整前检终态0才运行唯一续验入口。

## 2026-11-11 新验证冻结前检失败及诊断独审接收

主线真实validate session88631终态exit1（70472e），scripts/reverify_release.py:412报V219 fixed evidence changed: scripts/reverify_release.py。实际小范围只读交集核对（a9ceb1）：原冻结evidence与inputs交集9项，唯一当前获审不同项reverify_release.py，原before1c8a7509…、获审afterdd2e72ff…；新freeze.evidence与inputs交集0。新gate将原历史生产路径证据合并后按before检查当前after，先前工具独审未发现这个真实数据合同冲突。原独审通过记录不改写为失败；新增实际反例和修订队列，不能以静态符号/方法核对替代gate真实运行。尚未启动完整续验入口或比较，不自动重试；原b023转新目录最小r2候选及比较消费者绑定，原53de独立复盘。PREFLIGHT-FAILED.json保留终态，原869bb6d/原新freeze和四成品不变。

缺state诊断独审主线实际验封exit0（76676/97ee24），manifest ecde2e86c14584f23d83cd70e6f8a0cb79f06174d29c7510302226e69d9b4c9b、REVIEW d1942f50d5fc6d4aaacd538e48d30e0dab32958c2f8bd2c25576de60927e4bb1，三轴0、147当前权威来源通过；候选未应用、0真实正样本、不覆盖成功空返/重启恢复。主线接收回执FOLLOW-DIAGNOSTIC-REVIEW-ACCEPTANCE.json。新的空列表/生命周期候选在原作者独占目录继续，不混旧封存或V219冻结。

## 2026-11-11 生命周期组合候选接收与会话续接

主线实际wait确认b023最新轮interrupted、53de网络解码错误failed，已沿原会话接续，保留原文件/封存与命令状态，不重建。ff85已完成生命周期独立/组合诊断候选，主线seal.py verify --expected b9650b090f217533a1bba2912d6e87e462172dc8522c642cf87819e65ff19040 --sources实际exit0（84121/098450），3016载荷112328877B/151来源；combined为38功能Java154类，作者真实SDK/D8/ABI/汇编回读通过，语义独审转原53de，不以验封代替独审。真实新增日志仍0，不称吒友重启或SR恢复。

主线另目录music-follow-integration-preflight-20261111/prepare.py实际exit0（79e6a9），当前全部38Java与旧missing基线精确一致，直接目标4项，新增生成4类无碰撞、变更4类；只写预检报告无生产应用。生命周期接收回执LIFECYCLE-RECEPTION.json保留固定seal和边界。原ff85另目录继续组合精确集成准备，检查导出器移到scripts后的output语义，不改b965旧封存；原V219冻结不混业务变更。

r2具体gate文件及ACTUAL-MAP-VALIDATION已存在，尚无正式seal/独审/主线应用；继续原作者完成，原53de先收束r1复盘及组合独审后接r2。无完整续验入口、设备操作、远端推送或发布。

## 2026-11-11 r2具体候选验封与审查接续

后续接续：session52520句柄已丢失（Unknown process id），不重复启动；实际读取独占driver终态ACTUAL-PREFLIGHT.json（ca81e9）status passed/exit0，14645inputs、16794protected、新freeze4e6ab426…，fullEntryStarted=false。完整validate前检已通过，最终成品续验和V218比较仍未执行，不据此前检放行。原三项合包修复继续。

生命周期组合独审主线实际验封exit0（fa337c），seal8aa8479ed8fe12fbae9727359b5a355ac867c960324c8dcdedc7b19e4202469a，11文件296422B，changes-requested，P2 LIFECYCLE-EXPORT-001保持开放：writer合法恢复后缀被exporter拒收。先前一次命令因摘要误拆为两参数被argparse拒绝（9b955e），无文件写入；正确固定摘要命令验封通过，不改旧封存。三执行会话实际终止于429/账户并发限制，当前仅恢复原歌词作者，root继续跟随链只读核对，保留其他未完成队列，避免重复并发恢复。接收PREFLIGHT-AND-REVIEW-RECEPTION.json。

后续用户明确SR当前已恢复，确认三项合一包：切源卡片跟随、吒友清理重开自动跟随、歌词偶发空白含网易云暂停约5秒消失。原ff85专职前两项，原builder b023沿既有歌词上下文处理第三项，53de独审，root生产/Git单写；不以V219诊断包或新增日志代替三项修复完成。精确任务记录THREE-BUG-DELIVERY.json。当前adb devices实际退出0（32f45f）但设备0，不伪称实车取证。

r2独审固定manifest 6c2a895ab89297c7311028db31378cc8b9509c4a65ca43afc8bb9f8828d89f58、seal d6366671d2399a89aa852ea8602fa8e64bf7c5eb0e772596783d593690f6a7fb，主线实际apply check退出0（63531/4a6b5d），实际apply退出0（40892/6a6d62），14645输入仅reverify一项dd2e→c78a变化。新freeze摘要4e6ab426b31facae4ca9aa8ad6f68bfcc05caec8b180259f409301da09818e21，inputset9dc2dba71ff9df7f3daa4222cc5bd9ad3167d39edd627a9cbc8c1b868971140b。主线run_actual_preflight.py调用完整validate正在session52520，终态未取得，不计通过。未启动完整续验/新构建/上车。

主线实际只读verify_seal.py终态exit0（c66dcd），固定manifest c4fbbcfc0e049b5d7e156f81b6fe8db55687387f63c1c1ea2ed41dece642980b、seal 173365318478bdb2a2ee284e7dd31689c345d556dad729af201a9c31ea8724f3；23载荷5027942B、1253逻辑证据、14保护交集、0解析冲突，旧routes/common run及70条最终verifier assert不变。此为候选验封，不是完整validate/最终签名包核验通过。生产仍r1，不更改原失败审计或四成品。

实际wait确认原审查会话53de因用户并发限额failed，原ff85为interrupted；先恢复原builder固定交付并要求收束，然后恢复原53de。审查队列调整为r1复盘收束、具体r2 gate/精确apply及freeze合同优先、生命周期组合候选随后；保留原集成准备任务，未因调度丢弃。主线接收R2-GATE-RECEPTION.json记录真实终态和未完成边界。无设备写入、完整续验、远端推送或发布。

2026-11-12后续：用户确认①切源跟随、②吒友清理重开、③歌词偶发空白含网易暂停约5秒一起修。①②seal aab27165…验封实际0（3a15e4），③独审seal f491cefc…主线验封实际0（4a8847），发现P2 LYRIC-PAUSE-NATIVE-001，已退原作者新独占修订。root隔离组合统一生成146类，SDK/ABI/146类严格回读实际0（2b35ba）；11249实际宿主定义+6270SDK、146生成类+1宿主联合汇编及两种原输出表示严格回读实际0（90cfad），DEX a3aacbee59042f50992d09fa5d76d2b0823a2ef87d5e89d208aec3f31b3d9306。第一次验证漏复制EDITS输入失败，保留原validation-candidate，补齐后在validation-candidate-r2通过；未更改断言或业务判断。组合还不能完整接收，见patches/three-bug-combined-20261112/CHECKPOINT.md。

r2同成品工具独审REVIEW摘要63716a6f…主线实际核对；materialize退出0（228a79），唯一resume_driver启动session95361/PID24060（7a4063），新审计.work/reverify-20261112T082848-ke26x862正在最终签名包核验。不重复启动、不重签或重建旧包；V219不是三修交付。08:27车1dumpsys media_session只读实际0（7b270b），4769B SHA6d8bcffd…，无当前吒友PLAYING；随后只读list-sessions实际0（7baf64）仅返回爱奇艺。非原故障同时刻，不认定telecom空state是此前reason9来源、不绕过多PLAYING保护。①②独审与③返修/首null边界调查分别续用原会话；无生产或设备写入、远端推送。


2026-11-12主线接续：V219原成品完成同成品续验及V218直接全量对照，内部离线接收RELEASE-RECEIPT摘要cd17e9bf…，不计三修交付。③r2独审通过，最小首null诊断fresh验封实际0/a5416e。集成脚本预审P2 INTEGRATION-FREEZE-BINDING-001已修并经phase02复审，主线fresh核11载荷与六源实际0/e4bc22。root apply实际0/6efc8c，九目标保存前像后写生产；统一生成actual0/7777c3，installed report .work/feature-generation-a1ld2xk2/report.json SHA b7fc5d421463485497648332c7325bfbc702cd9750f651efa356719dcf42e35e。finalize actual0/f4c7bd，44changedinputs/146类；147类含单宿主SDK/ABI/API28汇编严格回读actual0/ef5b40，DEX82a5fb393aa71ec875ec0f1d9e26a1e73ed2b89558ace8d5c1338a4b548d3c38。production-verification实际0/d73abb，SHA994bade0acc3ad114f6e8b4c1460151e718444f3357d138db28f7969c559788c，未发行批准。原53de接最终审查，原b023调查吒友安装件实际供词/消歧，原ff85接三修日志覆盖核查。用户要求未实车把握的新修复必须可查看日志，已写selected-source-observation增量规格；不以通用旧tag替代自动恢复证据。用户确认桌面正常，问题仍卡片/歌词，不按救机处理。本轮无完整新包/设备写入/远端推送，原两项无关dirty保持。

2026-11-12日志交付门槛补充：固定994bade0最终独审changes-requested，规范0/工具0、规格3项专属日志缺口；final-r1 SEAL a88f6c926422c2f5bb38e414b38cd6e71e6fafd49460d51e5a9a512d461ee088。原ff85日志专审429限流，root接手；只在three-repair-diagnostic-supplement-20261112六文件候选补固定36..40阶段、旧trace失效记录、v2导出及capture两域原始字节保存。初次生成0/cb5e35，按独审trace建议修订后再次生成0/5668fc，report6635cdd7…，146类集合不变/24类变化；147实际宿主SDK/ABI/API28严格回读0/489c6c，DEX9aa46292556bb57742a2b64b29f1cb1dea40a095a433cd331590b003a2316d07。真实日志回放0/4ac25e，八旧输出byteequal，新阶段真实样本0。候选封存0/241dbd，SEAL351a1f9d21fd3eb425f712f7eb7586401612132fb236ea1e25f350a6e96c016a，1564载荷，主线fresh验封0/8e217e。原53de复审中；r2生产脚本预备，未执行。原b023只读吒友研究已收束，原厂有音源通知跟随接线；两次实际歌词失败为title_pass=0而非已证候选歧义，完整合法直接供词合同未追完，后续研究不阻紧急包。未新开会话、未完整构建/车端写入/远端推送。

2026-11-12诊断补充r2生产：候选独审REVIEW3ca7bb9d…/SEAL443dd713…主线fresh验封0/2f60c2。r2接收工具增加MANIFEST全1564载荷绑定，原53de工具P2复审关闭；主线fresh闭包及吒友165研究载荷0/c40d65。r2 apply actual0/22cf76六补充源精确应用、累计11targets；统一生成0/c68f8e，report .work/feature-generation-45sj1r0_/report.json SHA dc1755eff8fa380b5eccdbb84ee5b244a3ba69e378ebc69de164318b339052f9。finalize0/c7589a，56累计inputs/146类；147实际宿主SDK/ABI/API28严格回读0/70000e，DEX9aa46292556bb57742a2b64b29f1cb1dea40a095a433cd331590b003a2316d07精确等已审候选。record0/9ce208，新production-verification SHA a26b57615df9f6f20d7115e8c43c5e28f1b75caadacb87e387f4eb318019dc69，已交原53de最终生产复审；未批准/冻结/完整构建/上车。旧994bade0及其changes-requested保持历史。

2026-11-12最终r2接收与发行启动：原53de final-r2 REVIEW 1e38d556ef0ab0cdae23f21325c577450a4b46067b58b864008b19d44fbe7216，三轴0项；root fresh验8载荷/2643证据actual0/7b07a4，approve actual0/37aff4。生产及必要证据精确提交7edcef47ed7c1f8857b1a016fcaeddb427561665；FREEZE actual0/5bd138，SHA84824fec69cff9e5125f6ea557adfbd66a6c4d03695a33f569fd3e03b07e4c02，14647输入；--check actual0/c0cf88。冻结回执另提交e497de8516938a8a59527962917aa6ffe69ed461，仅增加FREEZE，不改生产。已正式派原b023唯一builder执行原build_release.py一次；当前原会话active进行构建前检，完整构建终态、最终成品和实车效果仍未确认。所有冻结生产及绑定证据不再修改；原两无关dirty保持。未远端推送或车端写入。

2026-11-12 V220最终离线接收：唯一入口session70558/PID5572实际终态0/26d888，build/final/AEP结构/冻结前后均0。builder RELEASE-RECEIPT SHA04ff81dc553e43da9e5833446b33f32670cfdff31c1fdb5a161c531727d278b1，主线fresh核固定收据、四产物与原审计副本actual0/64cd91。用户指定1109-1433准确基线V214，APK392ecfe9…/AEP2d616c92…均重算；最终新旧完整归档仅classes2/3.dex及签名变化，Manifest/资源/10SO、作者/增强身份/VIN模式一致。新APK b954ef60d9fa7d3feaf71974838488a8906bef30f9a3f28c606d4fc807a95a8e；AEP45c5537eb46002ad09de32a13dd10af9b84fdd3289cf4d139bf9a351758abe04，路径out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1112-1100.aep。正式累计更新/测试/剩余见docs/media-v220-v214-comparison.md；接收patches/v220-v214-user-comparison-20261112/RECEPTION.json。初次归档比较在构建后最终核验前执行，后另保留FINAL比较绑定最终收据和最终record，未覆盖旧报告。尚未设备部署/远端推送，全地图未完成。原ff85 active继续卡片detach后owner方法级方案，独占后续目录；不改冻结包。


2026-11-12后续调度：V220对比基线固定用户1109-1433（V214）；持续观察设计主线verify_delivery.py --verify实际0/11f940，86载荷/61输入。原53de phase01固定四摘要及15载荷fresh actual0/0c0162，B1最早lease/共享副作用、B2暂停token被动交还两项阻碍交ff85新候选实施，advisory02补rearm/seek/首次网易flag/纯reconcile。作者已产SelectedObservationOwner及Runtime/host等独占候选，尚未验证/合入/新包。用户新文档吒友对外广播接口已读，明确新会话授权实施循环/收藏，已创建01a1ce06-f368-7290-8fac-0075fc9a9dfe并actual active；独占neta-mode-favorite-adaptation-20261112，生产/Git/设备只读，主线串行融合，不阻急修。原b023误读历史截图造成只读漂移已确认纠正，无生产变化，继续公开metadata研究并等待唯一builder派单。
车1devices实际0/48eee4确认在线；现有capture工具单次只读回收actual0/8eafaf，精确时刻12:07:45见capture.json，raw179151B；event252713B和health272933B实际pull+合并导出0/43f303，music_diag560/follow732；专用health导出0/e69ab1，219条0拒收/截断。留存NO_PLAYING/无词不能诊断此前播放故障，未执行设备写入/重启/播放。原44件V220执行证据8757469B敏感模式扫描0命中（非完整隐私审查），.bin均命令stdout/stderr，精确提交33d665a；不含APK/AEP，未远端推送。新分工文档提交db87bb4及3ce4564。原两无关dirty保留，全地图/实车/严格供词未完成。

2026-11-12后续组合落地：持续观察r2原53de增量独审0阻断，两P1关闭；主线4外部SHA及32载荷338358B验封0。吒友按钮原b023独审0阻断，主线20载荷83886B核验0。新独占patches/media-candidate-fusion-preflight-20261112-r2保留精确前像、29手工源/接线逐差异块应用记录及旧SourceRuntime$6备份，唯一旧类按固定前像移除；未改原封存候选。统一完整169类生成exit0，report .work/feature-generation-iq7s0ufs/report.json SHA71720209f4a144c6d4e1fd1654262b25b88bddefc14100d6ec2686a87f6f65bc；181类联合SDK/11274实际宿主/ABI/API28汇编严格回读exit0，DEX92beab20fd4e3057bd54ef5d9b7e6e21ed6c315707bcebabb621b5f98402c7ff；真实旧日志8导出字节一致exit0。INTEGRATION-SNAPSHOT SHA6525805f0ea67ec1ba4b3338398f8a7c059d5e67ecc4858e81d6268b02a790f5绑定198生产文件，已派原b023融合增量独审；首轮overloaded终止后沿原会话恢复。当前release-plan仅reviewed=false撤销旧批准并完整备份，不宣称发行依赖已更新。未完整出包/设备写入/推送。车2新滚动报告和15:01候选不唯一另循原会话取证/诊断候选，不覆盖当前生产。全地图及严格源端供词目标继续开放。

2026-11-12 V221发行准备接收：原b023融合独审规范/规格均0、融合阻碍0，RESULT be1d7e71d3a4667dd3b40e28bba970e02a0224df8864a3fe5604c03d0d959a06；实际V221元数据累计210覆盖项及169类生成引用经root契约复验通过。新freeze_inputs.py --approve实际退出0，审批收据SHA739bf63ddd46cc602741dc6fa626078160efe02ac37550e7407e8cff3bc40951，仅release-plan reviewed由false变true，其余生产输入与审查快照一致。新冻结和完整构建待下一步执行，未上车/推送。候选不唯一车2request72确认搜索3项中2项并列、取LRC前失败，根本版本差异缺证，未计入已修复；滚动诊断误启动候选已撤回。全地图及严格源端供词仍未完成。

2026-11-12 V221本地最终接收：唯一build multiwindow-05.33.33-20261112-162212652入口/build/final/AEP结构/冻结前后均0。主线fresh验封26载荷4708981B及四成品/审计摘要actual0；RESULT d564f0f49ffd8cd9e140ecd223e7a417ade023cc6d6a196c02bd4c85da473545，SEAL29e9a4cc81d9a9c820d32f51e0cd6e99175fa8482e34b01f288a65c9b4207863。直接V214/1109-1433最终归档比较0：仅classes2/3及签名变化，Manifest/资源/10SO/稳定身份一致。AEP 207365890B SHA2a83d01138e01d8eb6d3714539d16849784cac5ff5f54962ddda68f4fd01b539，APK207349766B SHA6759773f4dd202cb2d2a3b578b4a6f7220ff3371808162f3e9b660f8e15b4ddd。通俗累计说明docs/media-v221-v214-comparison.md。最终静态errors空，73外部父类提示与输入相同；未全外部ABI/full信封解密/运行。未装车/推送，消歧、清屏、滚动及全地图仍开放。


## 2026-11-13 V223 同成品接收与空间整理

唯一构建 0/1/1 的原始记录保留；原第二 DEX JVM 启动内存失败后，仅追加 Java 堆限制，以原 APK/AEP 完成原核验器复核。完整核验、相邻 V222 全 DEX/ZIP 比较、冻结前后检查和独立 exact-set 后检均为 0。四制品大小和 SHA-256 重新核对一致，正式接收见 patches/v223-protection-union-recovery-root-20261113/FINAL-RECEPTION.json。未部署、未重签、未运行单元测试。跨应用跟随、候选不唯一及严格原生供词仍未全部闭环，实车验证见 docs/media-v223-v222-comparison.md。其他研发暂停；D/E 空间审计、去重及远端备份记录保存在 C:/Users/W/.codex/disk-audits/muwindown-20261113/。
# 2026-11-13 V223 车1传包与旧现场保全

用户报告北京时间09:29前后吒友爱听已播放但卡片未跟随，随后明确要求新包推上车1。原音源跟随会话已完成 V221 现场只读取证并停止发设备命令：09:24～09:34 F10 定窗、当前窗、媒体会话、时钟、APK摘要/挂载信息和正常桌面截图保留于 `.work/car1-source-follow-0929-20261113/`。现场实际 APK SHA-256 为 `6759773f4dd202cb2d2a3b578b4a6f7220ff3371808162f3e9b660f8e15b4ddd`，匹配 V221；不能把 PM 原厂版本当作增强版本。当前观察到监听仍运行、identity/session_missing 拒绝，具体根因由原会话继续分析，未宣告修复。

root 将已正式接收的 V223 AEP 传至车1 `10.66.40.10:35555` 的唯一新路径 `/data/local/tmp/aep-multiwindow-v223-car1-20261113-0950.aep`。本地再次核对接收收据后传输，车端大小207417230字节及SHA-256 `7f0a3ea1f236473b213ba3255aca9ca03e3de3422504438d8449da445c2dbd74`均精确一致。真实命令、前态、传输与摘要回执在 `.work/car1-v223-deploy-20261113/STAGED.json` 及同目录。此记录阶段尚未发送 IMPORT_AEP、未启用、未额外重启；等待用户确认本次已安全驻车。准备按既有合法凭证仅导入一次，导入原生终态、挂载APK摘要和目标进程另续记，不能以传输成功代替启用成功。

更新对比由当前“主线推进”统一整理，按相邻上一版 V222 比较，见 `docs/media-v223-v222-comparison.md`；本次车上基线 V221 与相邻发行基线 V222 分开记录，不混为一谈。

## 2026-11-13 V223车1启用完成

用户本轮确认安全驻车立即启用。root在前态与AEP摘要复核后仅发送一次IMPORT_AEP，复用既有凭证。11:49:09.929原生落盘日志记录唯一源路径开始，11:49:19.792完整性通过，11:49:23.342增强成功，发行build034027526已生效。logcat监听无正文，原监测脚本超时报错原样保留；随后从netamade.log按源路径/build/摘要提取到完整终态，没有重发广播或手工重启。系统APK完整SHA9352c2815f85b91486dd1335511227e11c1056df12e31eeb6ac457d79f9f0481与最终成品一致，挂载也对应此SHA，PID12047自然变8180。DEPLOYMENT.json记录最终验收依据；原IMPORT-TERMINAL.json保留当时logcat未知状态，不能覆盖成首次脚本成功。

11:59截图476653字节，小于模型1048576字节限制后查看：正常桌面、车模显示，吒友卡片等待连接。随后媒体会话快照中吒友active但state1 STOPPED、speed0，因此不能把本时刻等待画面当作正在播放却未跟随。F10当前selected_observation/session_missing继续，原音源跟随会话接续本地分析新版真实证据；尚未验证自然播放、不点卡片的恢复或跨独立应用切源。没有切歌/点击卡片/控制播放器。当前包与相邻V222的更新对比仍见docs/media-v223-v222-comparison.md。

## 2026-11-13 V223用户实测与跨应用切源接续

用户实测反馈当前音源的歌词和播放状态已能跟随显示；吒友爱听切换至独立网易云软件，再切回吒友，卡片都没有跟随变化。作为两个不同场景记录：同源状态/歌词跟随已有用户正向反馈，跨独立应用自动切源仍未闭环。未将同源恢复扩大为桌面进程存活期间软件原地更新的旧身份锚点恢复验收。反馈接收约12:31，不充当精确切换时间。

已延用原音源跟随会话01a1bf97-ff85-75a2-8550-80d52d307d01，要求先立即只读固定最新有界F10及媒体会话，再沿OEM通知、pending、仲裁、commit、metadata/Holder与Public候选链分析；不另开重复会话，不点击卡片/切歌/控制播放器/安装/重启，不改生产/Git或旧封存。新输出指定car1-v223-cross-app-switch-20261113独占目录，有冲突则加时间后缀。本阶段其余功能保持暂停。

## 2026-11-13 跨应用取证结论与下一包准备接续

root已实际读取跨应用REPORT及CORRECTION：12:28窗口独立网易唯一PLAYING候选在byPackage为空处停止；12:48持久OEM成员含网易但独立app未加入，不能混用成员合同或自动添加。OEM8 metadata被当前外部选源门槛拒绝已证实，真实source notice与包字段的新鲜关联仍缺证。原“原厂应用排除名单”初读推测已撤回，不能作为修复依据。业务切源问题仍open。

原诊断候选独审正式收束为P1=0、去重P2=5，暂不集成。原ff85在r2独占目录修订真实采样来源、采样时刻与代际保留、缺失成员配置unknown、双方身份未知比较、包名未知成员判定，root已明确解除等待全审的gate，要求执行真实生成/验证并最终封存后交原53de复审。无生产行为变化、无追加设备采集。

原ce06发现当前target/java及离线导出已有吒友循环/收藏接线，继续逐方法核对当前V223与原过审候选，已满足项记no-op，不重复插入或覆盖Owner/诊断改动。原b023只读准备显示E约10.81GiB可用、约5GiB构建预算；实际build_release.py会覆盖外层JAVA_TOOL_OPTIONS，故要求其在独占readiness目录准备保留原属性并追加既有-Xms32m -Xmx512m的最小候选及前像/传播证据，未准改生产或完整构建。内存余量仅时点计数，启动前需重核。地图顶部同步当前车1V223、实测边界和原会话唯一分工；保留所有阶段历史。

## 2026-11-13 吒友no-op复核接收与资源环境候选送审

原ce06完成重复融合准备，root实际运行seal.py --check退出0（chunk0a9316）：1105文件/15989981B，MANIFEST bf99c0b3e1284cf1853ad841ff4873baec8b56db523708abe61d6c419fb5aa19、SEAL a82e1ada3ce39293deb909e317c3fbf84e63ecb4ca1c5ae67f393bece7686e9c均匹配。RESULT确认52项前后像相同、当前V223源drift0、11动作及4新增文件已存在；197类真实SDK/D8/ABI/API28严格回读、18旧日志导出相同。实际业务delta0，主线接收为无需重合入，结束该重复融合准备；真实neta_control样本0、0.0.10未取证及收藏非端到端原子限制保留，不冒充新增独审或实车通过。

原b023交资源环境独立候选，root实际verify_static.py退出0（chunkbd4160），另逐项重核12载荷大小SHA退出0（chunk5dac6a）。SEAL f62e9f7681025b0448b8c2dd94f261e2874d037fa7a0f823af4bb1905a6eb8a1、MANIFEST4470defeff85fa3354a36281931ab9af6d7279a9985714fa40655ea6496f7d47匹配，唯一一行原JAVA_TOOL_OPTIONS追加既有堆限制，前像0caf648d…、后像915a9dc1…；没有执行入口或写生产。已交原53de新独占v224-resource-environment-review-20261113正式双轴审，等待固定结论再决定应用/冻结。OEM关联诊断r2完整验证重跑已由作者报告205类、SDK/ABI/API28退出0；首次Windows构造器证据文件名失败保留，最终封存pins尚待接收，不提前集成。

## 2026-11-13 14:13 资源环境获审后精确应用

原53de正式双轴P1/P2均0、integratable=true，SEAL59a09e64fb4bbaf5d1f0b027b9a7d362c646aaa8048c7b92c78c5e08ab9b29de、RESULT855a544ed7885061c62991d129a4714faed517fa0b71bc3bf9af20f49c25a3ee。root重核候选12及审查6载荷大小/摘要，生产前像0caf648d…精确一致后应用唯一字符串后缀；当前build_release.py后像915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49。初次接收命令900a85在已写目标后因Python缺tzdata生成收据失败，未掩盖该exit1；后续645b62以明确UTC+08:00重核前后像、只补收据，无第二次目标写入。精确diff及diff --check退出0。接收见patches/v224-resource-environment-mainline-20261113/INTEGRATION.json。

此为构建资源设置集成，未改变车端业务或修复跨应用切源。真实apksigner命令行自带-Xmx1024M，不宣称所有JVM或总RSS受512MiB上限；新完整apktool阶段尚未执行。尚未整版批准/新冻结/完整构建，唯一builder已知必须等待root正式启动授权。OEM r2主线实际seal.py --check退出0（9624d3），1584载荷/30213899B，SEALefdc0fb6…、VALIDATION-RECEIPTacb9d27b…匹配，已交同一原53de另目录复审五项诊断关闭，不等待重复pins或混同业务修复。

## 2026-11-13 OEM诊断r2复审阻塞接续

原53de先报独立确认P2：OEM-DIAG-03的完整持久文本校验仍未关闭，API28 JSONArray构造未保证消费整个输入，尾随垃圾可能被误记为合法数组、成员0/1。root实际读取候选readStored及SCHEMA，确认目前直接new JSONArray(text)后给state3，已要求原ff85新独占r3准备最小严格JSON完整输入校验，兼顾JSONTokener本身宽松格式；不改原r2封存、不修改业务选择或新增设备采集/模拟/单测。原53de仍完成全封存、精确补丁、闭包和方法证据审查，正式收束前r3不做最终统一生成封存。r2不合入，未据诊断错误推定跨应用切源根因；资源环境已审集成维持，下一完整包仍未批准/冻结/启动。

## 2026-11-13 r2全审接收并解除r3生成等待

原53de正式全审收束：P1=0、去重P2=1，仅OEM-DIAG-03完整JSON合法性未闭，01/02/04/05关闭且无新增遗漏/范围问题，r2 integratable=false。root核全部正式顶层pins一致后，第一次清单读取误将list当dict退出1（c2877e）；读取实际结构后只读重核12载荷/89325B、RESULT与SEAL退出0（5df997），未改任何审查封存。正式SEAL ede8b4c370e5a0ae8f31eff86b4213d59f03ac0500de585b44c1110a04d24324、RESULT fe770735091195c323fa6bb0cb0332989ac637c454ca7bc9594bfc80aae5217a。原作者及独审自身失败记录均保留，不计候选新增缺陷。

root已明确通知原ff85解除最终生成gate，立即固定r3源码并统一执行真实SDK/javac/D8/ABI/API28严格回读后封存；正式closeout不再等待重复确认。准备源仅诊断类新增严格JSON语法门槛，其他45候选源相同；root另提示深度从0起可能导致顶层计数与16容器层合同差一，要求生成前统一定义与实现。未执行单测/模拟、未改车端业务，最终r3仍需原53de复审，不将诊断改进当跨应用切源修复。

## 2026-11-13 r3固定交付接收与复审

root实际seal.py --check退出0（a80117）：1245载荷/21252893B，SEAL82b0310c6b499e0f1a96a357dd25caa07d26ae370cc413bc185166008fb270d5、VALIDATION-RECEIPT8c2e5f9cf5a6ecc244b105d9cdef592d7f8009a0bb4369b523aa0922fdf9a7b5；另六顶层pins逐一实核退出0（bcf85c）。作者已在生成前校准容器层数：顶层第1层，最多16容器层，标量不增加；205类真实SDK/D8/ABI/API28通过，r2→r3仅诊断类变、204类相同，新增6个private static方法、仅membership旧方法变。正式固定r3已交原53de新独占复审03及新增门槛/精确生成绑定，不读漂移源或重复泛审已关四项。

作者在--seal尚未终态时提前启动一次--check，因MANIFEST未存在退出1；封存真正退出0后顺序重跑check0，封存外.work/oem-package-diagnostics-r3-author-reception-20261113/RECEIPT.json保留原调度失误，不重封或冒充首次成功。候选和全部旧封存保持，无生产/Git/设备业务改动，无新tag真实正样本，跨应用切源仍未修复；未批准整版/新冻结/完整构建。

## 2026-11-13 r3获审合入、生产验证与V224元数据应用

原53de正式复审双轴/主审P1/P2均0，03关闭；root实核13载荷47380B及摘要退出0（d55f39），SEAL8d00023dad3313146dcb618e0b17791e802f8a6356203454c1ff6d108d67be57。精确应用前检最初误把原始CRLF摘要与规范化文本摘要混用，三次无写预检失败（f635ec/250851/5bbc07）后核清作者R1写CRLF、R2写LF的逐步序列，全部中间/最终原字节摘要匹配（bad096）。正式apply_reviewed.py实际0（6dfcb2），先撤销旧reviewed，再应用三既有Java十处受审增量、一新诊断类及独立scripts/export_oem_package.py，未整体覆盖宿主。

原scripts/regenerate_features.py --install实际session94123终态0，46源205类，report .work/feature-generation-_ir66ndk/report.json SHA c68fa6c80b7d3622080d4a805d9145f2f0c2c8fd341504bec09811b646e4ceb6；205生成smali逐字节等于r3受审候选。复用已审生产验证驱动实际session94909终态0：11310实际宿主定义、6270 SDK，ABI无错误/无未解析成员，五命令0，205类API28严格回读一致，DEX287369c32c7abd8399cee0825d6c9e088077b3f0d7837a3ecd6c1f19a04e935f。root消息曾手录11311已向作者/独审更正，所有自动报告及绑定原值11310正确，不改报告或重跑。真实既有日志导出0行/0拒绝/1625无关，输出与候选逐字节相同（aa9ef5/ff7bce），不能当新诊断正样本。

finalize_business.py原session89427终态0，258业务快照、INTEGRATION-VERIFICATION88b1e0c3…及V224-METADATA-BINDING2671f0d5…固定。原b023准备46载荷5312447B主线seal.py --check实际0（da3714）；主线先误猜不存在seal_preparation.py而退出1（a190f1），随后读取实际文件名执行正确入口，不改候选。原b023按绑定物化两metadata，主线核8载荷及前像后以最小适配apply_metadata.py实际session7213终态0：仅metadata/release-plan.json与aep.json变化，V2.0.24、246累计允许项、reviewed=false，1857历史门禁/身份/VIN保持，用户比较仍相邻V223。FINAL-RELEASE-INPUTS511471aa…、FINAL-PRODUCTION-SNAPSHOT23c5f117…已固定；原b023仅准备新冻结驱动，原53de等待最终整版pins。未批准、新冻结、完整构建/设备操作，业务切源仍未修复。

## 2026-11-13 V224整版独审实际启动

新冻结驱动候选26载荷244591B主线实际seal.py --check退出0（f5c5aa），driver aae2d21d176c494a6e2165e7e6bfb13cad1da53d3df3e0d8fa0a3e3b9f4caccb、SEAL07e2f6de628712a25af128888dfb99ef2d932469b1f97d1429a7b28ec28cd3e9与作者匹配。首从父目录运行候选检查触发cwd断言exit1（74f9b2），纠正为工程目录再通过，未改候选或执行发行驱动批准/冻结。prepare_final_review.py实际0（dbd950），固定34项FINAL-REVIEW-PINS SHA8ac57e097b61ed5bb0c5692e01c3a2fea11019cb4452e9c5b366df3e47325953，14724生产输入、258业务快照、METADATA-APPLICATION21dfbcc9…已交原53de新独占v224-production-independent-review-20261113，实际开始双轴/主审。

最终审查包括固定生产、元数据、接收工具与freeze驱动，独审scope沿约定oem-package-diagnostics-production-and-v224-metadata-independent-review，原真实list清单及freezeDriverReviewed等门禁不弱化。主线另备最小receive_final_review.py SHA5cf6221b7f8aa610f60a970f5423e720b444cc923d0633eb485f2824b96166d2，以额外明确pin交审，未执行。D空闲3086446592B/E11508125696B为本次时点，无清理或设备操作。待发行用户说明docs/media-v224-v223-comparison.md已写，成品摘要/最终差异留待实际出包后补；reviewed=false，未新冻结/完整构建/装车，跨应用切源仍open。

## 2026-11-14 V224恢复发行收尾

用户多次要求继续，并明确授权主会话调度现有会话合并过审功能后加急出包。原独审会话曾遇账户并发额度和上游503中断；原上下文恢复后，独审audit第一次因错误将准备helper也限制为仅常量AST适配而exit1，失败脚本、metadata快照和AUDIT-ATTEMPTS保留。独审已纠正为冻结主驱动25常量/25函数结构检查，辅助工具按固定源/diff逐hunk审读；第二次session22885、final323a01实际exit0。AUDIT记录14724输入、46源205类、11310宿主、246累计项及303方法覆盖，生产前后保持。正式RESULT/REVIEW/MANIFEST/SEAL尚在封存，root没有越过接收/approve/freeze，也没有启动完整构建。

root准备独立prepare_commit.py显式清单助手，仅语法检查通过；须正式接收及批准后才运行，保留无关用户改动，禁止全量add。原b023仍唯一完整builder，已只读核对入口与输入；本轮V224仅OEM包关联诊断及构建堆参数，跨独立应用切源业务仍open，无新诊断实车正样本。

## 2026-11-14 V224正式接收、批准、提交及冻结

正式独审17载荷2426989B主线receive_final_review.py实际退出0（0a24ed）。RESULT0d54591e…、REVIEW7b15375f…、MANIFEST0179a49d…、SEAL451ddc73…完整匹配；独审finish_review在全部文件完成后仅控制台json.dumps误传flush而exit1，POST-SEAL记录该错误，另行独立最终核验d650b1实际0，不把封存脚本本体称exit0。

原freeze_inputs.py --approve原36199终态021451实际0，唯一reviewed标记转换，收据587569b0…。prepare_commit.py实际0、184显式路径；首次git add因忽略的生成报告/工具前像未完整加入，按同一精确清单-f补齐，封存diff中的空白上下文原样保留，生产target/scripts/metadata的diff --check为0。索引集合复核185项，仅获审生产与必要证据/状态文档，无关三项修改保持。生产提交b51464bf0523eef29e211b54719451cd658f9d3d。

新freeze原87214/final6d1e15实际0、check原39062/final4f5619实际0，14724输入，FREEZE9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5、inputSetd38046e6b060119dcb93a70467996e75b5f092cd5bafd6a27f5342790fba5b51，sourceCommit b51464b；冻结记录提交8f9a6de。原b023已收到正式唯一完整构建一次授权，当前执行资源/冻结前检。尚无新成品、未装车、无远端发布，跨应用业务仍open；主线接收状态见RELEASE-HANDOFF.json。

## 2026-11-14 V224唯一新构建与主线终验接收

原b023默认完整入口仅一次，session34351/finaldca2fc实际exit0，buildId multiwindow-05.33.33-20261114-190655486，原审计.work/release-20261114T190538159，19:31:15最终终态。build/finalVerification/entry均0，同冻结前检24435/final7916ec0、后检1641/finald13d060，14724输入保持。生成新APK207415302B SHA97743cbe…、AEP207435497B SHAbc032043…及同build记录/sidecar。原终验3DEX、205功能类、246累计项、身份/兼容/原SO和AEP结构通过，AEP create payload/签名自检通过；full信封解密与车辆运行未执行。

root原34333/final85890a实际0独立重算四件与V223 APK全部ZIP内容SHA，仅classes3.dex及三签名项变，无增删；ARTIFACT-HASHES.json保留当时pending阶段状态原字节，后续FINAL-RECEPTION承接。出包最终17载荷68683B，builder FINAL-RECEIPT88c5e982…/MANIFESTc530aff8…/SEALacc7f0af…；root实际全量载荷、交叉pins、引用证据及四成品重核0（9e84f5），主线FINAL-RECEPTION SHA4c3dddcf6f3ac04c9f9af7077f88523b795535892a5ef254245faf0a796e0ae3。

docs/media-v224-v223-comparison.md更新实际成品、逐版差异、待验与遗留。root补最短实车取证说明V224-NEXT-STEPS.md（aa3cce07…），不冒充原作者完成；旧研究封存保持。未上车或远端发布，车1仍V223，跨独立应用切源未修复，本包只补诊断和构建heap参数，不把已有吒友循环收藏重复算新增。
# 2026-11-15 冷启动偶发与歌词恢复续查

用户反馈车1现用版本仍偶发需手点卡片，故原同源跟随正反馈仅保留为局部证据，恢复故障重新明确open。原跟随会话只回复上下文、没有候选的轮次不计实施；root与当前子代理接手实际自查，原需求不另建用户对话。

只读连接车1，PID10928，挂载SHA `9352c2815f85b91486dd1335511227e11c1056df12e31eeb6ac457d79f9f0481` 匹配V223发行记录。现存两卷拉回12424734B，边界11-14 23:32至11-15 00:30；现有导出器实际退出0：music1727、lyric_health6、拒绝0。窗口music_follow573条均reason4，无用户指定故障时间，不归因此前故障；健康记录还有预算丢弃/事件抑制，不能宣称完整现场。原始内容只留ignored .work，无播放器/卡片/桌面操作。

三Java候选修补两处首次PM身份读取失败永久缓存及稳定曲目临时搜词失败无重试。实际46源205类SDK/D8/API28、11310宿主/6270SDK ABI、汇编严格回读通过；独审发现的selected-only无关包读取新增阻塞已在r2修正。root实际验证2300载荷58980578B及结果引用退出0，seal `ce69993ad32c0bdf92ff038340884dd88ee5970fcb348a03ccc9aaa4cacaeebe`，独审R2无开放P1/P2。候选未应用生产/未出包/未装车，重试次数仅失败对象自动定时分支两次，非整首所有网络请求硬上限。

后续两条仍同需求：首次选源意图anchor不完整的安全补全候选在独占目录验证；UI委托后静默失联正在实施被动周期对账，复用原2秒定时器，保留身份/代次/唯一会话保护，不控制播放。V224原封存与生产冻结保持。文件：patches/coldstart-recurrence-root-20261114、identity-anchor-retry-20261115、coldstart-independent-audit-20261115、selected-initial-anchor-recovery-20261115、delegated-observation-reconcile-20261115。

## 2026-11-15 新主线接管、r2复审与统一实际集成

用户明确授权新唯一调度01a1de30-b0e5-7c60-a4f1-314b6aa48cb0接管生产/Git，原调度和旧子代理停止；唯一完整builder仍01a1b52c-b023-7ea1-a393-445e36c96569，暂不启动完整构建。HEAD接管为6a6b505。root实际验冷启动组合1563项、跨源1543项，原组合应用草案只读检查通过。跨源四处最小业务修改两轴P1/P2均0，只定义已加入合法唯一公共会话的卡片显示策略，不证明声音焦点。

严格专辑消歧设计两轴通过后实现r1：保留原曲名/歌手/ID/时长及前三候选门槛、单一最佳ID路径；仅多ID最小时长差并列时检查全部真实专辑信息，冲突或不完整继续拒绝。新增v9数字诊断与export/schema。两轴实现审查各发现同一目录输入P2，r1封存及失败记录保留；r2仅修有界目录展开适配，47源/207类及生成工具与r1逐字节相同。root实核r2两轴65审查载荷、报告身份与候选SEAL，P1/P2均0；独立真实目录/显式文件/混合去重和参数截断复核，54份旧导出输出一致，新v9正样本0。

独立应用审计实际重核三个封存3625项、V224生产14724前像和49个Java候选路径，合同恰好9 Java/4脚本/4文档共17项；18363绑定输入结束零漂移。审查RESULT0123a991…，脚本a736d29a…、合同ddafccca…固定；root另核四份独审实际身份，接收凭据已落盘。apply_mainline.py --apply实际exit0（d4e701），先备份再令reviewed=false后精确落位。未复制隔离smali或候选生成器。

原生产scripts/regenerate_features.py --install仅一次，session28954/final65f9c5实际exit0，report .work/feature-generation-ka_x46ao/report.json SHA974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f，47源207类已安装，全部源/生成类与受审候选逐字节相同。生产validate_production.py session64038/finalc8eed4实际exit0：11312真实宿主、6270SDK，ABI错误/继承未解析为空，五命令全0，207类API28严格回读一致，DEX5b9b5156…；生产target/scripts/metadata diff --check为0。旧导出证明按相同脚本摘要复用，不重复伪造日志样本。

暂停保词、车2连续滚动和吒友循环/收藏均核为V223已有实现，不重复插入；20份旧日志34101053B缺合格暂停链，38/39/40均0；吒友真实request/reply/metadata链缺失，车2实际版本未知。具体自然场景见v225-existing-behavior-evidence-20261115/ACCEPTANCE.md，SR用户确认正常并列回归。当前只完成代码/静态集成，未装车、未批准发行、未冻结或完整打包。版本说明docs/media-v225-v224-comparison.md按V224相邻本地成品比较；偶发空白独立保留，运行待验不记已通过。



## 2026-11-15 V225最终审查、单次完整出包与主线接收

统一生产/metadata最终Standards及Spec均P1/P2=0，独立聚合43项13894273B；root实际receiver退出0。提交清单短审关闭COMMIT-PATH-01/P2，保留旧助手；479显式路径暂存核对通过，三项无关dirty排除且原hash不变。原approve只转换reviewed，原完整库存和累计method/outside/历史宿主门禁通过；源提交4e07e165b8df83040c6775d7a014c8c78cc36ed2，freeze提交aee033e1c54a3f4bc94816e34fdae5f595571089。FREEZE0ea1410164ec62bf09ecc3400f84572fe14ea3efd591c63bf01e0981299cd48f，14729生产输入/497证据，前后inputSet ebc18eac97f28a31dbf8b8d8df5a892df356fcbd1ba3f3c1abd4d883378b0aa6。

唯一原builder获单次默认完整构建通知后，原入口仅一次。buildId multiwindow-05.33.33-20261115-191709351；19:16:37默认入口开始，19:17:09子构建启动，19:23:48build0，19:32:37最终发行验证0，19:33:22同FREEZE后检0；未重构建。207功能类/248累计/三DEX/历史宿主/SO/身份兼容/签名对齐通过。AEP生成自检载荷与APK签名通过，独立structure通过，未full信封解密。

root再次原check退出0，独立真实解压内容对V224比较退出0（be0d71）：仅classes3.dex及3个签名记录变化，0条目增删，资源/Manifest/assets/SO不变。主线receive_release.py实际退出0（7e4efa），完整重核26builder载荷1175663B、12原审计及4成品。FINAL-RECEPTION b83cc12d0d998ea45988f8172eeab452ba81532afb436be15efe72828e57d179。APK426ff64b4f2a937b48844d91c761a3cf6a0ad78c8a9ad96bd0359da7614b76b3，207415302B；AEP2acd871a1586630fb72e8931707b67e71712ef05cd97ad7d2c87cd296f9f37b6，207436774B，标签1115-1917。四成品对应，原V224及失败材料保留；原始日志只在ignored.work，不入Git。

当前是本地成品完成，未装车/重启/控制播放/发布，runtimeVerified=false。车1可证V223/车2未知；自然冷启动、实际目录内切源、暂停35秒恢复、车2滚动、吒友控制metadata、专辑v9和SR仍待验，偶发空白独立跟踪。用户的打包条件按可证明代码修订已集成并独审、必须新包才能验的行为明确列项处理，未把自然验收改为通过。详情docs/media-v225-local-release.md及root NEXT-ACCEPTANCE.md。

## 2026-11-15 用户纠正交付条件与并行静态接续

用户明确否定上述将代码/静态集成完成解释为出包条件的判断，要求待完成事项全部安排、解决、试验、合并和验收。root承认提前交付错误；V225仅保留未验收候选，原封存和构建事实不改写。本轮只读devices为空，既有两车地址各20秒超时；用户随后明确两车均离线、同类问题双方均出现过且时间可能不同，要求当前先静态分析，下次复发再提供日志或事件区间。已停止连接重试，不新增设备/播放操作、单测、模拟或完整构建。

用户明确授权及时在当前项目下新建可并行任务会话。root实际创建并通过wait快照确认四会话active/有工具执行：暂停01a1df7e-8795-76e0-bdff-09b7d563a1d6、滚动01a1df7e-9a82-76a0-9c39-e388eb82d2b0、吒友控制01a1df7e-b6b4-7060-bca5-3d49b8357cc5、follow/album01a1df7e-d280-7320-a0c0-7c31634a1ddb。各独占patches，root唯一生产/Git写者及原唯一builder保持。全部已接收“当前静态、两车共同现象、需现场等复发样本”的最新边界，不靠重复泛审、重复实现已有修订或伪造日志关闭问题。

短期暂停追踪18输入418572B核对通过，CHECKPOINT SHA d20f43d0bb3491dd2f266a76369b14eab1d9a2a91007ca98cef419ca563efdf8，新增metadata先换ingress/Track清旧文档、38/ok不等于保词、39/refused非穷尽等精确静态事实，已交新暂停owner继续判断；尚无已确证新增业务根因或候选。另两短期子代理因429/并发中断，不计完成，现由新会话接手。当前责任/接收规则见patches/v225-static-closure-dispatch-20261115/STATUS.md。

## 2026-11-15 22:53 三路静态结果接收与暂停诊断实施

吒友静态作者verify_delivery.py --check实际0；root另核20载荷215035B及全部64输入pin实际0（259958），接受本轮静态结果。三核心Java/专用exporter及共享控制方法等于V223受审实现，没有生产增量；S01为静默回调覆盖限制，不能宣称现场根因或原控制合同错误，未新增轮询/控制广播。follow/album四载荷43445B、34直接输入加8证据；scroll七载荷230219B、137输入由root独立核对，实际exit0（ce8201）。三份接收收据均在v225-static-closure-dispatch-20261115，原运行项未关闭。

follow报告贯通宿主创建/恢复、Owner/Follower/Browser、OEM通知/回读及专辑决策/导出，无新增可证行为缺陷；music_delegate必须单独export_delegate.py，identity只对应包更新重核，不能充首次anchor失败证据。scroll新核五核心Java/8相关方法和最终签名包、真实宿主入口一致；“r2十路径”实为7Java+3Python交付文件，holder afterHostUpdate实际4+3+6共13处，不能混淆。像素平滑仍需后续真实画面。

暂停已按root授权准备有界v10/stage58诊断合同和独占候选，新增phase/cause两个整数来区分observe拒绝、超5秒未进入退休、retire首拒绝/成功，保持业务条件与短路。root设计核对指出缓存命中request可为0、早期缺Track时flow可为0，不能复制专辑exporter非零门槛；计数与新fingerprint须不影响旧stage。已交作者落实，候选尚未独审/应用，不计已修。未重新出包或设备操作，生产仍保持原候选字节。


## 2026-11-16 四路静态接收、暂停诊断独审与生产合入

用户两车离线、同类现象互相出现、当前只静态的边界保持。四路静态均已收束，scroll/neta/follow-album三路没有新增可证业务缺陷；root接收收据保留，不重复实现已有修订或新增轮询。暂停确认原38/39无法区分的诊断缺口，六文件候选固定1918载荷54178638B，seal91d91de3…；root独立接收178基线/11312宿主/209类回读/420等价参数/38旧真实输出实际exit0。新v10真实行仍0。

主线在当前项目新增规范独审01a1dfc0-9d89-7ff2-82c3-e29d4e0701fc、规格独审01a1dfc0-a46a-79b0-b280-5c63ebd9a93c，两轴及四集成工具短审均P1/P2/P3=0。RESULT分别3e09744e…/2b5a32f4…，root实核2406/13417输入；首次接收因STATUS被root追加进度而exit1，原7396字节审查前缀完全一致，另存前像并精确核追加，不修改审查结论。接收超时曾使exec runtime更换，恢复后按磁盘已完成结果接续，没有重复写生产或重建。

root精确应用七路径实际exit0，reviewed先置false。原生产生成器一次actualexit0，report .work/feature-generation-z0e39p5d/report.json SHA92faac8819a3d18ae7eeb8f8aca756c1d504baa372f3512ce28088a2e0e2e2a5；48源码209类与候选字节一致。新实际11314类定义/6270SDK ABI零错、五命令API28严格回读exit0，union DEX f19808b63f10b1df95fe2b799a2766fb2058099534aeb9976c63e51cda35a42f与候选相同。19raw/6canonical增量（含两新增类），未改宿主入口或业务保护。

finalize实际exit0，14733完整生产输入/26实际变化/250累计项及历史宿主合同通过。原序列化写CRLF，root恢复release-plan原LF，JSON值完全相同并重验累计/生成/历史合同，原像、最终库存和METADATA-EOL-CORRECTION收据保留。reviewed=false，无新版本或发行批准；V225原冻结/成品保留历史字节，当前新诊断尚未入包。两份旧APK/AEP完整摘要及三无关dirty再次匹配，原唯一builder已收到不新构建状态。

本轮无ADB重试、安装/重启/播放控制、单测、合成样本/事件或完整APK/AEP。四路静态完成不等于用户运行故障关闭，继续等后续真实日志或事件区间。当前结果docs/media-static-closure-20261116.md，接收/应用/验证/保全证据patches/pause-boundary-mainline-20261115及v225-static-closure-dispatch-20261115。root统一准备精确提交，所有无关修改保留。


## 2026-11-18 已关闭歌词绑定的恢复修补与静态集成

用户要求继续，两车离线且先做静态的边界保持。root重新核对上一轮250项已提交文件、14733项生产输入和8项接收证据，全部与检查点一致；三处原有无关修改保持。既有retry-lifecycle子代理定点发现一项新P2：Binding身份复核失败后close但current占位，Browser仍存活且后续同stamp/token合法发布时observe复用closed对象，歌词刷新不能重建。该链静态可达，不认定为两车现场根因；其余指定重试及取消边界无新增可证缺陷。

最小候选只给ExternalLyrics.observe的重建条件增加current.closed，沿既有stop/new Binding/refresh重新准入，保留身份/UID/签名/代次/token检查；不复活旧Request/Track/Frame，不新增timer或轮询。原失败对象15/60秒两次自动重试合同保持，不声称整曲网络请求上限。规范/规格两轴候选审查P1/P2/P3均0，root接收实际exit0；规格工具短审指出inspect缺少aep_runtime目录，按local-tools配置修正两行导入路径并获两轴复审，原RESULT固定。

apply_candidate实际exit0，源码后像928291e24bd39323e4aee3858a943b5306e9973ebfa654b281872ef0ff95ccaa。原生产生成器一次session19858终态0，报告.work/feature-generation-q9bep9tn/report.json SHA0d30d114bc35a69ecb623b165474dc111f33b80750bfbb71025db86ee076eab1，48源209类。inspect实际exit0：仅ExternalLyrics一类原始变化，唯一执行变化observe，其余208类字节不变；类/字段/方法集合不变。

validate_production session20597/final50e39d实际exit0：11314真实宿主定义、6270SDK，ABI errors/unresolved均空；五命令全0，209类API28严格回读一致，生产输入在验证期间未变。DEX5957b60d8a1f10d2c125d0233105aec970d686c56dcb67122898c6c495deab3a。两轴独立核实际源码、生成和全部回读后GENERATED-RECEPTION accepted=true，root重核229+19项输入pin及工具收据实际exit0（051bc7）。

finalize_production session95453/finale46f8c实际exit0：14733生产输入仅一份Java、一份smali和release-plan变化；累计250项允许变化、14项保护历史输入及原宿主覆盖合同通过；三无关dirty保持。release-plan仅更新生成报告绑定及对应累计摘要，原LF保持，reviewed=false，未升版本或批准发行。实际修补已合入main工作区，精确文本提交清单与工具短审留本轮目录。

本轮根会话唯一写生产/Git，使用既有三个子代理；没有新建应用会话、ADB重试、设备/播放操作、单元测试、合成样本或完整APK/AEP。新恢复修补与上轮v10诊断尚未进入APK，旧V225仍为未验收历史候选。暂停、滚动、吒友控制、自然冷启动/跨源、专辑及SR的真实运行验收继续开放；收到复发日志/事件区间后对应核验。结果docs/media-static-recovery-20261118.md，完整证据patches/media-static-continuation-20261118及两轴审查目录。


## 2026-11-18 第二轮Browser及吒友控件恢复静态集成

用户继续要求修复。沿用app-enhance、系统化调试、并行双轴审查及完成前验证；两车离线，root唯一生产/Git写者，三个调查子代理及两个独立新上下文审查子代理分工。Browser调查证实async attach成功后漏补seed，导致同token暂停在非销毁失败后被当新token拒绝。root证实NetaControls暂时读取失败单独close后，Browser后续合法callback仍永远复用closed适配器。最小组合候选3源：attach经既有精确门补交严格seed；真实metadata/playback callback合法后只重建closed且非sessionDestroyed控件。所有原身份/版本/权限/唯一token/成员/lease和新token PLAYING门保留；被动对账不重建、不新增轮询或mutation，不复活旧请求状态。

暂停及视图两路分别固定16/18份输入，未发现新静态可证业务缺陷，无业务候选。保留精确暂停位置、ingress、hidden-rest及seek真实证据门。源码与工具两轴P1/P2/P3均0；apply实际exit0并重核完整14733输入及三原dirty后仅应用3份Java。原生成器一次exit0，报告.work/feature-generation-2dmdukg6/report.json SHA56672ce6f561c8aa673cfbf24d32763fb31df1610b9aa35e3940f1f868b1ccb0，48源209类。首次inspect因root写错bridge frame预期exit1，前像及失败记录保留；只把两条.locals0改为精确.registers1/2，两轴独立增量审通过，inspect重新exit0：10类原始变化、5类业务/新增执行变化、12个旧bridge精确重编号，其余类字段方法保持。

真实host/API28验证实际exit0：11314宿主、6270SDK，ABI errors/unresolved空，五命令0、209类严格回读一致且生产在验证期间未变；DEX342d276a9800729bf22204ee9d7ff929552bb0d11c13c4a8787d392867879787。两轴独立接收实际生成、闭包、bridge和回读，root接收器逐项复核pin并exit0。finalizer实际exit0：14733生产输入仅3Java+10smali+release-plan变，累计250项允许变化、14历史保护及原覆盖合同通过，三无关dirty摘要保持。release-plan仅生成绑定/对应累计摘要变化，原LF及reviewed=false保持，版本及发行批准不变。

无ADB、设备/播放操作、网络访问、单元测试、合成车辆日志事件、完整APK/AEP或推送。静态修补及集成验证完成，不能认定两车现场根因或实车通过；真实歌词/滚动/吒友控制及冷启动跨源、专辑/SR验收继续开放，按用户后续复发日志/事件区间收证。结果docs/media-static-recovery-round2-20261118.md，本轮完整证据patches/media-recovery-round2-20261118及双轴审查目录。


## 2026-11-19 冷启动成员与选源意图组合修补完成静态集成

用户要求继续修复并及时并行安排；root继续唯一生产/Git写入，复用三名子代理分别完成独立两轴接收与发行准备窄修。原发行准备会话及规格审查曾遇服务429/连接中断，保留失败状态并由既有工作者接续，没有因此重复生产生成。按app-enhance/SOP、双轴审查与完成前验证执行，禁止单测及合成事件保持。

C01 r2已应用状态之上，C02 r2固定五文件经两轴源码/工具零发现后，apply_candidate.py实际exit0；仅覆盖四份精确前像并新增export_selection_intent.py，不重跑C01。修正暂不可见成员被永久删除、被动fallback持久覆盖选源与完整顺序、其他OEM成员操作删除隐藏声明等路径。外部选择绑定保存key/签名，RESTORED不升级EXPLICIT；真实添加/选择/移除、原严格身份/权限/成员/token/租约/唯一性门保持，无新播放操作或轮询。music_intent有界数字诊断沿既有F10出口，真实新样本0。

原生产生成器仅一次exit0：.work/feature-generation-ydzgy9sj/report.json SHA2485219f80df0e4e657a4284f676870a5a50b3536c2acacdd108dae5f9adcbb0，48源209类；inspect实际exit0，8raw类变化中3规定执行类精确变化，无类增删，其余执行字段方法保持。真实宿主/SDK/API28验证实际exit0：11314host、6270SDK、原五命令全部0，ABI errors与unresolved空，209类严格回读一致且生产未变；DEX67d5c4b38ec6bc4f5789ffd86a8a41029f850371248b75f8c3a2840439e0059e。

实际生成Standards/Spec分别重核1728/1152输入并接收，P1/P2/P3均0。root receive_generated.py重核两轴实际pins并exit0，精确绑定generation/contract/两份接收。finalize_production.py实际exit0，最终完整14734生产输入，本轮仅14输入变化（3Java/2Python/8smali/1metadata），累计250允许路径、14历史保护及三原dirty保持。release-plan只更新生成绑定和对应累计摘要，LF及reviewed=false保持；版本仍V2.0.25，未批准发行。

V226准备工具只作准备范围接收。业务聚合v1被两轴拒绝：root摘要绑定不完整且误读不存在generatedReviewPins。原件与拒绝保留，独占r2仅修为当前完整精确summary及integration.generatedReviewReception；两轴零发现，root接收器实际重核138/45输入exit0。未执行最终业务聚合/材料化/metadata应用/批准/冻结/完整构建。发行prefix仅独占草稿，未把仍开放事项写成已修复。

车1新鲜只读证据属于11月18日V223/吒友0.0.10；设备消失后未重试、未拉到新播放器APK。本轮本地定点枚举仅见旧样本和0.0.9，不能替代0.0.10分析。歌名歌手不符、候选歧义、多个PLAYING/STATE_MISSING及自然冷启动/切源、暂停/滚动/吒友控制/SR真实验收仍开放，不作现场根因或运行通过声明。没有新APK/AEP、设备操作、播放控制、网络取词、单元测试、合成日志、推送或发布。结果docs/media-coldstart-intent-20261119.md；实际集成patches/coldstart-intent-mainline-20261118/INTEGRATION.json。


## 2026-11-19 吒友原歌手与会话歌词正式静态集成

用户继续要求修复并并行推进，root继续唯一生产/metadata/Git/共享日志写者，复用作者及Standards/Spec三名子代理。先只读取得车1实际源端APK与新日志：吒友0.0.13/code13 SHA f6692ab437fca1bc3123d7d31bb1d68966d0db6cc42560d2b98745869820c034，网易6.2.81/code6002081 SHA c8c533e19f4e3f0481bb19feaf1ce71f2f86a08ce715a49213955d3d9f394121。19:05车1实际挂载仍为V223 SHA9352c2815f85b91486dd1335511227e11c1056df12e31eeb6ac457d79f9f0481。原始设备材料留ignored .work，本轮正式集成阶段没有再次设备/播放操作。

沿吒友实际smali证实歌词兼容开关把歌词行写入metadata.ARTIST，原Song.c歌手和整篇LRC另走MediaSession extras。四源最小适配分开原歌手身份头与文档门：actualLong1/三合法state/完整同ID/有界String/双头与metadata观测围栏；LRC额外ready和既有parser门。Browser保留raw对账，仅输出ARTIST副本且同raw/当前合格publication复用；源文档优先、退役旧Request/frame，撤销后同base保持媒体信息、恢复新本地代次；extras仅被动现场重读，显式音源歌词状态。权限/签名/成员/token/lease/播放/命令确认门保持。源V1没有revision/seq/发送时钟，不能证明原子性或未观察ABA；未把它接入严格逐事件协议。

r1被两轴拒绝后修正普通无Identity路径投影语义回归及新增metadata资格读取RuntimeException外逸，旧拒绝保留。r2四源两轴source/tool P1/P2/P3均0，root复核124+33 pins；作者隔离49源211类、11314原host/6270SDK、API28严格回读通过，installedfalse。root实核63作者artifacts，正式apply exit0，只应用四Java精确前像/新增helper。

原生产生成首尝试generate.py session22661 exit1，其子生成器exit2，.work/feature-generation-j12mij_7/report.json SHA75ad325ab7ae5da1a30ad29c5ec015fcf2b6dc03371d1c6151814c37c9a172cb，installedfalse。六实际命令含javap全0，D8 CreateProcess WinError206。root最初口头误称javap失败，随即据命令日志更正为D8；实测argv32814>32767，同类相对原work路径16778。新独占r2 adapter仅更改javap/D8类路径写法并记录执行自身pin，31原assert/require AST与run完整保持；原generator和所有过审工具/首失败证据不改。两轴TOOLS-R2-CHECK接受；root在Spec及自身等价复核后启动，Standards并行完成接收，无发现。

正式generate_r2 session95269 exit0，明确总2attempt/仅1次成功安装生成类。报告.work/feature-generation-e2si7wfg/report.json SHA929781d323a7e20da764a4d6a6747a3d7a8b367eaa1d89bd33faf1aa94e296de，9命令0，49源211类逐字节同隔离r2。inspect_generated_r2 session62816 exit0：14raw/11canonical，2helper新增/0删除，197raw不变；三个Browser旧回调仅synthetic accessor重编号。validate_production_r2 session95118 exit0：11316实际宿主/6270SDK，ABI errors/unresolved空，五命令0，211类API28严格回读一致、生产未变；DEXae9d55a6c6ff6ce514577ac70f5fb8c0130019810da4de653869b235b04dafc5。生产REPORT SHA91cba4e89194f0091fad0a3d80c23a20a71c3e0e45da91570c25e0984044a75d。

两轴实际GENERATED-RECEPTION acceptedtrue且P1/P2/P3均0，Standards ce6043a54bd4509e9966c1f03f703cff773f90de2894eaebc0e9bd66ea1d859b、Spec672d77159943e5e4982e3cf38d727a2a90be08ac45bdc0350910b7080458c5a2；root fresh核103 pins及必需工具/实际报告覆盖后接收。finalize_production_r2 session8554 exit0：14737完整生产输入，本轮仅4Java+14smali+1metadata，252累计允许项/14历史保护/三原无关dirty保持。release-plan只allowedChanges/featureGeneration变化，LF和reviewedfalse保持，版本仍V2.0.25，未批准发行。

网易148固定输入/6对DEX/31参数流与暂停真实窗口调查等共207项由root核后接收。网易源端创建active不补初态、observer无回放、null audioInfo跳过真实发布等静态路径已证，但19:05现场具体因果candidate_not_proven，无安全桌面候选，null/竞争门不放宽。暂停18:20首次隐藏对应sleep/window/root_hidden，同doc12同position在24分56.666秒后重新DRAW，支持该外部窗口保文档，未证明五秒清词或验收OEM/新候选。两故障继续开放，不以调查完成记修复。

本轮未新完整APK/AEP、安装、导入、重启、播放控制、单元测试、合成事件或发布。现车仍V223，新代码运行验收未完成；其他歌名歌手拒绝、候选不唯一、自然冷启动/跨源、暂停/滚动/吒友控件/专辑/SR仍开放或待验，出包条件未满足。已制定12项吒友真实验收矩阵，全部待执行。结果docs/media-neta-session-lyrics-20261119.md；完整静态集成patches/neta-session-lyrics-mainline-20261119/INTEGRATION.json。root继续准备精确文本清单提交，保留全部原失败/拒绝和无关修改。

提交清单准备首次prepare_commit_r2在验证文本编码时exit1，未写manifest或暂存：真实javac中文弃用提示使用CP936。root保留原日志字节和失败工具，新独占r3只对4份明确path+SHA绑定的原javac诊断接受CP936并标记textEncoding，同时补入实际成功生成命令日志；其余文本仍UTF8，所有NUL/私钥/无关项围栏保持，生产无变化。

提交清单prepare_commit_r3再次exit1，未写manifest或暂存：原私钥子串扫描命中prepare_commit.py源码中用于扫描的字节常量，并非检出实际PEM。保留r3，独占r4只改为逐行strip后精确匹配实际PEM头；NUL拒绝、4份固定CP936日志及其他全部范围/编码门保持。工具摘要与差异记COMMIT-PEM-LINE-ADAPTATION.json。用户文档同时移除正式生成与两轴工具接收之间的不准确先后断言。


## 2026-11-20 原厂冷启动补审与吒友官方歌词策略适配静态集成

用户要求查原厂卡片跟随链及吒友官方开源歌词策略，继续授权并行、修复、审查和合入。沿用app-enhance/SOP/smali、系统化调试和完成前验证；root唯一生产/metadata/Git/共享日志写者，复用既有作者及Standards/Spec，未新建应用会话。固定HEAD596b4ec1及14737生产输入；三处原无关dirty按PRESERVATION摘要保全。

原厂审查实际核input/original.apk SHA28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811与原DEX回读，未把增强解包当原厂。确认以前看过source/metadata但未完整交叉追踪本次初始化/legacy偏好恢复/主动连接回灌组合。新C03可达：新selected_key恢复B而旧mCurrentMode恢复A，原连接worker对A发setMediaSource/getMediaInfo，B选择门拒绝异源快照。不能据此认定某车某次根因。选定B方案同时对齐进程投影并将RESTORED/AUTOMATIC连接恢复改成只读快照，真实显式连接行为独立保留；C03候选尚在隔离源审，不记已修复。审查提前发现全局BT/USB/QQ网易repeat同步不能一起受OEM资格阻断，作者保留旧候选并拆分GlobalPlan与OEM Plan；正式host配置还需精确更新四个SHA绑定，不改stub/guards。

吒友官方固定commit4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f（2026-11-19 22:23:31北京时间，README0.0.14），978文件raw SHA/Git blob清单已核；与此前实车0.0.13区分。root receive_audits实际exit0重核1104项原件/官方证据。源码确认原平台/本地同步歌词优先，多源在线fallback、成功复合身份缓存、失败不长期负缓存；桌面消费官方sessionExtras整篇LRC即可复用策略，不移植其模糊评分或覆盖桌面既有预算。原歌手可选/可为空，ready仍可有效；通知栏ARTIST可能是歌词行。

r3两源最小适配：必需头与可选原歌手分离、同ID ready缺歌手可读、双读各项变化独立失格；未知原歌手不拿歌词行搜索。固定首次loading两秒宽限不续期，extras被动且不饿死原观察timer；到期仅下一既有主动观察可沿原资格/预算兜底，保留近一秒轮询余量。ready优先并退休旧请求/帧，明确矛盾ti/ar/length拒绝。r1/r2因重复正则及内层反复分词归一化P2被拒，历史原件保留；r3用等价边界扫描、预编译分隔器和一次归一化解决，不放宽历史身份/版本/匹配/容量保护。

两轴SOURCE/GENERATED已接收且P1/P2/P3均0，最终integrate.py SHA9b375d15097ffd509598c15da9102f4e3193226807fefb184469addb206b45ca；root修正r3收据字段staticStatus/authorStaticAccepted后两审重新锁定工具，INITIAL收据保留。apply session6793实际exit0，仅两Java；generate session97921实际exit0，一次正式安装生成，报告.work/feature-generation-aa2jlx1e/report.json SHA0d7c2e1b4eed5619d920b2c6cbef93f19d62ee12b724028c52e588de7d7123f2。inspect实际exit0，49源/211类逐字节同r3，7raw/3semantic且无增删；四类仅调试行变化。

validate_production session74294实际exit0：11316host/6270SDK、ABI errors/unresolved均空、原五命令均0，211类API28严格回读一致且生产未变，DEX0e9d1e712138b79df435c254f03799e9ba0f2aca116fda04c35b0ec6b9414464。两轴正式PRODUCTION-RECEPTION独立接收，Standards SHA d0fffbd24f35563af8a47f6ba536c4fde43087d1b60736ddad1becc0d2feb3c7，Spec SHA0963b91469de5614a15814f43721d55f8f21ffab98c1d4bc483017f90565d39f，P1/P2/P3全0。finalize session47412实际exit0：完整14737输入，仅两Java+七smali+release-plan变化；252累计允许项/14历史保护/三dirty保持，metadata只allowedChanges与featureGeneration变化且LF保持、reviewed=false。

无单测、合成事件、新完整APK/AEP、安装、重启、播放控制、推送或发布。当前车仍无新代码运行验收，V223历史日志不能验收本次修改。原厂C03实施、自然冷启动/跨源、吒友源文档及控件等真实验收继续推进；网易active/null、多PLAYING、歌名歌手不符/候选不唯一和未捕获暂停五秒清词仍开放，不能写成全部出包条件满足。结果docs/media-oem-neta-compat-20261119.md，正式集成patches/neta-upstream-compat-mainline-20261119/INTEGRATION.json。


## 2026-11-20：C03 原厂恢复冲突修补完成静态集成

承接歌词提交2eb23e0aa1793c684a035aeeeb38e3f3a490fc73。root继续独占生产源码、metadata、共享日志与Git，复用作者和Spec/Standards三现有子代理。原厂证据input/original.apk及DEX回读保持；此次缺陷C03是新selected_key=B和旧last_media_mode=A在冷启动时恢复成不同投影，原连接worker随后请求旧A，B选择门拒绝异源快照。该可达路径不是某车某次现场根因证明。

最终方案B：restoreSelection同项与变更分支都仅对已加入/可用OEM源同步当前进程mCurrentMode；不写偏好、不调setCurrentMode/onPageSelect。新增OemConnectionRecovery绑定stamp/card lease/source/callback/common interface/Binder/连接代次。RESTORED/AUTOMATIC只读getMediaInfo，fresh真实连接上的EXPLICIT才保留原setter；服务先连等待当前card真实恢复+attach，不退回旧A。真实换源、成员撤销、detach/release、disconnect/death/replacement/unbind撤旧plan；Binder已进入调用不可原子撤回，返回再验。GlobalPlan独立保留BT/USB/repeat只读同步，真实main连接经live门先置BT默认0再queue，无额外UI。

首版因丢失原厂BT首查异常默认0被两轴拒绝；正确配置另版保留31143bytes和523CRLF，原错误LF版本及不实声明保留。r2真实生成installed=false/50源221类/9命令0，actual11316+SDK6270 ABI0/0、API28五工具命令0，但strict回读MSM本体五新增方法同PC cond/goto alias不等，故两轴GENERATED拒收。失败报告、DEX、diff全保留，不改比较器。作者r2 finalizer在审查期间发生860717...→147844...→db687...三版漂移，完整原字节/diff/RESTORATION封history，恢复最近Spec原pin；未伪称两轴原pin同时一致，该finalizer未运行。r3先修齐支持路径和硬断言，再独立TOOL-SEAL冻结全部九工具。

r3只有MSM五normal goto引用及其同PC别名变化，50Java/其他2host同r2字节，精确逆变换相等。source seal76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d；candidate configc323940c2989592a32dcb4e1aa780afa5632a21c509925b207f28337a2ec7ecc，严格仅4hash值变化。隔离生成ff0bda0cc90ef3095fa4de9d61c07fd5a73055757b44506f49879207325b34a0，strict224类通过，DEX91129bba9bacd03c5df451022ac07f94a54c311f7ecb9d1fd30c044f5392b24a与r2逐字节相同。VERIFICATION548675367f3f7ea66697154317c151d9c2ebfe977e1be880f72d6c3fbfb12593；raw20/semantic13/new10/removed0，13包括10新helper族及SourceRuntime/$2/CardLease，余7为调试差异；25accessors同名同体无重编号。两轴SOURCE/GENERATED/TOOLS各自独立接收且P1/P2/P3全0。

root正式工具修补并审查了support导入、carriedInventory完整SHA/bytes及before==上一轮FINAL、project-relative pin路径和严格canonical独立重算；apply前强核双轴SOURCE/GENERATED/TOOLS完整pins。apply session53162 exit0精确6file（两Java/三host/4hash配置）；正式generate session50895一次exit0，.work/feature-generation-pyuo0b52/report.json SHA233fc12845ff9fa4611fbd8953fc7dd092a6f67c20ed06e5b64966835a800dd0。inspect exit0，50源221生成类与隔离r3逐字节同，20raw/13semantic/10new。正式validate session15558 exit0，11326actual/SDK6270，ABI errors/unresolved空，五命令0，224严格API28回读一致；DEX与候选逐字节同91129...b24a，REPORT SHAa090b02c1d6ceb4b0517dcd5adc24979ea35e00dcaccaa0ac7f67b5302ba7290。

正式PRODUCTION-RECEPTION双轴acceptedtrue/P1P2P3=0，Standards fdb074e4e2bbbefd1efd9c90f1478f546c22d22673a3a762d4753d565ae5ee8e（1852pins），Spec024a9e810c1cf923fd6d5dae2d5df4b055756723b31a2a2b28e1d7ef3d3b7576（16756pins）。root finalize session37047 exit0：14748完整输入，264累计允许项/14历史保护/三dirty保持；本轮26应用及生成输入+release-plan。MSM原累计前像保持，新增$3/$4叠加保存可信上一发行前像并逐方法/类外摘要绑定。metadata只allowedChanges与featureGeneration变化，reviewed=false，未批准发行。结果patches/oem-coldstart-compat-mainline-20261120/INTEGRATION.json及docs/media-oem-neta-compat-20261119.md。

本轮没有单测、合成媒体事件、新完整APK/AEP、安装、重启、播放控制、推送或发布。当前车端仍无新代码自然冷启动/跨源/歌词运行验收；V223历史现场不验收本次修改。网易active/null/多PLAYING、历史title/artist不符及候选不唯一仍待同次原字段，暂停五秒清词仍无对应现场证明，不能用静态C03修补宣称全部出包条件达成。


## 2026-11-20 V226 本地实车测试包交付

用户授权出包并自行上车实测。整版两轴P1/P2/P3均0，root按仅reviewed false→true批准，冻结提交58bd7f223115c80d0d3d60b2c86810afac954878。唯一完整入口运行一次，构建/最终发行验证/构建后冻结复核均退出0；实际四成品和全部摘要见 docs/media-v226-local-release.md 与 patches/v226-local-release-20261120/FINAL-RECEPTION.json。相邻V225仅classes3.dex和签名变化，原厂资源/Manifest/SO、作者、兼容、VIN模式及三无关修改保持。本次未安装、导入、重启、控制播放、发布、运行单测或合成媒体事件，runtimeVerified=false。自然冷启动、跨源、歌名歌手/吒友歌词、暂停35秒与滚动由用户上车验收，候选不唯一、网易空状态等现场问题继续开放。

## 2026-11-20 车2 11:51:45 网易无歌词现场原因定位

用户提供车2网络ADB地址及11:51:45左右网易无歌词时间，授权连接查询。按app-enhance设备验证和系统化调试只读采集，保存11:45起系统日志、F10、两槽歌词健康/事件、媒体会话及有限包/时间/窗口/音频状态；原始内容仅留ignored `.work/car2-netease-incident-20261120-115704/`。本次实际挂载APK SHA03f8ee3e85e8d4e976519a73529e80eb1cd0712e6e43fe16bd5b268c41e04e2d匹配V226，网易更新版本6.2.81/code6002081；不是沿用此前车1的V223版本结论。

root独占设备及共享记录，两个并行子代理分别还原时间线和核查静态门禁。根因闭环：11:49:15.952和11:50:16.610同flow52请求53/54均在匹配后未取得可用LRC；11:51:20已有真实不同曲目的原厂元信息，flow55–57却均request0。11:51:41.732/46.750无文档夹住报告时间；11:51:51 health为OEM/ready/playing/新鲜样本/backoff/cache miss/document none。HistoricalLyricProvider实例级failures/retryAfter跨Run保留，cache miss后在分配request之前被旧retryAfter拦截。第二次失败mono250384847到11:52:17.637请求64开始mono250505882相隔121035ms，符合120秒退避加每秒轮询；随后实际matched/accepted并有歌词提交/绘制记录。三份相关源码与V226冻结输入SHA一致。

较晚12:00网易active/null快照发生于11:55两次停止和新进程重建后，不倒推为这次11:51:45的原因；11:55 sleep/root_hidden同样晚于现场。两次lyrics_unavailable已过候选匹配，但原响应未保留，不能细分无歌词/未收录/无效LRC等。事件预算抑制和双lane镜像限制保留。具体证据、匿名曲目与修复边界见docs/media-car2-netease-no-lyrics-20261120.md。本次完成查询和定位，未修改实现、重出包或把此项记成已修复；需要按稳定曲目键隔离失败退避并另行验收。没有安装、导入、重启、播放控制、清日志、单元测试、合成事件、提交或推送；三处原无关修改继续保全。

## 2026-11-20 A 失败细类与 3 秒重试复查

用户追问A是否重试、3秒冷却弊端及根源。沿用app-enhance与系统化调试；root独占设备与共享记录，复用静态子代理核查分类和重试边界。历史A确有11:50:16.274自动重试，距11:49:15.952失败60348ms；OEM普通失败路径没有总次数预算，Run及真实样本仍有效时依60/120/240/300秒继续，不套用ExternalLyrics最多两次瞬态重试。

root从既有真实元信息提取A，电脑12:35:29与车2原网络12:40:06–07分别只读查询生产客户端既用music.163.com端点，未携带账号凭据、未送第三方、未控制播放或写设备文件。两网络搜索与取词均HTTP200/业务200，当前唯一合格候选相同且时长差285ms；lrc.lyric逐字相同，410字符、Python口径41行、标准时间戳0。klyric/tlyric空，无其他时间轴字段，nolyric/uncollected未出现。使用V226原LyricDocument.java经JDK17编译，对精确保留换行的真实410字符输入执行parse，实际exit0且acceptedfalse/timedfalse/rows0；早期Windows换行转换副本不是服务原文，不据其451字符计数下结论。

已实证当前兼容缺口：有纯文本但被同步解析契约拒绝，Client将invalid_lrc合并为lyrics_unavailable；Engine提交及Host也依赖时间轴，不能只放宽一次parse。历史53/54原始响应和候选ID未保留，仍不能绝对倒推当时同一细类。正式调查补入根治范围：纯文本独立有界静态结果/缓存，有时间轴继续同步；错误分类细化；内容退避按稳定曲目键隔离，服务整体保护单列；瞬态错误可首次3秒有限重试再渐退。无限3秒快速失败约20次尝试/40HTTP每分钟为估算而非实测/网易限额，对当前无时间轴不能产生同步歌词。

原始元信息、响应、歌词仅留ignored .work/car2-netease-incident-20261120-115704/a-failure-followup；独立报告agent-static/a-failure-followup.md，正式结果docs/media-car2-netease-no-lyrics-20261120.md。当前仅调查与归档，没有生产代码/metadata变更、新包、安装、导入、重启、播放控制、单元测试、合成事件、提交或推送；尚未把纯文本兼容和跨曲退避记为修复完成。

## 2026-11-20 歌词普通渐退、纯文本与双接口补取完成静态接入

用户批准修复，并指定OEM普通失败3/5/8/10/15秒、15秒封顶，成功或真实切歌清次数；随后追加不同播放器接口和多接口尝试，不因单路拒绝宣判整曲失败。沿用app-enhance、系统化排查、并行独立审查及完成前验证；用户已批准的设计不重复询问。root独占生产、metadata和共享docs，复用候选作者与Spec/Standards子代理。工作根E:/muwindown/HozonMultiWindow-app-enhance，HEAD a408675059e501f1da202edaec21b0cd45ce7ce0，V226原冻结声明14748项，三无关dirty按BASELINE摘要保全。原件、reference和旧发行包不作本轮修改目标。

实现按稳定曲目key隔离普通失败，同歌Run重建保留次数、cache/network成功清零；服务等待独立。保持OEM native push、吒友完整session LRC和其他外部会话各自身份及优先级，经验补取只搜索/严格匹配一次，同一catalog ID执行扩展GET→必要时匿名WeAPI，最多两次取词。单路未收录/普通HTTP/业务/格式异常不记整次request_failed；每路优先timed LRC及真实YRC行起点，plain留到备用路线无timed才成功。共用原总截止、取消、内容上界和单worker，不增加timer、不用账号/伪装IP/第三方。429/503/有效Retry-After终止接口链并保留全局服务等待；有效长等待安全饱和，不再24h截断；已取得文字可显示且服务门仍保留。

原strict parser及native window语义保留，新parseHistorical接受有界纯文本，拒损坏/未支持时间轴和XML/HTML。Engine/External历史路径显式接入plain，静态标题“文字歌词·暂无法同步”、有界预览及省略提示，不进入clock/滚动/同步frameDrawn；已提交plain沿原真实暂停/身份门保留，其他撤销/释放保持。ExternalLyrics原15/60秒最多两次瞬态重试预算本轮未改为OEM序列。新reason43–47按准确stage放行，健康导出共享REASONS按Java顺序追加，旧v1/v2仍用REASONS[:34]而非泛放宽。

实际一手复核：官方吒友固定commit4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f已读，真实网易APK另一原生接口鉴权未验证，未盲搬。14:20:23对真实A已严格匹配ID匿名查询两路线，HTTP200/业务200，均410字符文字、0同步LRC/YRC；原文仅ignored .work/lyric-multi-route-real-20261120-wiyxqczf，REPORT SHA8af1962833306e946064051b22eeb895319a73010e53eef616f14d0537bca54a。不能推定全库/全部网易原生接口无同步歌词，更不能倒推历史53/54的原始响应。真实A新parser离线实际exit0：strict=null，historical plain=true/timed=false、37行、index=-1；未输出正文。

最终r3清单MANIFEST-r3.json SHA8ec0481ee1262c2dbec08ec9ae51ea4cef262fbca11bbc4658b8560f640353f3，candidate diff75772892e615c41d8f3f21155b2367ec01bc5119048f165af66408c5263a2148；53Java+1exporter overlay，实际变化9Java+1exporter（含1新helper）。r1三项Spec缺口（plain暂停、XML误认、Retry-After截断）和r2健康共享reason遗漏均修正；最终Spec报告63ef5d2c…d305、Standards0b416b51…509c，未决0。r3全部Java与已验r2摘要相同，仅Python公共枚举一行修正。

隔离生成report .work/feature-generation-67jjertn/report.json SHA6228f3963fa7dd29354abf5c69495f0549c77d80fdbe0e0d7c064937bee7b9cc：51非logger源、224生成类、installed=false/stubInDex=false。实际宿主11326定义+SDK6270 ABI errors/unresolved均0，三命令全0、API28完整224类严格DEX回读相等，DEX0f7ea5c1dfc01b808a44bc28ef3ef80f59a2ffb705ad579a900a5b4b2189c9fa；validation-r2/REPORT SHAcd2ec52083808b04248c4e9bf785597d2cf945782215257d9ee1c23031147b2b。实际JDK17.0.18.8及原pin工具、E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B，全部断言/严格normalizer保留。

旧真实三份音乐日志用r3重放4333事件/236搜索，20输出与原版同输入逐字节相同；两槽1480health行拒绝0，公共reason43..47/+1编码静态对齐。历史输入无新增reason行，不合成新事件。早期临时核对一次AssertionError和一次缺netacontrol导入依赖都保留执行失败，未产生通过收据；补齐原生产依赖路径后完整核对实际exit0，未修改生产判定。最终ignored export-r3-compatibility.json SHA95534b9ca3345a64d86287263255e8a793ebec87ce31c298b9e23d1d5da2b4d4。

root receive_sources.py实际exit0，接收10源码且保存43生成前像，SOURCE-RECEPTION SHAf4668d8b6a8ec51464d93a269fb5614fbaa5e03904010de36067995b9fcbbe66。原Windows等价relative argv适配生成一次正式--install，session64899实际exit0，.work/feature-generation-jvnjhokc/report.json SHAf8c934fc94b7edf032e034a9cb3c1ead61cbcf4a0d4355ed62770a6881489a82，9命令全0、installed=true、224类与已验候选字节完全相同。bind_generation session47332实际exit0：当前14655 decoded完整扫描，相对继承V226声明仅43生成变化/3新；非decoded为9既有源/exporter、release-plan及新增helper。267累计允许项、14历史保护、5既有host覆盖合同通过，原累计可信beforeFile保持，三dirty仍同摘要。

终态收据继承源码接收时metadataUnchanged=true易造成误解，root保存完整原文和bind脚本至history/receipt-metadata-clarification，精确改3个收据字段及脚本两行输出字段：源码接收时metadata未变，最终仅release-plan变。RECEIPT-METADATA-CORRECTION SHA5e5e0b97c1268a127ffa0f4fad193c313ec81a1501984feca94d4f1f7726d389，未改断言/生产、未重复全树扫描。最终INTEGRATION-RECEPTION SHAa313bb17d482f25fcfc92734498fcce598b2378b5652036770bd4d2a887031b7；PRODUCTION-SCOPE SHA99c771df520f1dc3db4a2814551a61a280e3cad6196e875fe6781337c14e6516。release-plan SHA0cc0fc634503a1de7b10481489269b2f3ff903bd5926a299ee54504be9c063b8，仅allowedChanges/featureGeneration/reviewed三键变化，reviewed=false，版本和发行描述不升级。

最终生产接收已由Spec/Standards独立定向核对源、224生成类和累计前像，未决问题0；不重复root完整decoded扫描。review-production-spec.md SHAa92c7b7e59b1c7a6cfcd77094706bab79973f58bdff2fae5ecd14a5d37e6931c，review-production-standards.md SHAd9d854b2c8a818fca1d7f2718b5e6fefbb3052edbc95bb03f7148f430c0f4fa6；两轴实际核267累计项及41个既有smali可信前像，明确区分静态和设备证据。共享调查docs/media-car2-netease-no-lyrics-20261120.md和实施计划已同步。当前状态为integrated_static_verified_not_released：未构建新APK/AEP、未安装/导入/重启/控制播放、未运行单元测试或合成媒体事件、未提交/推送/发布。新包的渐退、A→B、晚到取消、多接口收益、文字布局/暂停及各源原生输出待真实运行验收，不能称两车全部故障已根治。

## 2026-11-20 V2.0.27 本地实车测试包已交付

用户明确授权“出包吧”。沿 app-enhance SOP 执行既有唯一完整入口，没有新增出包流程。发行 `multiwindow-05.33.33-20261120-155941598`，产品 V1.3.1、增强 V2.0.27、哪吒 L/EP32、系统05.33.33。HEAD `a408675059e501f1da202edaec21b0cd45ce7ce0` 上的未提交工作区输入逐项冻结，不称新冻结提交；无 Git 提交/推送。V226 历史描述完整保留，Spec/Standards 发行增量审查 findings=[]，批准仅将 reviewed false 改 true，批准计划SHA0100c35675db158b42b19eef576b4a5d7b07adb154bca492832c2027f5e7a0a4。

冻结14752输入/49证据、51非logger源/224类/267累计允许项，capture session41460 exit0、precheck73051 exit0，FREEZE SHA51c73c1aa9be63a3eaf1982bb65380a0c93bb96d4c0e1e2bc4e817f1c166634a。唯一入口 scripts/build_release.py 本轮运行一次，session76797最终exit0，entry-result build/finalVerification/exit均0，16:30:36.980+08:00终态。审计 .work/release-20261120T155834790；实际工具Python3.13.14、Microsoft JDK17.0.18+8、Android build-tools36.1.0、apktool2.12.1，完整路径/命令保存在tool-versions.json及invocation.json。输入复核session94765 exit0，历史out、宿主、原件和三处无关dirty保持。

最终签名APK重提取11330类（5503/772/5055）、功能类224、static errors0、9原厂SO不变；六构建检查apktool/signature/zipalign16K/finalApkRuntime/aepCreateSelfCheck/aepStructure通过。AEP create header/payload/apkSignature true、envelope false；独立structure exit0，header/loaderSchema true，payload/envelope/apkSignature按该范围为false。未执行full信封解密。final-verification SHA5743ee275d51abd40c39cab683e91645ac5aa419aca6ac0fe7f17bf7af080db8。

与V226上一实际本地包比对3111条ZIP中3107内容不变，仅classes3.dex及三签名记录变化，0增删；Manifest/资源/assets/SO相同。ADJACENT-COMPARISON SHA7dc11c25e7e29d8da306d2eb9eee0ada5399a2641a1ed0fbe3df7da29b1c805c。首次临时读取父进程尚未生成的build-result失败，待真实文件出现后比对exit0，未重复构建或削弱检查。交付检查一次把FREEZE输入map误作list切片而退出，之后按map计数完成核对；只读失误未修改生产或成品。

APK out/multiwindow-05.33.33-20261120-155941598.apk：207448070字节，SHAab2d51a10a2e031d05754b2435bd8b29f8d52c1dff582698e4cf383df7856f96。AEP out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1120-1559.aep：207473119字节，SHA790ae81f3782fa8f7f1ea6e86de40dd887470328d6eba0872d1dc2b0a190c933。构建记录2179320字节/SHA303aacf295ef065e001f7d3846bd41ba1e260194abf91bbb76112145b0e24717；AEP结果1228字节/SHAa5456f7c99dc392646ad6999e34c2f354d8c3087944a0d5f9b627eff524505f0。最终接收patches/v227-local-release-20261120/FINAL-RECEPTION.json SHAd8cdd8c5eb854469d39eee20349073ce741a3f3b3691aadd28a56c11d77ce298；交付docs/media-v227-local-release.md，实车步骤docs/media-v227-vehicle-acceptance.md。

本包包含OEM 3/5/8/10/15秒渐退与跨曲隔离、源端优先和同候选双接口补取、有效纯文本缓存/静态预览；保留实际服务等待、身份、候选唯一性及取消。冷启动和吒友适配沿用V226。没有安装/导入/ADB/重启/播放控制、单元测试、合成事件或发布，installed/published/vehicleTested/runtimeVerified均false。既有偶发元信息/多音源/空会话/冷启动及新歌词策略现场效果按新包实车验收，不以出包根治结案。


## 2026-11-20 两车新现场与车2暂停凭据完成静态集成

用户授权两车只读日志排查，纠正车1新窗口为18:24启动后曾跟随、切歌后卡片播放状态失同步、18:29点击恢复。沿app-enhance、系统化调试、双轴审查及完成前核对；root唯一生产/metadata/Git/共享日志写者，复用两位独审。车端仍为V227，原始日志仅ignored目录；未截图、清日志、播放控制、改设置、安装、导入或重启。

车2根因闭环：17:01:50真实source8 OEM通知false/newState0，旧McLyricEngine对全部源要求newState2，漏建暂停凭据，5005ms后5秒新鲜度门撤词。原厂仅5/6/9/10用新状态枚举，其余含8用isPlaying。唯一Java按原厂分组，冻结并复核newState；r2拒绝已知正时长position>=duration终点，保留真实Packet/成功回放、源/曲目/时长/位置/ingress/selection/host/attached及5秒门，无新增保留到期时间。Java SHA e5da0da6db9c591bcad14e42004dd8b0e1af44991017ccda71b64c5dd04921a7。

r2候选两轴无P1/P2；真实SDK/Javac/D8、11329宿主+6270SDK核对，ABI errors/unresolved空；224类API28汇编及严格DEX回读相同，三验证命令0。validation-r2 REPORT SHA159b6151d9fcab52117934d919c3a549d0a58cd5c7bf3b35a80c12b5f78245ce，DEX cf342f2690d9045fa818ae08910525cf201304cb0bfd9b0ad508166d4ab95150。源码接收session72379 exit0，先完整核14752冻结输入及53Java和三dirty，保存准备收据、原子reviewed=false，再接收唯一Java。formal session9986 exit0，物理E .work/feature-generation-7omtr2ay/report.json SHAc9f469436488a3fafd1c8f83a1d1186197666f881da06d983035264c9513ad6d，九命令0，installed=true表示本地生成安装，224类与已验候选同字节。

bind session19030 exit0：14655完整decoded、仅6生成类变化；267累计允许项/14历史保护/5host overlay合同通过，三dirty摘要保持。最终INTEGRATION-RECEPTION SHAc29546a62562eb895a2e2e9d281a91fee8efbad637934f86f100083903284c96，release-plan SHAb88cc3c160eee1fb01a4df5be099ef73db9e3b475f33c205ce71fba072a75b91，仅允许摘要/生成绑定/撤销批准变化，reviewed=false，版本描述未升级。root定向验证session51574 exit0；两轴最终生产接收无新增P1/P2，Spec SHA33655c222eb4413160124c3d55219b57018b7138b5e293aeedff23821c1ec3d3，Standards SHA04eeaf7542cea34b02c955f892ecf6617ca01f08875b04b745c17ea025610a8f。

车1新证据12个只读采集全0，原始位置C:/Users/W/.codex/workspaces/media-dualcar-20261120-1756/evidence-1824/car1。18:24:18–21已绑定，18:24:37首次切歌拒绝具体state未保存；18:24:40网易uid10028 null进入全局扫描撤自动route，18:24:45已有playing1仍被未知门拒绝。18:26 session destroyed/包变更较晚。18:29:18真实handleClick→open使RESTORED变EXPLICIT并重连恢复；handoff/session_missing也可指proof失格。不得套17:30未绑定结论或绕未知/多PLAYING/身份/token/lease门，车1未修复。用户明确要求后创建独立调查修复会话01a1f8ae-7822-7070-a1a7-ccacc6d9c622，只写其独占候选，不并发生产。

E盘独立清理会话01a1f87b-0248-7af2-a9a2-9269b83c2edb继续；首批释放2484145800字节，后续副本去重，本轮读取空闲5397106688字节。工程未搬迁，正式生成仍物理E；已有C原始日志/候选junction目标保留，release_contract拒绝junction规则未放宽。结果docs/media-dualcar-field-20261120.md，证据patches/media-dualcar-field-20261120-1756。未运行单元测试、合成事件、新APK/AEP、提交、推送或发布；车2仅静态接入完成，尚未上车，车1仍调查开放，不宣称两车已修复。


## 2026-11-20 V2.0.28 本地实车测试包接收完成

用户授权“能出包吗？”。V228发行双轴findings=[]，reviewed批准、14752输入/51证据冻结前检0，唯一scripts/build_release.py实际一次（外层session18851）。buildId multiwindow-05.33.33-20261120-213349608，build阶段0；首次final/entry1，原audit .work/release-20261120T210009846保留。Java RuntimeDex读取classes2.dex时native direct分配2043008B OOM，独立PowerShell亦OutOfMemory；只读测得WindowsavailableCommit约424MB。用户关闭应用后约2.35GB。经恢复及接收器双轴审查0项，仅在.work/reverify-v228-memory-20261120T225638427870续验同四成品，driver SHA4da8c6090455b2b22b695046be8da3d19e1deab1bd7786b64cb452e0dab077f7，session10751 actual0；前冻/原完整verify/后冻0/0/0，原verify/Java512m参数不变，未重build/签名，旧失败audit完整文件摘要与out保持。原0/1/1没有改写成功，恢复单独final0/entry0。

最终三DEX11330类（5503/772/5055），224功能类、静态errors=[]；9原厂SO、运行库、签名、16KB对齐通过。AEPcreate payload/apkSignature true/envelope false；独立structure0、header/schema true、payload/envelope/apkSignature false；未full信封解密。final-verification SHA6e61d466dadbc46c6d8a76b388180974e1ce10dc3c5f7c5091b518d21dffbd7a。root receive_artifacts.py actual0，紧邻V227 ZIP 3111条/3107不变，只有classes3.dex+3签名、无增删，decoded精确6车2生成类变化。最终接收SHAfae85695c4194ebfab314ccdb29a1d10d53a05127e61986d2a386395580f179d；四成品摘要见docs/media-v228-local-release.md。APK957a5f366b02e4d352d9dbd6dc36c598161aa0189d59397e69e3146d0d9eb850/207448070B；AEPd761346c3e5db99516df3da909022dda875615229f4466f5a48595345743deea/207474193B。

本包只含车2source8等分源真实暂停凭据修补，已知结束位置不建暂停凭据；未改保留到期规则，35秒仅验收观察。车1卡片失跟随尚未修复。用户在续验期间从独立车1会话授权交接诊断候选，要求当前任务完成后再集成合包；V228冻结/出包输入未受其影响，待此接收后按精确diff融合。HEAD仍a408675059e501f1da202edaec21b0cd45ce7ce0，无新提交/推送/部署/设备控制/单元测试/合成事件，runtimeVerified=false。


## 2026-11-21 V2.0.29 车1诊断合包完成交付

用户授权“交接给主线，让他完成手里现在的任务后进行合包。”，V228接收完成后继续处理。车1候选d封存1468项及V22814752冻结输入核对通过，仅精确融合7Java（含新helper）与独立playback_follow_export.py。候选/集成工具/最终发行均双轴findings=[]。接收工具补齐候选diff/CHANGES及八项after漂移绑定；首次git apply因repo根为E:/muwindown而在工程子目录跳过全部路径，after断言拦住，八源仍before，reviewed仅撤销已精确恢复，原失败与前像归档source-apply-attempt1；修正git_root及--directory后重审并精确接收0。未多跑完整builder。

正式generation .work/feature-generation-xpsm4hwh/report.json SHAeec1234d0b186bade72cedd192e189da1eda9ad83bbf3b5edae94e0ab82b7354，九命令0，52非logger源/229类与候选同字节。实际宿主11334/SDK6270 ABI及API28汇编/严格DEX回读三命令0，无差异；formal validation SHA f86998bb5f57fb885d242e9de004f70fd1217662a1be669c4bb65f3468f811f1。bind0，14660decoded/43变更/272累计合同/14历史保护/5overlay，INTEGRATION SHA81d2b633ee9dfc4071e3a35356b1342d0055cf2ca58d4f06f7bf919557287cf9。车2McLyricEngine SHAe5da0da6db9c591bcad14e42004dd8b0e1af44991017ccda71b64c5dd04921a7保持。

V229仅增加发行说明和enhancementRevision，V228历史描述完整保留；产品V1.3.1、作者/增强身份/VIN/车型系统兼容保持。reviewed批准后plan SHA901aad50c9ae2c4dad04f2952ce651b807a4f2dccd612ff48d4dc1c785d6e145。冻结14759输入/76证据，SHA b9e8880a8355c9301dabb44b9ca8a5f2ca9dea387b99d7cb37357fe6440ad690。完整入口scripts/build_release.py本轮实际一次，外层session75610；multiwindow-05.33.33-20261121-002804813，审计.work/release-20261121T002645410。build/final/entry0，前后冻结0，接收0；旧会话进程已结束，保留终态文件确认，无重建或重签。工程与构建仍物理E盘。

最终APK11335类（5503/772/5060）、229功能类、静态errors=[]；9原厂SO、运行库、签名、16KB对齐通过。AEP create载荷/签名通过，独立structure头部/schema通过；未full信封解密。final-verification SHA7ff66e115742ad7157fb79e6e3d968a2c984cabf151de81d04adf3ef491ed730。紧邻V228共3111ZIP/3107内容不变，仅classes3.dex及三签名，0增删，decoded精确43项；比较SHAab8eef4ebfd33b47a0e30ea2d4d3554c3c955de14cd3d0ccdf8d5c699570ccc6。FINAL-RECEPTION SHA59986b3a142ec8b98b681be39919e89484264990902353923072897a6cf021fd，交付前四成品与全部接收evidence摘要/大小重新核对通过。

APK207464454B/SHA9932cb1219f720f6c11938b6e936cf8f0cec0a5b7fda8699b101da0f3db92066；AEP207491532B/SHA0fa06b1a53a55e7a90241d969a33182d4393265babdd993d94332ed06d091352，文件out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1121-0028.aep。构建记录2180172B/SHA26daba7ad9bdb6a1872448b0f5fb44b60c666f6943f33d65991006d1ec96d2d2；AEP结果1228B/SHA451998b8320addd7237856210b602134f2d8a1dfdf031f7aa4cac22f6a706818。交付docs/media-v229-local-release.md，验收docs/media-v229-vehicle-acceptance.md。

本包车1仅v11真实播放跟随链路诊断，不称根因定位/修复，卡片调用返回不证明绘制，日志预算/队列/I/O可能缺行。车2暂停修补保留，实际效果仍待实车。HEAD仍a408675059e501f1da202edaec21b0cd45ce7ce0；无新提交、推送、安装、导入、重启、播放控制、单元测试、合成事件或发布，runtimeVerified=false。


## 2026-11-21 V2.0.30 日志锁阻塞修补本地包接收

用户授权“按你的建议推进吧”，按已批准设计修改源码、生成和本地打包；不安装/导入、ADB、重启/播放/车机控制，不新增或运行单元测试、不提交/推送/发布。复用V229静态审计和人工拷回完整trace的既有最小解析，不重复大规模扫描。2026-11-21 12:30:24附近ADAS 834.466ms、主线程623.541ms的RoadTestLog类锁等待是已证实阻塞贡献，未将它等同全部SR/Unity卡顿根因。

RoadTestLog业务入口改为tryLock有界入队，128项/字符串保守预算1MiB/每进程256项每秒；单一后台RoadLogWriter独占路径检查、跨进程tryLock、原两卷10MB轮转和追加。原结构化信封保留，perf_health约5秒一次累计指标，含丢失/失败/截断、后台写阶段、SR callback/prepared/worker完整finally/桥返回、NNP/Pilot状态通知边界。细指标默认开，仅Java接口预留，无新增用户开关。异步不保证落盘，桥返回不证明Unity消费或上屏。

独审/root/perf_review发现并修复P2嵌套worker上下文，改固定4层owner栈并在完整finally恢复；另修复接收器只重算未绑定旧验包摘要的P2，四成品现逐项与build/final路径、大小和SHA绑定。最终REVIEW findings=[]、approvedForLocalBuild=true。日志最终复现.work/logging-generation-yuw2dbfn，5类逐字节一致，闭包为空；功能.work/feature-generation-dxj2s91q/report.json SHA17880964805d9819521b82274eeb28c6035fb6ebd9babf3791b071e943d34c74，52源/229类、九命令0，无stub入DEX/未解析/静态错误。生成适配保留原断言。初次功能生成因两个宿主冻结摘要过旧被拦，刷新精确宿主绑定后成功，原失败日志保留。

集成精确8项decoded差异（logger3、NavCollector2、宿主3），累计273项允许修改，旧Nov6基线、beforeFile及14历史保护保持。112条原像中13条有持久前像，99条仍与生产同摘要/大小，清理前经独审确认。唯一完整scripts/build_release.py本轮一次，外层session76918退出0；构建multiwindow-05.33.33-20261121-150920717，审计.work/release-20261121T150843075，build/final/entry均0。冻结14759输入，前后内容一致，FREEZE SHAab1663ef91481f854caf906c036b97ba20977d2936448569fe135c9adbe7d512。最终11335类、229功能类/5日志类、静态引用、签名、16KiB对齐、运行库/原厂SO、AEP创建自检与独立structure通过，未做full信封解密。最终核验SHAe1c93fd3dc59b6c3a22f8158daeb2ee02ed85e8509765cf2fd905d1fdf09f552。

与紧邻V229 APK共3111项无增删，3106项内容不变，仅classes2.dex、classes3.dex及三签名改变；decoded精确8项，Manifest/资源/assets/native内容不变。正式接收patches/performance-v230-20261121/FINAL-RECEPTION.json SHA7919eb7e2086083828136c2daae6784e3597ec4d619ababf72f3c43c71397be5。APK207480838B/SHA998cbcfb511d38f2986598f82a3c25b3e4e978e8d9fa01c253a312a4cf2bc1b8；AEP207508776B/SHA7f66ae3c98c1aea653608b81d033cff909193d1249da77aa6cde082f100f691f，out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1121-1509.aep。作者/增强身份/VIN模式/兼容条件连续，产品仍V1.3.1。

交付docs/performance-v230-local-release.md，复验docs/performance-v230-vehicle-acceptance.md。两文诊断语义经独审，无实质事实问题；现场需原始两卷日志和准确异常时间线，必要时补同一时段线程/I/O/GC/帧trace与丢失统计。P99目标、慢盘/多进程/生命周期、开销与卡顿改善均未实测，runtimeVerified=false、deviceOperations=0、unitTestsRun=false、published=false。收尾留存清理另记实际回执，不以计划冒充已删。

16:09:44滚动留存主体清理实际完成，session97918退出0；精确69目标/51,307文件/逻辑12,382,455,220B，34保护文件SHA不变。V227–V230四成功批16正式件保留；额外保留活动Nov6基线四件、24明确pins、活动日志/功能生成证据、源码/前像和当前trace及分析，历史小JSON仅作来源。RETENTION-RESULT SHA8d1b2bdf0de1b6e53f467148b23706323b642844bf8c3abcfec5b662fc1de5dc；PLAN SHA4939738a4100ce06add37f4a60c6fc4bdcc65c7486a7c12d38ca9a95cf664586；HARDLINKS SHA635f7a3a792a5a1a6bf53ed51cc14ff248396ffe288a213eb8192dfecbb3ed5b。196大文件/二进制NTFS身份核对，40件多链接；E可用17,653,293,056→21,652,418,560B，净增3,999,125,504B约4.00GB，仅观察值，不将逻辑量等同物理回收。

末尾补充删除一次性.work/perf-log-fix-20261121/cleanup.ps1命令被自动审批拒绝，原因仅“blocked by policy”，未执行、未绕过；该小型脚本SHA1555f30a4b3b5b9bf278fd43f8f8ab534639ac617e0af3df967246e05282b3c9及stdout/stderr作为剩余项保留。主体69项目标已删且验证通过。用户追问已说明：新版目录仅有限应用诊断，异常后记时间/拷目录先分析，不必为已有应用日志重现或跑命令；有系统证据缺口才提前采trace并复现，无法事后恢复未采系统细节。原车机trace路径/data/misc/perfetto-traces/car2-sr-20261121-122606.perfetto-trace已由上一会话命令核实；ZIP仅该trace不含应用日志。

## 2026-11-22 V2.0.31 诊断增强包本地验收

主线仅调度、审查和验收；资源与D1由独立会话实现、统一集成。最终集成独审通过，主线重算33份固定材料无差异，最终283项清单和238功能类正式生成绑定接受。用户要求后续任务新开独立会话，故旧集成和独审结束后，新开“正式构建与验包”01a1fec8-e86c-7240-855a-c73adbb824e0为唯一出包执行者。仅reviewed false→true，plan由7e3aff08491678f57284e1924bdfd46b381e590c2ca6ec7a23b845333f9dc6ca变f3cb7ba02e75991deb7995192aa236d672698f2fcbea0dc24b6e958929ca6890；主线已实核唯一字节替换。作者、VIN模式、稳定增强ID、兼容条件及Nov6 previousRecord保持。

唯一原完整入口scripts/build_release.py，构建multiwindow-05.33.33-20261121-235850021，审计.work/release-20261121T235747345。11月21日23:58开始，11月22日00:44:17总入口结束；build/final/entry均0，无重建、重签或放宽断言。最终全部三个DEX共11344类、238功能类、5日志类，静态errors=[]；9原厂SO、运行库、签名、16KiB、身份兼容和历史保护通过。输入与protectedHashes经原入口前后及最终验证核对不变。AEP创建自检与独立structure通过，未full信封解密、未实车。最终验证SHA eb7aae4413efc7c623bec0ad4cf00e61e6b8654cc12657795727836e0cf555fc。

APK out/multiwindow-05.33.33-20261121-235850021.apk，207497222B，SHA a2a277039c596ae554d10ea5d03f46ba781f124b71c22e5912efbe113f3dab60；AEP out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1121-2358.aep，207526486B，SHA ef9b9ded6dcdc03f2ff111ae0920710ceb171de665203fc62db6b8eb6bc38e08。主线独立重算两件摘要吻合；record SHA02a25b70db39582c026b52da0240341a48f8e3146e234ba40ed65607b294f9f7、AEP结果SHA9c8a969ef7ebbac6a595c4b7535684db9d173271f419ca5d83adc48e48b653b5由同次最终报告绑定。主线独立逐项比较相邻V230签名APK：3111 ZIP条目无增删，仅classes2.dex、classes3.dex及三签名条目改变，资源、Manifest、assets及native等其余载荷SHA相同。

本包仅增加D1同一次切源的关联观察与低频CPU/内存诊断。原厂数字源ID与新增应用包身份不是同一体系，不能据此声称新增应用没有ID；现有现场证据尚不能确定18:08:50/18:09:15等故障的首个断点。D1不改选源、pending、身份门或提交策略；C1另立。资源复用原RoadLogWriter，基本样本30秒、PSS正常60秒，慢/失败后120秒再恢复60秒，无新线程或强制GC但有采样成本。F10由两卷增至三卷，各10000000B，原目录和旧固定名保护保持，不承诺目录总量或留存分钟数。自动切源、卡顿和泄漏未称修复；下一次自然使用日志与采样/队列成本、SR/ADAS/封面/桌面表现仍待实车。

主线接收记录E:/muwindown/.work/mainline-20261121-media/V231-MAINLINE-RECEPTION.json。出包会话还有一条主线追加的可省略只读进程监控待平台审批，已要求跳过并告知用户可取消；它未阻止后台原完整入口成功。未伪称该会话已结束或已收到作者最终交接。用户确认界面完全访问且已批前次申请，实际工具仍曾触发沙箱门禁；未修改ACL或绕过权限。未运行单测、合成事件、设备/安装/导入/重启/播放控制、提交、推送或发布；本次构建中间证据保留，未把计划清理写成已执行。


## 2026-11-22 V2.0.32 单属性转角诊断：发行准备完成，待主线批准

本会话为唯一生产融合及构建执行者，用户授权车1单属性转角诊断本地测试包。先保存隔离检查点 E:/muwindown/.work/sr-steering-formal-release-20261122/；14898份前像、14669个decoded输入和82个out文件摘要固定。原dirty、作者/增强身份、VIN模式、产品V1.3.1、车型/OEM和V2.0.31回退产物保持。未合入六卷、灯/双闪、色带或媒体修补，未清理历史。

接收完整MERGE.patch SHA cf1189b51fe11b8c75af9e84b3c68a77a8c7ce1d1f1482cef3a87f10dec87c1a；SUMMARY SHA 29a04fb8748d6d435c656187be56a1e9963e34bd371e68b508789a0d1d3cc4fd及限频复审SHA 1917827cee5208f37ea728504f85c58de980cecbcfd15d59d53991a63236b44b逐项核对。原生产前像与164项候选基线吻合，只应用完整9文件补丁，没有连续应用窄补丁或安装候选DEX。先精确撤销旧reviewed，再正式重生成。

正式生成 .work/feature-generation-gl0h4glc/report.json，SHA 2d95a072ba55c31ed8be0fac03ff279f83fcbb63543c8e3e7a0c21ad06c5d5b4；54源、245类、九命令0，installed=true、inputsUnchanged=true、stubInDex=false、闭包及静态错误为空。生成器字节及全部断言保持，Windows只缩短同cwd下绝对文件参数，真实argv/退出码/起止时间见GENERATION.json；245个安装smali逐字节与已审候选一致。

相对V2.0.31实际decoded差异10项；累计允许291项，可信Nov6 previousRecord、历史beforeFile/保护与资源允许项保持。新增宿主前像按Nov6实际SHA固定。现plan SHA b390ba1e262329b0fc7d65d7b4be8b27a9886f973023df2113c9b9dd501b1f23，reviewed=false；元数据仅新增V2.0.32诊断说明，前版说明完整保留。check_changes/check_historical_hosts/check_feature_generation/verify_versions及实际完整宿主静态检查通过，INPUT-FREEZE.json与APPROVAL-READY.md供主线核查。

本条是发行准备记录，不是出包成功。项目要求协调者审核新计划，因此暂停等待主线放行；旧V2.0.31批准不继承。完整scripts/build_release.py尚未运行，没有本轮新APK/AEP、签名、最终全部DEX或独立AEP structure结果。未运行单测、合成车辆数据、安装、连车、导入、发布、提交或外发消息。真实属性值、单位/方向/时钟语义、启停/重连/旧Binder时序、单在途及读写成本仍待实车。


## 2026-11-22 V2.0.32 单属性转角诊断：本地验包与接收完成

唯一正式入口一次，18:43:02启动，buildId multiwindow-05.33.33-20261122-184348825。构建/签名/AEP生成退出0，初次final/entry/outer均1：Java在历史基线classes.dex解析时native malloc 32744B失败，原audit .work/release-20261122T184302772及崩溃证据保留。没有重构建或重签，也没有将初次失败改写为成功。

主线审核放行同成品恢复驱动SHA 85d439e0f9fcc321949e5f3787a9b522278e252c17e51f74e7d4e06525004bc3及接收器SHA 4ebafcb51145702bf028b7fda5aef2fda755ca16d626e9539f59e8c6f9061e1a。首次资源门禁不达，未调用恢复；用户关闭闲置应用后，22:24只读实测提交2.14GiB通过，调用一次恢复驱动。22:37:51新建.work/reverify-v232-memory-20261122T223751774034，前冻0、完整验包0、后冻0、恢复入口0，23:24:38完成；原27778文件失败审计树与同四成品保持。原验包器、断言与Java512m选项未改。

最终签名APK三DEX共11351类（5503/772/5076）、245功能类、5日志类、静态错误0；运行库、入口、签名、16KiB对齐、9个原厂SO、身份与兼容检查通过。AEP生成自检载荷/签名通过；独立structure头部/schema通过，按该模式不核验载荷/信封/签名；未执行full信封解密。与相邻V231对照：3111 ZIP条目，3106相同，仅classes2.dex/classes3.dex及三签名条目改变，无增删/其他载荷变化；decoded精确10项。15203冻结项、14781原保护摘要、82历史out及V231回退保持，累计291允许项。

APK out/multiwindow-05.33.33-20261122-184348825.apk，207513606B，SHA 3e6cc86d1a861521639dae0edfb86ed7dd28d872438d5ac0eec80ea9b4a19a3d；AEP out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1122-1843.aep，207543562B，SHA 90d8aacc8c7af29078f7820279fb21021baab17c50fad5c791bf5591fdbc5ed7。产品V1.3.1/增强V2.0.32、Pan作者资料、稳定增强ID/VIN模式及车型/OEM不变。两份同批JSON摘要及实际命令/阶段时间见隔离检查点FINAL-RECEPTION.json与BUILD-HANDOFF.md。正式接收23:32:30通过，FINAL-RECEPTION SHA 3c7850e1b41c7e8e3569108f249af1087eb7b3714714947e5c6f5dd1f8ddde32。构建及内置检查779.781秒，完整续验器2092.202秒，恢复含前后保护2807.041秒；初始前检及正式接收另计，不把等待审核/资源时间计为构建。

仅HZ_STEERING_ANGLE_STATUS单属性诊断；未融合六卷、灯/双闪、色带或媒体候选。属性单位/方向/零点/源时钟、权限/配置、启停/重连/旧Binder时序、单在途和writer成本待实车。未连车、安装、导入、发布、提交、运行单测、合成车辆数据或清理历史；runtimeVerified=false。工作日志本条在冻结和正式接收完成后追加，前像留存，不回改原封印。


## 2026-11-23 V2.0.33 正式合包准备（待主线审核）

本批唯一生产 writer 按主线授权严格核验并应用媒体补丁 500464b3c22b31aa70edb324e8c10fedca91b031069052ca76c5adca14c23bef 与生成器补丁 26ab58f5b6faf7d60bb6d26d0e90b05802b16314bf2be710e5c86affbd213752；37项绑定检查通过，298份前像封存于 ../.work/car1-media-v233-formal-release-20261123/before。两Java、两宿主及生成器候选逐字节匹配，宿主原行尾保留；配置仅改既有manager两处宿主摘要，生成范围、81宿主库存、桩源码与ABI保持。

共享构建锁/资源门通过，一次正式固定Python regenerate_features.py --config metadata/feature-generation.json --install，真实exit=0；report=.work/feature-generation-l9abqkud/report.json，SHA=8b12e7b10de2704f1d98f84924e394ff07732eac4fa0d6fc27b91f5dd3b41689。54 Java/252生成类，9命令全部exit0；逻辑/实际argv及@file摘要保存。252生成/安装/已接收compile4对应smali逐字节一致，未复制隔离DEX。生成静态1702方法、集成静态2152方法，0错误；88条外部继承成员提示无新增，非ART/设备证明。

相邻V232输入逐文件匹配封前像；本批29项媒体smali差异（27生成类与2宿主，其中7新增生成类），仅manager两方法与Stub onTransact方法变更，方法外骨架不变。累计previousRecord继续20261106-185723972，白名单291→299项，原历史宿主前像和2资源ZIP许可保持；新增Stub累计前像已核实与基线记录一致。86件历史out的SHA/大小/mtime全部不变。产品V1.3.1、增强V2.0.33、EP32/VIN，metadata仅description追加当前说明并完整保留历史。

辅助集成预检首次exit1（宿主摘要双引用）与计划预检首次exit1（辅助脚本硬编码方法描述符不符）均在相应写入前停止；真实原因与修正已落盘，无生成/编译重跑、无放宽门禁。检查点exit0、集成exit0、计划准备exit0、预构建核验exit0。

新计划reviewed=false，SHA=d171d39430e6c44d71e668c91b08d7a80389a9a491739b79caf6278616dbae72；主线批准后仅false→true的预期SHA=0c1c85582ff152e785657bf26e19c65e2eecf2f30832323a38d3bdcc81986e8a。APPROVAL-READY.md与FREEZE.json在独占目录；本阶段未执行完整build_release、设备、安装、发布、提交、单测、合成车数或历史清理。运行中跟随与实车效果分开记录，启动/唤醒不宣称已修，远端首入前乱序边界保留。


## 2026-11-23 V2.0.33 本地正式成品接收

主线对精确计划放行后，837冻结文件/14683 decoded/86历史out复核通过；新鲜资源提交17,467,109,376B、物理4,746,207,232B、磁盘14,470,385,664B、零Java且共享锁可用。仅reviewed false→true，实际SHA=0c1c85582ff152e785657bf26e19c65e2eecf2f30832323a38d3bdcc81986e8a。

原唯一 scripts/build_release.py --plan metadata/release-plan.json 调用一次；build-id=multiwindow-05.33.33-20261123-134035261，audit=.work/release-20261123T134002771。buildExitCode=0，finalVerificationExitCode=0，原入口exit=0。保留完整日志及各阶段退出码，JVM进程参数采样保存在独占目录java-process-observations.ndjson；短命进程可能先退出造成空参数，原工具版本/阶段日志为补充。没有重建、重签、跳门或替代完整入口。

最终签名APK全DEX、静态、原厂SO、资源精确许可、签名/证书/运行库/16KiB对齐、作者/兼容/VIN连续及AEP create自检/独立structure均通过。新增相邻V232全DEX同工具提取及同规范化比较通过：7新增类、16原类执行/结构差异均在29项媒体授权内，其他非媒体内容不变；非DEX非签名ZIP差异0，全部29目标类与最终APK一致。启动/唤醒及车辆显示结果不由本地成品证明。

- multiwindow-05.33.33-20261123-134035261.apk: SHA256 02fe76d867dcbebc131c587ce30f74c599c1f6e9450c34273ef016ffb5fb5e43，207529990 B
- 多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1123-1340.aep: SHA256 f56b4a2833a075f1bd7a6cb970d954fbf0753c60ea073ed0ce3f8473386d85ab，207560647 B
- multiwindow-05.33.33-20261123-134035261.json: SHA256 c82e00b93d0d5eca3de8f208ce44debc5cae6b036e24ea4a65a6b37d53d2dfab，2184067 B
- multiwindow-05.33.33-20261123-134035261.aep.json: SHA256 523695d850113cd9c80894af21efc6a06ec7e64741b02a9733c8b8c5bdd528a3，1228 B

最终冻结回读除已批准reviewed标记外837文件及14683 decoded全部一致，86历史out SHA/大小/mtime不变，V232四件回退保留。详见 ../.work/car1-media-v233-formal-release-20261123/DELIVERY-SEAL.json、FINAL-RECEPTION.json、LOCAL-DELIVERY.md。无设备/安装/发布/提交/历史清理/单测/合成车数。车辆矩阵继续按APPROVAL-READY.md驻车另验，当前runtimeVerified=false。


## 2026-11-24 V2.0.34 三属性订阅与六卷本地正式接收

产品 V1.3.1；增强 V2.0.34；哪吒 L EP32；目标系统 05.33.33；沿用作者、增强身份与 VIN 模式。buildId：multiwindow-05.33.33-20261124-172914321。

原完整入口 scripts/build_release.py --plan metadata/release-plan.json 已通过；六阶段及原最终验包、总入口全部 exit0。独立验包已通过，主线接收凭证见 E:/muwindown/.work/v234-new-mainline-closure-20261124/FINAL-RECEPTION.json。

三属性只读主动订阅：turn 0x2140087d（1左、2右）、hazard 0x21400590（1开、其他有效整数关）、angle 0x2160087b（正左负右）。专用 Car/manager/event Looper、旧回调隔离；记录 raw/status/area/type/source timestamp/receipt time。无 SR 时仍排空属性队列。队列64、每批最多16、UTF-8单记录最多16384字节、普通发射间隔至少1000ms；有界队列与磁盘失败可能丢失，不承诺无损。

nav-collection 每卷200,000,000字节、最多六卷，正常成熟状态五封口一活动卷；普通append不全卷扫描，恢复限定open/change/failure，保留锁、归属、重启恢复与低空间暂停/恢复策略。记录不填充凑满。

独审重新从最终 APK 和 V233 提取全部三个 DEX；最终11,364类，258生成类一致，303类静态检查错误0，88条外部继承提示。相邻V233输入精确11新增/9修改/5删除；最终规范化比较为8修改，另一个NavCollector$Pending仅调试行号改变、类/方法/字段一致。五删除均为已批准旧内部类；其余类、非DEX非签名ZIP载荷和native不变。媒体切源、SR色带、Unity车模、F10/F1未在本次扩展行为。14,807冻结项及90历史out大小/mtime/SHA均核对通过。

原17:11批因独审发现SR health被错误标记为property diagnostic而取消，原回执不改写。observeGate已精确恢复schema1/kind health，源码独审后重新生成并冻结；本次17:28修订完整入口一次成功。五个更早失败批、取消批与诊断材料继续保留。

| 文件 | 字节 | SHA-256 |
|---|---:|---|
| multiwindow-05.33.33-20261124-172914321.apk | 207546374 | `62c7538fa168efb2d9b82c1a242b102cced98ae65aa6e6abcee058df93fa7102` |
| 多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1124-1729.aep | 207577193 | `cae2ab38f760a5964d90b1c88e4d6ececa927e09515ad83a7a495525a8a32900` |
| multiwindow-05.33.33-20261124-172914321.json | 2185043 | `07432b93a5aa4985ddb199bb2f30545f5ff0ea7044123aba53874dadc8027217` |
| multiwindow-05.33.33-20261124-172914321.aep.json | 1228 | `4b63a5465c98afd50a54d4333dc8ade452d019ca803f0a62814dd1e8df5db990` |

AEP create自检通过；独立structure仅确认header/schema，不构成full信封/载荷独立验证。最终APK签名、运行库、入口与16KiB对齐已独立检查。

runtimeVerified=false。未连车、安装、导入、发布、提交或推送，未运行单元测试或合成车辆数据。真实信号权限/时钟/单位、重连与生命周期、SR/Unity显示、写入开销、慢盘、多进程争用、断电恢复与六卷容量仍需实车验收；离线通过不代表这些场景已经运行。

四版本地回退窗口为V234/V233/V232/V231；因用户要求先远端归档并下载恢复核验，本轮全部94件out额外保护。历史方案见 E:/muwindown/.work/e-disk-space-audit-20261124/HISTORY-CONSOLIDATION-PLAN.md，13条早期版本映射待核。临时收尾实际结果另见主线CLEANUP-CLOSURE.json。


收尾实际完成：40个精确临时目标、74605.0文件，逻辑2064963528.0字节；E卷可用6389383168→8613064704字节，观察净增2223681536字节。94件out及15102行冻结/生成/证据摘要前后不变，全部目标缺席。回执 E:/muwindown/.work/v234-new-mainline-closure-20261124/CLEANUP-CLOSURE.json。保留原失败/取消、原诊断、当前生成smali/report/维护driver及小型验收证据；历史out待远端归档恢复核验后再决策。本次未上传、设备操作或Git提交。

## 2026-11-24 车1启动恢复显示：独立论证通过，隔离实施开始

用户明确授权方案论证成立后安排实施。实际设备诊断已把恢复吒友选择、全局扫描遇无关网易null及多个PLAYING、未建立观察绑定和等待卡片关联；V234挂载APK摘要与本地正式成品一致。本修订处理已选源被动显示错误复用全局唯一音源裁决的接缝，不将网易本次null的未知上游分支伪称已证。

规格与代码两路独审确认独立RESTORED_DISPLAY方向成立，首次PLAYING或PAUSED、metadata未知降级，当前目标包唯一token/身份/成员/代次/lease及150ms双读仍严格。真实按钮只获同步单次命令许可，seek须传递宿主真实fromUser；Neta写出口最终消费，StrictApp/Qq长期owner不由显示授予。首次可见前OEM围栏与旧全局扫描代次复核纳入同一实施合同，旧F1–F6及全局切源继续按原合同。

唯一隔离实现者已开始编辑 E:/muwindown/.work/car1-restore-implementation-20261124/candidate，固定合同与逐项验收矩阵在 ../.work/car1-restore-plan-review-20261124。此条记录时尚未集成生产、正式生成或出包；runtimeVerified=false。实际候选需两路复核、原工具生成/静态闭包，再由唯一writer集成与完整发行；不新增单元测试/合成车辆数据，不进行设备写入、导入、播放或Git提交。

## 2026-11-24 音乐恢复修复按用户要求暂停

用户要求先完成功能拆分/源码组织，音乐修复保存进度后暂停。实施与两路复核已停止；v1固定7项候选和独审结论保留，v2为48文件/8项差异的未完成修订，尚无最终patch/manifest或独审通过。音乐任务未合生产、未生成/构建/设备操作，runtimeVerified=false。

完整暂停进度见 E:/muwindown/.work/car1-restore-mainline-20261124/PAUSED-PROGRESS.md，逐件v2摘要见实施目录PAUSED-CHECKPOINT.json。功能拆分会话已接收当前唯一source-layout writer归属；后续音乐须按迁移后的新路径/摘要重绑，不能直接应用旧补丁或沿用旧发行批准。
# 2026-11-24 功能源码目录整理

用户授权实际整理，主线确认音乐实现与复核暂停，本会话独占 production source-layout writer。基线为已接收 V234 维护源；未合音乐候选、未修改功能行为。本次将56份Java按公共2/音乐45/SR4/采集5迁至src各模块，保留源码字节及package；修改原生成/发行/验包路径读取，保留原工具与校验入口。当前计划reviewed=false，旧报告/冻结原样留作历史证据；不构建、不生成、不发码、不设备、不提交。

迁移前像、逐文件旧新路径/SHA-256、只读核对结果与回退工具统一位于 E:/muwindown/.work/feature-package-planning-20261124/organization/migration；当前入口及恢复说明见 docs/source-layout.md。目录整理与静态通过不构成完整构建或实车通过。音乐恢复须按新路径重新绑定，保护car1-restore-mainline-20261124与父规划目录。

## 2026-11-25 SR 增强内部样包本地接收

V2.0.34-sr-sample.1 / 产品 V1.3.1，目标 05.33.33 EP32，构建 `multiwindow-sr-sample-05.33.33-20261125-090920637`。唯一隔离完整构建、签名、最终验包和冻结复检均通过。构建前独审查出应删除的类被误纳入正向文件比较；隔离修订保留了单独的删除集合、DEX 归属和前像检查，重新冻结并经复核后才放行。

独立核对三份 DEX 共 11,130 类，215 个音乐增强类和 21 个研究采集类全部缺席且未见残留类型引用。保留 SR 色带与设置、ADAS 常显与命名、原厂音乐、Unity、F1/F10。内部增强 ID 为 `com.hozonauto.multiwindow.sr-sample`，Android 包名、作者、APK 签名和 VIN 模式沿用原配置。独审验证 AEP 头作者签名，未独立解密信封。

四件原始产物、大小和 SHA-256 已登记 Excel。主线接收及附件完整路径见 `E:/muwindown/.work/sr-sample-20261125/MAINLINE-RECEPTION.json`，清理见同目录 `CLEANUP-RESULT.json`。回收 36,343 个构建临时文件，逻辑 1,443,792,754 字节，E 卷可用空间净增 1,527,488,512 字节；四件成品再次校验一致。生产输入及原有成品未被构建改写，生产四版回退窗口不变。未发码、未装车、未远端归档或发布；实车导入、换包和回退仍待验，`runtimeVerified=false`。

2026-11-25，用户随后授权为两辆车签发当前 SR 内部样包的码。签发前复核接收 AEP 的 SHA-256；使用工程固定发码工具与样包原作者密钥，独立读取两个码文件验签，确认作者指纹、增强 ID、授权编号与各自车辆匹配。编号 `sr25-01`（ME）和 `sr25-02`（HH）；实际码和车辆身份保存在不继承通用访问权限的本地受限目录，车端尚未激活核验。旧完整包授权不变。


## 2026-11-25 SR 样包授权登记 sr25-03
用户确认目标为 SR 内部样包，备注为 qq远大志向。沿用已接收样包的作者和增强 ID，原发码工具签发并独立 verify 通过；原台账第9行及激活码原文 N9 保存后比对一致，实车激活待确认。前序完整包尝试失败、未交付且无台账记录；本次按用户纠正目标完成。未写完整 VIN、激活码或私钥到工作日志。



## 2026-11-25 功能拆分维护入口与首轮真实验证

- 主线接收 revision2 的工程差异用于单一 SR 后态隔离验证。候选仍在 E:/muwindown/.work/workspace-producer-closure-20261125；未覆盖生产及原 SR 样包，尚不能称多包发行闭环已通过。
- 集中复核外部调用方信任锚、host/ABI 精确范围、稳定生成输入与执行保护分离、生成输出继承至同成品续验，以及原 SR build/verify 的保留检查。47 条实际前像/候选绑定及 Python AST 核对通过。接收见 workspace-sr-first-validation-20261125/control/mainline-revision2-engineering-review.json。
- 实际 gen0 清单/根角色/精确 copy/read 范围经主线审核；批准一个输出根 outputs/sr-sample-first，14581 个复制目的、288 个只读引用。原 materialize 正在运行，生成、构建及设备状态尚未验证。
- 发现发行前基线路径缺口：previousRecord 和 262 个 beforeFile 仅声明外部 read，但原 located 读取 ROOT 内文件。选择精确约 7.20 MB baseline/plan overlay，在同根后续阶段补齐；不放宽路径检查、不复制 out 历史树。此项已审输入，仍待实际阶段应用与验证。
- 新增工程 README.md 为日常维护导航：56 Java 在 src 四模块；宿主/资源及生成 smali 在 target/decoded；区分维护工具、成品、历史 patches 和 .work。该文档不改变功能实现或身份。
- 清理会话本批已删除三个旧 aep-build 内九处 decoded/create/verify 临时子目录，52067 文件、逻辑 1867368831 字节；实际 E free 15446720512→17418559488。当前生成、源码、SR、音乐暂停材料及新验证根保持保护。清理回执为 e-disk-space-audit-20261124/NINE-STAGING-RESULT.json；已暂停下一批大 IO。

runtimeVerified=false。实际装配/生成/构建/同成品验包结果完成后再追加，不能用本条代替发行接收。

## 2026-11-26 SR 同成品维护流程验证接收

本轮仅验证整理后的工具与隔离、生成、审核、构建、同成品续验链路，不替代此前可用 SR 包。实际装配一次；日志生成 11 命令退出 0，5 类保持；功能生成 9 命令退出 0，5 源生成并安装 24 类，81 个保留宿主保持。补齐根内 263 个基线文件后，原五项发行合同检查通过，新真实报告及精确输入审核后才批准唯一完整构建。

构建 multiwindow-sr-sample-05.33.33-20261125-222052792 的六阶段通过，原入口返回 75 等待独立验包审核。主线批准同一成品续验；原 verify_release 于 2026-11-26 00:08:38 返回 0，原 build resume 于 00:09:41 返回 0，builtAgain=false。三个最终 DEX 共 11130 类、24 个功能类、264 项精确允许输入差异匹配，236 个排除类及其类型引用未出现，静态错误 0；9 个原厂库、签名、16KB 对齐、运行库指定入口、AEP 生成自检及独立结构检查通过。AEP 未作 full 信封解密，原注册组件/所有进程及真实运行不由这些检查证明。

最终报告 identityAndCompatibilityUnchanged=false 对应已批准 SR 身份 com.hozonauto.multiwindow.sr-sample 与 V234 完整包对照身份不同；作者、签名、兼容条件及 VIN 模式保持，本轮未生成新身份或激活码。主线实际核对最终报告与续验回执、差异解释及四附件记录后接收，凭证 E:/muwindown/.work/workspace-sr-first-validation-20261125/MAINLINE-RECEPTION.json。runtimeVerified=false；未设备操作、发布或 Git 提交。

用户最终收口三包：full=音乐增强+SR增强+现有采集，SR 当前不含采集，music 排除增强 SR 与采集但保留三份被动 F10 诊断。独立 collection 第四包取消，源码模块保留。音乐 41 项精确事务候选已由主线对当前目标重放复核；三包共用选源及发行消费者仍在整合，尚未安装生产，不以本轮 SR 验包代替音乐/完整包最终验收。现有可用 SR 成品保留；本轮输入副本、构建/提取载荷在统一维护接入与真实消费者解除后交清理会话精确释放，保留小型接收、命令及追溯记录。

2026-11-26本轮收尾完成：20项临时载荷、134,308文件已清理，逻辑4,517,056,288字节；两次卷空间净增测量合计4,804,767,744字节（同期卷变化不等于物理分配证明），最后实测可用20,562,530,304字节。两包各out四件原路径、26份27,150,050字节报告、control/handoffs及生产/原SR/暂停音乐资料保留，899项最终保护文件size/mtime不变。两个输出根仅余out，不再是第二份维护工程。


## 离线激活码工具（2026-11-26）
入口 scripts/offline_license/启动离线发码.cmd，说明见同目录使用说明.md。只复用原 .tools/app-enhance/scripts/aep_license.py issue/verify、原作者凭据与稳定三ID。启动首先检查正式台账占用，提醒关闭后重试；预览和确认复查。VIN必填，可多选包型；同作者/增强ID/VIN更新核验复用，备注不改变绑定。只登记已签发/待确认，不等于车端激活。唯一正式台账原位不迁移；原生XML窄改空行，K列关联受限回执。完整VIN留受限回执、不写台账；原码、回执、全账前像不进Git/归档。每身份只留自身code/receipt；共享transaction唯一前像，提交与回执成功后释放，失败阻止他身份覆盖并待恢复。17项有限合同、启动占用前置、三真实AEP签名头/原作者密钥一致性、原SR两已有码verify通过；未新签发VIN授权、未实际首次issue到正式账全链、未上车。安装与证据精确清单 E:/muwindown/.work/offline-license-tool/INSTALL.json。

已安装五维护文件并经主线接收；installed --check 实际退出0、耗时6.94秒，三包中央AEP摘要/签名头/作者身份匹配，台账前后不变。接收见 E:/muwindown/.work/offline-license-tool/MAINLINE-RECEPTION.json；没有新真实VIN签发。


## 2026-11-26 三包验证、远端备份与中央成品收尾

音乐 multiwindow-music-enhancement-05.33.33-20261126-091503145 和完整 multiwindow-full-05.33.33-20261126-110456882 均由原唯一入口各构建一次，底层退出0、交接返回75，经独立审核后对同四件成品resume验包，最终退出0且builtAgain=false。音乐49源/238生成类/26精确删除、完整54源/258生成类和现有采集保持；最终3DEX与精确宿主/类对比通过。音乐/完整最终独审和主线接收保留在 profile-validation-20261126/control，两包及本轮SR流程runtimeVerified=false；音乐启动跟随修复未合入。

音乐/SR维护模板22个历史类外字段、6个实际pin及唯一nav_collection_report provider于12:21完成三文件安装，独立有限复核通过；此前各阶段缺项和外部核查脚本失败均保留原回执，不写成生成或构建失败。

Gitee维护快照0fd8b9e78626bca6637faaeeb55e38a4e80c2e9a已推送；M1导航提交32ceb8e38da77756474409bdc543c8790fb1d945随后推送。GitHub三独立draft按包型/增强ID/buildId区分，12附件上传元数据与逐asset下载整SHA恢复均通过，统一索引在 e-disk-space-audit-20261124/latest-three-archive-20261126。未公开发布或上传台账/VIN/码/凭据。

当前正式成品统一在维护根 out/music、out/full、out/sr，每包四件，文件名与内容不变。原台账唯一保留原位，12个附件原生文件链接全部指向中央路径，授权/激活、公式、格式、其他远端字段保持。M1四旧源与M23八旧源均已精确清理；M23于15:10清8件逻辑833669947字节、卷净增833683456字节。父根、原SR源/Timing与额外旧full基线继续保留。历史输入/验包路径保持事实，以M1/M23-PATH-MAP查询现位置。

工作区职责调查仍在进行：1313条原测量登记另增1条活动工具根；435未解消费者集合包含原337及新增98项用途已明但消费者未解除分类，不代表98新目录。V215/V216重放合同本轮不退休、不删除；暂停原始诊断、.local及凭据继续保护，不按日期整删。


### 2026-11-26 离线工具真实双击启动修复

用户报告报错即退出后，已从实际启动器复现：Windows PowerShell5的Stop将首个无Tk解释器探测stderr升级为NativeCommandError，未继续系统Python；此前直接Python/Tk检查未覆盖CMD启动链。只修launch.ps1、启动离线发码.cmd和使用说明，以独立进程探测退出码隔离stderr，失败等待按键并保留退出码。正式安装后，从真实用户CMD入口经PS5到系统Python的GUI smoke返回0；同入口注入无效PS参数，按键前仍存活、回车后返回1。无Tk终端兜底亦经候选完整启动链通过。app/ledger业务代码及正式账未变，未新签发授权。启动诊断在当前用户LocalAppData/HozonOfflineLicense/logs/launcher.log，限固定事件、退出码与runtime路径，不记录业务输出/VIN/码/私钥。绑定回执 E:/muwindown/.work/offline-license-tool/LAUNCHER-FIX-INSTALL-RESULT.json。


2026-11-26日志位置调整：按用户要求，现行启动日志固定在 scripts/offline_license/launcher.log，同目录 launcher.log.previous 为有限轮转副本；不再写LocalAppData。原启动日志精确迁移且旧单文件释放，旧父目录保留，历史故障回执中的原路径仅代表当时事实。真实installed CMD启动检查退出0，新位置写入/旧位置未重建；工具目录.gitignore仅忽略这两个运行文件，日志不进入源码提交。app/ledger/CMD业务字节和正式台账保持，无新签发。证据 .work/offline-license-tool/LOG-LOCATION-RESULT.json。


## 2026-11-26 发码中心浅路径整合接收

原26控制及登记位置接口已安装；初次迁移因Windows路径斜杠写法raw比较守卫停止，未写业务数据。随后仅迁移脚本四路径resolve比较修复，原精确计划单次成功迁移4关联码/唯一台账；后续只读ACL runner模块与编码错误已单独保留并完成补核，未再apply。主线独立复核台账精确重构、4码/回执、原生关系、ACL与2待关联原位；finalize只释放唯一工具恢复前像，三包installed readiness通过，正式账前后不变。当前入口 E:/muwindown/发码中心/启动发码.cmd，正式账同目录台账.xlsx，码按三包型浅层存放，程序同目录日志。原6TXT/1回执暂留待备份后精确清理，2unknown不得删；用户此前已有一笔实际工具完成回执，本次未新发码。Gitee范围已按用户私有仓授权纳程序/正式台账/TXT，远端完成以随后SSH推送回执为准，不上传内部恢复资料或密钥。B1B2两处恢复/保真审查问题正修订，旧版仅局部适配候选，不称全治理完成或旧AEP可发。


发码中心最终收尾：30个范围文件（含1正式账、4正式TXT）已通过原SSH CLI提交推送b53fa7c3d8f83562673731c3b12e4f43e75a273a，远端HEAD一致，Git内正式数据blob逐字节匹配本地。中心.gitattributes仅禁止正式TXT/XLSX行尾归一化；内部回执、恢复前像、日志和密钥未入库，不传GitHub。原清理会话随后精确删除4旧TXT＋1语义替代回执共3330B，实际卷净增4096B；所有父目录、2待关联旧码、sole新账/4新码/4新回执/密钥和索引保持，锁已释放。接收与清理结果见workspace-governance/CENTER-GIT-PUSH-RESULT.json及e-disk-space-audit-20261124/L1-RESULT.json。未新签发授权。

## 2026-11-26 自动归集与暂存接入

B1+B2固定14目标已完成独审和实际安装：原scope新增受限暂存槽/恢复/解除，原build新增接收后四件归集分支，唯一台账位置共用发码中心配置。默认prepare/build/verify原门禁与生成入口保持，CURRENT按实际底包目标及stock SHA、包型、增强ID记录；两成功版本仅dry-run建议，不自动删除基线。

独审发现的检查点恢复与原生链接/格式保真两项P1，已用旧版反例复现、最小修订及16项有界回归关闭；原35项证据沿用。安装attempt1在postcheck错误假设所有provider均需四phase处停止并完整回滚14项；只改安装核查为逐值比较批准phase并复用原profile encoded，再以同68832fb4清单fresh guard安装。attempt2的14after和52实际小检查通过、原共享锁释放，未创建真实slot、未读写正式账码、未生成/JVM/build或实际collect。首次结果保留，最终接收见 .work/workspace-governance/B1-B2-MAINLINE-RECEPTION.json。

旧版一次OEM解包exit0，真实decoded16音乐宿主前像已重绑，仍为候选，不代表旧AEP可发。V233/V232退出两版窗口的4个APK/AEP已按原4of4恢复和现有消费者证据解除本地二进制留存，已在源码b8810b9f推送并核远端后由原清理会话执行，4叶0跳过，逻辑830147805B、当次卷free净增830148608B，保护metadata不变/锁释放；四小JSON及活动案例源/冻结/诊断/接收记录保留，历史二进制原路径重放需受审恢复。

## 2026-11-30 版本优先成品路径与1.2.1三型正式发行接续

按用户授权，本轮正式组合为full“套餐一（色带+三方音源及歌词）”（保原collection范围）、SR色带及音乐单包。稳定作者/增强ID/旧码保持，不公共化采集，不自动发码、QQ或安装。正式发行与未测实车场景分开。

版本路径原候选22af/index8d7经主线实际独立只读接收13f58ebd后，五文件源码/模板/plan于15:35:57实际安装回读，placement4072ee3a；治理同卷移动43产物及1physical索引；15:42:21仅CURRENT28/physical4个artifact.path更新，placement e9b907c5。原7success、6current及1physical有限状态、历史source、账和冻结authority均保持。实际基线消费门可读取out/1.3.1/full唯一V234；六个人用版本入口已实际切换，原混版空层由原清理owner按另批精确授权退休。

新三型身份为multiwindow-{full,sr,music}-stock30814-20261130-{153600,153601,153602}，不是已成品声明。新consumer5b9bbd4b、Full六host16方法9160174d已静态接受73dfb935。首次有限核对93326因Music父changes谱系read声明缺项在prepare前停止，父证据补齐后原8module有限核对34068 exit0，Music280/SR87及四坏摘要拒，结果d07ab964。原prepare65721两型exit0，结果ef7e18ff/844b80e3；下一原materialize15709继续其来源/复制/回读完整门，不复用已清工作区。Full真实组合data为344/343decoded/285generated，原collection保留；仅Music单layout源编辑还须新lower实际compiled门，不把生成集合当资源通过。本节不声明三正式已构建或实车通过。

### 19:37实际收口及后续用户授权

上述早期阶段已完成：Music153602、SR153601、Full153600均通过各自实际构建/最终同件离线比较、主线正式接收和原中央四件复制读回、台账/CURRENT事务。最终索引为`E:/muwindown/.work/sr-first-button-source-r2-20261128/connection-fix/available/R121-THREE-FORMAL-DELIVERY-INDEX.json`（662628f9a02678ae9d325452d8915215e299854f33d0e58680cc0d851a491a1e）；成功记录10条、当前选择6项。SR原监控退出1及113824独立真实收尾保留，不伪造原监控成功。既有适配在车3的05.30.53、车1的05.30.47实车结果来自用户报告；本轮新三包实车/runtime及远端恢复仍false。

用户随后要求核对双版本套餐一及音乐修复包含关系，并继续完成必要出包。查既有发行说明、组件/变更与接收记录即可确认：1.2.1新Full含Music050000及SR220100；1.3.1现Full1126早于音乐修复1130-0927，需要将修复合入Full后重新出包，保Full原功能及稳定授权。当前授权不含设备、QQ、发码或清理。1.3.1音乐修复验证包不为正式标签重封。

新外部命名按用户最终更正包含应用、车型、映射后的系统版本V1.2.1/V1.3.1、包型与真实发行时间，不加入固件号；Full在文件名中只写“一”，产品/目录仍完整套餐名。现有包仅需外部改名时不重封，必须精确迁接CURRENT、台账原生链接与GUI查询，并保原字节/摘要/验收等级、冻结sidecar及历史证明。此前误加固件号的实际改名另保历史，由本次更正接续；新1.3.1 Full仍待实际构建接收。

修复对应关系已按121050000原报告a7d4与131原244生成报告4a1d核实：五Java中四件SHA相同；SourceRuntime仅121 detach多两行SourceBar.release，其余恢复/票据修订源码相同。121新音乐与套餐一已包含该组修复。131新Full候选保原22专有生成类和两宿主方法边界，原258生成类仅更新38件、增加6件修复内部类成为264件，继续排除原未选Timing2；此处记录已核组成，尚不代表新构建完成。外部改名精确方案保七sidecar与七发行record历史字节，仅七AEP路径、CURRENT六AEP路径及六在册台账文件名/链接迁接。

### 发码工具目录入口与查询版本展示

按用户截图反馈，现有发码窗口操作栏增加“打开授权文件所在目录”，使用本窗口最后成功签发或复用结果返回的实际TXT路径，不以目录时间猜测。切换选择保留此入口，无结果或在途时禁用，文件缺失时提示重新确认。文件名前缀已从原storage.filename确认取使用人alias，备注不参与。

VIN已有包型查询原先只输出名称与授权/激活状态，丢失交付版本。现从原稳定身份回执只读取得已committed、VIN/作者/增强ID/授权编号一致的deliveryVersion，界面分别列当前软件/系统版本/组合与各包型最近交付版本，旧数据缺失或不一致显示未记录，不用buildId或当前选择猜版本。授权仍按作者＋增强ID＋VIN复用，不将交付版本当车端验证。只对所查身份读取有限回执，并将读取摘要纳入预览重查快照；未签发、验证真实授权或改正式账码。系统Tk Python314的52项隔离界面/业务检查通过，含版本区分、旧码复用、未提交/错身份回执、目录按钮、选择失效与小窗口布局；首次无Tk解释器的两项环境错误另保留，不记为产品通过。用户已打开的旧窗口待原事务结束后重开生效。

### 21:26 七AEP命名实际提交

原改名首轮在账本前像变化处零写停止；改为沿GUI原P→offline-license.lock→workbook_guard完整锁寿命重基后，21:19因PowerShell stdin默认编码误读中文路径在首项预检前停止，实际零改名。保留两次停止记录，只修桥接UTF8读取并增加子进程退出/错误证据。21:26:31–35同窗完成七AEP同卷改名和六CURRENT路径、六原生D/Target提交，lockReleased=true。实际凭证`connection-fix/available/AEP-FILENAME-LOCK-REBASED-UTF8-TRANSACTION-RESULT.json` SHA e32ce427ef7343598338e758571e0e5b74b77c5a7177c6bfd2fb0fbe321bd14b；账5380eebd…→52c3c6b4…，CURRENT c08b194b…→beca8d1f…。主线定点重读七新路径存在/旧路径缺席、文件ID与大小匹配、前后mtime证明相同，授权页ZIP成员与锁内前像逐字节同，CURRENT和整账与实际candidate一致；未读AEP载荷、未重新签名或发码。七sidecar与发行record保历史名、来源和字节，六人用目录入口指向已更新版本根。治理O/CSV及GUI一次消费复核另接实际结果；本次改名不代表1.3.1新Full已生成。

### 22:17 系统映射版本更正与出包流程裁减

用户澄清文件名中的系统版本指V1.2.1/V1.3.1。此前加入固件号为理解错误；22:17:28–31沿原持锁事务完成七名去固件号及六CURRENT/D/Target迁接，实际回执AEP-VERSION-ONLY-FIXED-TRANSACTION-RESULT.json（f19fbdd924a72867c93d72fc1a3b907b29268cf0f2bb0d01c39e3579ceb4f27f）。原首停保留，仅固定提案摘要后继；主线实核七新名/旧名缺席、前后ID-size-mtime一致、CURRENT dedc970b及六路径相符，账62bee7d3的授权等其它ZIP成员与锁内前像逐字节相等。未重封、未读包体摘要、未改稳定身份或旧码。

用户随后明确要求按app-enhance排查1.3.1套餐一出包耗时。主线实际读技能SOP/AEP说明、isolation_workspace.py与input_scope.py，并核本轮15170复制/53引用、408035924字节，21:51:28–22:13:30实际装配22分02秒。两个plan各按四phase调用resolve；当前清单每plan选中16829行，两次33658次摘要；复制源和目标各一次、verify_tree两次再产生60680次摘要，合计约94338次文件摘要，尚不含复制读取与路径检查。技能要求基线、一次完整构建及最终真实产物检查，没有要求这些隔离/多phase复核反复叠加，也没有要求将每份内部小文件拆成多轮跨会话审批。此为本轮流程负担，不能归因apktool编译慢。

已裁减本轮剩余步骤：不重plan/verify_workspace/装配树/既有接口检查与业务生成；一次合并接收实际工具、输入和producer参数，原schema所需小件机械写入；窗口去掉末端15170复制输入重复摘要，结果明确assemblyCopySetRechecked=false，仅保boundControls守卫。最终比较保一次真实输入与最终DEX内容核对、上一Full对照和资源/身份/签名门，复用check_apk同次final三DEX，仅上一Full三DEX必要提取一次；去掉比较末端再次全输入摘要。create按真实payload/header/签名自检范围接收，envelopeVerified=false如实记录，不为误设true而额外执行full解密。随后执行原归集复制读回和台账/CURRENT事务，不新增优化框架或单元测试。本段为流程裁减事实，不代表尚未执行的新包构建或最终检查已经通过。


### 2026-11-30 用户要求长期落实编码、空间和出包SOP

用户要求后续只做技能规定的必要工作，并将编码、环境、路径及命名歧义一并纳入教训。根已更新现有 docs/工作区规则.md 与 docs/出包归集与暂存.md，不另建SOP体系。构建/验包/旧DEX提取继承相同必要UTF-8与短临时环境；跨进程标准流编码和原字节摘要明确，错误先取raw stderr，不把解码异常误称工具不兼容。前置核对合并一次，成功且输入未变的阶段直接复用，失败只续实际断点。此次旧Full DEX helper javac因外层遗漏JAVA_TOOL_OPTIONS而按GBK编译UTF-8源码出现5处不可映射字符，raw证据44367e8；原0c90失败保留，恢复原环境后只接原比较后半段，不重构建或重已完成前缀。

用户另明确本次出包后继续实际整理和推送当前源码/最新制品。正式成品沿版本/包型中央目录；当前源码必须在可维护入口，不以忽略.work中的唯一修复冒已备份。久远无当前引用的唯一旧资料统一隔离，确定重复或可再生旧构建/脚本/产物实际清退；清理在原消费者解除后进行，不能只报计划。远端沿既有Gitee源码/GitHub制品分工，密钥、VIN、账码和恢复资料不随本次源码/制品授权扩大上传。23时前后一次fresh E盘可用7040475136B（约6.56GiB），该样本非历史18.48GB；本次临时四件合计417310984B，除此仍有编译/签名/DEX工作树。重复hash主要耗时，不能凭此归因全部磁盘占用。后续各批记录实际释放量与空间前后，未有结果前不写整体清理/远端完成。


## 2026-12-01 本轮最终对照、清退与归档实际

- 1.3.1 套餐一 V2.0.35 在 2026-11-30 23:24:30 完成同成品离线对照：11370 类对 11364 旧类，46 个目标、264 个生成选择、81 个保留宿主与21个 collection 类；源投影40改变/6新增/0删除，非DEX资源差异为空。报告 `f131-final-comparison.json` 摘要 `9db62345f8616ae22e2a5ceceda3f6cfe114cfd5df016b0a852e05a1dc62645d`。外部继承未解析边界、未实车和 AEP create envelope=false 如实保留。原GBK失败和恢复检查点保留，已通过前段未重复运行。
- 原清理者实际清退 r121 15根与旧m131 4根，共96277文件、5077728641逻辑字节；两观察窗口可用空间增加5269454848字节，不能视为独占物理归因。15根同级签名、版本provider与本轮F131仍受保护。
- 原治理者实际将21组无当前用途的历史资料同卷归入 `E:/muwindown/隔离/旧资料`，105984文件、4968931890逻辑字节原件保留；隔离不计空间回收，旧→新映射沿原治理索引。
- 1.2.1 三套正式制品12件已上传既有GitHub draft归档，逐资产服务端大小/摘要一致；1.3.1音乐修复验证件另4件draft保留原producer=false及continuation通过状态，不晋升CURRENT。远端下载恢复没有在本轮重跑，不反写 archiveRestoreVerified=true。
- F131台账归集保护先拒绝旧六个附件文件名格的xml:space归一化，随后发现新增Full行名称条件遗漏本次精确ID。只恢复原六格节点并同步原写入/保护工具同一套餐名；旧单元格、公式、样式、授权保护不放宽。续接原复制四件检查点及原commit_pair尾段，正式提交结果另记，不以中央复制或候选通过冒提交完成。

正式收尾实际：2026-12-01 00:14:55 原检查点尾段exit0，台账和CURRENT提交完成，中央四件保持原摘要；CURRENT成功11条/当前6项，V1.3.1套餐一已切204000000。尾段结果 `8f5c5843197d71ff636c6f10f6a2d75511010865817c2eb2e9742e25fa53c340`，producer快照和四件复制未重跑。


### 2026-12-01：1.2.1 维护消费者迁接（准备选择）

用户要求继续整理，以实际消费者迁接后释放旧目录。三型选中 provider 已持久化到维护工程 `metadata/profiles/shared/legacy121/providers`：311 个唯一文件、5,241,229 字节，另保 SourceCard 精确原始前像；历史 43 件原字节保持。当前选择为 `metadata/profiles/shared/legacy121/current.json`，SHA-256 `117e6ecae35bde762c7eec8f21a31f0523741c9ddb07a3f4c30d06231e7a359b`。资源依赖另以 `resources/current.json` 定位，原 INDEX 字节继续供资源纯函数核对，维护 locator 不冒充原审件。

原 `scope_source.prepare_profile` 显式 1.2.1 参数已接 `package_inputs.prepare_legacy121_selection`，限定 OLD/package-assembly；未选择参数时保留原入口。主线实际调用三型选择、六输入读取与原 `target_bases.validate_profile`，一次约 3.85 秒、退出 0：Full 344 项、SR 87 项、Music 280 项，均为九个真实工具快照。未创建 control、未装配、未生成或构建，未重算 APK 或工作树摘要，未运行单元测试。

此结果只确认声明及准备选择边界。资源构建钩子仍在迁接，旧 C/MR/D/V/M provider 尚未解除，`activeLegacyConsumerMigrated=false`；391 个旧工作叶只是映射分组，不是删除许可。维护目录内 Timing 与 SourceCard 原件明确保留。

资源入口随后实际读取：`resource_inputs_legacy121.load_context` 三型一次退出 0，约 0.18 秒；Full/SR 各 13 个资产，Music 原完整恢复依赖及 Full/Music 布局钩子加载正常。原 INDEX `c072...` 继续作为纯函数输入，已核原字节执行，不读取旧 provider 模块。原构建入口新增显式版本参数，顺序为布局 stage、apktool、unsigned 保护、native-store、签名、signed 布局检查及原 AEP 链；新资源源码须进入本次 producer 工具集合。本次只做源码及依赖加载，没有 ZIP 改写、签名、装配或新构建。最后的维护根/工作区调用坐标与旧动态读取边界仍在核销，旧目录未据此删除。


### 2026-12-01 集中整理实际收口

用户要求两小时内优先整理.work/patches、豁免中央成品。本轮08:13开始，09:14完成主力及残余归位：10组实际删除861,778文件、19,722,794,133逻辑字节；末次E盘可用33,129,111,552字节（30.854GiB）。765项历史目录/文件同卷隔离保留全部原件，隔离计零回收；原O/CSV记录路径和例外。唯一维护源、legacy121所选provider/资源、OEM库存、签名原件和中央成品保持。末端796处引用/423唯一文件无缺失或越界；当前六套成品24文件存在/大小匹配，无新构建或包hash。四个候选新增类不属于旧inputs前像，本轮未触及。三个OS拒绝移动、四根reparse和原工具策略拒绝的小项明确原地保留，未改ACL或换API绕过。清理结束后的历史跟踪路径退休与现行说明由根精确提交；源码迁接此前已推送Gitee ac7e001171abb9ea30d7d3ad2ff0a6752863721d。


### 2026-12-01 下一步适配有界解析与双版本对照

沿当前工作区规则及app-enhance执行，无全盘审计、旧事务重跑、构建、单元测试、发码或设备操作。读取CURRENT.currentByTargetProfile确认六项选择，131套餐一为204000000；保留CURRENT、台账及码文件的既有改动。

用户指定状态栏布局参照131原厂交互；本地主线及三个仅读子任务完成音乐、非音乐桌面、原厂状态栏的拆分核对，主线复核原生让位方法和布局选择，并安排独立复核三份发行记录的时钟输入差异。131状态栏基线包名/版本/ABI和单件SHA已核，参考解析未当作已适配。

121full153600/music153602已选provider承接时钟delivery归一、网易v4与匿名数值诊断；131full204000对应绑定输入未全部对齐，当前共享Java也存在同步边界。不能回退121 provider或笼统宣称两版全部修订相同；本轮没有重新提取最终DEX。完整证据和下一步顺序集中于E:/muwindown/docs/旧版适配/双版本功能差异.md，原矩阵和音乐对照已补当前说明，历史原文保留。未改业务源码、原件、冻结记录、成品、正式账或CURRENT。

用户后续希望独立实施放在侧边栏可见对话，由主线拆解、排期、分发、监督及接收；本轮前三项使用子代理完成仅读核查，后继具体实施按明确范围分发，避免同一共享根多writer。

### 2026-12-01 音乐时钟、网易成员与131正式生成接线

本轮唯一维护根为 E:/muwindown/HozonMultiWindow-app-enhance。在维护 Java 中将 McLyricEngine.onProgress 的回退/跳跃比较统一改为先归一化 raw + (playing ? max(age, 0) : 0)；setPosition 使用归一值，历史采样仍保留 raw 和 receipt。恢复精确音乐输入中的 AnonymousOemDiagnostics.java、OemNeteaseMembership.java 并同步原调用/接线。网易 v4 仍以 v3 membership、explicit choice 和可观察 enabled 转换为证据，缺失意图不默认补 source 8；不以 selected、Binder UID 或邻近 metadata 推断匿名来源。121 保持既有 host/provider 文件不动。

首轮全量正式生成 exit 2：SourceDirectory.java 对 121 候选新增、而 131 当前基线没有的 MusicHostAbi 作直接 Java 静态引用，Javac 因此无法解析。核对 121 候选中的 LEGACY_OPEN=true 与 131 输入后，将共享 Java 改为可选反射读取；该 ABI 存在时保持 121 开关语义，缺类时返回 false。未添加 121 专用 Java 源或 compile-only stub。

选源同步后 music 源 47 个、含共享诊断的既有选择 50 个，计入独立 timing overlay 为 51；full 维护 feature 源 56 个。production.scope-source.json 纳入两个新增 Java 源并同步本轮受影响摘要；音乐 SOURCE-DECLARATION、feature inventory/registry、profile 计数及音乐 profile 的 preserved-host 摘要与当前文件一致。

原入口和实际退出码：
- E:/WorkBuddy/resources/vendor/python/python.exe scripts/source_layout.py --check：最终 exit 0（56 feature、2 logging、58 条源码记录）。
- E:/WorkBuddy/resources/vendor/python/python.exe scripts/regenerate_features.py --config metadata/feature-generation.json --install --isolation-mode legacy：修正前 exit 2，report .work/feature-generation-oa2s4y7y/report.json；修正后 exit 0，report .work/feature-generation-r1qgei_j/report.json，SHA-256 428b9d8db787c5bb0cf71ee8527ba68f8e98c166740e1810db5e7466c4ddc1cd。

最终报告 status=passed、inputsUnchanged=true、56 个编译源、266 个 DEX 类、unresolved class 0、静态错误 0、compile-only stub 未进入 DEX。88 个继承宿主成员仍由静态报告单独记录；检查器边界不覆盖 ART/设备运行时验证。生成的 McLyricEngine、SourceDirectory、AnonymousOemDiagnostics、OemNeteaseMembership 四个关键 smali SHA 与 report 匹配；两个诊断/成员 helper 的输出 SHA 分别与 121 generated-target-map 中既有 hash 一致。McLyricEngine smali 已核归一值参与回退/跳跃比较并传入 setPosition，匿名数值诊断调用共 5 处。

本里程碑只生成并安装 smali 到本地 target/decoded/smali_classes3；没有完整 APK 出包、CURRENT/台账/码更新、ADB、设备安装或播放、提交推送及单元测试。没有重提最终 DEX，也不宣称歌词闪烁根因闭环。设备运行时行为、完整出包和实车验证留待主线验收及后续明确步骤。

审查材料保留于 .work/music-sync-20261201/、.work/feature-generation-oa2s4y7y/ 和 .work/feature-generation-r1qgei_j/（失败诊断、源码布局记录、成功报告与生成中间物）；未做清退。待主线审查并确认不再需要复现/回退证据后，才按现行清理流程释放。

### 音乐适配 writer 释放状态（本机 2026-12-01 20:47:42）

本会话已停止写入维护源码、metadata/isolation/production.scope-source.json 和 target/decoded；本轮正式生成、源码布局检查、Javac/D8 任务均已结束，共用生成槽释放。只读进程快照未发现命令行匹配本工程 source_layout.py、regenerate_features.py、feature-generation 临时目录，以及相关 Javac/Java/ADB/APKTool 的运行进程。target/decoded 保留四个本轮音乐生成候选 smali，供主线审查。当前没有启动中的下游消费者；后继消费者是主线审查后决定是否继续正式打包与最终对照。本轮没有替新 LCC/NNP 命名任务修改源码，也未替主线发消息。

### 2026-12-01 歌词多源顺序回退（维护源码候选）

此前 1.3.1 正式包的在线搜词客户端只有网易查询；“＋”中的 QQ、酷狗、酷我等是播放器接入/发现选项，不是各自的在线歌词检索实现。本轮在共享 HistoricalLyricsClient.java 中增加 LRCLIB 独立歌词库作为网易之后的回退，外部播放器会话/原厂会话歌词仍优先；若已有时间轴歌词则不继续外查，网易纯文本会暂存并继续查 LRCLIB，优先采用可同步版本。标题和歌手规范化一致、时长差不超过 8 秒才接受；多版本用专辑名消歧，仍歧义则拒绝。每曲只发一次 LRCLIB search，使用独立限速/服务冷却、固定域名 HTTPS、取消令牌及有界响应；请求只带曲名/歌手，不带播放器账号、Cookie 或授权信息。

源码布局检查 scripts/source_layout.py --check 通过。正式生成入口 scripts/regenerate_features.py --config metadata/feature-generation.json --install --isolation-mode legacy 最终退出 0；报告 .work/feature-generation-bffsgkzs/report.json 状态 passed、输入未变、56 个 Java 输入、266 个生成 DEX 类、未解析类 0、静态错误 0、已安装到 target。公开接口格式烟测使用固定公共曲目名，返回 20 条候选且字段包含曲名、歌手、时长和歌词，无用户正在播放曲目数据参与。按本轮生成摘要同步 production.scope-source.json 的现有 Java 输入及 generation/assembly 两个目标类记录；源码/目标 SHA 分别为 1438bfeeea842b8e0987d8f6aed8b5b63b280b286594f6e60b62ba55a831996d 与 093dbca06a0e265fcbbf47c3caadf67fb10769b5a0af6dba3b813788c8cad935。

本轮只更新维护 Java、其生成 smali、支持范围说明、工作记录及精确输入清单；未重打/签名/封装 APK/AEP，未运行 ADB、设备安装或播放，也未提交/推送。LRCLIB 仅存在于本轮维护源码候选；需正式构建后才能确认发行包与车机实际包含该源。本工程 app-enhance 规程禁止新增或运行单元测试，本轮未新增/运行单元测试。


### 2026-12-03 L 双版本交付外名检查补记

本轮 L 两版套餐一已完成离线构建与同件内容接收，但交付时漏执行既有 AEP 外名规则：121 外名沿用 skill 的套餐显示标签而漏系统版本和“一”，131 外名漏“一”。构建成功与命名归集、报告验收须分别确认，不能把原 producer/skill 标签当作人用外名已迁接的依据。外名纠正由原工具 owner 按同字节流程处理，本条不宣称其归集事务已完成，也不改历史冻结记录或包内容。

唯一命名依据为 [工作区规则“短路径与可读命名”](E:/muwindown/docs/工作区规则.md)，2026-11-30 原文：

> 2026-11-30用户最终更正成品命名：系统版本指映射后的V1.2.1或V1.3.1。AEP文件名保留应用、车型、该系统版本、包型及真实发行日期时间，不加入固件号段；full包型在文件名中仅写“一”，SR增强、音乐增强仍分别标识。示例：`多窗口桌面-哪吒 L（EP32）-V1.2.1-一-2026-1130-1536.aep`。产品显示名与人用目录仍为套餐一（色带+三方音源及歌词）。固件适用范围另记兼容资料。此规则取代此前误加固件号的命名定义。

后续交付沿该规则核对实际 AEP basename 的应用、车型、映射后的系统版本、包型及真实发行日期时间；full 的包型字段必须是“一”，部分功能包分别为“SR增强”或“音乐增强”，不得以产品显示名替代。原工具 owner 完成同字节改名和索引、sidecar 定位、台账原生链接、GUI 查询迁接并回报后，交付报告再确认正式入口。报告不能只写构建成功或引用旧 skill 标签。

本轮最终交付报告必须同时列出并按原工具 owner 实际回执确认以下两个正确地址；这里列明应交名称，命名迁接完成状态以该 owner 的回执为准：

- V1.2.1：[多窗口桌面-哪吒 L（EP32）-V1.2.1-一-2026-1202-2141.aep](<E:/muwindown/HozonMultiWindow-app-enhance/out/1.2.1/full/多窗口桌面-哪吒 L（EP32）-V1.2.1-一-2026-1202-2141.aep>)。
- V1.3.1：[多窗口桌面-哪吒 L（EP32）-V1.3.1-一-2026-1203-0722.aep](<E:/muwindown/HozonMultiWindow-app-enhance/out/1.3.1/full/多窗口桌面-哪吒 L（EP32）-V1.3.1-一-2026-1203-0722.aep>)。

本条仅补交付检查；不重封、重建或重复验包，不改 metadata、工具源码、活动 scope、CURRENT、台账及历史冻结证据。

### 2026-12-09 L r7 原入口接续与生产审核

用户明确要求将 L 多源歌词改动出包供车测，并再次指定严格遵守 `C:/Users/W/.agents/skills/app-enhance/SKILL.md`。主线已加载技能、SOP、AEP、签名及 metadata 资料；集成 writer、独立生产 reviewer 与低思考 builder 均收到相同要求。沿工程原 `build_aep.py` 生产路径，不新造 AEP 封装，不生成作者或 APK 签名凭据，不新增或运行单元测试。最终签名 APK 的 DEX/runtime/原组件入口、ARM64、16KB、资源、签名及 AEP 生成自检和独立结构检查继续保留。

本次接收源码 freeze `f8634f0f89aec0bc16250d526c171e708b6ea55d8acc6600603f459c6f84149f`，源码独审 `c4bdecabca9a97609a0b882fdf0b71f2049385add0df0417279e1b138c034215` 已再次实读吻合；源码结论为静态 PASS_WITH_CONDITIONS，未证明网络取词、429 动态重试、Android 或实车效果。

真实角色与授权范围已写 `.work/lyrics-mainline-production-20261209-r7/delegation.json`（工作区根下），SHA `c898b4e6a4bd9e0f9f229529bbe4e87d9d91f7a6c87bb2fb948e33f0bbc1982a`。集成会话 `01a2550a-863c-7be3-be40-8f653c033ebb/local` 准备完整输入及最窄 direct 接缝，独审 `01a25600-ebb6-7e41-9e3a-79a1a4487c0b/local` 核实际控制链和验收保持，builder `01a255f9-72c4-7ae2-ac7a-b1c422cf3f5c/local` 已确认就绪。该角色分配不代替独立生产审核或最终冻结接收。

原 direct121/131 验收分支不进入通用隔离 phase authority/verify_handoff；本批新输入仍须绑定真实独立 review、合同、capture、producer receipt、工作/签名快照和锁释放，并保持原最终同件验收。此前 music 缺少的 46 项有 515 个精确 SHA 匹配候选，逐项按旧发行基线与 L 来源选择后独审；131 music metadata 明确作为新输入审核。完整包可先行，四消费者完整构建保持串行。当前尚未 L full、签名或生成新 APK/AEP，未改 CURRENT/台账，未 ADB、安装、发码或提交推送。原始命令与后续实际退出码按各任务窗保留，出包后另补同批四件大小、摘要和最终检查范围。

### 2026-12-12 L121／L131 共同基线实施接续

用户授权实施 `specs/l121-l131-common-baseline/spec.md`：L121 验证本批已有成品，L131 使用自身 OEM／专用适配与元数据，复用同源公共修复和原 `build_aep.py` 出包。主线 T3 `b8b3ed04-dee9-4eb0-8bb7-1c6a0f925fdc`，host local。继续遵守 app-enhance，不新增或运行单元测试；collection 安装／执行、CURRENT、台账、preview、设备、实际发码、远端发布及清理仍停止。规格明确把 Git 提交与推送列在范围外，优先于 implement 技能默认收尾要求；本批保留工作树，不提交或推送。

L121 构建 `multiwindow-full-stock30814-20261211-lyrics-feedback-121-full` 已由原 producer 完成，native／wrapper 均 0，发行时间保持 2026-12-11 20:57:00。APK 188909050 B，SHA-256 `2cdda2590ada935e74af062f1ed2130f3a383b2f52e4d55337bf14723ce9e464`；AEP 188914931 B，SHA-256 `f3b437ca5b21b22e8448d434547b9fea84864095af21e710cd6f8e1927d6719b`，当前地址 `out/多窗口桌面-哪吒 L（EP32）-V1.2.1-2026-1211-2057.aep`。未重生产或重复大件摘要。保持原作者、`com.hozonauto.multiwindow` 增强身份及 vin 激活方式，未实际发码。

独立验包首次 PID10928 native1 为历史宿主快照路径与实际 DEX 分区不符；第二次 PID25824 native1 为 `binding.buildTime` 字段读取故障。两次原 raw／分码及进程锁释放保留，不当作产品断言失败。新 `final-schema-r2` 仅对原验证源码作三处已独审的内存变换：绑定真实宿主路径、隔离验包输出、强核发行时间读取。129 条原断言保留，128 条表达式及顺序不变，唯一319比较右项换 helper。原源码 SHA `02917a42d55dc591f7c75840427e88a4f6d09f83859e15fa5f9efd42cdb9fa34`，变换 SHA `43efbb51cc3833a7ff6f5bab3c981ca390a12735143f1031d99dfd42c838f062`，不称原脚本字节未变直接成功。

原可见执行会话启动前把待传入子进程的环境与尚未应用的父环境错误比较，未启动 verifier；保留原 PS1，verifier native 为 null。其后 provider 401／容量失败，主线撤回该窗启动权限后接管。预检修正只核实际传给 Popen 的环境，保留子进程内部检查；TEMP／TMP／TMPDIR 真实写 probe、原 byte lock 加解、进程排他和原生 argv 回读通过。2026-12-12 00:03:13 实际启动唯一 verifier PID23936／runner22764，session97365，证据 `.work/l121-mainline-succession-20261211-r1/final-schema-r2/execution`（工作区根下）。本节写入时仍在途，尚无终态，不以空日志判成功。

公共输入对照限定于已有 268 个生成类清单，命令 `compare_common_inputs.py` native／PowerShell 均 0；结果 `common-input-comparison-r1.json`（同一主线工作根）。216 字节同、38 经原 smali 归一化相同、14 有内容差异。六族38类以外只有 SourceBar、SourceRuntime、SourceCard 三类不同；前两类包含公共释放修复，已通知131准备 writer纳入映射，SourceCard 保留版本专用资源适配。此观察仅针对当前装配输入，不代替最终 APK 或运行验证。L131 准备 writer仍只持新根 metadata／映射／recipe／freeze 写窗，未装配或生产；旧 overlay 观察错路径已限定修正，不重做已过步骤。

用户易读草稿已写 `docs/L双版本共同基线更新公告-20261212.md`、`docs/L双版本功能日志-20261212.md`，明确在途与实车待验。歌词诊断最多3份、每份512 KiB，外部存储 `Mutwindown/lyrics/lyric-events-{0,1,2}.log` 需单独取回；尚未证明原导出ZIP自动收录。无歌词全文、上游ID、私钥、令牌、完整VIN或激活码记录。最终双包身份、产物引用、成品验证结果及共同基线结论在实际结束后补记。

00:34:02 补记：PID23936 实际 native1，runner22764／wrapper 均 1。原 stderr 的真实失败为 `verify_release.py:333` → 原 `logcat_final` 禁止歌词诊断 owner 使用 `Ljava/io/`，与已授权 v12 bounded journal 冲突。它是旧验证策略冲突，不能描述为已证明歌词功能失败。限定 PID／父及直接子进程查询为 0，原 byte lock 实际非阻塞加锁、解锁成功且句柄已关闭；`final-schema-r2/execution/release-receipt.json` 保留原始事实。未重生产。

01:02 接续：`final-journal-r3` 独审 accepted，review SHA `4c8900f39f139536d7afff9b75a7205be62219f0d3575e852f999cf875982762`、subject seal `4878da434a9a4e813bd6b6598fa23e1f627b613af458e8ebc7a5d162f232082d`。只给歌词 owner 两个 journal 方法及六种类型设置有界例外，原完整 logcat 函数与三非歌词策略保持。129 原断言保留，唯一时间比较右项沿已审 helper；新内存变换 SHA `628b9cd96ae265a2273929f942639c362becea90b823d3ecf3d45c1eb24694ac`。主线 CreateNew grant 后唯一启动 runner22552／verifier21464，session90660，process-preflight17836、argv-probe16000 均 native0，TEMP/锁/环境核对通过。此补记时仍在途，无未来成功结论。

L131 A/B 准备交件已实际读回并核五份小件 SHA；准备命令 native／wrapper0，未装配或生产。38反馈叶来源已接收 r2，34替换／4不变。SourceBar／SourceRuntime 两项实际较新来源与121 parent expectedInputs、baselineProviders、当前装配及比较记录四者一致；主线在 `l131-lifecycle-source-choice-r2.json`（同一主线根，SHA `ed90e7a065f89055137c70c4232271491805e37dda0f4ce578a317125a9ea134`）记录来源选择，命令0，未复制。维护源码同步待121 verifier释放，避免改变在途冻结输入；131 writer仅准备新合同候选，不改共享 loader／binding／decoded。SourceCard仍保131专用资源映射。

01:26:06 真实终态补记：r3 verifier21464 native1、runner22552 native1/wrapper1；session90660工具0，但PowerShell LASTEXITCODE空且wrapper结果字段null，外层0不作成功。真实失败在verify496→release_contract1293，`assets/lyrics-build.json`旧计划after为`b5e589c2...`，本批binding.identityAsset、装配及最终签名APK实际均`dc4013e5...`；旧比较APK无该entry，before null正确。根因是prepare_templates继承parent计划后未更新这一身份项。原件不改，未重生产；限定PID21464/22552及直接子进程0，原byte锁实际加解并关闭，释放回执`final-journal-r3/execution/release-receipt.json`。新`final-identity-r4`仅准备精确内存投影候选，独审待收，未启动终检。

生命周期两轴补审已实读接收：Spec SHA`6dc2292051a2bbefc2ddd547999dbf06498ef09e91f5f79f4265347f0ccad7fb`，Standards SHA`ba6e1a8c6a0474301b2d1d76e5b774a89d1e7728ecd0780a58e9a4962860af1a`，均无blocking。隔离两源最小生成三条命令native0，25类；原整体比较exit1保留，逐方法及类外字段复核全部一致，差异为全类标签跨方法重用导致的归一化编号。补充接收`lifecycle-generation-reception-r2.json` SHA`2d2f3b327582aa09e10feaefe5665bead7bf0c75e45e7f2026011074f8f64382`，native0，未修改维护源或安装。L121后续终检仍消费原冻结，因此维护Java继续不动；L131复用已接收smali候选，不重生成全量。

03:39 接续实读：L121 已在02:02:18完成既有成品终检并释放，接收 `l121-final-r4-reception.json` SHA `85d6ee6998189da7a999ef3c03d4b0f6c70317d4ec6cd58fabdcf3713e96553e`，未重生产。维护两项生命周期源已在释放后应用，L131复用已接收局部生成，37叶实际装配及51功能叶核对完成；ABI受影响检查缺失／错误均0。L131 原builder18988仅生产一次，于02:59:17成功结束，entry31424／runner4316／PowerShell／工具均0，真实发行时间02:45:41；`l131-producer-reception-r1.json` 已接收并释放。

L131 首次final entry24656／runner33176于03:23:56真实1，失败为原 `verify_versions` 把 `V1.3.1-一` 文件标签与 `V1.3.1` 产品版本要求全等；未生成终检报告。原raw与真实退出、限定PID及直接子进程0、原byte lock加解关闭证据保留于 `l131-final-execution-r1`，不据此宣称歌词业务失败。`l131-final-label-r2` 仅对原verify内存增加输出隔离和精确版本label投影，先核原plan/meta全值、SHA及各自真实版本，再调用原全部版本条件；相对已审131变换的129条assert表达式与顺序全等，原AUDIT读取／ROOT／__file__保持。

独审交件 SHA `d4ec36f517dbc33cc3717509337a466b32ca2205556aa4a14eebef01bc862835`、review SHA `d025ca2f8e3c7333a9b78b3166b7c93217c99f55315103fb229df472dd4cf533` 已实际读回。wrapper `0ad85413ddd851894d4e31ef334ce50699bb5cd3ceebecbab3dbd97fd4cca710`、subject文件 `c2a18ece83cd8a7124f962047b157b1a91c75e9a83c8d1969fdd019831ed6e33`、runner与receiver均实核指定pin；subject seal `1a1eea74c2d3dbbf5b28ed6fed5c40d8302ba2b0dda70a18705c9d0fd7c3c04f`。唯一单次grant只授权final恢复，生产与collection均未授权。entry932／runner23972、session6705已实际启动，`l131-final-execution-r2/preflight.json` 记录process及argv探针native0、TEMP三项可写与原byte lock释放；目前尚无completion／新报告／退出终态，不能预填成功。所有本节相对路径位于 `E:/muwindown/.work/l121-mainline-succession-20261211-r1`。

### 2026-12-12 L双版本共同基线最终收口

L131唯一恢复终检entry932／runner23972、session6705于03:57:49成功结束，实际entry、runner native／wrapper、PowerShell及工具均0，stderr 0B。最终报告 `E:/muwindown/HozonMultiWindow-app-enhance/.work/release-multiwindow-full-053333-20261212-lyrics-feedback-131-full/final-label-r2/final-verification.json` SHA `42521bd5e022610adcc62bd17947ebaef2c8f6907ba9dc4dc574f49dc2150956` 已实读，与completion引用一致。report exitCode／independentStructureExitCode0，currentInputMapEqualsProducerRecord／identityAndCompatibilityUnchanged／historicalOutUnchanged均true，runtimeVerified false；3DEX共11,377类。原验证源码SHA `02917a42d55dc591f7c75840427e88a4f6d09f83859e15fa5f9efd42cdb9fa34`、最终变换SHA `77522da0ab69e4bc0f1bed007de9bdbda5efdc8d41cf41ad157847521fa337e4`，不能称原脚本字节未变直接成功。

L131四件已接收，buildId `multiwindow-full-05.33.33-20261212-lyrics-feedback-131-full`，真实发行时间2026-12-12 02:45:41。均在维护根out：APK 207599850B／SHA `b0c274df5fa0de10bda72ae791f0fdb1c871cc034e9999ec9781d34f2fd35f4d`；AEP `多窗口桌面-哪吒 L（EP32）-V1.3.1-一-2026-1212-0245.aep` 207632042B／SHA `64e3eca0c5f24cedd3cff300b2446b48a552256ef22cd910cf04752f15a9462f`；同buildId发行JSON 2187574B／SHA `c6b1e925775153af6fcef8bba4f92344e335beb6118a3fa2f2a481410785ada4`；aep.json 1252B／SHA `ef1f5e6fd670099313dc89b8ecd3687cd733309329f6d8a00ba5a8853963cd84`。生成自检payloadVerified及apkSignatureVerified true、envelopeVerified false；独立structure0。作者、稳定enhancementId及VIN模式保持。

主线预先定位外PS回执键名与原receiver不一致，没有运行原receiver制造可避免的KeyError。只新建 `receive_131_final_schema_r2.py`，SHA `6b40f8ccb1c93363723162ebeed02c85c107cc0f7ccedf447ddf6d1fbf47bd84`；原receiver SHA `113822d057293def760e0bca87c71baf658d0faf427696edb6e3a8e2687220ee`不改。独审交件 `E:/muwindown/.work/l131-lyrics-feedback-20261211-r1/independent-review/l131-reception-schema-r2/delivery.md` SHA `5393d3e5576d324262b215bf6d55dbe5158ea74997706ecc7ee0d4c46af73292` 已实读接受，静态native／wrapper0；唯一内存字段名替换后原17条接收断言顺序保持，报告／退出／大小／binding／PID／byte lock流程继续执行，transform SHA `b636f015b760106e8c31de3180e2b5f8a60006d46ce115eedb4d47f1a3caa92f`。原PS回执保留；adapter实际native／PowerShell／工具0，未执行verifier或producer。接收 `l131-final-reception-r1.json` SHA `3f5c7f8a442e3a97ec0b06169bbf65ad52753b5e62b6632ba9610057bdbcaa74`，附加schema receipt SHA `b6b61732ffcbb3eddbf2c078346250cba74f43ebccb0d9d1e476cb8e31b5048c`。限定932／23972及直接子进程查询0，真实audit/build-work/aep-build.lock非阻塞加锁／解锁成功且句柄关闭，写窗释放，不宣称全局无进程。

`receive_common_baseline.py` 实际native／PowerShell／工具0；已接收共同基线 `common-baseline-reception-r1.json` SHA `fa1d7f3e532ded7c12897819f0ae3a92fb165ccfecd2bd6825205c9d8d66912d`。268公共生成类中252同字节、15继承canonical等效、1为SourceCard版本资源适配；sixLyricsFixFamiliesAligned／twoLifecycleFixesAligned／allExistingFullFeaturesRetainedByPerPackageFinalChecks／nextFeatureBaselineReady均true，runtimeVerified false。OEM／宿主／资源／Manifest／兼容条件、L121历史SR补层与L131绑定、发行时间及DEX布局保持各版本边界。L121没有重生产，L131原builder只生产一次，没有重复OEM解包、全量生成或大件hash扫描。

本地主线出包报告、用户更新公告与功能日志已按真实终态更新，列双包地址、四件大小／摘要、各层退出、共同基线、诊断取回与实车待验。继续未新增或运行单元测试，未collection安装／执行、CURRENT、台账、preview、ADB／安装、实际发码、完整信封解密、远端发布、Git提交推送或清理。旧v2–v11分析器兼容缺口仍为继承限制，不据此改包。最终交付为两个离线已验证本地包及共同开发基线，未宣称正式发码工具接入或实车成功。

### 2026-12-13 车1最新L121广播准备：待驻车

用户授权广播最新L121，按app-enhance设备验证流程核唯一设备10.66.40.10:35555及本批2214制品。准备runner／PowerShell均0，AEP实际大小及SHA匹配已接收交付记录；车型5、05.30.47、ROOT和ARM64匹配。当前截图显示D挡，系统driving state为unknown，未确认驻车，故暂停设备操作。未上传、监听或广播，未安装、重启、读码或发码，无本批后台进程或锁。精确原始结果及接续边界见 `E:/muwindown/日志/桌面/261213-car1-l121-r1/接收.md`；待实际驻车后续接，不将准备完成记为导入成功。

后继用户明确回复“本次可以上传”，在已知暂停原因后授权继续原广播任务；本次操作授权不作为驻车事实。沿同一已验2214制品完成单次上传、车端AEP摘要核对、广播及终态监听，车端12-13 08:23:09.668记录增强成功。目标挂载APK SHA-256 `af87de0fbc97926415df8fcca3f45fa8f3831d1e1308816608d6f227f2e6f535`与本次最终成品一致，桌面PID7341在运行；截图有歌词内容，不称全部歌词或SR功能已验。import／verify实际child及PowerShell外层均0；监听27192由本采集器收尾终止，真实exit1且定点查询已退出。未读码发码、force-stop、重启、清数据或执行车辆控制，设备源AEP保留。精确raw、各级退出和边界见 `E:/muwindown/日志/桌面/261213-car1-l121-r1/结论.md`；未更新CURRENT、台账或提交设备日志。

### 2026-12-13 车1音乐卡片未跟随吒友：只读确认

用户授权查询当前吒友播放但卡片未切源。10:20现场media显示io.neta.music真实PLAYING《九张机》/叶炫清，卡片截图仍是蓝牙/Not Provided；喜马拉雅UID10030的会话state=null。桌面PID9393的music_follow两次实际reason9，playing1、null_uid10030，10:20:21 count599→10:23:48 count749。设备保护存储实际配置包含吒友成员，但selected_key仍为oem:bluetooth。对应Java命中原已交付generation pin，当前包smali命中expected-inputs；已确认是全局扫描遇其他会话空状态就返回的阻断，未签其余下游门全过，也未据此归因最新SR变更新增。11月20日有同类网易空状态历史记录。

首get-state1后显式connect/state0；首音源配置读取1因credential user0路径不存在，原件保留，定点device-protected路径观察0。初采6ADB均0，补采3ADB0/配置1使外层1如实保留；最终小件来源核对及配置位置查询0。未改产品/配置、切歌、构建、安装、重启、广播或重复大包hash，无持续采集器/产品锁。根因、修复边界和原始退出见 `E:/muwindown/日志/桌面/261213-source-switch-r1/结论.md`，尚未实施修复。

### 2026-12-13 音乐自动切源修复与L121车验准备

用户授权实施并写入项目记忆，完成后上传车1实机验证。维护Java定点修改PlaybackSourceFollower、SelectedObservationOwner及FollowDiagnostics；完整扫描未知会话，唯一明确PLAYING仍过原身份/成员/token/稳定与手动门，无关未知不再全局否决；无PLAYING仅允许原绑定且状态已知的延续，选中自身未知仍拒绝恢复，多PLAYING继续拒绝。补充有界music_arbitration和既有离线导出入口，不伪造绑定或像素成功。

隔离批 `E:/muwindown/.work/build/music-follow/261213-r1`：局部Java编译/D8及18类闭包成功，实际14类改变；受影响smali静态148方法、汇编回读、双版既有接口保持及旧真实日志导出通过，未新增/运行单元测试。首次导出入口缩进、第二次辅助脚本漏宿主ABI、第三次附带smali类无main失败均保留原件和真实退出；成功编译/D8不重跑，最终通过continuation-r4/result.json。L121以已接收261212-sr装配为parent，未变叶仅同文件只读链接，新类与identity独立。新包合同/验包适配沿可见独审，尚未生产。L131只做接口核验，未新出包。

车1本批只读连车全部命令0；10:58:46截图明确P挡、快充中。吒友真实PLAYING《太聪明》/陈绮贞、喜马拉雅state=null，卡片仍蓝牙未连接，selected_key=oem:bluetooth。未切歌或控制车辆；本批设备证据 `E:/muwindown/日志/桌面/261213-source-follow-fix-r1`。当前完整包、导入及功能验证仍待，不沿用早上旧包成功代替本次。

本批后续真实完成：可见独审两件accepted已读回接收，原完整builder PID8284于11:20:30退出0、外层0；最终同件verifier PID28628于11:24:16退出0、外层0。最终11,855类集合/分区与14变更类匹配，APK签名/运行库/全DEX及AEP create自检/独立structure通过，四件同文件归档到out/1.2.1/full，精确摘要见docs/builds/261213-follow/delivery.json。原builder封存回执期间仅等待，无重复构建或生成；producer/verifier已释放，未清理。

11:25新鲜截图确认P挡充电后执行一次上传及广播，11:30:44.560车端增强成功；挂载APK SHA=e7f6c3333e4531955615bc5044477d66f49737fb193ae55a3c0fe6b7a97b7c3c匹配最终签名包，新桌面PID27097日志带本批buildId。设备四阶段runner/PowerShell及ADB均0；监听18020由本采集器终止实际1单列，本机定点收尾0匹配，无本轮持续采集。a1选源已由旧蓝牙变吒友，卡片源名为吒友但等待播放器连接，同轮吒友/喜马均无会话且无PLAYING，只有NO_PLAYING日志，不能据此签原触发场景修复验收。a1截图D挡，发现后停止后续ADB与播放动作；待驻车后继续真实绑定和同曲像素复测。收尾本地foreach直接接管道导致ParserError外层1，定点更正读取0，未设备操作/产品失败。机器边界与原raw见本批车验目录function-verification.json及结论.md；未force-stop/重启/清数据/读码发码/重发/提交推送，L131未新出包。
