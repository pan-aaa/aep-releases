# APK 增强工作记录

## 2026-12-12 工作区整理与唯一记录

用户授权按工作区整理计划实施。fresh四个历史生成目标的可再生大展开已清退，原r1/r3差异及额外定点比对的r2/r1 builder差异分别保在原批retained目录；当前r4及r2.2实际装配、最新四件、framework和首次失败/恢复日志保留。五件本轮小记录同卷归`docs/builds/261212-01`，两历史模板/driver归`scripts/recipes`，旧冻结路径均为同文件硬链接，SHA/pin保持。历史模板依赖原__file__，不能从新保存位置直接执行；当前r2.2按自身freeze调用原完整入口。

旧猎装物理根归工作区`隔离/旧资料/猎装`，旧路径为兼容联接且退出当前产品发现。其原APK/ZIP与本工程输入逐对摘要相同后共享同文件硬链接，不复制/读取旧产品实现或凭据、不改变新基线输入边界或作者/签名/稳定ID。新收资料与设备日志遵循工作区短路径入口。未新构建、签名、发码、安装、发布或车验，r2.2仍为VIN测试包。实际回执见工作区`.work/e-disk-space-audit-20261124/cleanup-1212-report.md`，各批退出0、清理锁释放；原失败仍在原记录。

## 2026-12-12 路线 A r2.2 VIN 测试包

- **最终 APK**：`out/1.0.0/sr-route-a-r2.2-test/s-hunter-route-a-r2.2-20261212-095422.apk`，191858344 bytes，SHA-256 `B4F3DB94449D67AE730D60F7575741A173751154729405A2BE6E926AFF4261C5`。最终检查结果 ` .work/vehicle-fix-1212-r1/aep-r1/resume-r1/final-apk-check.json` 确认签名、ARM64运行库、4个DEX与指定入口通过；`runtimeVerified=false`、`allOriginalComponentsReviewed=false`，不是设备验收。
- **发行记录与 AEP**：同目录 `s-hunter-route-a-r2.2-20261212-095422.json`；AEP `多窗口桌面-哪吒S猎装-R4测试包-2026-1212-0957.aep`，191862983 bytes，SHA-256 `79BF8D5A367ED3AD89E925C9F524DC702160A12FC4FFAC0587AC7242816A424C`。记录时间取真实构建启动前快照 `2026-12-12 09:57:34`；build-id中的`095422`来自更早冻结计划时间，已保留原ID、不伪称两者一致；签名APK文件时间为10:01:56。
- **AEP结果**：`new_aep_record.py`、`aep.py create`、`aep.py verify --mode structure --include-header` 子进程均exit 0。create自检`payloadVerified=true`、`apkSignatureVerified=true`、`headerVerified=true`、`loaderSchemaVerified=true`，`verificationScope=author-create-self-check`；独立structure结果`headerVerified=true`、`loaderSchemaVerified=true`，其payload/envelope/APK签名字段为false是该验证范围的实际契约，不代表create自检失败。激活模式保持`vin`及既有enhancementId；没有VIN，未发码。
- **改动检查与范围**：本轮仅沿用对已改`EnvironmentData.smali`的定点静态检查，记录于`.work/vehicle-fix-1212-r1/smali-static-review.md`；没有运行全树smali审计。stage逐文件清单记录15472文件、348268209 bytes、0 mismatch，但其PowerShell wrapper终态未观察到，不单独宣称该辅助阶段wrapper通过。
- **失败保留**：首次官方构建已完成apktool与签名，但`check_apk.py`中的`RuntimeDex.java`受Windows默认GBK编码影响而失败；原件保留在`.work/vehicle-fix-1212-r1/aep-r1/build-attempt1-failure.md`，未重跑apktool或签名。随后仅为最终候选设置`JDK_JAVAC_OPTIONS=-encoding UTF-8`，`check_apk.py` child/wrapper均0，argv 15/15精确。后置只读汇总有两次PowerShell辅助错误（读取不存在的可选freeze字段、格式化摘要时格式串参数错误）；未用于结论、未改产物，也未重跑构建。
- **未执行**：没有发布、安装、ADB、设备操作、实车测试或VIN发码。音乐、色带Unity接收/渲染与SR界面效果仍待车端验证；本地打包通过不等于功能验收。

## 2026-12-11 路线 A r2.1 实测修订

- 用户授权“开修”，针对回传日志及两张图修复 SR 零宽按钮行、故障页缺实例、音乐固定单候选且未切源。详细变更及实车检查见 `docs/vehicle-fix-20261211-r2.md`。用户确认测试包为路线 A；撤回以旧 BUILD/时间判断不是路线 A 的说法。
- 本批证据 `.work/vehicle-fix-1211-r2`：旧目录兼容补丁后的最终 java-r4/dex-r4 原入口 child/probe/driver 全0，64生成类同步摘要一致，结构检查通过；初期58类属于补链前版本。首次 lambda 导致生成类计数检查失败 driver1 原样保留，没有跳过检查；原有 getOpacity 弃用警告保留。旧目录 browser/research 类型不能被新枚举解析的问题已修复，保留记录并核验真实服务；BUILD 为 s-hunter-route-a-r2.1-20261211。
- 用户追问后实际只读核对 L BrowserSession 等源，纠正“路线 A 仅 OEM”缩减：S 新增 Framework MediaBrowser/MediaController 第三方接收与控制链，OEM 与外部链分开；未复制/修改 L，不启 Media3/Guava 路线 B。package-r2 本会话准备进程确认无子进程后停止，未启动builder/签名；package-r3 已成功出包但不含最后兼容补丁，仅保留为历史候选。最终隔离整包根 `.work/music-card-1210/route-a-package-r4`，制品根 `out/1.0.0/sr-route-a-r2.1-test`，最终状态以 builder-run-receipt 为准。色带算法不改，无本轮实车通过结论；不更新 CURRENT、不发布、不发码、不执行设备操作。
- 最终r2.1完整入口实际成功：生产启动北京时间2026-12-11 13:38:28，buildId `s-hunter-route-a-r2.1-20261211-133828`，builder/probe/runner/PowerShell均0，耗时826.1秒。APK 191858344B/SHA `DCFED5BC9E13118DD8A12834B18256CF4E73951FB4D4F09D5C98F8638EA01F9E`；AEP 191862936B/SHA `153B1F478AA1E42C3E7709AA6BB6D07E3140CA6DDE7B9F60FD0ABFE47FA7388F`。签名、最终APK检查、create自检/structure均通过，activationMode=none，envelopeVerified=false为实际契约边界。最终补充审核passed=true；首轮因记录键使用反斜杠而KeyError，窄修路径读取后0，不改包不重建。四件路径和车测项目见本轮修订文档。
- 收尾四件SHA/大小读回一致；原aep-build.lock为保留的一字节锁文件，实际同字节非阻塞取得后立即释放，未删除；Java/DEX锁不存在，限定本批构建进程查询为空。辅助汇总两次失败分别为误把文件存在当持锁，以及写出有效摘要后附加打印把checks列表当字典；均未重启生产，真实child/wrapper和采信边界保留于 `final-audit-readback-failure.md`，不冒称辅助命令整体成功。

## 2026-12-10 R4测试包出包

- **本地制品**：复用已完成签名的 `out/1.0.0/sr-music-lcc-r4-test/s-hunter-r4-sr-music-lcc-test-20261210-1.apk`，APK SHA-256=`9f35b57213204c564356a91a356e39e1d95ae19beda9b26ef1eeb2dd3c7f12a6`，196040360 bytes；发行记录和对应 AEP 均写入同目录。AEP 文件名为 `多窗口桌面-哪吒S猎装-R4测试包-2026-1210-2017.aep`，SHA-256=`db54ba4d1e285f451ae5635f182e16c29b796019205fcfff49b1ca15f954ccbc`，196045033 bytes。
- **身份与模式**：经用户更正，`E:/muwindown/HozonMultiWindow-app-enhance/.local/aep/` 是 L 正式打包使用路径；本次直接引用其中作者凭据，不复制到 fresh。AEP 保持已有作者指纹、`com.hozonauto.multiwindow.s-shootingbrake` 与 `vin` 模式。当前无 VIN，因此未签发激活码。
- **执行结果**：`new_aep_record.py` exit 0；`aep.py create` exit 0，创建自检 `payloadVerified=true`、`apkSignatureVerified=true`；独立 `aep.py verify --mode structure --include-header` exit 0，header 与 loader schema 通过。最终 APK 检查使用本批既有 `.work/test-package-ep41-20261210-r1/apk-check.json`，其 APK SHA 与本包匹配，签名、运行库、入口和四个 DEX 静态检查通过；`runtimeVerified=false`、`allOriginalComponentsReviewed=false` 仍未通过运行验收。
- **边界**：这是本地测试包，不登记为正式 accepted/current，不发布、不安装、不做 ADB/实车、不发码。导航色带未实现；音乐与界面改动待车端验证。一次额外 `check_apk.py` 调用因临时 Java 源码被系统 GBK 默认编码拒绝（child exit 1）而未完成；没有重试该检查，改用上述同 APK 的既有检查回执。此前读取旧 AEP Unicode 文件名的调用也因 PowerShell 参数乱码退出 1，已改用路径枚举完成读取，不影响本次制品生成。

## 2026-12-10 最新调度回执：四项反馈持续实施

- **explicit-r3主线只读复核**：`source-plan.json`/`source-preflight.json`存在，preflight记录网络请求0、父GAV精确匹配、checker-qual runtimeElements原对象无`dependencies`属性。执行侧栏停在失败后；`fetch-failure-r3.json`记录实际exec exit=1和curl写入错误，未重试；`decision-r3.md`实际为0字节，不能当有效报告。主线只读现有字节：两个父POM响应头均为HTTP 200，声明Content-Length分别与落盘4824/13124字节相符，SHA分别为`B51F8867C92B6A722499557FC3A1FDEA77BDF9EF574722FE90CE436A29559454`和`ACCEFDBB5416CEF5FCD2DDC37DB4F1FCB34A2193CC1A55DFE5970A131B3E7683`；POM正文未见继承的runtime dependencies，相关profiles为构建插件配置。Maven官方文档正文未落盘，不能声称该文档请求成功；这不推翻已读父POM事实。主线一次XML汇总读取误将无`parent`节点的根POM当作有父节点，PowerShell汇总退出1；同命令另有`rg`参数指向不存在的`artifact-receipts.json`。这些读取输出不作为解析回执，未写产品、未联网、未重试。stdlib-common JVM runtime语义、音乐方法级ABI及色带生产契约仍未决；当前不具备全部四项功能的最终APK/AEP输入。先前局部Java/DEX成功不等于整包完成。

- **LCC/SR Java与DEX阶段已完成**：Java driver/wrapper/javac probe/javac均exit 0，42个class摘要与`result.json`一致。随后按项目原`local_feature_build.py`入口完成DEX：参数probe=0；D8、adapter-javac、baksmali-api的probe/child均0，driver/wrapper=0。冻结`implementation-r1/dex/freeze.json` SHA `DE7AD62E6C3BE2901D8B102031D87565442882DF3FB790C884B6F30034B1D714`；`result.json` SHA `41B1ED46B61117EA5580F3703FB903E6858AA9343741FC6F16DDD31C2E6AF14D`；`generated-files.json` SHA `B5044F03E6734E89D7F9565F74F89824EC026B442FB8F1C8F13186231C23AC0C`；DEX SHA `7CFE8BDA9DB00DC74D4CB7964D23B94A817B5878B3EE65EE47F5AFC7111A1B7F`，69592 bytes。42个目标smali与result和生成回执逐项SHA相符，其中新增`SrButtonRow.smali`；41个旧生成文件均匹配已冻结基线，没有旧类删除。`lockReleased=true`、`childrenRunning=false`，本批compile.lock与匹配进程均为0。早期Java wrapper失败和argv收集器误报均保留原件；这些尝试没有启动javac，最终仅有效attempt2运行一次Java。
- **DEX读回中的主线核验错误已收敛**：一次PowerShell汇总对象构造报“参数类型不匹配”，只影响回执呈现；另一次把`Test-Path`和布尔比较写在同一条件里，PowerShell把hash误绑定为`NewerThan`并产生非终止错误。两次均未启动构建；随后用简单逐项比较重读86个冻结pin、41个既有生成smali与42个class摘要，全部匹配。一次全target哈希比较因超出本次42个目标文件范围而在完成前中止，不作为结果或receipt；最终审计只针对生成目录42个文件。
- **本地出包流程更正**：用户已明确按`$app-enhance`技能出包。Java、DEX、APK、签名和AEP属于同一目标的本地必要步骤，不逐阶段要求重复批准；发布、安装、ADB/实车和实际发码仍分别不在本次本地出包范围。四项功能尚未全部实现：音乐第三方选源闭包/ABI和导航色带生产契约仍未完成，故当前只完成LCC/SR代码的Java+DEX阶段，不称最终APK/AEP完成。
- **发行输入核对（更正）**：现有r3记录要求继续使用稳定增强ID并保持`vin`激活模式；平台公钥存在于技能`assets/`。fresh工程标准私有目录当前未找到r3作者私钥/profile，`metadata/aep.json`也尚未建立；不得另造作者身份替代r3。APK签名keystore可由技能`sign_apk.py`首次运行自动创建，不是用户输入缺项。AEP作者私钥是签名VIN模式AEP的真实硬门槛；metadata可沿现有r3记录、AEP头和原APK基线重建，不是批准问题。
- **现有r3 AEP基线只读核验**：沿技能入口对`out/1.0.0/sr-naming-music-r3/多窗口桌面-哪吒S猎装-重适配测试r3-2026-1209-1645.aep`执行`aep.py verify --mode structure --include-header`，进程exit 0。确认header与loader schema通过、r3 releaseId、稳定enhancementId和`activationMode=vin`。该命令的`verificationScope=structure-signature-only`，payload、envelope与APK签名没有在本次只读检查中验证；不将其描述为完整验包。
- **音乐explicit-r2更正版**：`integration-prep/explicit-r2/decision-r2.md`更正effective POM边界。四条Guava注解制品均HTTP200且ZIP/CRC通过；但jsr305的`oss-parent:7`与Error Prone parent POM未下载，有效继承依赖仍未审，不能据子POM direct dependency为空证明闭包。checker-qual仅按原始`runtimeElements`对象处理，PowerShell null占位不是边。stdlib-common POM/JAR已冻结但`.module` HTTP404、JAR无class，JVM runtime语义未决。主线已续派`:0`做精确父POM链及runtime语义核验，独立交付explicit-r3；整体依赖仍未闭合。
- **音乐 preflight wrapper 回执拒收，内容单独核验通过**：`explicit-r1/preflight-five-check.json`显示5/5映射匹配、identityErrors为空、29个唯一目的路径/版本非空/无覆盖、artifactHttpRequests=0、planOnly=true；`preflight-five.stdout`完整JSON与check一致，stderr 0B，脚本SHA `60A0565277C4EB158F696ABD2003F221639CF0EBBB6CC53FBA4887C95AE864C1`。但执行会话PowerShell的多个`Test-Path -LiteralPath`与`-or`触发LiteralPath参数绑定错误，故`preflight-five.exits.json`中wrapperExit=0不可信。主线独立只读审计确认29个目的路径当前均不存在；不将此写成整轮wrapper成功。主线已禁止再跑preflight，并单独放行对冻结29项artifact-plan进行一次获取/ZIP/SHA/类冲突审计；artifact HTTP此前为0。失败原件`preflight-four.exits.json`和`explicit-r1-artifact-exits.json`保留。
- **主线自身一次读回命令无效**：首次把实际文件名误写为`preflight-five.stdout.raw.log`/`stderr.raw.log`，并把脚本误定位在`explicit-r1`子目录；两路径均不存在，PowerShell读取退出1，不能作为执行会话失败或有效读回。随后按目录清单定点读取`preflight-five.stdout`、`preflight-five.stderr`及父目录脚本，并用无写入PowerShell审计check/plan/摘要，结果通过。已遵守规范不重跑目标preflight，但记录主线读取失误供后续防错。
- **色带工具研究交件已接收**：`.work/ribbon-lcc-1210/il2cpp-tools/ANALYSIS.md` SHA `12065e4fb08acc18780a4e23f22feafd63fec5d4529242ccdb6b56d1dc38b012`；delivery receipt SHA `57e3217d8333a6e44d7ae66d486dbbc7a445b14a394e0fc3ad8598b2d849cf7f`。报告区分几何输入链和离散方向API，保留Dumper protected warning、推断方法边界/padding及颜色值/标签/运行画面缺证；两次query失败未重跑，tools窗已释放。未知PID24208不干预，不能宣称全局无Dumper。工具研究交件不等于色带生产实现已完成。
- **当前后续状态（2026-12-10）**：LCC/SR源码和Java/DEX阶段已完成，但这批DEX尚未组成当前最终APK。音乐源码明确只是成员意图的持久化，没有实际选源、controller、transport或OEM回调；音乐卡真实接入已重新交给`:0`唯一产品writer实现。用户要求立即停止色带`display-contract-r1`；未建目录/写文件/重跑工具，色带生产契约仍缺。日志能证明现象，但没有导航轨迹的连续坐标、producer和颜色/材质条件，不能据日志猜色带算法。当前未生成本批最终APK/AEP；不能称四项修复完成。现有r3 AEP仍为旧基线。最终AEP继续使用r3稳定身份与`vin`模式时，需找回本地作者私钥；不为补包更换身份。APK签名keystore按技能自动生成即可。无设备/实车运行证据。

## 2026-12-10 四项反馈计划与防错续派

- **LCC像素比较首个命令无效**：SR侧栏产品写前读取器假设存在`adas_icon_pilot_active_comfort_night.png`与`suspend_comfort_night.png`，实际文件不存在，触发System.Drawing FromFile/GetPixel错误；工具chunk `278e6e`外层0、无独立child，不是比较成功或有效输出。停止该配对比较，不扩展harness；继续只用冻结清单中的10张实际图与固定caption样本/局部遮罩设计。attempt5原始红态证据不受影响。侧栏随后按绝对批路径做锁叶查询exit0、未匹配；Python/Java进程查询在该命令范围内无输出，仅表示未见相关进程，不代表全局无锁。产品写入与构建未开始。
- 用户要求将误判/踩坑/过度耗时落入规范，并拆解后安排实施。主线已在工作区规则加入“失败判定与调查收敛”，根AGENTS增加触发指针；逐项计划在 `docs/feedback-1210-plan.md`，统一接续页顶部同步当前状态。
- 保留attempt1–4与更正原件；attempt4为KeyError，非有效红态。主线此前只改`.work` harness未运行，本次明确允许SR侧栏一次attempt5复现并交原始终态，由主线读回后续派产品实现。
- 三个原可见侧栏续派均返回delivery=started：`:2`负责LCC/SR（唯一产品writer，红态读回前不写）；`:0`仅`.work/music-card-1210/integration-prep`准备音乐官方依赖与状态方案；`:1`仅`.work/ribbon-lcc-1210/il2cpp-tools`冻结公共解析工具并分析当前reference。主线为 `adf89d77-7119-48a8-af9a-4338854cfd06`，host=local。本轮不创建原生子代理，不并写产品。
- 本阶段实际完成规范、计划和派发，文档检查退出0；产品实现/Java/DEX/完整构建/签名/设备/发码均未执行。后续按实际原始回执更新，不能把该计划或侧栏启动当功能完成。

2026-12-08 主线接收补记：L车机日志分析已读回，确认旧版诊断进logcat，本次缺provider请求→候选→接收/送达→绘制全链；宿主与汽水自身PID日志不作为L成功证据。报告 `E:/muwindown/日志/分析/L车机日志-20261208-172745/analysis.md` SHA256=9fa055e46633b269c8dffad6724d1d031cf9d92952055f2bb3fc5138a2cf9dd3；未构建或操作设备。

S r2 runtime-finalize根因是canonical比较器跨smali方法复用标签映射。仅本批44类采用方法级原canonical、旧33类原逻辑严格保留。沿既有入口单跑input-closure/finalize/record/AEP-create/structure，五步native/probe及wrapper全0；不重跑runtime/build/sign/check。最终APK SHA8538adf2dce124f8b3d742762637801285d1f713f9060d65673a71cb7fae0c6a；AEP SHAfe8cadca0d1fb54d678cf8ec69069fbc0341735c1c373cb5213fd75c2b4c0521。四件已归集到 `out/1.0.0/sr-naming-music-r2/`，CURRENT/台账原生追加；工具界面显示离线通过、实车待验、禁签。handoff=`.work/tool-integration-20261208-r2/handoff.json`；`toolIntegrationContractComplete=false`，真实Service.preview按准入门拒绝。未发码、重发、读码正文或车操；ADB设备列表空，签发与正式验收保持关闭。

L successor准备交件最终读回通过：`E:/muwindown/.work/lyrics-successor-20261208-r1/handoff.json` SHA256=7fb399321267d3723769cffba28823c7367fd057d215df9238eb0f259185675d，analysis SHA256=308dc9f814de975959561fda668c933e2fcfb9481e8296f61dc05e68103929a1；packet-final为43 JSON、389引用、269 pins、零不匹配。SFullSlotReleased=true，L writer/小证据窗/锁/进程已释放；productWrites=false、producerReady=false，未执行L full producer/签名/AEP/设备操作。独立源码审查与门禁可行性审查并行中；仍需外部authority/reviewer/builder证据、121/131 successor绑定、输入物化和metadata审查。长期诊断与回溯要求已写入根AGENTS和docs/工作区规则.md。

2026-12-08 主线收尾补记：L独立只读审查已接收，成果为工作区 日志/分析/L歌词审查-20261208/analysis.md、handoff.json；不作S产品输入，等用户选择L后续方案。三支线均释放。主线两次正式记录更新经apply-patch入口返回0；除最初PowerShell补丁传参失败1已记外，无构建或车辆动作。S缺ID根因与禁签状态保持，下文较早“L审查已派发”仅为历史。

## 2026-12-08 主线接收：实车失败根因与工具登记

- 主线01a253f6-5048-7cf0-ab5d-64b08c892cad/local定点接收两支线交件。四件同卷归 out/1.0.0/sr-naming-music-r1/，原release/out正常迁空，release ID和原APK/AEP摘要不变。未重建、重签或重hash大件。
- .work/vehicle-log-20261208-130440/analysis.md SHA256=5c5b5be5061462b1afd6a7fcf7bd5987b648633c247685df97f78e91c11ad781；handoff.json SHA256=010e7bc87dd0a430d1386c2907f6106c50c7f0c732d34d597ce01b1ea53c3d1c。两次应用后四次main崩溃、两次保护解除；最终签名APK新增MusicDirectory$ManageButton缺ID，OEM ConstraintSet.clone拒绝。主线读回完整首栈与最终资源raw，保留激活缓存/完整挂载摘要/实际注入链缺证，不归因原码、不称车验通过。
- .work/tool-integration-20261208-r1/handoff.json SHA256=0753caeefa9c560bf7699ee1aa15fe5d37b8bc230c7fb9d02e12730b57bc5b8a。原生归集、台账产物43/附件150–153及四链接、fresh软件根与失败展示完成；原check/真实Tk/Catalog/Backend为0，preflight/apply/verify/finalize probe/native/wrapper均0。真实Service.preview禁签拒绝，完整合同未闭合；CURRENT accepted/testOnly/formalAcceptance/VINIssuanceAdmission全false。未发码/重发或读码正文。
- 两执行者全部写窗/进程/锁释放；原失败raw保留。主线首次PowerShell调用apply_patch因末行传参解析失败退出1、未改文件，改由同一apply-patch入口直接参数执行；非构建失败。主线本轮只接收证据和更新两份记录，未builder/ADB/安装/车辆操作/推送。
- L歌词只读审查已另派01a25422-7d29-7750-be26-cfb869c16a7d/local，不作S产品输入。S缺ID修复/修复构建尚未执行，保持失败禁签。

## 当前任务

2026-12-07 Asia/Shanghai：猎装适配从原 APK 重新建立。旧猎装功能、源码、候选、生成物、日志和凭据不作为本轮输入；保留两份 L 工程经验文档作参考。旧资料原位封存，未删除、未移动。

## 工具清单

| 工具 | 命令或路径 | 版本/探测结果 | 用途 | 状态 |
| --- | --- | --- | --- | --- |
| Python | C:/Users/W/scoop/shims/python3.exe | Python 3.11.9 | 后续工具 | 可用未使用 |
| Java/Javac | C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin | 17.0.18 | 后续 DEX/构建 | 可用未使用 |
| Android build-tools | C:\Users\W\AppData\Local\Android\Sdk\build-tools\36.1.0 | 36.1.0 | badging、签名核验 | 已使用 |
| apktool 2.12.1 | E:/muwindown/s-hunter-fresh-20261207/.tools/apktool_2.12.1.jar | 2.12.1；独立 reference 解包 childExit=0 | 原 APK 一次性 reference 解包 | 已完成；见 reference/decode-freeze.json、reference/decode-exit.json 与 .work/reference-decode.*.raw.log |

## 当前基线

- 工作根：E:/muwindown/s-hunter-fresh-20261207
- 原 APK：input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.apk
- 原 APK SHA-256：b082f987a9004ec30de6f96af04e8b912612f507540b63fe3ea4d710da96a02e；191450509 bytes。
- 原 ZIP SHA-256：1dadb59ddad78d3d0a91914bfc1f115260a5b6f605937d54aef7d1fbed0060ef；191486311 bytes；单一成员与 APK SHA 相同。
- 包名/版本：com.hozonauto.multiwindow / 3.08.26.1810.f333e2a.P / 30826。
- min/target/compile SDK：28/30/30；ABI：arm64-v8a；原证书 SHA-256：3a125d88fdefe160d3a3486530e6959dea1f02c4d7f0e824080e030cf5448139。
- aapt badging：exit 0，原始输出 .work/original-badging.txt。
- apksigner verify：exit 0，原始输出 .work/original-signature.txt。

## 已完成

- 建立纯 ASCII 新工作根和空的 input/reference/target/metadata/out/.work/.local/aep/docs 目录。
- 复制并锁定原 APK/ZIP 与两份 L 经验文档；ZIP 单成员全量读取后与 APK SHA 相等。
- 记录允许输入、旧猎装排除清单及路径级索引；新根 AGENTS.md 载明后续 agent 的输入和操作边界。
- 使用单独冻结的 apktool 2.12.1 从本根原 APK 生成 reference/decoded，childExit=0；完整 argv、probe 和工具摘要见 reference/decode-freeze.json / reference/decode-exit.json。此为一次性只读原包基线。

## 首版未完成（2026-12-07历史快照，当前状态见下节）

target/decoded 递归复制及逐文件核验已完成；回执 evidence/target-copy-audit/summary-20261207T120708683Z.json 记录 reference/target 的 15406 个文件、347442581 bytes，路径、长度和 SHA-256 全匹配。功能规格、作者身份、签名配置、实现、编译/构建、AEP、ADB、安装和实车验证均未执行。未复制任何作者私钥、签名 keystore、enhancement ID 或旧猎装 metadata。当前旧资料仍在原路径，逻辑隔离，不声称已物理搬迁或清除。

## 2026-12-08 功能实施接续

用户后续明确授权实现 specs/l-feature-adaptation/spec.md。本会话为唯一产品写入，主线01a233ef-7539-72f3-abcc-913539563662/local监督；新根与排除边界继续有效。已实现SR双分支独立记忆、卡片命名/字幕与有界结构化logcat，以及真实音乐卡共同面板的管理入口、后台候选发现、成员集合增删、签名快照连续性、持久化回执/失败显式重试和租约拒旧。音乐选择/自动播放/标准控制/会话恢复/歌词与产品身份仍待各自决策，没有据本机签名快照授予控制权。

详细输入pin、精确改动/34类生成族、36故事与三接缝覆盖、失败/恢复、双轴审查、工程日志默认和未验边界见 docs/implementation-20261208.md。当前原构建入口 scripts/local_feature_build.py，OfflineDex.java为固定apktool API工具桥（不进产品DEX）。各阶段freeze/result/wrapper/probe/stdout/stderr均位于本根.work/implementation-20261208-*；无签名/身份/metadata输入。最终静态与unsigned结果以该实施记录末尾的实际回执为准。

没有新增/运行单元测试（APK专用SOP禁止），不宣称TDD或动态通过；没有签名、AEP、安装、ADB、播放、车辆测试、推送或发码工具接入。离线编译不证明设备窗口、权限、信号、出声或布局已验。

最终离线终态：r7 Java/D8/API生成完整34族均0；r7完整静态0，15406→15440，仅4OEM变化/34新增/0原件删除。r7-apk精确复用r2 staging，32差异叶/2旧任务类删除，无全树重复制；unsigned apktool/native/driver/PS均0。APK为.work/implementation-20261208-r7-apk/unsigned.apk，191466185 bytes，SHA256 4D5EFD8A4BD6ED16425FC8EC1F60D2348262CD65595AFF53CDD1503BB121CF77。

实际包读回10条native/probe均0：原11540类+34新类=11574，三原DEX集合保留且无跨DEX重复，精确宿主调用成立。后置工具先因Manifest源行号、再因AAPT同属性parsed/Raw双计数各失败1，原raw/freeze/result不改；只修已证工具假设，finalize2仅重后置断言driver/PS0，未重跑成功10命令或APK。Manifest仅忽略两侧各83处E节点源行号；两UI完整class属性唯一；同工具重提完整34份canonical smali逐文件SHA全等。最终小型证据与全部原raw索引在evidence/implementation-20261208；详见implementation记录末尾。

双轴最终复审无新阻断，规范硬性0（保留Data Clumps判断1），规格新增问题0。SR/music_source有真实诊断接线；playback/session_restore/lyrics仅schema预留，无原包回调采集。选择/标准控制/恢复待策略，歌词后置，产品身份和动态场景未授权/未验；不是全spec完成。仅本次精确维护路径提交到main，不推送；提交SHA以交件回执为准。没有运行构建子进程或持有compile/readback锁。
