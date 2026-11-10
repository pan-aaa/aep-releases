# SR Java 显示生命周期最小诊断候选（2026-11-10）

已完成隔离候选，当前结论仍是“历史 SR 显示异常原因未定”。现有记录缺少同进程代次、对象进入次数、同一 Java 任务及页面/显隐边界的关联，因此有必要补最小诊断。候选复用原 TurnDiagnostics 后台队列，覆盖 helper paused/currentSR/init、切窗/ActivityState/ViewState 请求、SHOW_STATE/LOADING_STATE回调、Unity wrapper/player/focus/Surface 及合法卡片页边界。未集成或打包，须另审后才可纳入包；歌词包不等待。

输入是41份逐文件固定的当前工作树资料，不是对已发布 V215 APK 的重新认证。INPUTS.json 与 SUPPLEMENT.json 给出源路径、字节数和SHA256。此次没有重新拉取或解析旧长日志、旧 native 窗口，未连接设备/网络、未执行应用、未新开代理或聊天。明确写入仅在本独占目录，生产、索引、设备、SO和原两份封存不改。核验时41份原来源均未漂移，原封存的已固定REPORT/manifest/receipt仍一致。

|范围|现有记录的缺口|候选新增观察|保留未知|
|---|---|---|---|
|paused/currentSR/init|sObserveSR独立标签1秒节流，缺进程/owner代次；同步F10写入|七个稀疏点改成固定字段、原worker写入；setter同值抑制|非原子读取；Java init标记不证明native camera init|
|Show/Hide请求与回调|Java没有已定位的直接native Show/Hide API，switchwindow/SHOW_STATE在普通日志；旧bridge只白名单ADAS_SIGNAL|捕获原 switchwindow 请求与原解析回调；一条Java task令牌关联post/SendObj边界|无法证明native Show/Hide实际执行、delegate存在或回调属于哪条请求；始终unknown|
|Activity/ViewState|普通日志缺结构化因果；ACTIVITY_STATE实际由sendFrameDropState生成；检查范围未定位本地VIEW_STATE生产者|共同发送边界只读原CarMapData中实际对应参数，用固定枚举和长度；不人为造消息|若消息绕过此边界则不覆盖；后台原对象是否变化未知；bridge参数明确是请求捕获副本|
|Activity/Unity wrapper|普通onPause/onResume/onDestroy日志可能混淆wrapper返回与player调用|分别记录方法入/返、实际pause/resume/destroy正常返回、focus原参数|不额外获取Activity/View属性；不确认前台、native资源状态或帧呈现|
|页面/Surface|原turn_diag.card_page_return只有页码；Surface日志无统一关联|CardScrollLayout原setOverridePage请求、三处非构造器currentPage写入、attach/detach、方法正常返回；原Surface.setVisibility返回|原始逻辑页码不固定映射成SR/胎压；视觉页面、遮挡、动画完成与像素均未知；EP40/41独立faultViewHide仍主要由原turn_diag观察|

资源窗口只给粗粒度运行线索，不能代替故障时 SR 前台证据。旧短报告固定为243行、07:08:24.679—39.124；接收计数/FPS/GC没有同帧相机、页面或像素关联。本候选不把收包/发送返回称为渲染确认，也不改用数据有效规则掩盖显示问题。原静态报告中Show/Hide在camera为空时仍可能callback(true)、SR Inited不证明camera init、receive计数先于Draw等边界继续成立；这里只复用已封存结论，不重做native调查。

实现位于 candidate/target/java 的TurnDiagnostics源码、candidate/target/decoded 的5份宿主方法候选及diffs。宿主19个已有方法加入45个可去除的诊断块，另有10个捕获Throwable的只读helper和一个task诊断long字段。完整生成家族在 build-r4/generated，8类须保持成套；build-r4/combined.dex仅为13类离线组合验证DEX，不能拿来覆盖应用完整DEX。INTEGRATION.json列出每个候选路径、目标分区、摘要及方法范围。

新增路径没有磁盘调用、任意消息序列化、UI getter或业务setter。所有SR日志格式化和F10 sink/counter调用在原writer的SrEntry.run；沿用原1个worker、64项共享队列及2×10,000,000字节F10边界。独立SR tryLock、16个弱引用对象槽、4条/秒/突发16、最多4096次入队尝试/进程；没有补报定时器。达到限额可能静默，空白日志不代表业务未运行。原高频sObserveSR等其他日志保留，不能据此声称整个应用无主线程日志I/O。READING.md定义字段、枚举、时序及丢失语义。

实际离线验证已通过：JDK17 javac --release8（真实android.jar）、宿主ABI派生compile-only stubs、D8 minApi28、apktool2.12.1公共smali API组合汇编，以及原固定RuntimeDex同reader两次反汇编。8个生成类全部收集且无stub泄漏；13类反汇编往返文本一致；生成家族经过宿主组合汇编后仍逐字节一致。源与编码后检查覆盖155个方法、1299次invoke、79处布尔字段与247个wide操作数，当前检查无错误/未解析继承成员。VERIFICATION.json还验证三个增大locals的方法均无v编号参数别名、Java及宿主去除诊断后原文一致、41份来源不漂移。REVIEW-NOTES.md记录插入点寄存器活跃值自查。

build-r4/COMMANDS.json保存12个真实工具命令的完整argv、工作目录、UTC起止、退出码与原始stdout/stderr，TOOLS.json给出实际工具路径/大小/摘要，BUILD-SOURCES.json绑定实际编译输入。探索与失败留在EXPLORATION.md、build-r1/r2/r3；未删除失败记录或断言。未新增/运行单元测试；没有APK/AEP、签名、安装、ART完整验证或车机功能/性能验收，不能称为修复或运行通过。

后续集成必须以当时主线为准核对快照哈希，再按diffs/EDITS的方法与新helper/字段合入，重新生成完整TurnDiagnostics家族，不能历史整文件覆盖并行修改。生产feature-generation的compile-only ABI资料还需按本候选HOST-ABI补CarSettingData和CarMapData两个字段并更新实际宿主/生成摘要，随后执行生产唯一构建入口；本轮不改该元数据。正常生命周期、重复setter/请求、无player/no-op切页、回调缺号、task交错、队列/槽/预算耗尽、销毁后重入及写失败均需要后续受权运行观察；本轮不执行这些场景。独立审查尤其核对每秒/进程封顶是否适合目标诊断时长、共享队列竞争，以及Java请求/页面观察的覆盖边界。

只读复查命令（不启动应用、不改候选）：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-java-display-lifecycle-candidate-20261110/finalize.py' audit --sources
```

SHA256.json绑定目录文件集，SEAL-RECEIPT.json绑定manifest。它们是本地完整性记录，不是外部签名或设备认证。
