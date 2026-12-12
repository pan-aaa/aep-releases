# 猎装路线 A r2.1 实测修订

本轮依据用户回传 EP41_1211-082434_all_g3tbl3.zip 与两张车端截图修复。用户确认所测为路线 A；此前依据旧 Diagnostic.BUILD 或日志时间推断不是路线 A 的结论已撤回。旧 BUILD 标识未随路线 A 更新，不能用于排除该包。

## 已定位与修改

1. SR 页底部自定义行在 wrap_content 宿主中使用 ConstraintLayout 0dp 匹配约束，日志出现 896 与 0 交替宽度；零宽容量判断使增强按钮不可见。行改为 wrap_content 提供自身宽度；按钮可见性在最终布局时提交，移除子可见性回调引发的重复 requestLayout。六个 OEM ImageView 的 ID、属性和对象保留。实车是否稳定显示仍须验证。
2. activity_main 的 right_fault_frame 根本没有 NamingButton。本轮在原故障层内添加右上圆形按钮，避开底部忽略按钮，与 SR 按钮共用原命名状态。新增实例自动取得独立 View ID，尺寸诊断带 host=0/1 区分底部行和故障页。
3. 原路线 A 发现器只有一个固定“原厂音源”，连接时只读取 getCurrentMode，没有执行选择。OEM 侧现在读取 SoundIconViewHelper 当前真实 iconList，每个成员绑定其 SoundIconBean.mediaSource；连接按已选 ID 调用 OEM setCurrentMode 和 pauseAndPlaySource。第三方侧新增独立的 Android Framework MediaBrowser/MediaController 接收链，连接所选公开媒体服务，验证组件、会话包名、证书、UID、安装/更新时间后接收 metadata 与 PlaybackState；仅当现有 MEDIA_CONTENT_CONTROL 已获授权时使用所选包唯一的系统会话，不请求或自动授予权限。不将第三方映射成 OEM 数字源。旧记录不可用时显示并允许移除，不冒充新的可连接源。
4. 播放/切歌原回执在下一次轮询时无条件报告成功。本轮改为等待播放状态改变、曲目摘要改变或进度接近目标；超时保留 submitted_unobserved，不把请求提交等同播放成功。
5. 兼容早期保存目录中的 browser/research 类型，将其读入公开媒体服务核验流程；兼容旧证书摘要分隔格式，不清空已有成员。此前新枚举不能解析旧类型，会把整个目录判为 malformed 并禁止增删；这是源码确认的兼容缺陷，尚无本轮车端修复成功证据。
6. Diagnostic.BUILD 更新为 s-hunter-route-a-r2.1-20261211。色带现有算法及发送链未改。

## 功能边界

用户追问 L 的接收方式后，主线实际只读核对 L SourceDiscovery、BrowserSession、SourceRuntime、SourceCard：L 将 OEM 数字源与第三方媒体会话分开，第三方不经过 OEM AIDL。此前把路线 A 缩减为“只能 OEM 列表”的方向已撤回。S 按该已存在的公开 API 接收方式独立实现，未复制 L 源码或车型映射，不修改 L 文件。

第三方支持范围为声明可连接的 legacy MediaBrowserService，或现有授权下可读取的唯一同包系统会话；纯 Media3 服务不能冒充 legacy Browser，多个系统 token、权限不足、服务拒绝或身份变化均明确失败。不是所有音乐应用都保证兼容。第三方数据显示在当前 S 独立音乐面板，OEM 再次显式切源时释放；原厂宿主现有交接钩子保持。本轮不启用 Media3/Guava 路线 B、不引入依赖、不扩 Manifest 权限；保存成员不代表连接/播放成功。

## 离线验证

证据根 `.work/vehicle-fix-1211-r2/`。修复前依据用户真实日志及现有源码，不新增单元测试。初次 Java/D8/adapter/baksmali 原生均为 0，但原入口在生成类一一对应检查拦下 lambda 合成类，DEX driver=1，尚未同步 target；原日志保留。改为项目既有匿名类写法后，新 java-r2、dex-r2 原入口全部 child/probe=0，driver=0，58 个生成类同步摘要一致，锁已自然释放。Java 只有既有 Drawable.getOpacity 弃用警告。

`structural-audit.json` 记录六个 OEM 图标完整属性、双页按钮、生成摘要、原生退出及无 Media3/Guava 依赖检查；这只是结构检查。旧全树 audit 的历史 Manifest baseline 门禁未被修改或伪称消除，本批不重跑该旧快照检查。补齐 Framework 链后的 java-r3/dex-r3 全部成功；进一步修复旧目录兼容后，最终编译轮为 java-r4/dex-r4，child/probe/driver 全0，64个生成类与目标摘要一致。较早58类属于补链前版本，不能代替最终输入。

整包沿 `.work/music-card-1210/route-a-package-r1/route_a_package.py` 原受审入口派生独立 staging，保留原 namespace 排除策略。补链前 package-r2 的本会话准备进程在无子进程、无 builder/签名启动时停止，已有 staging 保留。package-r3 曾完整出包成功，但不含最后的旧目录兼容补丁，仅保留为历史候选。本次最终包使用 route-a-package-r4 证据根及 `out/1.0.0/sr-route-a-r2.1-test`，产品标签 Route-A-r2.1-test。继承 UTF-8、隔离 tmp、工具 pins、argv probe、签名和 AEP 原入口；构建时间取完整生产入口启动时北京时间。最终退出及制品以 r4 的 builder-run-receipt 为准。测试制品不更新正式 CURRENT，不发布、不发码、不执行 ADB。

## 本次最终制品

完整生产启动时间为北京时间2026-12-11 13:38:28，releaseId 为 `s-hunter-route-a-r2.1-20261211-133828`。builder、argv probe、Python/PowerShell外层均0，完整入口耗时826.1秒。四件位于 `out/1.0.0/sr-route-a-r2.1-test/`：

- APK：`s-hunter-route-a-r2.1-20261211-133828.apk`，191858344 bytes，SHA256 `DCFED5BC9E13118DD8A12834B18256CF4E73951FB4D4F09D5C98F8638EA01F9E`。
- AEP：`多窗口桌面-哪吒S猎装-Route-A-r2.1-test-2026-1211-1338.aep`，191862936 bytes，SHA256 `153B1F478AA1E42C3E7709AA6BB6D07E3140CA6DDE7B9F60FD0ABFE47FA7388F`。
- 同名发行记录 `.json`：2305483 bytes，SHA256 `5E2395C8B0E80622C8027C7070D0D57538121F38016454BDB2479A579643E87E`。
- 同名 AEP 回执 `.aep.json`：1249 bytes，SHA256 `4F7F4C3EFED8876A038B5D8DDCAAF7412F9A67CD79845A6A9BF7B02053E8B312`。

签名、16KB ZIP对齐、最终APK运行库/入口检查、AEP创建载荷自检及独立structure检查均由原入口完成。AEP activationMode=none，沿用稳定增强ID及作者身份；envelopeVerified=false为create/structure契约边界，不声称full信封或车辆验证。最终补充审核 `final-artifact-audit.json` passed=true，核对包内双页按钮、Framework Browser/Controller、BUILD及发行记录输入摘要，无Media3程序类。

补充审核首轮因Windows反斜杠键触发KeyError，单次窄修正路径读取后exit0；没有改包或重建。原失败见 `.work/vehicle-fix-1211-r2/final-audit-readback-failure.md`。旧全树快照失败仍保留，最终交付判断基于本批冻结输入、原完整构建检查与最终包审核。

## 上车验收

1. SR 车模页横竖屏/卡片大小切换后，底部 LCC 按钮应可见且点击切名；六个原厂按钮功能保留。
2. 故障卡片页右上应出现同一命名按钮；底部忽略按钮、故障横向滚动正常；两页选择状态一致。
3. 管理候选应包含实际原厂音源和可发现的第三方媒体服务。分别选择具体原厂源、第三方源保存并“连接并使用”，查看标题、歌手、播放、上一首/下一首、进度；按钮应按实际 PlaybackState.actions 启用。第三方未连接时先在其应用内播放再重试，记录明确失败文案。不要以成员存在代替控制成功。原厂再次切源应释放增强面板，旧曲信息不应残留。
4. 保留旧保存目录升级，确认旧成员可显示、可移除；刷新后重新核验服务并连接，不清数据作为前置条件。
5. 导出诊断并核对 BUILD=s-hunter-route-a-r2.1-20261211，关注 layout_measure/layout_commit/layout_draw 与 remote_request/remote_observation/remote_result。记录卡片大小和操作顺序。

没有本轮 Android/车辆运行证据。离线签包成功只证明制品可交实测，不代表上述功能实车通过。
