# V2.0.5 图标修订独立源码审查

依据原冻结快照 `inputs/20261107T123455452677/manifest.json`，SHA-256 `df34d29e823661760f2539751b4ad34b74b1f352258095814e140ae5957f8a31`。10项交接冻结摘要和103项副本均独立检查；恢复时仅两份说明文档更新，代码、配置与生成记录未漂移。本报告按冻结规格审查，不将主线自审当独立结论。编号源码和精确差异见source-numbered/、source-diff/及source-evidence.json。

按本轮“不新增子代理”的明确限制，在本会话分别完成规格与规范审查；未启动并行子代理。以下通过均为源码静态路径，不是实车画面结果。

## 规格审查

| 核验点 | 独立判断及依据 |
| --- | --- |
| ADAS关闭后的恢复初图 | 通过。MainActivity.onCreate第2884行先ssInit，ssInit从roadtest_sp读取adas_always_on并写sAdasAlwaysOn（RoadTestReceiver 101–109）；同一onCreate第3324行才初始化四按钮。initRightFaultView 1076–1088按该布尔值选择ss_acc_on/ss_acc_off，无条件ON已去除。此处读取的是恢复的选项，不是车辆ADAS实际激活状态。 |
| 保存路径与四槽 | 通过。四个save方法保留getSharedPreferences/edit/put/apply和RoadTestLog调用，在原日志之后添加setIcon。槽0=ADAS、1=NNP暂停色带选项、2=命名、3=LCC色带选项；MainActivity四次bind与保存端完全一致。save仍是apply语义，没有增加磁盘成功回执。 |
| ADAS保存入口覆盖 | 通过当前静态调用方。自定义AdasToggleClickListener.onClick、WidgetButtonManager的ADAS点击lambda、ROADTEST adas_off/adas_on均先更新sAdasAlwaysOn再ssSaveState。新setIcon因此覆盖这些既有入口；未改原ssRefreshAdasIcons及其业务副作用。 |
| 其他选项入口覆盖 | NNP选项由SwapClickListener写sNnpIconOn再ssSaveNnpIcon；LCC由LccBandClickListener及ROADTEST lcc_on/off先赋静态值再ssSaveLccBand。命名由NamingModeClickListener/ROADTEST naming_next进入ssNextNamingMode，先更新sNamingMode再ssSaveNamingMode。ROADTEST八条命令不含NNP选项命令，本轮没有凭空新增该命令。直接调用保存函数本身仍不负责改业务静态字段；已找到的业务调用方负责先赋值。 |
| 图标值映射 | 通过。ADAS false/true为0x7f070565/564；NNP选项复用SwapClickListener.iconOf，false=0x7f0700b9(active)、true=0x7f0700bd(suspend)；LCC复用iconOf，false=0x7f07056d、true=56c；命名复用iconOfMode，0/1/2/3为NNP/NCA/NOA/MMP（0b9/566/569/56e）。编号源码及冻结public.xml确认资源身份。未新建映射算法或把显示选项解释成真实LCC/NNP激活。 |
| 新旧Activity交接 | 通过。ShortcutButtonIcons.java 19–25：切换owner先clear全部四槽，再绑定当前Activity弱引用和对应按钮弱引用。四次bind同一owner时保留已登记槽。47–53：release只清除同一owner；A绑定→B绑定→A销毁不会清B，B销毁则清B。没有延迟任务或旧队列回放。MainActivity.onDestroy在原NavCollectionButton.detach及super之前release。 |
| 引用范围 | 新桥接静态字段只持有弱引用数组、弱owner及限频时间，不新增Activity/View强引用、业务状态副本、监听器、定时器或队列。ImageView由原宿主以applicationContext创建，但bind显式传p0作为owner，不依赖View.getContext推断Activity。原RoadTestReceiver.mActivity强引用是既有行为，本轮不声称已经消除全部历史生命周期问题。 |
| 主线程与调用路径 | 通过声明的有限范围。bind/setIcon/release都在访问共享引用前检查Looper；当前找到的调用源是Activity初始化/销毁、View点击（包括WidgetButtonManager实际setOnClickListener绑定）及ssInit用无Handler重载注册的动态接收器。主线程串行消除这些调用之间的并发更新；setIcon不向其他线程投递，后台调用直接放弃，不能称其支持任意线程。没有运行时线程追踪证据。 |
| 空/销毁/非法输入 | owner为空或isDestroyed时clear；按钮已回收、无效槽或后台线程不执行资源更新。bind拒绝空Activity/按钮/非法槽。调用参数resourceId均来自既有固定资源映射；当前宿主创建四个ImageView后逐个绑定。 |
| 异常处理 | setImageResource的RuntimeException被catch，elapsedRealtime间隔至少5000ms才记录异常类名。没有将resource更新异常直接抛回宿主；未将此局部catch描述为覆盖所有分配/虚拟机错误。原点击listener本身的资源更新及原存储异常路径仍保留，没有声称全应用异常已修复。 |
| 采集绑定与销毁 | 源码精确增量仅MainActivity.initRightFaultView/onDestroy和RoadTestReceiver四save。onCreate未改，NavCollector.initialize保留；initRightFaultView内原NavCollectionButton.bind指令保留；onDestroy中原detach保留。八个采集生成类与1119文件摘要逐个一致，四个采集Java及两个既有日志Java也未改。 |
| F1/F10与其他行为 | 相对1119的decoded全清单仅三文件变化；非上述方法及类外内容未改；receiver四save完整原前缀（包括原日志）保留。ROADTEST注册、权限、命令分支、旧日志开关、导航/几何、SO、资源及按钮布局不在增量中。最终成品保持情况另以独立DEX/归档比较证明。 |

## 规范审查

权威源为 `target/java/com/hozonauto/multiwindow/ui/ShortcutButtonIcons.java`，SHA-256 `c5644f34f841722eb0c326ab7104c6f831a04f59353e0bf459aaefb09f773f6d`；生成smali SHA-256 `67066fca9ce59c48b684a302e92be0adb8f20e6e541f68eb2e9c4aa5993eb911`。本轮未手工修生成smali；只读核对既有生成报告，不重新编译产品。

source-contract.json已独立确认：相对1119的14,440个decoded输入只有MainActivity、RoadTestReceiver、新图标类三文件变化；精确六方法，宿主.locals、字段/类外内容及其余方法保持。五个feature Java生成九类，未解析类0，生成静态检查错误0，八条生成命令的既有记录均退出0。整个target/java是七文件，另两文件为既有日志Java，不能混称此次新增或feature生成源。

接口只承担当前四按钮资源更新；状态仍由原宿主拥有，采用原映射函数，不扩张车辆命令或动态布局职责。固定四槽的数字和ADAS ON/OFF两处分支是小范围的当前宿主接线，未发现需要阻塞本修订的规范违规或坏味道。无AGENTS.md/CODING_STANDARDS/CONTRIBUTING文件被本轮已用搜索发现；沿用app-enhance的权威Java、方法级宿主修改、最终成品与设备证据分层规范。

规格轴确认问题0项；规范轴确认问题0项。最终包核验终态与适用build-id以RESULT.md为准。

上述0项只针对本轮图标增量。协调者随后补充的G05为几何链已知未闭环限制：本线独立确认其EnvironmentData来源摘要及当前成品一致性，但没有在本轮重新完成几何审查或验证修复。因此不能由本报告推导整包没有发行限制。触发前提、来源快照和交付边界见RESULT.md及supplemental-inputs/。

## 设备未验证

ADAS保存false后重启/Activity重建的实际图标、ROADTEST命令真实可达性及画面刷新、WidgetButtonManager入口同步、昼夜资源效果、切页/销毁重建/遮挡/点击、偏好实际落盘、ART反射/类加载及AEP导入运行均未执行。没有实际广播、采集、车辆动作或性能实测。本轮不替后续几何/LCC线给结论，也不改变旧V2.0.4验收文件。
