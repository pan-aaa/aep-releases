# S 猎装歌词显示 V1.0.1 测试包

本批仅将已完成的两源音乐UI增量集成到 S 猎装 EP41 新测试包。用户公告直接在主线聊天交付，本文件保存构建事实。历史三包、L、CURRENT、台账、签发和设备不在本次写窗。

- 工作槽：.work/build/s/261217-music-pkg。
- buildId：s-hunter-v1.0.1-test-261217-music-ui-r1。
- 输出：out/1.0.1/test-261217-music-ui。
- 父S freeze：主工作区 .work/build/joint/261217-merge/production/S_EP41/production-freeze.json，SHA256 236A5452B94F52F5D358ABB073AA5EC6907358A81A91BC61E1B37B1A6CD1A5F1。
- 父最终读回 receipt：FF394805F5AD9715993C98BB872902951BA28CA323AF38EB44689D95C48C8BBD。
- 增量：261217-music-ui/java-r2 已接受18个 class，未重javac或全源读取；实现和诊断说明见261217-music-ui.md。
- 身份：沿原作者、enhancementId、APK签名和VIN合同；不复制或输出私钥，不生成新身份。

## 已完成阶段

原fast_path_preflight、D8、RuntimeDex均child0，实际18个direct、0个derived。所有输入class逐pin核等，工具、JDK和Android jar引用原freeze。bootstrap与producer TEMP/TMP/TMPDIR显式创建并写读成功，8GiB门保持。历史父work的真实msvcrt第0字节锁已取得/释放，证据takeover-preflight.json。

父stage仅只读复制到本批aep/decoded，逐叶核原map。首次准备器误把原带smali分区的装配输入当无分区路径，停在protected host stage pin，run-prepare stderr/exit1/PowerShell1保留，builder未启动。resume-prepare-r2.py只修路径映射并从余下步骤续接，child0/PowerShell0，不重D8或stage复制。

仅新stage的Diagnostic.smali中4处父buildId按原身份投影替换为新buildId；identity-readback.json保精确前后像。assembly-r2使用原AssembleChanged/RuntimeDex，134个descriptor（原保护族、宿主和本次增量）集合相等，两native child0。原source、父stage及历史成品未写。

最终生产freeze为production-freeze-r2.json，SHA256 691D2F335E06D09C6AAA27A352DDF4DD2C04DB265F4CE182C9A5E2327AF87683。entry-r2.py是原joint S launcher的路径投影，原package/readback门保留。projection仅将装配confirm指向新成功label。真实锁aep/work/aep-build.lock沿原build_aep实现；真实输出碰撞门保持。

## 实际终态

2026-12-17 14:04:15(+08)入口PID33116启动。原package在通过stage门后实际取时2026-12-17 14:04:26，原builder PID30352、apktool Java PID18052随后启动。完整runtime/apktool/sign/check/AEP create/独立structure均通过，builder、package入口和runner于14:15:11终态0；最终readback于14:15:21终态0，runner/PowerShell均0。134个canonical相等、130个fresh类、CAR_POWERTRAIN和原证书3b4f7bfe…核对通过，真实byte锁取得/释放成功。

主线独立重哈四件全等，权威final-receipt.json SHA256 7DDADF950BF6EE2C0B9FEB3EE5424B76C4AA947E3F6FBF2DD05C5105A725D47D。新AEP：out/1.0.1/test-261217-music-ui/多窗口桌面-哪吒 S猎装（EP41）-V1.0.1-一-2026-1217-1404.aep，192061486B，SHA256 1b15e7b7146b589bb052bd66e3159a8316230165dda18eba4019a7f39fce04ac。APK为192054952B，SHA256 3c7c1a5149d3dc53a7c7d1a638b363b9125a924fa0a4e6d6107d94513d66b24b；发行记录和aep.json精确tuple在final-receipt。

最终原receipt的previousBuild字段继承原icon-r3配方来源，不能当作本批直接父包；本批直接父包为s-hunter-v1.0.0-test-261217-joint-r1，已由production-freeze-r2及主线final-receipt.parentBuildId独立绑定。该记录说明不修改已pin原工具或原始读回。

收尾CIM只查命令行含本槽的python/java/javac，匹配0；原builder自动移除了aep-build-kmedeouh临时目录。一次进度只读查询正遇该原自动移除，ObjectNotFound/PS1原终端保留，随后读取既有成功exit和receipt确认生产0，不重跑。当前本线无child、锁持有或活动临时消费者，本批stage和控制写窗释放。

正式台账仍dd2a8a7c…、L CURRENT仍882b87ee…、S CURRENT仍bee0fd4d…，与本次前已接收终态一致，未写三者。1.0.1本地发码工具登记/真实preview未执行，不沿用历史1.0.0接入结果冒充新包接入；只完成本次明确授权的独立打包。未实车验证、发布或发码，runtimeVerified=false。

entry-package-r2与run-final-package保入口/runner原始输出及退出；原producer日志为aep-build.stdout.log/stderr.log/exit.json。最初complete.py发现首准备exit1后按门停止，未启动生产。主线两次JS封装语法失败发生在MCP调用前，无child/写入，停止复杂封装后按最小固定命令继续；原timeline保留。侧栏原轮已中断并收回本批写窗，无并行producer。

设备主题、像素布局和真实曲目元数据仍待车验。未设备、发布、发码或修改CURRENT/台账。最小保留为最终四件、本批freeze/maps/identity/生成与装配证据、原producer和最终readback日志/receipt，以及既有18class provider的精确引用；无新增全局索引或治理删除。
