# 猎装桌面 V1.0.0 交付记录

目标 `s-hunter-fresh-r1`，构建 ID `s-hunter-v1.0.0-release-261213-03`，适用 EP41 的冻结原包 30826。保留 `com.hozonauto.multiwindow.s-shootingbrake` 和 VIN 激活方式。车主说明见 [V1.0.0](../../猎装桌面增强-V1.0.0.md)，三版共同场景见 [同步清单](../../三包功能同步清单.md)。

R2.5 的音乐、按钮、色带已有车主反馈。此次新增显示开关、歌词和自动跟随保护需分别实车复测。正式版默认关闭环境采集。手动开启后设备私有目录循环保留匿名诊断，日志最多八个 128 KiB 文件，后台队列上限 128 条，主动导出最近约 64 KiB。该限制是日志容量，未测整车运行内存。

## 车端定位

驻车长按第二页「采集」，选择导出诊断。日志标签 `SFeatureDiag`，按 `build`、`pid`、`session`、`seq` 和 `operation` 区分批次、运行会话、顺序与请求。出现 `drop_summary` 时查看丢弃计数。系统分享面板打开后仍需用户选择接收端。

- `layout_visibility` 和 `layout_draw` 对照第二页切换和屏幕坐标。`geometry` 的前四项是横纵坐标、宽、高，开关的末项标明功能位。核对五个同排等高圆形，命名居中，提醒出现时整排避让，首页不显示。
- `sr_option` 的 `geometry` 依次记录本次操作位和当前设置。NNP、暂停保持、LCC、采集分别是 1、2、4、8，启动读取的操作位为 0。操作请求、显示状态、异步保存结果和下次启动的读取分别核对。
- `sr_sample` 独立于色带显示，每秒最多一个环境摘要。依次为设置、PILOT、NNP、最短数组长度、有效数、预览车道下标、截断标志、四项车道系数、非全零数。长度 -1 代表输入缺失。系数倍率分别为 100、10000、1000000、100000000，整数有界。关闭采集后不保留逐帧几何。`ribbon_display` 和 `ribbon_environment` 表示提交，实际显示以画面为准。
- `follow_gate`、`follow_session`、`follow_oem` 对照手动选择、会话在播状态及切回原车。`remote_request` 与 `remote_observation` 区分控制请求和播放器反馈。`ui_submit` 与 `ui_draw` 分别表示卡片提交和绘制。播放模式缺少明确反馈时保留未观察状态。
- `lyric_input`、`lyric_search`、`lyric_end`、`lyric_render` 以 `operation` 关联，`geometry` 为阶段、结果、细节。搜词阶段 10 至 12 是输入与缓存，13 至 16 是网易搜索和取词，17 至 18 是 LRCLIB，19 是最终结果。结果 1 至 13 依次为开始、成功、无结果、失败、取消、缓存命中、缓存未命中、跳过、限流、拒绝、同步词、纯文本、空词。拒绝细节的百位 1 至 5 表示歌名、版本、艺人、时长和评分，余数为数量。蓝牙源不产生网络匹配请求。确认切歌后旧结果不回填。
- 歌词显示与搜词使用不同的结果编号。显示阶段 1 至 5 分别是新曲或换源、开始查词、命中、未命中或失败、取消。20、21、22 分别是同步词、间奏和纯文本。显示结果 0 至 8 分别为无结果、播放器同步词、播放器纯文本、补查同步词、补查纯文本、蓝牙标题滚动、缺词、取消、异常。细节 0、1、2 区分第三方、原厂和蓝牙，3、5 表示显示行数。

## 构建依据

本批 `E:/muwindown/s-hunter-fresh-20261207/.work/build/s/261213-03`。源基线 `before.json` 与 `generated-before.json` 来自 261213-02 的实际装配，原始构建冻结 SHA-256 为 `adfe858e01ef554d01ecf1c93f5d79467bc207fa17e5139da1e0f6e2f6b90d2e`。只把本批变更叠加到独立装配，在原构建入口使用原作者与 APK 签名身份。命令以本批 `*.recipe.json`、`*.argv.json` 和 `aep/build-freeze.json` 为准。检查范围限实际变化的 smali 和四件交付凭据。

- `capture`、首次 `phase java-prepare` 退出 0。首次 `phase java-run` 的 javac、驱动和外层均退出 1。`java/javac.stderr.raw.log` 中唯一编译错误位于 `MusicLyrics.java:237`，搜词接口未声明抛出 `InterruptedException`。保留初次记录，调用处改为读取线程中断标志。新旧接收输入仅该文件有变更。
- `phase java-prepare` 与 `phase java-run` 使用 `java-r2`，子进程、驱动和外层均退出 0。生成 96 个类，保留 `MusicDirectory` 与 `SrNaming` 各一条 `Drawable.getOpacity()` 弃用警告。`dex-plan` 无删除，`phase dex-prepare`、`phase dex-run` 退出 0，D8、适配器编译及反汇编的子进程与参数探针均退出 0。Java、DEX 锁已释放。
- `changed-check` 汇编本批 62 个变化类通过。`package-prepare` 退出 0，`aep/staging-delta.json` 列出 60 个生成类、`DockCardMediaHolder.smali`、`EnvironmentData.smali` 和 `activity_main.xml`。本批 `task.py` SHA-256 为 `b6fade41a00bd7801f4bbbc107889fd40259263e15b2a2fc3ae80a7460f5c69a`，`aep/build-freeze.json` SHA-256 为 `f2f7192d371c17983c7a802cce67a591409932cd4235340af6b30ebab4a54478`。

## 本地出包与同件核对

- 执行侧栏 `mcp:5fc9b8d1-1780-45f3-8ac5-192c0dac7048` 在启动前有两次只读路径查询退出 1，改用猎装产品根及 `Test-Path` 确认输出不存在。按 `java-prepare-r2.recipe.json` 的解释器运行 `task.py package-run` 一次，46 项参数探针全部匹配。`aep-build.exit.json`、执行脚本、PowerShell 均退出 0，`aep-build.stderr.log` 为空。`aep/work/aep-build.lock` 一字节锁可立即取得并释放，原文件保留。执行侧栏已释放写窗，本批无在途生产命令。
- 本批 `--build-time` 使用准备时的北京时间 2026-12-13 21:53:38，实际完整入口在 21:58:44 启动，22:13:09 完成。提前取时偏离工作区规则。已启动的成品保留包内原发行时间和同分钟文件名。后续应在执行者实际启动完整入口时取北京时间并绑定输出、记录和包名。
- `aep/work/s-hunter-v1.0.0-release-261213-03-logs` 保留六个阶段的原始日志。`apk-check.log` 签名验证通过，APK 证书 SHA-256 为 `3b4f7bfe23331f1d735db029bae52e95b98a8bedbf17940b87e074689748532c`。AEP 创建自检通过载荷和 APK 签名验证，独立结构检查通过头部签名与加载器格式验证。两者的 AEP、APK、头部摘要、发行 ID、作者指纹、增强 ID 及 VIN 模式相符。`envelopeVerified=false`，未做设备端解封。底包和作者指纹与 R2.5 相同。
- 主线运行 `task.py final-readback`，两个子进程、执行脚本和 PowerShell 均退出 0。签名 APK 中的 62 个变化类与装配前的局部汇编逐项一致。两版发行记录的输入摘要差异为 63 项，与 `staging-delta.json` 的路径及最终摘要一致。改名前 `final-readback/receipt.json` SHA-256 为 `511eaba13364a4165976f1809c6586ab388dd7f675382b8863c0c2e066358c42`。

## 交付文件与名称映射

交付目录 `out/1.0.0/release-20261213-215338/`。完整包按 L 套餐一格式交付，旧名 `多窗口桌面-哪吒S猎装-V1.0.0-2026-1213-2153.aep` 同卷改为 `多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-一-2026-1213-2153.aep`。只同步交付记录 `aep.file` 与附件记录 `file`，逐字节比较确认除文件名外两份 JSON 不变。交付复核退出 0，AEP 和 APK 摘要保持原值。

- `多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-一-2026-1213-2153.aep`，191946124 字节，SHA-256 `b98d15e015e0c876697067fa84a00c9722b2096b3521eccfca7ec6036b25a7f7`。
- `s-hunter-v1.0.0-release-261213-03.apk`，191940264 字节，SHA-256 `3944734703fa9ff0f3845d59e9a070c5f1be4f3f86a9856674a19e1510b5f90c`。
- `s-hunter-v1.0.0-release-261213-03.json`，2310382 字节，SHA-256 `15af0edbf302e7892a19017ed6d195b88697a47c1c3aa0ae9d38a75e20b622a5`。
- `s-hunter-v1.0.0-release-261213-03.aep.json`，1248 字节，SHA-256 `dd977aeb59ffed95ad27d57ee715697b84745f1720e8a8db848651f7627c869f`。

本批 `final-readback/original/` 保留改名前两份 JSON 原件和本次构建实际使用的 `aep.json`，后者 SHA-256 为 `9c95498e797856db47ed1708e17ac039eb94a0841f9f73c1c0de4da55fc4d391`。若需还原原始定位，按名称映射逆向恢复 AEP 名称及两份原始 JSON。当前 `metadata/aep.json` 只更新 `offlineAepLabel` 车型和版本标签，SHA-256 为 `10730ddbb64b1e8e31eac2451ea62ac6d1673d69e2c089cee5c171e5803a6d18`。后续增量以本批相同装配、已接收的改名记录和新标签为依据，旧冻结文件不改写。

保留本批四件、输入与命令记录、上述原件、构建日志、回读凭据和供下一次增量使用的 `aep/decoded`。首次失败证据保留，临时构建目录不再有本批执行消费者。本次只完成本地交付，未安装、未实车验证新增功能、未上传或发布。`out/CURRENT.json` 没有本批条目，未改台账或实际发码。正式归集、台账登记及发码中心 `Service.preview` 尚未完成，保持待接入和禁签状态。
