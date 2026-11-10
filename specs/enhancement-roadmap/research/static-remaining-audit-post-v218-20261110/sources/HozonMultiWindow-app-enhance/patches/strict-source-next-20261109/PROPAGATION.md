# 源端身份与时钟传播矩阵

本表为固定输入下的静态合同边界，不是设备验收。新方法的精确字节与指令偏移见 METHOD-INDEX.json；逐条一手锚点见三个子报告。表中“未贯穿”限定于所列路径，不扩大到未知动态代码/native能力。

| 音源/接缝 | 原位置存在的身份或值 | 后续实际携带 | 精确断点及结论 |
| --- | --- | --- | --- |
| 汽水队列变更→TEA | PlayableStateDelegate 在 onCurrentQueueItemChanged 中生成 UUID，替换单 mQueueItemEventContext | 性能上下文通过当前 delegate getter 读取 UUID | UUID有真实写者，但触发是队列通知；未证明其等于每次底层接受 occurrence。汽水报告1–2 |
| 汽水同曲循环 | InnerPlayer onCompletion 的 SINGLE分支保留当前 playable，innerStop→play | play→innerPlay→IMetaMediaPlayer.play，按返回值设状态 | 此分支本身不切队列、不更新 UUID，不能保证重播新instance。汽水报告2 |
| 汽水原歌词任务 | 旧165已锚的原 Track捕获、歌曲id cache、异步 MediaRepo | 歌曲对象/歌词回包；UI晚些按歌曲equals gate | 本轮4DEX直接引用清单未见 playSessionId进入该链；不能完成端贴当前UUID。汽水报告3、旧165 RESULT |
| 汽水seek | 旧165单 mSeekContext、TT单 completion listener与message7 | 匿名成功/当前字段；TEA listener默认转发 | 仍无逐原请求完成身份，不能把当前 UUID或上层闭包当旧完成归属。汽水报告3 |
| 汽水state/clock | 原 playable、state，PlaybackTimeController各getter | 启停timer、分读position/state/speed；TEA更新FinishStatus | 未得到同一instance/seek下的源原子快照及单调clock。汽水报告3 |
| 风火轮JS→Java队列 | 既有7939随机id/musicId；O3.c.o保留Bundle，q为构造时墙钟 | Java getQueue/getTrack可回读；metadata可putAll修改o | Bundle存在不等于不可变原请求envelope；随机id/q不等于物理occurrence。风火轮报告1、4 |
| 风火轮O3→Media3 | O3对象、URI与原Bundle分别存在 | i/d/e/f只用URI构建新MediaItem；默认mediaId空、tag缺原上下文 | 原队列/歌词请求身份未装入MediaItem。风火轮报告2 |
| 风火轮底层接受→RNTP | Media3 F$b.d真实sequence，C0.g1可比较旧新sequence作transition；PositionInfo有UID/index/位置 | P3.a.b0丢传入MediaItem，重读index；同index跳过M3.p；k0转默认空M/z.p | 不能把window sequence无条件等同每次replay instance；现有出口没有贯穿该sequence/原请求。风火轮报告5 |
| 风火轮歌词最终提交 | 既有JS原请求仅id gate；Java原对象可用于metadata | M3.p仅track/position/nextTrack；state事件仅state；metadata常规字段+LYRICS/URI | sourceKey/instance/requestSeq/seekSeq未随最终文档提交，仍不能追认原请求。风火轮报告6及reused producer |
| 风火轮seek/clock | 旧53已锚C0预测通知、T0累计ack、y1写者与period序号复用 | Promise/索引位置事件/独立state读取 | 新PositionInfo路径未补原seek ID或原子采样；不能用计数ack追认逐请求。风火轮报告5–6、旧53 |
| QQ正常授权 | callingUid→packages→缓存/策略检查；hi/verify为不同业务路径 | j()权限布尔值；基础r仅打印缓存 | exported/signer/descriptor/原始bind不等于业务授权。本轮未发命令、未读缓存。QQ Q1–Q8 |
| QQ实际选源 | V215 source5=oem:qq，Stamp含选择/连接代次；另有独立app route | BrowserSession只服务external，同包不同token拒绝歧义 | OEM source5缺权威user/token映射；Context包UID不等于真实Binder调用进程身份。QQ S1–S7、R1–R3 |

完整严格合同仍需要：在源实际接受时建立不可复用 occurrence；原歌词请求创建时捕获并贯穿 sourceKey/occurrence/requestSeq；seek由原请求到原完成携带seekSeq；position/state/speed与单调clock属于同一采样；最终写状态处同时检查这些原身份。上述任何一列缺失，都不能靠宿主拼接补成严格供词。
