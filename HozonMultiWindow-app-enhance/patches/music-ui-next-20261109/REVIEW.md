# 实际音源目录与音乐卡片独立审查

结论：**需修改，不能按本报告标记通过**。本轮审查当前9份Java相对`4de879878428b017940657744fd23c6c106653c2`的工作区差异，采样脚本及当前两验证脚本；按主会话要求串行执行Standards/Spec，不创建代理、不改生产、不审批发行。

本轮以用户2026-11-09最新规则为准：“原厂只备注，加入状态按实际列表，均允许增减，明确移除重启不补回”。先前强映射和固定云听项的历史8Java状态不作为当前结论。源字节与调用方已固定在[本轮证据目录](../../../specs/enhancement-roadmap/parallel-20261107/lyrics/luna-strict-contract-20261109/ui-review/actual-membership-01/EVIDENCE.json)。

## Standards（规范）

未发现本轮新增的成文规范硬性违规。规范依据为[总规格](../../../specs/enhancement-roadmap/spec.md)的Java权威源受控生成、宿主按方法修改、门禁与实际运行分开、失败不影响桌面及禁止单元测试要求，另串行检查code-review技能的命名、重复、特性依恋、数据泥团、基本类型、重复分支、霰弹修改、发散变化、无需求抽象、消息链、中间人和拒绝继承基线。反射集中在既有宿主接缝，未因其存在重复报坏味道。

`capture_music_monitor.py`指定serial、样本数/间隔有界，仅读匹配的诊断日志；未执行本脚本。当前组合校验器固定生命周期检查器摘要，且已新增逐成员核对生命周期`SHA256.json`后再读取`CHECK.json`，补住该次检查的选择依据。未重跑旧prepare，也未把旧生命周期审查的回滚问题判为已修复。新finalize仅在新源生成和组合校验完成后才可接收；本报告没有运行它或重写任何批准字段。

## Spec（规格）

### R1 [P1] 新允许的单项列表会在宿主收起刷新时越界

位置：[SourceDirectory.java:82](../../target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java:82)、[SourceDirectory.java:168](../../target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java:168)。需求：“均允许增减”，并且“失败不得影响播放和桌面”。

当前只拦住1→0，允许2→1。`membership → merge → refreshView`先调用宿主`showCurIcon`，该方法末尾调用`showIconView(false,false,true)`；宿主收起分支固定`iconList.subList(0,2)`，没有按size截断。收起状态下只剩一项必走越界路径；随后反射异常包装成IllegalStateException。若管理窗口中暂时展开，后续收起仍会触发。最后一项Toast不能保护单项列表。需让实际宿主显示链支持0/1项或在调用前走有界列表显示；不能通过暗补已移除项解决。

### R2 [P2] 添加原厂7/9后，刷新链仍按临时音源自动删除

位置：[SourceDirectory.java:91](../../target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java:91)、[SourceDirectory.java:168](../../target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java:168)。需求：“原厂只备注，一律实际列表实际显示为准，可增减”。

`OEM_MEMBERS`和merge会放入用户添加的原厂7/9，但紧接着`refreshView → showCurIcon → showIconView(...,deleteTempIcon=true)`逐项删除索引1以后的7/9，并写回legacyJson。因此添加非当前7/9会马上从实际iconList消失，管理页又显示未加入；某项选中后另一项也会被同一规则删除。仅保存OEM_MEMBERS不足以实现用户成员语义。需把原厂临时项清理与明确成员区分，并同时覆盖选源、重排和刷新调用链。

### R3 [P2] 唯一外部源消失后，空列表恢复仍会补回已移除的QQ

位置：[SourceDirectory.java:129](../../target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java:129)、[SourceDirectory.java:159](../../target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java:159)。需求：“包含重启不自动补回”。

用户可保留一个外部源并明确移除全部OEM，此时OEM_MEMBERS为`[]`。该包卸载/当前用户不可见，或仅保留OEM8后真实能力变不可用，均可让merge得到空keys；此路径跳过directoryChanged。重启时`restoredId`仍在空表返回5，宿主`initSoundIconView → beforeSelect(5) → showCurIcon(5)`发现不在表内便new QQ bean并插入首位，违背明确移除。运行中空表也不退休旧选择。手动删除的最后一项保护覆盖不了应用消失和能力变化；需设计空目录/待用户选择状态及宿主0项适配，不注入替代音源。

### R4 [P2] 小卡进度隐藏仍受歌词几何失败回退影响

位置：[LyricHost.java:110](../../target/java/com/hozonauto/netahome/dockcard/media/LyricHost.java:110)、[LyricHost.java:139](../../target/java/com/hozonauto/netahome/dockcard/media/LyricHost.java:139)。需求：“所有小卡默认隐藏进度、大卡保留”。

小卡先override(progress,GONE)，但宽度不足、可用歌词高度低于门槛或几何异常时调用restore，进度恢复为OEM/SourceCard刚写的VISIBLE。于是隐藏仅在歌词布局成功或无文档提前返回路径保持，空间不足的可见小卡反而重新显示进度。应把大小卡进度策略与歌词浮层布局的成功/失败解耦，同时保留切大卡及dispose时的正确恢复。

## 已核对与证据边界

- 歌手栏只写ARTIST；等待/失败通过独立statusText绘制，状态分支不会产生VIEW_DRAW或frameDrawn歌词成功回执。请求失效仍受选择与连接围栏约束。
- Media3两种服务action仅增加发现证据，没有加入legacy browser列表；系统active sessions仅在已有MEDIA_CONTENT_CONTROL授权下读取，仍用当前Context用户。发现不自动添加或自动播放。包名→OEM强映射均已撤销；原厂route与独立包分开。
- joined的所有Java调用方已改helper实际iconList。持久化OEM_MEMBERS过滤能抵消initSoundIconPics短列表触发的默认初始化；这项成立不能消除R1/R2/R3的后续宿主显示与空表问题。
- 生成报告`.work/feature-generation-mj74a3gr/report.json`摘要为`af26a096dac6bce1090917207ad69dfab813c69dfb5822078527a423e626252e`。独立核对当前sources/generated全部摘要，94功能类、9条生成命令退出码均0。新组合收据尚待主线完成，本报告未引用被移入superseded的23输入收据作为当前验证。
- 未运行APK/native、单元测试、设备或采样；未做像素、重启或移除实测。以上发现为当前真实代码和宿主调用链可推导的失败路径，没有把静态推导写成实车复现。

规范轴：0项新发现；规格轴：4项（最高P1）。以上问题未修复前，本审查不支持以当前源状态宣布需求完成。
