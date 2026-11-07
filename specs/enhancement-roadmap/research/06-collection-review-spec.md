# 采集首版规格审查

日期：2026-11-07。固定点 `fae2382359fb79a90369a71961778abcb079f1bf`；范围为采集四个 Java 类及 MainActivity、DrivingStatusHelper、SrUnityHelper、SrUnityHelper$2 的工作区接线。只读代码审查；未运行单元测试、构建或 ADB。

## 最终结论

后续范围说明（协调者追加）：本报告独立审查截止于同次许可修复，以下SHA不覆盖之后的快照配额修复。随后独立验收发现worker在complete前释放配额；当前NavCollector SHA `2aab9e8c2aec3894f252803ab2b0e8895b9004d712fc0aa7d950897b7d06f372` 已将释放移至complete后finally，其成功/放弃/异常路径已由独立验收源码复核关闭。1034包撤销交付，新111940565最终检查进行中；独立终态以最新交付及验收报告为准。

本报告已提出问题的未决数：**0项**。最后一项P2“门控关闭后旧采样回执恢复进行中”及其交错回调缺口已完成源码复核：`NavCollector.java:372–376` 在1Hz节流前更新门控并返回本次回调的许可epoch；`SrUnityHelper$2.smali:67–85` 用独立的 `v2/v3` 宽值寄存器将该许可传入 `wrap`。`NavCollector.java:211–217` 拒绝负许可、当前门控不可用或epoch不一致的调用，快照及Pending保留传入epoch，`:194` 的写回执再次核对门控与epoch，`:116` 的状态判断也要求门控可用。

交错顺序“A取得许可e → B关闭门控推进到e+1 → A进入wrap → C恢复门控”中，A只能携带e，不能借用e+1，故不能恢复健康。若A已进入采样，其旧epoch仍被写回检查拒绝。入口中断在 `:104` 推进epoch；快速开关在 `:86–88` 同时推进generation/epoch并撤销门控，旧许可不能跨开关复用。宿主 `.locals 4` 为返回long预留了v2/v3，原布尔分支、原runnable及executor投递保持。上述路径符合 spec.md“启用但数据链未就绪为等待”及“断流/存储失败不误显示进行中”。

本次增量仅复核上述修正，未重跑测试、生成或最终包检查。

## 最终复核源码摘要

路径相对 `HozonMultiWindow-app-enhance/`，SHA-256由当前文件直接读取：

| 文件 | SHA-256 |
| --- | --- |
| target/java/com/hozonauto/multiwindow/collection/NavCollector.java | `6ffd65d04a2de5ab53e063ad4e7c70a093d78668a6b68b0813340ffd2a8eff92` |
| target/java/com/hozonauto/multiwindow/collection/NavSnapshot.java | `c9e8b96c248689213ed16ff816a516da81a65276243262e728368effbc5f1323` |
| target/decoded/smali_classes3/com/hozonauto/sr/util/SrUnityHelper$2.smali | `df60dee1a5e78d728ba8d0b3b99a4cbf06d9a5c8625189ba2084c37ee0bbd9f3` |

## 已复核修正

以下保留首轮复核时的定位，后续增量可能使行号移动。

- `NavSnapshot.java:62,86`：decisionInfo 已按辅助输入处理，缺失不再否决核心样本。
- `NavCollector.java:106,206,271–286`：generation 与 activeCopies 阻止关闭确认后新增复制，原业务 runnable 的异常仍向原调用链传播。
- `NavCollectionButton.java:85–91,141`：入口适配参与采集资格；有子项的 clickable/longClickable 父控件按完整触摸矩形保护。
- 新增有界门控健康槽，记录失败/丢弃及回调/worker计数；健康记录不刷新有效样本时间。前次写入回执已带 seq/start/complete，可按序号关联。

单写线程、4份样本队列、16KiB记录、独立偏好与关闭保存、5卷×10MB、100/150MB低空间迟滞及30秒重试的静态路径未见其他可确认阻塞。真实字体/遮挡、短样本质量、持久化重启及最终包一致性仍须各自取证，本报告不称设备验收通过。
