# APK 增强工作记录

## 2026-12-16 11:41 本轮离线成品接收

icon-r3 package/readback r4的probe、runner、wrapper、builder及类/权限子进程均0。主线实读final-readback/receipt.json摘要7824138ed84473c299a2ab9847532eea5b68cc2c75ec1b41c720e23e3dbb5d85，73类规范化一致，创建自检true、锁释放true；最终APK有CAR_POWERTRAIN。四件在out/1.0.0/test-261216-01，AEP尾号1216-1130，摘要f3dad77e94164441759ab4d772384caf8ad45260034a0c06ff8b85f81ee8ce96。独立检查边界structure-signature-only/envelopeVerified=false，未安装或验证网络、歌词、触控、Toast和实际像素，runtimeVerified=false。统一交付/公告沿根三包接入记录，不修改CURRENT、台账或正式发码。

## 2026-12-16 三包歌词完整公开主流程接入

10:50 续接：最新 icon-r3 八源包含歌词、三开关48dp行高及4dp上下留白、第五档按钮改为单行居中，保留图标外Toast、无障碍及真实分支。r3因固定lyrics-pins文件摘要未更新止于预检，单digest修正后的r4 Java/D8/prepare均通过，assemble待原入口续执行；已授权只执行该阶段并交件，不重复生成。旧panel-r2不再先行装配/出包，误建261216-01-r2保留原三脚本不使用。导出异常另交只读会话，不与本写窗混用。新整包、设备运行和网络效果尚未验证，统一状态沿根[三包接入记录](../../docs/三包歌词接入-261216.md)。

用户授权以固定提交 7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5 的完整搜词流程为主，旧方案仅在其终态未命中后串行兜底。EP41 执行写窗为 src/java 必要歌词/诊断与 .work/build/s/261216-01，基于 261215-03 实际装配保留 SR、第五档、采集、歌词布局及只读权限。责任、接受规则、包内状态和实车观察项见[三包接入记录](../../docs/三包歌词接入-261216.md)。EP40 与彩虹独立树均排除；本节接收时尚未运行本轮整包、安装或实车观察。

## 2026-12-16 EP41 套餐一联合测试包

已完成本地构建和回读。版本为 `s-hunter-v1.0.0-test-261215-03`，输出在 `out/1.0.0/test-261215-03/`。相对上一正式版的功能、修复及实车待验项见[三版联合测试说明](../../docs/三版桌面联合测试-261215.md)。本批不安装、不发布、不更新 CURRENT。

原入口 `.work/build/s/261215-03/launch.ps1` 的 java、dex、prepare、assemble、package、readback 均为 r1，探针、执行器与外层均退出 0。20 个维护源生成 121 类。原包两处数据接入由 `scripts/project_drive_hosts.py` 投影到 `.work/build/s/drive15/hosts`。装配基线 02 的 15,519 个输入核实后得到 15,529 项，详见该批 `aep/staging-delta.json`。70 个变化类与签名 APK 读回一致。APK 最低 API 28、目标 API 30，声明 CAR_POWERTRAIN。AEP 创建自检通过，独立检查限于结构与签名，未验证完整信封。四件摘要及锁释放见 `.work/build/s/261215-03/final-readback/receipt.json`，SHA-256 为 `e8d4d5ef5f9a8b6bdf4b962e782c3d599afb1ba59d597dbbf07846c4c550bf7f`。

以编译后的 DriveGear、DriveObservation 和 RibbonDisplay 配合模拟时钟和诊断接收器回放，12 项通过，见 `.work/build/s/drive15/replay/run1/run.stdout`。覆盖开关、挡位时效、跨窗口丢弃、点列质量、状态归一和提交观察。尚未验证实车授权及实际 ZIP。猎装的 sr_drive_frame 以 operation 关联同帧，decisionInfo.data 每项为 XYZ，laneData 为 ID、状态和 C0 至 C3，动静目标为 ID、类型和局部 XYZ。before 和 after 分别保留增强前后 n_x、n_y、n_z。

## 2026-12-15 EP41 车 4 行车观察与下批采集范围

实车 APK 匹配 `test-261215-02`。已观察到两段 LCC、主屏蓝色带及单曲搜词失败。HUD 绿色直行箭头与 05 符合交通灯读秒，智驾图标的绘制来源和原厂轨迹供点仍未确认。见 [现场记录](../../日志/猎装/261215-car4-1641/现场记录.md)。

已接收下批「完整环境收集＋原车信号诊断」需求，本轮仅记录范围，尚未实施或构建。

- 将 `RibbonDisplay` 的 `sample_test`、`sample_release` 收敛为同一车机的 `enabled_intent`。已有新值优先。仅有一个旧值或旧值相同则保留，冲突时沿用可证实的最近生效值，无法确定则标记待确认。仅在没有任何记忆时首次写入测试默认开、正式默认关。开关打开且确认 D 挡才采集。
- 在猎装 `EnvironmentData.setEnvironmentData` 增强改写前记录 `decisionInfo.data` 实际条数、可读 XYZ、源时间，区分未观测、缺失、空列、不可读、全零、重复和截断。同帧关联车道、动静目标、挡位、NNP 和 Pilot 原始值及归一值、增强后 `n_x/y/z` 和产点原因。沿 `SrUnityHelper.sendSRData` 发送前记录，用 build、PID、session、operation 关联，不把发送请求当作显示结果。
- L121 和 L131 的 c1 `collect-only.patch` 仅作采集约定参考，交接摘要为 `f040aaaca820943ca0bc586255306ad958c7320e941f165fa8535b6635f4e440`。沿用猎装自己的接入点，不移植 L 补丁，不使用 m7。保持原车状态、显隐与产点逻辑，不加评分、彩虹或手动蓝带。EP40 仅作对照，第四包暂缓。

## 2026-12-15 EP41 V1.0.0 套餐一红绿灯版歌词布局修复

`s-hunter-v1.0.0-test-261215-02` 在 `261215-01` 上调整第三方音乐卡片布局，给封面、歌词、进度条与播放按钮留出间距。红绿灯和设置的 16 个输入摘要与前版一致，签名 APK 的 17 个变更类回读一致。仅交付本地测试包，布局待车测。见 [成品与复测记录](builds/261215-02/README.md)。

## 2026-12-15 EP41 V1.0.0 套餐一 SR 红绿灯测试包

用户授权本地 AEP 打包。沿用 261214-02 套餐一 VIN 身份和签名，保留测试版采集默认开启及用户原有选择。新增红绿灯四档选源、读秒和第五项「设置」。`s-hunter-v1.0.0-test-261215-01` 的 23 个变化类与最终签名 APK 一致。见 [交付和验包记录](builds/261215-01/README.md)。本批未安装或发布，设备实际供数、日夜画面与重启回读待验。

## 2026-12-14 EP41 V1.0.0 套餐一歌词测试包

- 按车主要求基于车 4 已导入的 `release-261214-01` 制作测试包 `s-hunter-v1.0.0-test-261214-02`，保留原 VIN 激活身份及启动修复。增加汽水专用查词、多个公共词源、换曲保护和绘制诊断。测试版首次使用默认开启环境采集，手动设置优先。
- 沿 `app-enhance` 原入口单次构建，签名、AEP 创建自检及成品回读通过。30 个变化类匹配，旧回调已移除。成品在 `out/1.0.0/test-261214-02/`，见 [四件摘要、诊断说明与驻车复测](builds/261214-02/README.md)。本包未连车、未发布，目标歌曲的实车命中情况待确认。

## 2026-12-14 EP41 V1.0.0-SR 专版

- 按用户要求保留 VIN 模式，仅含 SR 增强。`s-hunter-sr-v1.0.0-261214-01` 单次构建和签名后读回通过。独立授权标识 `com.hozonauto.multiwindow.s-shootingbrake.sr`，不替换普通版发行记录。
- [交付与验证](builds/sr01/README.md) · [车主说明](猎装桌面增强-V1.0.0-SR.md)。无设备导入、实车验收、实际发码或发布。

## 2026-12-14 车 4 EP41 实车导入

- 用户更正地址后，`10.66.50.10:35555` 核对为 `HZEP41`、EP41 资源目录、`30826 / 3.08.26.1810.f333e2a.P`，与本包冻结原件一致；`CarUxRestrictionsManagerService` 报 `parked`。此前错误地址 `10.66.45.10:35555` 为 EP32，未传包，已单独记录在本条之后的只读核对中。
- 按 `app-enhance` 设备流程先开 MAIN 日志监听，再推送 `release-261214-01` AEP 至 `/data/local/tmp/aep-s-hunter-261214-01.aep`。推送退出 0；广播 `io.github.netamade.action.IMPORT_AEP` / `delete_after_success=false` 退出 0。车机终态依次报告包信息验证、解密完成、完整性校验通过、增强已生效和增强成功。
- 车机系统 APK SHA-256 为 `b597acaea0788e3c4dc1f897fc69f3d873c43d42356906ef690cc9e664e8cfde`，与本地签名 APK 一致；`MainActivity` resumed，目标 PID `1652`。完整记录见 [车 4 导入记录](builds/261214-01/device-validation-ep41-20261214.md)。
- 本次没有行驶、音源/歌词/色带人工功能矩阵、长时间稳定性、恢复原厂或发码发布操作；远端 AEP 源文件按授权保留。旧 `1213-2153` 包仍停用。

## 2026-12-14 10:44 车 4 广播前核对

- 用户授权向指定地址 `10.66.45.10:35555` 广播导入猎装 `261214-01` 并验证。已按[本批交付记录](builds/261214-01/README.md)重新核对本地 AEP、APK 的 SHA-256，均匹配。工作分支 `main`，保留已有修改。
- 使用 `C:/Users/W/AppData/Local/Android/Sdk/platform-tools/adb.exe` 37.0.0。`devices -l` 仅有这一个在线目标。指定地址的 `get-state`、`shell getprop`、`pm path`、`dumpsys package` 和 `dumpsys car_service --services CarDrivingStateService` 均退出 0。车机报告 Android 11、ARM64、`ro.hozon.car.model=HZEP32`、资源目录 `/system/res/EP32`。桌面 `com.hozonauto.multiwindow` 是 `30814 / 3.08.14.1910.9231940.P`，美式为 `246`。车辆服务返回 `Current Driving State: 0`，未据此认定猎装驻车。
- 目标与猎装 EP41 的 `30826 / 3.08.26.1810.f333e2a.P` 不符。按 `app-enhance` 设备验证流程在传输前停止，未推送、广播、重启、解除增强或修改设备。没有本批导入结果。待地址指向猎装后重新核对，再执行本次授权内的传输、广播及运行检查。

## 2026-12-14 猎装 V1.0.0 套餐一启动崩溃修复

- 请停用 `1213-2153`。该包实车启动时四次触发同一个 `VerifyError`。保留原件供追溯。修复包为 `out/1.0.0/release-261214-01/多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-一-2026-1214-0909.aep`。本地出包及回读通过，仍需驻车复测。
- 仅调整 `DockCardMediaHolder.updateMediaView` 的三条指令，歌词视图改用 `v1`，保留 `v2` 作为日志标签。签名 APK 回读确认改动已生效。复用上版 Java，车端请通过加载器 `releaseId` 或 APK 摘要识别本包。详见[修复和复测记录](builds/261214-01/README.md)。

## 2026-12-13 猎装 V1.0.0 套餐一

- 本地成品 `out/1.0.0/release-20261213-215338/多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-一-2026-1213-2153.aep`，SHA-256 `b98d15e015e0c876697067fa84a00c9722b2096b3521eccfca7ec6036b25a7f7`。使用同一作者和 VIN 身份。四件摘要、原名映射、提前取时偏差及验包记录见 [本批交付记录](builds/261213-03/README.md)。
- R2.5 的音乐、按钮和色带获车主反馈。本批保留首页布局，第二页底部同排放置 NNP、保持、命名、LCC 色带、采集。默认仅 NNP 增强开启。加入环境摘要预览、诊断导出、歌词显示及第三方补词、音源跟随保护和按播放器能力提供的操作。详见 [车主说明](猎装桌面增强-V1.0.0.md) 与 [三包同步清单](三包功能同步清单.md)。
- 首次 javac 在搜词取消处理处失败，修正后 Java、DEX、变化类汇编、唯一一次完整构建及最终回读均通过。签名 APK 回读 62/62 个变化类一致。外部改名后两份记录定位一致，APK 和 AEP 原字节不变。本版本新增功能待车验，未更新 CURRENT 和正式台账，未接入本批发码、发布或推送。

## 2026-12-13 路线 A R2.5 音源列表与在播跟随

- 成品 `out/1.0.0/sr-route-a-r2.5-test/多窗口桌面-哪吒S猎装-R2.5测试包-2026-1213-1757.aep`，191879443 B，SHA-256 `ac8206c5aaf998569be5dabb405fc81122c6cc368feb299cbda51a8a620d8930`。同目录 `s-hunter-route-a-r2.5-20261213-175700.apk`，191874728 B，SHA-256 `51e406279db14fb0de46c1cddb39aa00bc4a04d023b85fdcae8f18891d4fef6d`。继续使用 VIN 身份。未上车、发码、发布或推送。
- 唯一批次 `.work/build/s/261213-02`，`task.py capture` 核对前版 17 项与装配基线，保留 18 项写前输入。`phase java-prepare`、`phase java-run`、`dex-plan`、`phase dex-prepare`、`phase dex-run`、`changed-check`、`package-prepare` 均退出 0。两处既有 Drawable.getOpacity 弃用警告。仅汇编 43 个变化类，旧管理页少一个匿名回调。`aep/build-freeze.json` SHA-256 `adfe858e01ef554d01ecf1c93f5d79467bc207fa17e5139da1e0f6e2f6b90d2e`。本地侧栏 `mcp:dbd8d503-55c1-4dd0-b393-4cd0c5d4664f` 在出包前有一次只读目录查询失败，之后 `task.py package-run` 执行一次，实际 46 参数与冻结值全匹配，原始构建、runner 及 PowerShell 均退出 0。`aep-build.exit.json` 终态为 18:14:21 +08。创建自检验证 payload 及 APK 签名，structure 验证 header 及 loader schema。`task.py final-readback` 退出 0，签名 APK 重提取变化类 43/43 匹配，两个版本的输入摘要实际差异 44 项与计划路径一致。保留四件、配方、`aep/work/s-hunter-route-a-r2.5-20261213-175700-logs` 和 `final-readback/receipt.json`，`aep/decoded` 供下批增量使用。Java/DEX 锁已释放，AEP 本批字节锁可立即取得并释放，保留锁文件。
- `日志/猎装/EP41_1213-162708_all_v2FDEX.zip` 的 `dumpsys.txt` 在 16:27:09 记录外部音频策略的媒体焦点持有者为 `com.luna.music.car`，类型为音乐。16:27:12 的媒体按键目标和首个播放状态为 3 的会话也属于该包。桌面属于 `android.uid.system/1000`，该共享用户持有 `MEDIA_CONTENT_CONTROL`。这是 R2.3 日志中的一个时间点，R2.5 需在桌面进程内重新判断权限和可读会话。
- R2.4 只把添加入口放入原厂网格，未将保存目录绑定到列表。R2.5 沿用 `fresh_music_directory_v1`，按原记录的身份和服务复核，每个可用第三方应用显示一个图标。原厂编号、回调、三列条目、选中线、主题和默认位置沿用，第三方图标排在原厂音源之后，“添加音源”保持最后。管理页仅用于增删、刷新和导出。新增成功后重新展开列表。直接点图标选择，展开后超时关闭保留原第三方连接。
- 可读活跃会话时监听播放状态与会话集合。系统接口可用时优先使用处于播放状态的媒体按键目标，否则使用有序会话中的首个在播媒体。按已添加的包、唯一会话及安装身份连接控制器，原厂显式切源和原厂媒体更新继续走车机逻辑。手选后暂时忽略旧在播会话，通话及明确的非媒体用途不参与跟随。无全局读取权限时保留现有公开服务手选。没有请求焦点、主动开播或新增权限。卡片依据这些信号推断在播者，未直接订阅车机外部焦点策略。多会话、应用未对外发布状态或音频焦点与会话状态分离时，跟随可能受限。
- 驻车测试时先检查已添加应用、重复添加、移除和桌面重启后的图标。再从原厂音源切至应用 A，在应用 B 内主动播放，观察卡片标题、封面、进度与选中线，试暂停、上一首和下一首确认控制目标。切回蓝牙或原厂音乐并确认旧会话不抢回，检查展开列表超时、昼夜及切换大小卡。诊断从“添加音源”导出，按 `s-hunter-route-a-r2.5-20261213` 查 `grid_refresh`、`grid_bind`、`grid_select`、`follow_gate`、`follow_session`、`follow_oem`，结合 `remote_result`、`ui_draw`、`remote_observation` 分辨请求与实际回调。保留 R2.4 的命名按钮和已由车主确认显示的色带，本轮没有新增歌词功能。

## 2026-12-13 路线 A R2.4 车测修订

- 车主回传 `日志/猎装/EP41_1213-162708_all_v2FDEX.zip`（工作区相对路径，HTTP 200，5,112,600 B，SHA-256 `449c60ec30d52941f3ed3768293313e95fff6aab2e23d5d269c122d42dbc7b74`，26 项 CRC 通过）和 `191906.png`。12 月 13 日 16:14:11 的日志含 `s-hunter-route-a-r2.3-20261212-230158` 和 APK 摘要前缀 `eb4b9a64d6668641`。截屏时钟 16:15。日志同时含上一进程 R2.2，不能混算。新日志保留了色带事件，未见本次入口绘制、点击或管理弹窗事件，无法据此断言用户是否点过。车主确认 R2.3 色带已显示。R2.4 沿用原几何、信号、Unity 和首页原厂按钮。
- 上版交付更正见 `.work/build/s/261212-02/final-readback-r2/receipt.json`。23:01 版为 `out/1.0.0/sr-route-a-r2.3-test-r2`，APK 191874728 B，SHA-256 `eb4b9a64d66686410592c4cb10f1f3f4b4144a650beb9d4dad6da1cc767774bd`，AEP 191879457 B，SHA-256 `fda628db70da4126fd00762b767b060979604534f5c8f8d14b6914cbb1449a17`。上一轮答复错用了 22:22 首候选的两个摘要。23:01 版完整入口退出 0，签名、create、structure 通过，实际变化的 30 个类重提取一致。
- 上版故障页只调整了显隐，`px_84` 实为 336 dp，直径 `px_24` 为 96 dp。在 800 dp 高的卡片内，旧圆心距顶部 416 dp，与实车车身中央吻合。调整为原卡底部横向居中，正常底距 `px_6` 为 24 dp，圆心距顶部 728 dp。原厂忽略提醒显示时向下让位。正圆与名称统一用 `#349BFF`，配深色圆底。保持 PILOT 的 LCC 或 NNP 分支的 NNP 加上 NCA、NOA、MMP 四态循环和各自记忆。
- 原卡右上按钮宽 112 dp，原样式左右内边距各 36 dp，文字颜色为日间深色。截图中仅能辨认暗色加号。按用户建议，改为点左上当前音源图标，打开原三列网格，末尾的“添加音源”复用原厂格子与默认文字样式，圆加号取同一文字颜色。点击后先收起网格，再通过当前卡片打开管理页。播放页不额外显示管理按钮。末项不进入 OEM 音源数据或轮换，原厂音源继续走原选择回调。管理弹窗中添加后仍需“连接并使用”。本轮不新增歌词实现。
- 车测时先看 SR 首页和第二页，核对昼夜、提醒弹出、四次点击及重进后的名称。音乐在蓝牙、第三方、切回原厂三个状态分别展开音源列表，检查末项唯一、标签可读、不会误切源。验证添加、保存、连接、标题/歌手、手动播放、暂停、上一首/下一首和退出恢复。失败时从管理页导出 `SFeatureDiag`，按 `s-hunter-route-a-r2.4-20261213` 和进程、会话筛选。`sr_naming`、`music_source` 的 `layout_draw.geometry` 依次为屏幕左、上、宽、高、文字长度、RGB 三通道、可点击、透明百分比。音源的 `ui_submit` 表示末项绑定，`layout_draw` 表示图标进入绘制，`click`、`manager_open`、`discovery_end`、`operation_end`、`ui_draw` 关联管理弹窗、目录操作与绘制。控制结果看 `playback`。绘制回调无法证明无遮挡和实际出声。
- 批次 `.work/build/s/261213-01`。根目录首次 `ls -a` 参数歧义退出 1，尺寸查询一次 `rg` 传入含通配符的目录导致 os 123，均改为显式路径读取。实车差异依据截图和 R2.3 实际布局。沿上一候选装配，仅叠加本次变化，未引入 `target` 内多出的 3674 个历史候选文件。`task.py phase java-prepare/java-run` 和 `dex-prepare/dex-run` 依次调用 `scripts/local_feature_build.py`，原生探针和子进程、驱动与 PowerShell 均为 0，Java 仅两处 `getOpacity` 弃用警告，62 个生成类。`changed-check` 定点汇编 39 个变化类通过，移除两个失效匿名回调，另改两份布局。未做全树代码审计或单元测试。
- 打包输入 `aep/build-freeze.json` SHA-256 `e13b6a8dae8f7bf5e0a0d64f86a362a20a85237dffee5e504ed54574deb2c452`，包含完整参数、工具和环境。可见侧栏 `mcp:be20d134-1da5-4953-927f-ef04d50e4134` 执行会话失败，未见本批原生探针、构建进程、锁或输出。主线 `adf89d77-7119-48a8-af9a-4338854cfd06` 在 local 复核后于 17:02:01 启动 `task.py package-run`，按冻结配方调用 `app-enhance/scripts/build_aep.py`。入口探针 46 项匹配。原包 `com.hozonauto.multiwindow` 3.08.26.1810.f333e2a.P (30826)，SHA-256 `b082f987a9004ec30de6f96af04e8b912612f507540b63fe3ea4d710da96a02e`。沿用原作者、S 签名、`com.hozonauto.multiwindow.s-shootingbrake` 和 VIN 模式。

- 本次成品在 `out/1.0.0/sr-route-a-r2.4-test`，build-id `s-hunter-route-a-r2.4-20261213-165905`，target `s-hunter-fresh-r1`。APK 191874728 B，SHA-256 `635749298174124a2fba45e0600593b8ff89176c89cdbf4d650b628f693b2e92`。`多窗口桌面-哪吒S猎装-R2.4测试包-2026-1213-1659.aep` 191879459 B，SHA-256 `261599a6786270f8f06652dbc46c9a39226d62abc0df9b9c5178fd2043b795a1`。正式入口、Python runner 和 PowerShell 于 17:14:23 均退出 0。apktool、签名、16K 对齐、最终运行库检查、生成自检和独立结构检查通过，未做 envelope full 检查。仅本次 39 个变化类在签名 APK 中重提取规范化对比一致，`final-readback` 及两个原生子进程均退出 0。43 个装配输入差异与冻结增删改清单完全匹配。另一次读取 structure 日志时按纯 JSON 解码失败退出 1，确认首行是 JDK 环境提示，仅读取实际 JSON 行核对结构字段和 SHA 后退出 0，无重新构建。
- 保留 `final-readback/receipt.json`、`aep/build-freeze.json`、`aep/staging-delta.json`、原始执行日志与四件供回溯。Java、DEX 的锁已释放，AEP 字节锁实测可获取并释放，未见本批构建进程。产品写窗和构建槽已释放。本地 VIN 测试包尚未进行车端安装、功能验收、发布或发码中心正式准入，未修改 CURRENT、授权、台账和历史码，未提交或推送。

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
