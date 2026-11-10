# V2.0.11诊断增量交付

2026-11-08，产品V1.3.1／增强V2.0.11，build ID `multiwindow-05.33.33-20261108-210319721`。沿用VIN激活与稳定身份；未装车，runtimeVerified=false。

| 成品 | 字节 | SHA256 |
| --- | ---: | --- |
| [AEP](../out/多窗口桌面-哪吒%20L（EP32）-V1.3.1-2026-1108-2103.aep) | 207211688 | `3648ddb747a7c9e70051a83c5ddbbbd72337b122442114700f61f036ade49f6e` |
| [APK](../out/multiwindow-05.33.33-20261108-210319721.apk) | 207202310 | `c1c9beb40e919a89d9a12b48e330f571d0e7b733d1568c3aa8b02f630bc007da` |
| [发行记录](../out/multiwindow-05.33.33-20261108-210319721.json) | 2156874 | `bd8e57e7931ea19cdc1377c9267e3ddf620dbe3ef61e7b720ecf77a1c1712408` |
| [AEP索引](../out/multiwindow-05.33.33-20261108-210319721.aep.json) | 1228 | `a3e5606dbc7eeeeb4246648ad7b9a7c7840f8ec93faf279436be5b08cc75c294` |

包含V210已有功能，增加工单13九宿主16方法被动观察、TurnDiagnostics及离线导出、NavCollector/NavSnapshot的worker阶段诊断。没有改告警阈值、车辆订阅、显示门控或灯效。日志可帮助确定分支是否执行，不能据此认定转弯无提示已修复。读取边界见[诊断说明](turn-diagnostics-reading.md)，驻车验收见[ACCEPTANCE](../patches/diagnostics-next-20261108/ACCEPTANCE.md)。

原唯一builder执行一次完整入口，21:02:58至21:17:55，构建、最终核验、入口、前后冻结检查均0。最终三DEX、92功能类、五日志类、九原厂SO、身份/兼容/运行库及AEP生成自检和独立结构检查通过。最终报告SHA256为`0e3a6b72f2637aa710d92cce4b55c31100302ad1af66042ce0d58a068df09095`。

主线[接收收据](../../specs/enhancement-roadmap/evidence/diagnostics-v211-release.json)重新核对四产物的真实大小与摘要、V210四产物保持及14578冻结输入；接收脚本退出0。最终APK检查只含包内定义，记录的70项外部父类成员均另以固定Android SDK类文件逐项解析，全部落到Android公开实例方法，声明和SDK摘要写入收据；不将其隐去或称为ART验证。

源码提交`287ca0caf66f814eb76e20a81d55d8dfe0ff0542`，冻结提交`7033e17`，FREEZE SHA256 `92c6c8a7efc1449314f677a507cd80ca0b097a59364b218987583642ec4545a1`，inputSet SHA256 `1f31c0d48735d9736786a70c699d46004bd213f6b3ce870911450413e0ce536f`。既有V210成品和冻结保持。

工单13实际事件/消费者/画面/声音、严格源端供词、几何/LCC、动态UI等仍开放。本线未接车、安装、启用采集、注入信号、执行单元测试或full信封解密、远端推送与发布。
