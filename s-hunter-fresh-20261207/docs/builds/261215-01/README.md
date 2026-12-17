# EP41 1.0.0 红绿灯套餐一测试包

发行时间为北京时间 2026-12-15 07:53:14。输出在 `out/1.0.0/test-261215-01`。基线为 `test-261214-02`，增强 ID 为 `com.hozonauto.multiwindow.s-shootingbrake`，VIN 激活。APK 证书 SHA-256 为 `3b4f7bfe23331f1d735db029bae52e95b98a8bedbf17940b87e074689748532c`。本次只更新红绿灯、设置与诊断。装配时将诊断类中的旧构建号替换为本次构建号，保留原生成树。

| 文件 | 字节 | SHA-256 |
| --- | ---: | --- |
| `多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-一-2026-1215-0753.aep` | 191979211 | `71c86eab06625de7efd75b67359bc1f9e0491f71f4d41a03fda4fb2bb4c04e87` |
| `s-hunter-v1.0.0-test-261215-01.apk` | 191973032 | `72d91674f1dc939f7e49f62b16178cb750c0a00da8b32ff15cd84aa558f126d0` |
| `s-hunter-v1.0.0-test-261215-01.json` | 2312630 | `c2e1d5f8ee66b50c8fb5f623bdbf67481354e0c741d84aabc2da48aacf02c2fd` |
| `s-hunter-v1.0.0-test-261215-01.aep.json` | 1245 | `54956de9697d085da93d8c9f1634c9febd55acce55708b0469e86acd85486072` |

批次根为 `.work/build/s/261215-01`。使用 `launch.ps1 -Operation` 顺序运行 `prepare`、`assemble`、`package` 和 `readback`。四次 PowerShell、参数探针与执行器均为 0。装配、`build_aep.py` 和签名 APK 回读的原生退出码均为 0。日志在同目录 `changed-assemble.*`、`aep-build.*`、`final-readback-classes.*`。`aep/build-freeze.json` 的 SHA-256 为 `f250ccc6ea788c6fc201fe5de907cdce0174974c271352879a43583d8b49a45f`。原工具记录在 `aep/work/s-hunter-v1.0.0-test-261215-01-logs`。

创建自检通过载荷和 APK 签名验证。独立结构检查通过，签名 APK 的 23 个变化类与装配一致。`final-readback/receipt.json` 的 SHA-256 为 `4b60d07387005c6db22a8a54f6f70007dc68033776c3044829f1b7d3e62ecea2`。保留装配、冻结材料、日志与回执。已释放构建锁和执行写窗。`aep/work/tmp`、`final-readback/expected`、`final-readback/actual` 无后续消费者。未执行平台完整信封验证、设备导入、发码或发布。
