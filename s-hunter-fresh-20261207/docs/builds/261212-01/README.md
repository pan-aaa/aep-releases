# fresh路线A r2.2：2026-12-12

本次为1.0.0路线A、VIN模式测试包，buildId为`s-hunter-route-a-r2.2-20261212-095422`。四件位于本产品`out/1.0.0/sr-route-a-r2.2-test`，不自动晋级正式接收或实车通过。

当前完整配方以[build-freeze.json](build-freeze.json)和[build.argv.txt](build.argv.txt)为准；原入口为冻结的app-enhance `build_aep.py`，原`workDir`与真实锁来自freeze。前置无签名准备沿本产品`scripts/local_feature_build.py`及`scripts/implementation_offline.py`，不从旧猎装或L复制代码/元数据/签名。

[prelaunch-status](prelaunch-status.json)、[最终检查退出](check-status.json)、[最终签包检查](final-apk-check.json)保留原字节。原始日志和恢复freeze仍在本产品`.work/vehicle-fix-1212-r1/aep-r1`，包括首次失败和后继恢复；构建与运行效果分别记。旧r1模板及r2 repair driver只承担旧r2.1等历史配方的追溯，不作为新批默认路径。

这些小记录从旧槽同卷迁入，旧路径保同一文件的兼容硬链接，不是第二份维护副本。历史记录只读；后续新批从原入口生成自己的freeze，不修改这些受pin字节。新无签名任务支持显式`--work-dir`，可用本ASCII根下`.work/build/<包键>/<短批次>`；完整出包的可写装配、work/tmp、输出依旧隔离，不覆盖旧provider或已接收包。
