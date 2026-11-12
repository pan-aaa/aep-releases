# 其余边界预审笔记（待r2新封存）

2026-11-12。收到主线关于transport中断的接续指示后，沿用既有F1证据，不重复构造或执行暂停场景。本文件不是正式通过结论。作者已确认F1，新的修订目录为 `patches/car2-lyric-gap-implementation-20261112-r2/`；最终仅按新SEAL、MANIFEST和实际编译源重核。

旧候选SEAL读取值为 `6ceb8c1b6cee11b756696ea0d53f23e48cff396dcb750a6882e779b90726c632`，MANIFEST为 `2d4fff002e7babb2f1aa19acbe9ac70e1b91a34149de7232cfc59c19fc408986`，RESULT为 `5d05d4bceb6c24eaebf1e6c542b24ce14534941b486011789def5f8b709814c4`。旧4806载荷封存未由本审修改或批准。此前verification-seal只是中间验证；旧候选最终指定的是verification-final-r3及evidence-seal，不能把不同阶段的DEX混用。

当前其余只读路径观察：

- `LyricDocument.neighbor`只查询同不可变lines的非空邻项，保留原索引与times；原parse/window/indexAt等无改。rest只在timed文档有效索引时成立；前导空行仍走首句预览，尾空行缺失一侧留空。未借其他文档或删除定时空行。
- `SmallLyricView`的同一性比较包括frame对象、document对象、非retired及SelectionGuard接受。status还比较statusIdentity与diagnosticIdentity，故同文本换身份会清旧状态并更新版本。最终旧封存的view revision改为进程单调序号，源摘要 `696442742eadff6258294cb2584339e44cb2f517a8dee27894db996a576baf8d`，与verification-final-r3编译源摘要相同；早先读取的中间摘要不当最终编译字节。
- `Request.close`退休其frame，View绘制前检查retired/SelectionGuard；ExternalLyrics.frameDrawn还要求原Request.frame对象一致、Request未关闭及原epoch等条件。唯一调用处受非rest、非空当前词、非rest相关过渡门槛保护；rest与status只可提供health/专用类别回执。
- 180ms动画要求同身份、前后playing、连续投影、相邻索引、时间递增且非布局变化。暂停、连续性中断、身份/行状态变化取消旧过渡；保留目标行定格。多次目标变化用当前目标窗口的插值位置归并，没有动画队列。退出边缘项可在归并时丢弃；作者已披露，该处实际像素连续性仍须实车，未作流畅保证。
- 固定5项旧窗口、5项目标窗口及插值缓冲；唯一32ms回调与横向滚动共用。onDraw先移除旧回调，按playing及实际运动需求重新安排；clear/status/隐藏/window不可见/detach/dispose取消，onSizeChanged取消运动并重建窗口。主题同步仍在原preDraw，未新建线程/调度器。
- v8号段52..56避开v6/v7；固定数值字段，不写原词、候选ID、歌词hash或账号。每host共享1000ms帧预算，draw保留一个槽；accepted/closed只一次，所有输出受原共享队列/预算/留存/轮转约束。去重标记先于预算意味着丢失观察不会自动重试，作者已在限制中披露，不能把缺行视为未经过路径。
- 专用v8导出有严格字段/阶段原因/数值/源映射、32文件/40MB/8192行/2048字节单行限制；总导出显式绕过v8 legacy解析，capture只增加新摘要及行集合。既有真实日志兼容收据已预读；最终仍需重核新封存的输出字节，新v8行0不能作为正向落盘证据。

尚无除F1外新增正式发现。r2新实现的rest只读保留资格需重点检查：必须对应同doc、同session/Track/Stamp、同暂停位置和实际Host/View，不把历史呈现latch当长期权限，不放宽原采样/时钟/租约/holder条件，不调用ExternalLyrics.frameDrawn。

车1新现场（更新吒友冷启动、仅应用点击播放、卡片等待连接）由root只读取证。它不属于本渲染候选的已证修复范围，不从歌词空行改动推断音源发现/选择/媒体连接根因。

本预审未改作者、生产、Git、设备、网络或旧Owner封存；未运行应用、单元测试、合成歌词/事件、完整APK/AEP。
