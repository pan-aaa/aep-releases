# 首批规格实施记录（2026-12-08）

权威规格：specs/l-feature-adaptation/spec.md，SHA-256 556BD79AE7114056325B1CA1DB2DC6DAEDC996D661FDB8DD20981221179368FC；实施前读盘匹配。原 APK SHA-256 B082F987A9004EC30DE6F96AF04E8B912612F507540B63FE3EA4D710DA96A02E。分支 main，实施前 HEAD 5d3a80c8a456d63f1257bd93c7bfd1a4213fd92c。本记录代表部分实施，不能替代全规格完成或动态验收。

## 授权与技能适用

本会话唯一产品写入，主线 01a233ef-7539-72f3-abcc-913539563662/local 监督和最终验证。仅新根原包/reference、新写 Java 与公共固定工具/协议；未读旧猎装实现、L 源码或凭据；未操作新根之外的正式 target、CURRENT、map 或发行树。

已读 implement、test-driven-development、tdd、app-enhance 及其 SOP/smali、systematic-debugging、code-review。APK 专用 SOP“禁止新增/运行单元测试”与通用 TDD 冲突，本次派发明确要求遵守更具体规则。因此没有创建/运行单元测试，没有 RED/GREEN/TDD 成功声明；以真实编译、方法级差异及全树结构审查取证。三处高层接缝的动态行为均未执行。

主线补充授权允许可逆工程日志默认值，不称用户冻结决定。音乐行为、控制预算和产品身份仍待定。没有生成作者、签名、keystore、enhancement 身份，没有签名、AEP、安装、ADB 或车辆操作。

## 实施与识别边界

Diagnostic.java 提供 logcat 八字段封套、五 module 与受控枚举；接口不接受任意文本、异常、Bundle、token 或车辆/媒体正文。SrNaming.java 实现初始 PILOT、独立两槽、各首次0、四档循环、恢复、无效值回退、UNKNOWN 保持。只持久化档位，不持久化分支。同步 commit 回执和读回决定 saved，点击变化本身不冒称落盘成功。失败保留内存选择并报告。UI 刷新最多一个待运行任务，明确状态事件在入队前处理，不被后来的 UNKNOWN 丢掉。

activity_main.xml 仅在 right_fault_frame 内新增 NamingButton，卡片相对 top/end，144×56 dip，边距32 dip；无速度、停车或激活门控。原告警、忽略按钮和导航保留；三种区域、insets/裁剪/遮挡未实测。

DrivingStatusHelper.updateNnpState 只在方法开头加原始状态观察。原生产链为 IntelligenceDrivingManager → DrivingStatusHelper → callBackState(3000, normalized) → AdasView$3 → AdasNnpView → updateStateShow；PILOT 内部事件2000、NNP 3000不是 HAL 属性号。原归一化 raw0/6→0，1→1(standby)，2/3→2(active)，4→3(suspend)，5→4，再调用 nnpPilotState。未知 raw 在原 helper 复用缓存，故观察接原始值而非缓存重播。

当前 raw2/3/4 接受 NNP，raw5 接受 PILOT；raw0/1/6、越界和暂缺为 UNKNOWN，不从停车、缺失、尺寸或独立 PILOT 缓存推断。raw1 的原 standby 方法可显示 PILOT 或 NNP，故保守不判。此为静态显示分支映射；车端有效性、服务重连和断流未验。

AdasNnpView.nnpIconSetImage 仅替换原 setImageDrawable 调用：保留原 PNG 上部状态图形和字幕颜色，底部名称按有效分支当前槽替换；可见性/点击/系统栏派发不改。原 PNG 已定点检视，裁剪比例0.75、字高0.20、基线0.96为工程初始值，视觉未动态验。非 BitmapDrawable 保留原图并记录 unknown，不宣称替换成功。宿主两个方法调用点核查与字节逆向还原见静态审计。

MusicDiscovery.java 只读固定研究目标 io.neta.music 的包、应用/服务启用、明确组件导出及是否声明权限；缺包或不可见为 absent_or_hidden。探测不授身份/连接/控制权。**没有宿主调用，没有管理 UI、添加、移除、持久化、选源或控制**；不是音乐 MVP 完成。固定协议 pin 为7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5，Manifest/version内存复核摘要匹配，版本0.0.22/code22，服务为 Media3 MediaSessionService，未当 legacy MediaBrowserService。

## 日志工程默认（正式合同仍待冻结）

TAG=SFeatureDiag；单条768 ASCII bytes；单段1、队列0、无后台刷新/重试。1000 ms窗口：全局32条、每event4条、每受控source12条；每10000 ms最多额外1条 drop_summary，下一实际事件触发，空闲不主动唤醒。连续相同事件在窗口内聚合，抑制/限频/超长/输出失败分别计数，INT_MAX饱和，摘要成功写入后清零，失败保留。超长整条丢弃，无递归摘要或无界分段。

session为进程随机UUID，无设备/账号/车辆内容；seq每次尝试递增（包括丢弃），缺口可由后续事件/摘要解释，LONG_MAX重新建session从1开始。系统logcat丢失不在应用计数覆盖内。全部白名单以Diagnostic枚举为准；branch=-1/0/1，before/after=-1..4，count=0..65535。五module预留不等于五模块已有采样，不能伪造音乐/恢复/歌词成功。

## 编译、失败及恢复

各批次均在新根 .work/implementation-20261208-*，freeze.json 固定工具/输入SHA、完整argv、工作目录、TEMP/TMP/TMPDIR、实际compile.lock。argv原生Python echo逐项回读。各命令probe/stdout/stderr原始日志与native-exits或result、wrapper-exit分开记码。无单元测试。

| 批次 | 真实退出码及边界 |
| --- | --- |
| r1 | prepare=0、javac=0；class-inventory失败，driver/wrapper=1；D8未执行。actual15/planned14，唯一差集MusicDiscovery$1.class为Java8私有构造访问合成桥。保留断言、补确切映射；原证据class-inventory.json/driver.raw.log/native-exits.json/wrapper-exit.json。 |
| r1-recovery | 原输入pin复核、复用javac；D8=0、baksmali CLI=1，driver/wrapper=1；host汇编未执行。javap证明内置Main无public static main；smali-api.raw.log/apktool-api.raw.log/dexbuilder-api.raw.log保留签名。javap总码0不掩盖个别不存在类的诊断。 |
| r1-baksmali | 同一pin JAR的OfflineDex薄API桥；adapter-javac/baksmali-api/driver/wrapper=0，未重跑已成功javac/D8。 |
| r2-java | 图标字幕接线后javac/driver/wrapper=0；Android36桩对必须覆盖的Drawable.getOpacity报告1条废弃警告，未隐藏。 |
| r2-dex | 16个class递归清点全交D8；D8/adapter-javac/baksmali-api/driver/wrapper=0，同源smali及SHA见generated-files.json。 |
| public-pin | 原生/wrapper=0，r1/public-pin.json与public-pin.raw.log；只在内存读取固定公开Manifest/version，不存或复制上游实现。 |

当前入口 scripts/local_feature_build.py：prepare-java/run，冻结成功class后prepare-dex/run，最后prepare-apk/run；每阶段独立配方。OfflineDex.java只进入工具class，不进入产品DEX。早期失败脚本/raw保留现场，当前入口不调用错误CLI。全部已结束批次均释放锁/子进程。

完整 unsigned 编译、包内读回、双轴code-review及commit回执将在后续追加；此处不提前宣称成功。

## 36故事与三接缝覆盖

| 故事 | 静态覆盖与未完成边界 |
| --- | --- |
| 1 | 卡内按钮接线；卡片显示/隐藏动态未验。 |
| 2 | 无速度/停车/激活禁用门控；停车点击未验。 |
| 3 | 进程PILOT，首次0=LCC，有效保存优先；启动未验。 |
| 4 | 两分支各四档循环并更新字幕；动态未验。 |
| 5 | raw2/3/4明确NNP，raw1保守未知；车端有效性未验。 |
| 6 | 独立NNP首次0=NNP；动态未验。 |
| 7 | UNKNOWN不改分支/槽；断流重连未验。 |
| 8 | 仅raw5正向PILOT；不由缺失/停车/尺寸推断。 |
| 9 | 两键独立持久化；设备存储故障未验。 |
| 10 | 切分支取各槽不清零；往返组合未验。 |
| 11 | 重附着恢复展示，进程恢复两槽/默认分支；切页重启未验。 |
| 12 | 无screen_mode分支输入；三种模式未验。 |
| 13 | 卡片相对锚定、保原告警；三布局/insets/遮挡未验。 |
| 14 | 研究目标只读探测已编译；候选身份/管理入口待冻，未接UI。 |
| 15 | visible/absent_or_hidden/denied/failed分离；无真实采样或UI。 |
| 16 | 添加未实施：候选身份、添加/存储语义待冻。 |
| 17 | 移除未实施：当前源副作用待冻。 |
| 18 | 探测与身份/连接分离；member/selected/effective未实现。 |
| 19 | 目录恢复未实施：持久化/选择语义待冻。 |
| 20 | 应用/服务启用事实探测；身份更新和包变化未实现。 |
| 21 | 管理UI未实施；三布局、扫描代次及窗口释放未验。 |
| 22 | 条件暂缓：动作集合、路由/权限/唯一会话未冻。 |
| 23 | seek暂缓：实时能力/曲目/容差/观察预算未冻。 |
| 24 | 无第三方控制入口；完整门控未实现，不称支持。 |
| 25 | 控制/派发/观察/超时未实现；不伪报结果。 |
| 26 | SR旧视图点击核附着/可见；音乐租约/旧回调隔离待选。 |
| 27 | 会话恢复未实现；探测不等于播放恢复。 |
| 28 | 探测不授身份/控制权；重绑定待选/待冻。 |
| 29 | OEM选源链不改；第三方交接/取消/释放待选。 |
| 30 | 歌词后置，未显示/解析/供词。 |
| 31 | 未加歌词缓存；歌词清理/旧词拒绝后续独立实施。 |
| 32 | D0/SR关键链有八字段；音乐未接线不得伪报采样。 |
| 33 | 默认/明确输入/未知/切换/两槽恢复分离；日志画面未配对验。 |
| 34 | 未知/失败/跳过/未支持受控分离；音乐实际门控待实施。 |
| 35 | API白名单/限长/限频/容量有界；工程默认待正式冻，无动态压力或零丢失声明。 |
| 36 | pin、覆盖、失败恢复、阻断分列；非全规格完成。 |

SR卡片接缝已有生产接线；音乐卡片交互接缝尚未接线；共用输出接缝只有SR实际调用。六步SR组合、三种尺寸、音乐权限/唯一session、真实出声、生命周期竞态及所有日志/画面对照均未运行。

## 后续最小决定

音乐需冻结候选/签名身份策略、入口和添加语义，是否纳入移除/选择/持久化；再定自动播放/移除当前源/OEM回退副作用。控制/恢复需选能力并冻合法路由、实时actions/commands、唯一会话、预算和取消/释放。歌词后置。日志默认待正式复核，阶段门槛与动态授权待定。产品安装/升级/版本/签名/增强身份缺失，本次不出可发行包，不触发发码工具接入。
