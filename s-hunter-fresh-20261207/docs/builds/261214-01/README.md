# 猎装桌面 V1.0.0 套餐一启动崩溃修复

EP41 原包 30826，`releaseId` 为 `s-hunter-v1.0.0-release-261214-01`，构建时间为北京时间 2026-12-14 09:09:19。请停用 `1213-2153`，保留旧包及其原始记录供定位。本批只完成本地出包及回读，未安装、发码、发布或更新 CURRENT 和正式台账。

## 故障与修复

工作区 `日志/猎装/EP41_1214-074617_all_a3CMdL.zip` 的 SHA-256 为 `61eaa7589725f18aaaff2cd95d950ac42379ef0aaecb17e328e20bb57516211d`。`app.log` 第 15960、15984 行记录 `s-hunter-v1.0.0-release-261213-03` 与 APK 摘要前缀 `3944734703fa9ff0`。`logcat.log` 第 41311、41670、44137、44534 行分别在 07:44:31、07:44:35、07:45:17、07:45:21 报告相同的 `VerifyError`。启动加载 `DockCardMediaHolder.updateMediaView` 时，ART 在 `0xE3` 需要字符串，却发现 `v2` 已被覆盖为 `MediaInfoView`。01:18 的 `Wrong state class` 发生在本次加载前，尚无证据归入这一故障。

唯一改动位于 `target/decoded/smali_classes2/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali` 第 3621 行起。读取播放面板、取得歌词视图、传入 `MusicLyrics.oemUpdate` 三条指令改用 `v1`。随后 `v1` 被重置，`v2` 保留日志标签供有封面和无封面两条路径使用。修后源文件 SHA-256 为 `25fd3012312b48d1f27ed8cda329c5b55493763a679fc40425c7e41f4b90c35b`。歌词入口、音源、SR 按钮、色带和采集默认值沿用上版。

## 本地交付件

四件位于产品根 `out/1.0.0/release-261214-01/`。以下均为实际文件大小和 SHA-256。

- `多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-一-2026-1214-0909.aep`，191946124 B，`818ed3c39f712e9a0eabe739d1884135befcc6702c97e2813f1f4625925e65b8`
- `s-hunter-v1.0.0-release-261214-01.apk`，191940264 B，`b597acaea0788e3c4dc1f897fc69f3d873c43d42356906ef690cc9e664e8cfde`
- `s-hunter-v1.0.0-release-261214-01.json`，2310382 B，`ea1b77762220611b38c1f4794c7af21b3dabea6162a1dbc10b92db04ef0c99de`
- `s-hunter-v1.0.0-release-261214-01.aep.json`，1248 B，`895fc7ff30f11973a085e0fdd5724bbc029f9ad03c70d2a8070d57dbb17e852d`

## 构建及检查

- 批次目录 `.work/build/s/261214-01/` 保留 `DockCardMediaHolder.before.smali`、`task.py`、`aep/package-plan.json`、`aep/build-freeze.json` 及执行记录。冻结文件 SHA-256 为 `0244a283cd76f0dea9a8f9627e3f4205dedba844e703d84be1fc208368ec6c1b`。使用上一批装配输入，只替换上述类。`task.py prepare` 和单类汇编均退出 0。
- 本地侧栏 `mcp:fd2228d9-4328-4e53-bf8c-d4716cee7663` 执行一次 `task.py package-run`。`aep-build.argv.json` 探针退出 0，46 项参数匹配。`aep-build.exit.json` 的 `build_aep.py` 退出码为 0，执行侧栏报告 runner、PowerShell 均为 0。`aep-build.stdout.log` 记录六阶段完成，`aep-build.stderr.log` 为空。
- `aep/work/s-hunter-v1.0.0-release-261214-01-logs/` 的 `apk-check.log` 确认内容签名通过，证书 SHA-256 与前版均为 `3b4f7bfe23331f1d735db029bae52e95b98a8bedbf17940b87e074689748532c`。`aep-create.log` 确认载荷与 APK 签名，`aep-check.log` 确认包头与加载器格式。两项均未验证完整信封。新旧包作者指纹相同，保留 `com.hozonauto.multiwindow.s-shootingbrake` 及 VIN 激活。
- 主线 `task.py final-readback` 及其子进程、PowerShell 均退出 0。`final-readback/receipt.json` 的 SHA-256 为 `6fd2147df6f5e81af3328df760d9293dcdcaf6c340275871905e30a26b84ddd8`。签名 APK 回读只比较本次变更类，规范化后仅第 3328、3330、3332 行有差异。第 3205 行的字符串标签一直保留到第 3396、3440 行的两处日志调用。未运行单测或扩大静态检查范围。
- 侧栏只读 Git 状态管道截断退出 -1。主线一次补充查询把记录的 `checks` 数组当成对象读取而退出 1，后直接读取原始 `apk-check.log` 核实签名。两次均未触发生产重试。回读后本批 Python、Java、javac 匹配进程为 0。`aep/work/aep-build.lock` 首字节可立即取得并已释放，保留锁文件。保留本批装配输入用于下次增量构建，未清理旧批次或移动成品。

## 驻车复测

本次连接车 3 超时，依据回传日志定位。新包 `runtimeVerified=false`。复用上版 Java 后 `SFeatureDiag.build` 仍会显示 `s-hunter-v1.0.0-release-261213-03`。以加载器的 `releaseId` 和 APK 摘要前缀 `b597acaea0788e3c` 确认实际加载版本。

1. 驻车加载 `1214-0909`，进入桌面后观察至少 30 秒。再次打开桌面，确认无闪退、反复重启或相同 `VerifyError`。
2. 选择原厂音源，分别切换到有封面和无封面的曲目，确认卡片正常显示和刷新。
3. 切至已添加的第三方音源，切歌观察歌词更新，再切回原厂。若异常，保留发生时间、加载器记录及同期 `logcat.log`。诊断导出方式见[上一版记录](../261213-03/README.md)。
