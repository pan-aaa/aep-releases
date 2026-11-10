# 第三方循环与收藏：只读调研阶段结论

用户已明确本项只调研给结论，不实施适配方案。未修改第三方 APK、桌面控制代码、按钮或发行包；没有向设备发送控制操作。以下只适用于 INPUTS.json 绑定的已有安装件 DEX 快照，不等于厂商最新版本或本轮设备实测。

scan.py 只把已有 StaticDexSeams 的输出目录约束改到本独占目录，使用实际 javac 和 DEX 读取器完成三次命令，全部退出0；提取前后输入摘要一致。程序没有加载执行播放器类。COMMANDS.json 记录参数与终态，driver保留原工具适配后的源码。

## 已确认事实

| 软件/功能 | 实际代码 | 结论与限制 |
| --- | --- | --- |
| 汽水收藏状态 | CoreRemoteControl.maybeAddCollectView 从 IQueueItem.isCollected 生成 heart rating，写入 USER_RATING 和 RATING | 存在读取收藏状态的媒体元数据路径；尚未在当前连接、权限和歌曲切换场景验证回传 |
| 汽水收藏操作 | CoreRemoteControlListener.onSetRating 读取 hasHeart，调用 handleCollectOrUnCollectCommand；后者覆盖布尔参数寄存器，只调用配置服务的无参 handleCollectOrUnCollectCommand() | 不能把它当幂等的“设为已收藏/未收藏”；具体配置服务及内部当前曲目操作仍需追踪 |
| 汽水循环/随机 | CoreRemoteControlListener 未覆盖 onSetRepeatMode/onSetShuffleMode；RemoteControlListener 基类对应实现只调用日志后返回，CompositeRemoteControlListener 有分发 | 在本次具体基础处理链中未证实模式修改。不能据方法存在就称支持，也不能据单一监听器断言整应用不支持；其他配置监听器仍待排查 |
| 风火轮收藏操作 | MusicMediaService$mediaCallback$1.onSetRating 不消费 rating 参数，转发 toggleLike；custom action fenghuolun.like 同样转发 toggleLike | 明确是切换语义，不是任意心形 rating 值的设置；业务最终执行和收藏反馈未闭合 |
| 风火轮循环/随机 | onSetRepeatMode 把参数转为 long 并发送 repeatMode；onSetShuffleMode 把非0转1、0转0；另有 fenghuolun.repeatmode 和 fenghuolun.shuffle 分支 | 存在具体命令接收与内部转发入口，不等于最终播放队列模式改变 |
| 风火轮内部转发 | MusicMediaService.sendMediaEvent 生成 MEDIA_EVENT，包含 mediaAction；repeatMode/shuffle 等带 mediaValue，setPackage 为自身包后 sendBroadcast | 下一步需核对实际内部接收者及业务处理；没有调用这些动作验证 |
| 风火轮模式状态发布 | Companion.updateMediaSessionPlayState 在发布后读取 getCurrentRepeatMode/getCurrentShuffleMode，调用 MediaSessionCompat.p(I)/q(I) | 已有模式发布线索，混淆方法 p/q 尚需用所属库的具体方法体确认语义；不提前称反馈已接通 |

当前可交给用户的结论是：桌面按钮消失由当前第三方适配层直接隐藏所致；两款安装件均有可继续调查的控制线索。收藏命令存在“切换”语义，简单按标准 rating 布尔值发送并乐观更新图标可能错误；循环/随机与收藏状态需逐项核实。不能得出“全部可通用对接”或“播放器不支持”的结论。本报告不生成实施任务，不等待本项来阻塞既有歌词、音源跟随或SR工作。
