# 车2空行、纵向过渡及暂停保留 r2 独立审查

2026-11-12，Asia/Shanghai。**F1/P2、F2/P2均关闭；规范、规格两轴当前遗留发现均为0。** 接收r2候选源码及主线已更正的实际前像清单，可由主线串行合入、统一生成并完成整版审查。仅能使用本文固定的root PREPARATION；作者原清单中capture新增行不能直接重放。本结论不是整版APK/AEP发行批准或实车效果通过。

## 固定输入与独立验证

- 新候选：`patches/car2-lyric-gap-implementation-20261112-r2/`。外部给定SEAL `e319e18ba80182630e04179321e7c54165716408f324dcd1febda53952c5522b`、MANIFEST `a534e2d4d9654e049c4588551902a65c70200b796ba5d6bef0f8228461ff1f7a` 已实际重算，1052个载荷、19,142,341字节、精确文件集合及每项大小/摘要一致。
- 旧候选SEAL `6ceb8c1b6cee11b756696ea0d53f23e48cff396dcb750a6882e779b90726c632` 与MANIFEST重新核对，4806个载荷、81,164,386字节完整相等。旧候选未被追认通过，其F1及失败/中间验证证据保留。本轮没有修改作者新旧封存。
- 90项修订输入及77项固定Owner生产基线输入核对一致。相对旧封存，仅三个Java变化：Engine的一段资格表达式、Host及View各一个只读方法。其余4个候选Java及全部7个导出/监控脚本字节不变。相对生产的完整交付为7 Java和3 Python。
- 独立核对最终45份实际编译源均出现在实际compile-all-features命令中；197份class与D8输入JAR逐文件相等。生成smali与汇编输入相同，197类实际回读按完整执行定义比较一致，只排除解析器物理start_line/end_line。保留方法文本、指令、寄存器、分支、字段、异常及注解。DEX长度、SHA1、Adler32、197类集合独立核对，SHA256为 `43b8177bf79dc91b880718b4c93707e570a29cc78b79c78f8c9d716fb44392f6`。
- 作者10条真实验证命令均退出0；实际宿主11,299类摘要与本轮当前宿主完全相等，SDK6270定义；ABI错误及未解析继承为空，8个编译签名未入DEX。真实工具摘要亦重核。本审未再次执行编译、D8或汇编，也不把静态ABI检查当ART、反射或像素验证。
- 两组既存真实日志：Owner历史3文件/10,124,673字节、车2自然5文件/16,839,122字节。逐个核对真实输入摘要；每组16个旧事件输出与生产基线、旧候选相同，两组各2个健康输出与旧候选相同。新v8真实记录、invalid、truncated为0且input_errors为空。本审未重跑导出或构造样本，正向v8落盘/解析仍未证。
- 46个关键方法体与固定生产基线逐字相等，11个暂停/会话方法体与旧候选逐字相等。64组精确源行锚点及源摘要保存在CODE-EVIDENCE-R2.json。只读证据脚本、检查范围和实际命令收据均保留。

## Standards（规范）

**当前遗留0项。** 有界不可变文档、5项旧/新窗口及插值缓冲、单一可取消32ms回调保持，未增加播放控制、网络调用、provider注册或诊断writer。v8追加52..56，原0..51、reason/source映射以及搜索v6、Owner v7原方法保持。共用128队列、8个health保留槽及原预算、留存、轮转和退避；每host帧事件1000ms最多2条，draw留一槽，文档accepted/closed每身份一次。字段为固定数值关联，不写原词、候选ID、歌词hash或账号；专用导出有字段/阶段/原因/整数/源映射约束及32文件/40MB/8192行/2048字节单行上限。

### F2/P2：关闭——集成清单补齐已有监控脚本的实际前像

作者CHANGESET把已有 `scripts/capture_music_monitor.py` 误列为baseline/null、beforeSha/null及新增补丁。独立实际前像为已接收Owner版本 `f160e336a20f5642b3cb163a59244a1871239d7c5da633dd3c860f81b75914cc`（6367字节），候选后像为 `10c9a50214916bb1a30f849ec6fd1dce4eab34769c59c393b78d1b72653fdd17`（7326字节）。直接按原null新增约束不能正确重放；此问题没有被字节编译通过掩盖。

root选择正式融合前像收据修正，保留作者封存不动。独立重核 `patches/car2-gap-mainline-root-20261112/PREPARATION.json` SHA256 **`de22cb30be1e6677dc07fa7a722caee11ee785e05ee84941da222530eebd6ef4`**；prepare.py为 `15a0a4dfcbc9b6c69b669672434b84f249d35dcca1463f61ae88d360fc2b1137`。10目标的源/前/后像全部重核，8份实际前像与当前生产相等，2个真正新增目标不存在；8份root差异均独立重算相等。capture差异只增加v8监控行，hunk与本审修正diff相同，保留已有Owner接线。收据精确绑定本审F2证据及修正diff，未改变Java、脚本后像、编译或导出证据，因此无需重新编译。F2仅在使用这份固定root前像收据时关闭，原作者错误行继续保留作历史证据。

## Spec（规格）

**当前遗留0项。** 合法timed空行保留原索引和时间，只显示同文档最近非空邻句；中心无假高亮。前奏仍等待及首句预览，尾空行缺的一侧留空，native window仍拒绝空当前词。无文档、非法索引、身份/进度失效保留原清空或状态路径。

显示同一性包含实际document、Request/session/native/暂停对象、Track及Stamp；不以generation或同字符串代替独立身份。Request.close退休frame，绘制前核retired/SelectionGuard；frameDrawn还核原Request.frame与原epoch，唯一调用点排除rest、空词及rest相关过渡。rest和status仅更新health/专用绘制类别，不确认真实唱词。

180ms过渡仅允许同身份、前后playing、可信连续投影、索引恰前进1且时间递增；暂停、回退/纠正、身份、状态及几何变化直接定格目标。新目标以当时插值位置归并为单段，无动画队列。只高亮实际目标唱词，rest相关过渡均normal色。同文本换身份更新视图版本；版本使用进程单调编号，重建不复用。clear、隐藏、window不可见、detach、dispose与几何变化取消调度；主题仍复用原preDraw同步。边缘退出项可在快速归并时淘汰，实际连续性和流畅度仍待自然像素验证，不由静态回调数量保证。

### F1/P2：关闭——rest显示保留与真实唱词确认分离

首版rest返回false同时使providerDocumentPresented=false；无nativeWindow时，原pauseDocumentAvailable排除有效rest。原同一暂停sample超过5000ms后退休失败，Run.close→Session.close→disconnect清除文档。PRESEAL-FINDINGS及作者ROOT-CAUSE/F1-BEFORE保留这条静态可达链。

r2只追加实时、只读的第三项资格。Engine仍首先要求providerDocument非空且timed，并保留原presented/nativeWindow两分支；新增分支要求实际session存在、未关闭、同Track/ingress和当前Host。Host核未disposed、root attached/shown、panel可见、empty隐藏，以及frame.matches(doc,actualSession,Track)中的原Stamp；使用documentPositionNow原索引交View。View要求实际当前同identity/document、非retired、timed/rest、原索引相同且行仍空、本地/window可见、attached、尺寸有效。

没有新增状态字段、历史true缓存、取词权限、时钟续期或lease刷新。retireHistoricalPause、pausedDocumentAt、retainedPause、render、submit、connect、disconnect、setPosition、clearTrack、displayDocument、documentPositionNow逐字保持；原sample/sequence/observation年龄/位置/selection/session/Track/ingress/lease及host门槛仍逐项适用。成功后仍由原PausedDisplay保存同文档，关闭原session，后续原retainedPause继续复核。Host.present rest仍false，ExternalLyrics及真实frameDrawn完全未改。F1关闭仅指静态路径修正与最终字节接收，未执行暂停超过5秒的实车验证。

## 接收条件与未证范围

主线可使用上述固定root PREPARATION将10份候选载荷最小串行融合，随后统一生成、核实际生产落点、完成整版审查和新冻结，再由唯一builder构建验包。若前像或任一后像改变，需重核相应差异；不得使用作者capture新增行替代修正前像。Owner既存有限接收没有被升级为整版批准，旧V222成品/冻结及旧失败记录保持。

自然实车仍须验证：合法空行邻句与无假高亮、内部历史供词且nativeWindow为空时暂停超过5秒、恢复不补积压、180ms首尾和快速换行像素、换源/歌/请求、隐藏/重建、大小卡和主题同步，以及新v8正向落盘。原request28/58是否同歌词仍未知。车1搜索歧义/题名不符/搜索空、吒友冷启动后等待连接、NUL写入根因，以及严格源端供词/QQ权限等均不因本候选接收而关闭。

本审未写生产、元数据、作者目录、旧Owner封存或Git，未操作设备/网络、运行应用/单元测试、构造歌词/sample/事件或出完整包。沿用明确单reviewer双轴授权。正式接收以本目录RESULT、MANIFEST、SEAL为准。
