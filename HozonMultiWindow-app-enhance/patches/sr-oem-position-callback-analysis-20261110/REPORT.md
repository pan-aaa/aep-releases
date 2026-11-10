# OEM SurfaceView$1 位置回调：已有指令与原字节绑定

**本地已存在两个 OEM 回调的结构化指令导出。** 较早的文件名/外层 smali/TSV 搜索不足以发现它；本轮补充文本搜索在原 `sr-desktop-clip-analysis-20261110/analysis/encodedviews-r2/framework-format-byte-refs.json/.txt` 找到完整指令序列。此前“只有声明、内层体缺失”的判断应限定为当时已读材料，不能继续作为整个本地证据库的结论。原报告和封存没有修改。

这份已有导出来自明确记录 SHA1 不匹配的 `StructuralDex` 结构读取。其方法名/引用映射不是严格 reader 通过的定义认证。本轮只冻结既有导出，将它记录的 header、偏移、raw words、代码范围和指令摘要与原 JAR 字节逐一相符核对；**没有重跑这个结构 reader，没有降低严格断言，也没有新做宽松方法提取**。

## 三层证据必须分别理解

| 层次 | 已实际核实 | 不能由此推出 |
|---|---|---|
| 原严格失败 | 四个DEX的原SHA1断言仍失败；原reader源码未改。本轮调用原Dex构造器均在该断言处停止，尚未读代码表 | Adler32或JAR SHA256正常不能替代DEX内嵌SHA1通过；不能宣称严格解析成功 |
| 既有StructuralDex导出 | 旧源码显式记录SHA1异常并读取结构，既有JSON含回调名称/原型/code_item偏移/指令及引用 | 不是通过严格reader认证，也不是ART可执行性或运行正确性的证明；本轮没有历史命令回执来独立证明该文件由当前源码某次特定调用生成 |
| 本轮原字节绑定 | 原archive与采集记录SHA256一致；四个既存DEX与ZIP成员逐字节相同；回调已记录的全部raw words/header/范围/摘要与classes3.dex原字节一致 | 只证既有指令引用可追溯到原字节；不把旧身份/引用映射升格为独立严格认证，不证明这些分支在现场执行过 |

实际来源为 `.work/car1-sr-framework-20261110T122639/framework-retry.jar`，30,458,335字节，SHA256 `30a861610bd63e3a38335a5be7e04d0ae12e0169059b31af68a19a7c5078516b`。2026-11-10 12:26的已有车机 `/system/framework/framework.jar` 摘要记录相同，既有RECEPTION报告重拉成功。本轮未访问设备。首次超时留下的 `framework.jar` 为17,823,616字节、SHA256 `464dfddecad40b7daeb3440f5798f6fdb4bb2e59b4d08f3e81c9d43d40060df6`，不是可读ZIP，不能作为第二个完整框架版本。

classes3.dex为9,946,556字节，SHA256 `1db6eced8960d2cab2d40a0df40fe379e658248db788549ae0b0f9a827dcb30d`。其内嵌SHA1为 `8c74efa4713d110b68a6df8c8ad528f679098897`，实际SHA1为 `fe8951de02aa27be1ac83ea3370b9eca3da57a9e`；ZIP CRC32、Adler32和既有提取字节一致不消除这项不匹配。全部四DEX值在 `evidence/fresh-integrity-and-binding.json`。

| 既有映射中的方法 | code_item | 寄存器/输入/代码单元 | 全部指令字节SHA256 |
|---|---|---|---|
| SurfaceView$1构造器 | `0x2a8108` | 2 / 2 / 6 | `56106530ce2acf0cdc3772c347a1e5945c54b7539162bb8402c7782f62dd8c6e` |
| positionChanged(JIIII)V | `0x2a8124` | 10 / 7 / 93（50指令） | `41e3eecf50b296b89b6a3c6828304c885473946183c7e7dfe218c207f2010e23` |
| positionLost(J)V | `0x2a8210` | 11 / 3 / 175（91指令） | `9b74272c045b19cded0e4bac6803ccb9bf1f4050610d1a37650e7fa81d4fbe68` |

以下 `+0xNN` 均为各方法的code unit偏移（一个单元2字节）；文件字节位置是 `code_item + 16 + 2*偏移`。不是smali行号。全部既有记录见 `evidence/existing-callback-methods.json`，逐字节核对及分支目标见 `evidence/callback-byte-bindings.json`。

## 哪条路径提供 Rect

按已有映射，positionChanged有10寄存器、7输入，因此this在v3，frameNumber在v4/v5，四个入参在v6/v7/v8/v9。`+0x0..0x6` 先读外层mSurfaceControl，null则返回；`+0xc..0x12` 在mSurfaceControlLock内经access$002将mRtHandlingPositionUpdates置true，然后退出锁。

`+0x13..0x3b` 将mRTLastReportedPosition四边与这四个入参逐一比较；全部相同则返回。任一边不同跳至 `+0x3c`，`+0x42` 的Rect.set(IIII)使用v6/v7/v8/v9原值；`+0x4d` 的access$200使用this、同一缓存Rect、原frameNumber。这里没有加减582、getLocation重测或从mScreenRect重新构造Rect。**这条回调路径的直接Rect数据源是四个位置回调入参**，不能由此认定它们在15:36现场是错误的，或认定哪个native/RenderNode生产者首次算错。

实际外层SurfaceView构造器既有smali行464..482创建$1并向mRenderNode注册PositionUpdateListener。外层access$100返回mRTLastReportedPosition，access$200转调setParentSpaceRectangle(Rect,J)；后者用传入Rect经applySurfaceTransforms→onSetSurfacePositionAndScaleRT提交位置/缩放。UI的mScreenRect路径是另一份缓存。`+0x3b` 的同值早退和先置RT接管再比较的顺序，可解释“回调返回不等于又提交了一次位置”；不证明现场进入该早退。

这比只读accessor前进一步：已有回调指令明确给出谁把入参写入RTLast并转交外层。仍缺实际callback参数/时序、RenderNode内部矩阵/生产者、最终Surface事务和像素证据。Java标准几何正常、SF左偏582的相邻采样不等于这里有一条同原子时刻的错误Rect记录。

## positionLost 的正常分支清理

以下只沿既有导出的正常控制流，假设所列读取/调用正常返回。已保存3/2个try_item范围的原字节，但既有导出没有解出的异常handler表，本轮也没有新解该表；不能声称所有异常路径都到达清理。

| 入口条件 / 位置 | 既有指令显示的行为 | 精确边界 |
|---|---|---|
| `+0x12..0x18` | 取得RTLast并setEmpty | 在mSurfaceControl null检查之前；不等于归还RT接管 |
| `+0x1b..0x21`，mSurfaceControl为null | `+0x21` 直接return | 跳过后续hide、release标志处理、ownership=false和apply；不能说lost总会清除RT接管 |
| mSurfaceControl非null，`+0x22..0x38` | 有root且isDrawingToBLASTTransaction为true时取BLAST同步t；其他分支取mRtTransaction | 选出的t用于后面的hide，不能把两种事务混称 |
| `+0x3e..0x5e` | frame>0、root非null、非BLAST、root.mSurface.isValid时，对mRtTransaction调用deferTransactionUntil，使用原frameNumber | 任一条件不满足跳至+0x61；这是静态条件，不是现场判定 |
| `+0x61..0x65` | 选出的t.hide(mSurfaceControl) | 不清零Rect为正确屏幕位置，不显示native场景 |
| `+0x68..0x96`，mRtReleaseSurfaces=true | access$402置false；**mRtTransaction** remove主/背景Control；两字段置null | remove使用mRtTransaction，不一定是前面的BLAST t；这里只证入事务与Java字段变化，不证合成器已消费 |
| `+0x98..0x9d`，非null路径走到此且未抛异常 | access$002(this,false)，随后退出锁 | 无论release标志是否true，正常非null路径均可到；null早退没有这步 |
| `+0x9e..0xab` | 非BLAST或root为null时apply mRtTransaction；root非null且BLAST时跳过本地apply并返回 | BLAST分支不能因此宣称所有remove立即完成；本轮不证明后续事务消费或其他线程顺序 |

外层releaseSurfaces（既有smali行1169..1258）先释放Surface；若mRtHandlingPositionUpdates=true，则置mRtReleaseSurfaces=true并返回，留下Control交RT路径处理；否则直接remove主/背景Control、置null并apply。结合lost可见“延迟释放→后续lost处理”是一条正常静态路径。但如果lost在Control为null时早退，指令不会在该次回调归还RT接管。不能把这项可达性直接当成SR空白根因，更不据此写反射/强刷/强制坐标修复。

## 旧工具能力及搜索覆盖

| 工具 / 证据 | 真实能力 | 本轮结论 |
|---|---|---|
| StaticDexSeams + apktool2.12.1 dexlib | 遍历方法清单，只有owner regex选中类才输出smali；本次原命令严格选 `^Landroid/view/SurfaceView;$` | 旧TSV有hasCode=true，外层smali没有$1体；该选择不能说明别处没有导出 |
| SelectedDex独立回读 | wanted.txt也只选外层；用同一dexlib类实现 | 相同外层文本提供重复读取一致性，不能提供回调code_item偏移或第二种严格认证 |
| 两个旧Java驱动的实际构造器 | javap显示三参数DexBackedDexFile转五参数时传false，跳过verifyDexHeader路径；该类路径无SHA1/Adler32重算。即使单看DexUtil.verifyDexHeader也只处理magic/version/endian | 可解释旧工具成功与严格reader失败并存。两JAR中相关三个class SHA256一致；不能把独立命令包装当独立校验算法 |
| 原Python严格Dex | 校验magic/size/header/endian/Adler32/SHA1后才读表 | 四个原DEX实际仍在SHA1断言停止 |
| 旧StructuralDex导出 | 自定义结构初始化，保留异常摘要，再复用definitions/instructions；显式选$1..$6 | 本轮找到回调指令/偏移的真实既有来源。没有把它当严格通过，没有重跑 |
| 本轮byte binding | 读取既有记录里的有限偏移，比较原header/指令bytes/hash、分支目标范围并保留try_item原值 | 支持追溯和有边界的静态阅读；不发现新定义，不解异常handler，不执行目标代码 |

`rg --files -uu` 搜索.work/patches中SurfaceView*及framework*.jar得到18个现有文件（另排本目录），其中14个同摘要外层smali、4个archive文件，未找到以SurfaceView$1命名的独立smali。14份外层SHA256均为 `ee2539439af0fad957b84d61abccc15999477da3824ae0dbfdad3225d2c767c0`。这是文件名范围的结论。旧回复曾口述15份，机器清单纠正为14份。

补充宽文本搜索因紧急SRPOS-SPEC-001返修被主动取消：仅终止该搜索自己的rg子进程PID34424，exec session78486最终exit1在返回码断言处结束，没有完整结果，未计作成功。本轮恢复后在5个明确framework相关目录执行有界文本搜索，exit0，14文件/92命中，找到上述旧JSON/TXT；见 `evidence/scoped-text-search.json`。没有重复旧编码View解码。

## 仍然阻断什么

实际OEM指令序列已找到并绑定，不能再以“完全无方法体/无偏移”为阻断理由。阻断的是严格内嵌完整性认证、异常handler语义的独立核验，以及现场事件来源/顺序。要作严格接受结论，需要同一OEM来源、内部完整性可核验且来源链完整的资料；不能替换AOSP、改SHA1字节或换宽松reader来冒充通过。若要证明现场哪个事件提供错误Rect和是否完成清理，仍需受权的实际时序观察；本轮不访问设备，不声称恢复。

所有输入及新发现文件分别固定于 `SOURCE-PINS.json`、`DISCOVERED-SOURCE-PINS.json`，保存副本在inputs；原source、旧候选、失败审查、生产、V217、metadata与封存均未改。实际观察r2的紧急返修已另行封存交主线，和本目录分开。

执行终态记录在 `EXECUTION-OBSERVATIONS.json`，实际最终审计的argv、stdout、stderr另行保留。只读复查命令：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-oem-position-callback-analysis-20261110/finalize.py' audit
```
