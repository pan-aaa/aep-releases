# 猎装 EP41 套餐一红绿灯版歌词布局测试包

`s-hunter-v1.0.0-test-261215-02` 于北京时间 2026-12-15 10:15:39 生成构建标识。输出目录为 `out/1.0.0/test-261215-02/`。直接沿用 [07:53 红绿灯版](../261215-01/README.md) 的装配输入、增强 ID、作者身份和 VIN 激活方式。红绿灯四档选源、读秒及第二页「设置」保留，读秒需要配套地图增强供数。测试版采集默认开启，已有选择继续生效。

## 布局调整与复测

第三方音乐卡片将专辑封面上移到标题栏下方，根据底部播放按钮的位置安排进度条，为歌词和按钮分别留出间距。歌词按可用高度显示三行或五行，每句占一行，过长时显示省略号。未改原厂播放控制和搜词策略。

驻车时检查长歌词、无歌词、小卡与大卡、暂停恢复及换曲。确认最后一行歌词与进度条分开，封面和进度条不遮挡播放按钮。按本构建号和歌词请求号关联渲染诊断，阶段 24 的两个值依次为歌词到进度条、进度条到控制区的像素间距，预期均为正。未安装本包，实际布局和诊断值待实车确认。

## 构建与验收

`MusicCardPanel.java` 与 `MusicLyrics.java` 经 `scripts/local_feature_build.py`、D8 及 baksmali 生成，日志在 `.work/build/s/lyrics-261215`。编译成功，有两处既有 `getOpacity()` 弃用警告。仅同步 15 个音乐类。打包装配另有 2 个诊断类替换构建号。红绿灯与设置的 16 个输入摘要全部与 `261215-01` 一致。

批次目录 `.work/build/s/261215-02`。依次运行 `launch.ps1 -Operation prepare`、`assemble`、`package` 和 `readback`。四步探针、执行器与 PowerShell 均退出 0。`changed-assemble.*`、`aep-build.*`、`final-readback-classes.*` 的子进程均退出 0。`build_aep.py` 仅执行一次。`aep/build-freeze.json` 的 SHA-256 为 `7e66102ffedd9140db6650096a35ebccc1963dbf2c209f22f55512db90b3bfa3`。

成品摘要、AEP 创建自检、载荷、APK 签名和 AEP 结构检查通过。签名 APK 的 17 个变更类与本批装配一致。`final-readback/receipt.json` 的 SHA-256 为 `13c23ff7618189c18abb23e865dce6754009371e746f2595db58831f32243da8`。未验证平台完整信封，未执行设备导入、发码或发布。

| 文件 | 字节 | SHA-256 |
| --- | ---: | --- |
| `多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-一-2026-1215-1015.aep` | 191979359 | `d4e16e34bb67c3e472b12533d14450dd03fc36c01e84c6ea12b42a04fab24da2` |
| `s-hunter-v1.0.0-test-261215-02.apk` | 191973032 | `288748f93785c1763f7cccc4b6da53b26378993feb75d7e1b59bfa55fe79925e` |
| `s-hunter-v1.0.0-test-261215-02.json` | 2312630 | `837c386f84c88bd87838c2ffb7b0fdebe2bb1a90349e720f97efd9b581a61fec` |
| `s-hunter-v1.0.0-test-261215-02.aep.json` | 1245 | `b8831f196db22b455204b0f00f66d9f7311d75a94711fe00d02d153ab6fc930e` |

已释放构建锁、执行与回读写入范围，保留锁文件。保留本批四件、装配输入、既有引用、配方、原始日志和回执。`aep/work/tmp`、`final-readback/expected`、`final-readback/actual` 已无本批消费者。
