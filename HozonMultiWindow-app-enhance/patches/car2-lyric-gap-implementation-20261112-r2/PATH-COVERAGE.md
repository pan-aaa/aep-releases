# 静态路径与未验边界

这里只核对源与汇编回读，不制造歌词或应用事件执行。自然实车列均未验。

| 条件 | 实现路径与回执 | 静态证据 / 自然实车 |
| --- | --- | --- |
| 首句前含前导空行或index=-1 | Host原前奏判断，等待提示+首句normal预览；不调用frameDrawn | 原分支保留；画面未验 |
| 有效timed空当前行 | Host只将timed+有效索引+empty归为rest，View中心无当前项、nearest邻句normal色，Host返回false | native window原拒空方法逐字不变；自然断词点未验 |
| 连续空行 / 尾部空行 | 保留每个原索引/时间，同文档有界向两侧找非空句，缺边为空 | 不删行、不缓存旧文档、不虚构文本；像素未验 |
| 非空timed行 | 现有当前色、normal邻句、横向长句计算保留；实际当前帧方可确认 | Request.frame额外对象一致；实际可见性未验 |
| untimed native当前为空 | LyricDocument.window仍原样返回null；不进入timed rest | window逐字相等；不扩大native短词边界 |
| 缺文档 / 非法索引 / 解析失败 / 歧义 | 原无文档/索引路径clear并保留元数据/既有状态；搜索与解析门槛不改 | parse/window/indexAt、搜索诊断方法逐字相等 |
| 未知或失效PlaybackState | External原validState判断保留，stopMotion+INVALID_CLOCK枚举，状态clear；不猜进度 | validState/position逐字相等；实际时序未验 |
| request关闭/替换 / selection连接变化 | Request.close显式retire；View绘制检查退场和原Stamp，Host下一帧替换身份；旧过渡不能延续 | Request显示关联与frameDrawn校验；重入/像素时序未验 |
| 内部会话/native/暂停身份变化 | 用实际对象+doc+Track+Stamp切换显示身份；原选择文档和暂停授权方法不改 | retainedPause/displayDocument及入口关键方法逐字相等 |
| 暂停与恢复 | 原有效目标保留，playing=false即时取消transition/32ms回调；恢复不重放旧段 | 原暂停保词合同不改；实车未验 |
| 正常相邻前进 | 同身份、双playing、timed、index+1、时间递增、原采样投影连续才180ms | monotonic elapsed clock、uptime动画；实际连续性未验 |
| seek/后退/速度变化/未知采样年龄 | continuous=false或非相邻/反序，直接目标并取消旧段；不放宽上游门槛 | local animation条件静态核对；自然seek未验 |
| 动画中再换行 | 最新目标窗口从其当时插值位置归并为一段、固定缓冲；旧退出边缘项可淘汰 | 无队列累积/完整文档逐帧分配；边缘像素仍待验 |
| rest相关过渡 | normalTransition覆盖整个单段，只用normal色，当前唱词确认关闭 | 结束后仅真实非空目标可高亮；无假唱/闪白未验 |
| 几何变化或失败 / 大小卡切换 | 原几何/75或90px门槛保留，失败clear；layout/size取消旧段，零尺寸clear | box/big/原宿主操作方法逐字不变；真实布局未验 |
| 隐藏 / window不可见 / detach / dispose | 清掉文档/rest/状态/动画并removeCallbacks；原host可见性/租约保留 | 一条可取消调度；自然隐藏重开未验 |
| 主题切换 | OEM title/subtitle同源颜色同步，已存在的重绘继续生效 | 主题取色路径保留；日夜颜色未验 |
| 新v8与旧schema并存 | 固定52..56，旧0..51/reasons/source表保持；共用队列/预算/卷，独立严格导出 | 实际旧日志32个输出字节相等；新v8真实行0 |


## F1 r2补充

| 条件 | r2路径与拒绝边界 | 证据 |
| --- | --- | --- |
| 内部timed有效rest、nativeWindow为空、相同有效暂停sample超过5秒 | 原providerDocumentPresented保持false；当前Host/View的同doc/session/Track/Stamp/rest原索引资格使pauseDocumentAvailable为true，原全部门槛通过后转PausedDisplay | F1-AFTER静态路径；自然超过5秒未验 |
| 旧请求/旧session/旧Track/旧Stamp或非当前文档 | identity.matches拒绝，不能借旧rest保留 | 新Host只读方法，原retire guard逐字不变 |
| 文档换行/位置不再指向当前rest、状态clear、preview、非空或untimed | View的rest/doc/index检查拒绝新增资格 | 不改非空原presented/native优先合同 |
| holder关闭/宿主或panel隐藏/empty显示/View隐藏或detach/零几何 | 新rest资格拒绝，原holder/sample/lease门槛保留 | 未增加布尔缓存、未赋值其他权限 |
| 暂停样本未知/未确认/位置变化/age或lease不合法/ingress变化 | 原retireHistoricalPause或其他原暂停门槛拒绝；新资格不能越过 | 11方法体精确前像相等 |
| rest保留与真实唱词确认 | 新资格仅用于暂停文档保留；Host false、ExternalLyrics.frameDrawn隔离不变 | ExternalLyrics/Frame等4 Java与旧SEAL字节相等 |
