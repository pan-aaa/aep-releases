# 网易暂停后约五秒无词：静态根因与现场边界

2026-11-10。原有要求是“暂停冻结，恢复继续”（`specs/enhancement-roadmap/parallel-20261107/lyrics-incident-20261108/historical-owner/REQUIREMENTS.md:35`），不是暂停清词。本轮只读诊断未触发播放/暂停。

## 已证实的冲突

`HistoricalLyricProvider.Run.observe` 在同一组检查中要求原始播放样本 age≤5000ms，无论 PLAYING 或 PAUSED。暂停后不再收到进度时，同一份已确认 PAUSED 样本在第一次超过五秒的每秒轮询被拒；`Run.run` 随即 `close`，`close` 调 `Session.close`→`McLyricEngine.disconnect`，后者将 `providerDocument=null`。`render`→`LyricHost.present` 随后无文档，`view.clear` 恢复元数据。即：新歌词提交所需的新鲜采样门限，同时被当成已有暂停歌词的显示寿命。

这条路径不需要停止状态、切歌、失去身份或显式断开；“暂停＋不再有新进度＋原来依赖已提交完整经验文档”即静态可达。轮询为1000ms，故约五至六秒，和用户补充“应该5秒”吻合。不能仅据吻合称本次实车事件链已完整复现。

## 直接已签包证据

车1系统路径宿主SHA256=`7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65`，等于本地V215 `out/multiwindow-05.33.33-20261109-165052822.apk`。本轮直接提取并由SDK36.1 dexdump读取V213、V215、V216的真实classes3.dex，没有加载应用类。`DEX-METHOD-COMPARISON.json`对63类按方法比较指令、寄存器及相对分支，去除文件绝对偏移和引用表序号：三版Run的observe/send/run/close相同；V216仅Run.request新增诊断路径。Session四方法及BrowserSession32方法也相同。因此此过期链早于V216，不能称V216新增回归。对应原始类反汇编在dex-evidence/，差异在method-diffs/。

## 分支区分

| 路径 | 已证实行为 | 本次结论 |
|---|---|---|
| SmallLyricView | active=false冻结时钟与长句滚动，不主动清词 | 显示层有暂停保词能力 |
| 历史原厂经验完整文档 | 原始样本超过5秒→Run.close→disconnect清文档 | 与原有保词契约冲突，候选只修这条 |
| 匿名原车窗口 | McLyricEngine.render按最后原词事件墙钟30秒清nativeWindow；scheduleExpiry不区分暂停 | 独立的30秒寿命，不应冒充5秒证据 |
| LyricProtocol | Session 15秒lease；新提交仍须原始事件≤5秒 | 不能用重写时间戳/心跳延长来修显示 |
| 外部Browser/系统会话 | validState接受合法PAUSED，对PAUSED没有5秒老化上限；metadata/token/授权不符、会话销毁则关闭 | 与原厂历史供词不同，不能统称暂停都清词 |
| 元数据/切源/seek/detach | ingress、Track、选择代次或host释放均清文档 | 必须保留这些防串词边界 |

## 现场仍缺的证据

12:51只读媒体快照中网易为STATE_PAUSED、actions=0；仅证明快照状态，不证明桌面当前选择或歌词曾显示。定向logcat仅60字节无目标事件。既有07:05两卷F10共10262078字节、导出音乐事件0条，不能串出“PAUSED→sample_rejected→disconnect→host_clear”时间线。主线补采信息见下方纠错；不得把用户“过一会显示”擅自改成“过一会消失”。

## 最小修复范围

在新独占候选中，只为已经提交显示、同Track/ingress/选择/host、确已接收PAUSED且位置未变的历史完整文档保留冻结展示。原供词会话仍过期并关闭，停止worker/轮询；不生成新样本、不重写原始时钟、不继续提交网络结果。播放恢复、新请求、切歌/切源/seek、元数据移除、真正断开和detach仍丢弃保留文档。无文档、播放态断流、状态未知或身份变化不能套用保留。

## 主线现场补采纠错

13:00 的 car1-paused-netease-20261110T130052/ 中 pid/path 实际查询 com.hozonauto.netahome（原厂桌面），不能当作多窗口 PID 证据；旧记录保留。13:48:54 新只读目录 car1-paused-multiwindow-20261110T134854/ 查询真实 com.hozonauto.multiwindow，PID 前后为 27122，挂载摘要仍为 V215 的 7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65。inputs-corrected-car1/RESULT.json 是主线原始结果副本，SUPPLEMENTAL-EVIDENCE.json 固定结果与命令清单摘要。13:00 日志只有缓冲头；后续 PID 过滤日志也未据缺行认定根因。本研究未重新读取无新增内容的日志。完整暂停→样本拒绝→断开→清词的运行因果仍未验证；不再等待或重复索取现场。
