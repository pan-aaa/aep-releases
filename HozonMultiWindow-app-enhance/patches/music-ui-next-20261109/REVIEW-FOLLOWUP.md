# 音乐音源目录与歌词界面跟进复审

结论：**本轮静态复审通过；Standards 0 项阻碍，Spec 0 项未关闭阻碍。** 原 R1–R4 及跟进发现的首项添加自动播放、首次迁移补默认项路径，在以下绑定状态中均已关闭。该结论供主线接收静态审查；批准、冻结、完整出包及设备验收仍由主线另行决定。

日期：2026-11-09。比较点：`4de879878428b017940657744fd23c6c106653c2`。依据为[总规格](../../../specs/enhancement-roadmap/spec.md)、本日用户最新成员管理要求及主会话明确的委派范围：原厂只备注，原厂路由与独立应用分别展示，成员以实际 `helper.iconList` 为准，均可增减（含最后一项），移除后重启不补回；歌手栏仅歌手，状态放在歌词框且不计歌词成功；小卡隐藏进度，大卡恢复原有策略。

本轮串行执行 Standards / Spec 两轴，未创建代理。只读取源码、差异及既有生成证据；唯一新增文件为本报告和随后明确授权的 `INDEPENDENT-REVIEW.json`。未运行被审生成、校验、批准或冻结脚本，未运行单元测试、网络、设备、APK 或 native，未出包或修改生产。

## 绑定状态与独立核验

| 对象 | SHA256 / 核验结果 |
| --- | --- |
| [累计生产收据](production-verification.json) | `536f3003e64b0c9baf4cda8479a0dc4d7d8cb9fdb2fa4ee8041839f2d81679bf` |
| [功能生成报告](../../.work/feature-generation-08psqlzt/report.json) | `e2c2e2a30c28cc02d1fdd7a5edb12615ee64c74e10aeec785a11bf0574f8ef5b` |
| [组合检查报告](../../.work/media-integration-check-dayihdxe/report.json) | `65a71f14965b2d29ca5138006b5fbb82cf5cee0230b4043e04b2e0fca998d4ff` |
| 原 [REVIEW.md](REVIEW.md)，保持原文 | `559b505bc3473cfc26cf1d51b4b0cf084300483fe305d7a206a463b289c40f49` |
| 生产输入集合摘要 | `113dddf8cfa1de8265a02e26e06870ebc2f3ab118fd4c267500976e21dc0a1b6` |

通过独立内联 Python 只读计算文件摘要，没有直接信任收据中的 passed。按既有 inventory 的明确规则独立枚举 decoded（排除 build/dist/__pycache__）、Java、scripts 与 metadata，14,581 项路径与摘要全部等于累计收据；再与 `INPUTS-BEFORE.json` 核对，38 项变化、14,543 项保留，before/after 每项吻合。当前 12 份 Java 差异均有本轮生成绑定。

独立复核 28 份生成源、4 份 compile-only stub、4 份宿主合同、58 个保留宿主类、94 个已安装 smali、94 份生成副本、94 个 class 输入、9 个工具、5 个生成脚本和配置摘要，均无漂移。9 条生成命令退出码均为 0，installed / inputsUnchanged 为 true，stubInDex 为 false，类闭包未解析数为 0。功能报告单独列有 70 条平台继承成员待解析项；不能将该报告单独称为全部 ABI 已解析。

组合报告绑定上述功能报告，104 份生产输入摘要全部相符；隔离 smali 副本逐类与当前输入比较一致。其真实 SDK/OEM 组合检查为 694 个方法、4,752 个调用，errors / unresolvedInheritedMembers 均为 0，两条组合命令退出码均为 0。独立读取现有 DEX 头、字符串/类型/class_def 表，生成 DEX 恰有 94 个唯一类且与 generated 描述符一致；组合 DEX 恰有 104 个唯一类，两份 DEX 摘要分别匹配报告。该检查未重新编译或执行 DEX。

生命周期候选 `SHA256.json` 的 10 个封存成员已逐个重算，均相符。旧轮 `_557qg3v / tdmqi53v` 和更早生成凭据仅属修复过程，不用作本轮当前通过依据。

## Standards（规范）

无新增阻碍。Java 权威源通过受控生成落入 smali；宿主 `SoundIconViewHelper` 相对比较点仅变更六个方法：`showIconView`、`showCurIcon`、`getNextSourceName`、`setHasNetEaseSource`、`initSoundIconPics`、`soundItemSelect`。独立拆分方法后核对，类声明、字段及方法外内容保持一致，没有旧宿主整文件覆盖。反射沿既有接缝集中处理，没有因反射本身重复报坏味道。

串行检查命名、重复、数据与职责归属、过度抽象、消息链及分支复杂度，未发现足以阻碍本次目标的新增问题。状态绘制与歌词文档分开；`SmallLyricView` 状态分支直接返回，不发歌词绘制成功回执。

[freeze_inputs.py](freeze_inputs.py) 已与 theme 前序流程逐项比较并只读审查：保留 `check_changes`、`check_feature_generation`、`check_historical_hosts` 和版本检查；批准前要求 `inventory == independent.inputs == receipt.inputs`，拒绝生产路径与 immutable artifacts 重复，逐项核对审查证据摘要；冻结前再次核对批准输入、报告、累计收据和独立证据；check 阶段核对冻结输入和 evidence。未发现本次版本、范围、报告路径适配绕过上述门禁。本脚本摘要为 `9e8cda48d67769dc1712feec28edb0f9a3f6a05732c14df17e8171ec33f2b393`；本轮未执行任何模式。

旧生命周期 prepare 部分写入回滚覆盖问题仍是既有独立边界，本轮未重跑 prepare，也未据当前 UI 检查宣布该问题整体修复。

## Spec（规格）

| 项目 | 本轮源码与真实调用链 | 判断 |
| --- | --- | --- |
| R1：单项收起越界 | `showIconView` 的两处收起分支均用 `SourceDirectory.compact`，截取上限 `min(2,size)`；成员管理允许 1→0，零项不注入占位音源。 | 静态关闭 |
| R2：7/9 添加后消失 | `showIconView` 不再删除非首位 7/9；原 deleteTempIcon 标记只保留兼容 JSON 保存用途，选中、重排与刷新不再清理这两个明确成员。 | 静态关闭 |
| R3：空表补回 QQ / 旧选择残留 | merge 对空 keys 仍通知 directoryChanged；空表进入独立 empty/0，关闭 browser、取消 seek、清卡清词并保存空选择；restoredId 空表返回 0；showCurIcon 只重排已存在 bean，缺席时安全刷新并返回。 | 静态关闭 |
| R4：几何失败恢复小卡进度 | progress 保存/恢复独立于 overlay；可见小卡的 present finally 落实 GONE，宽高失败、无文档及异常回退均不再恢复进度；宿主更新、大小卡切换和 dispose 的 restore 仍能恢复原 visibility。 | 静态关闭 |
| 跟进：首项添加自动播放 | empty→1 只 beforeSelect 建立选择；外部项允许 reconnect 读取会话，但不调用 listener / open；仅原来已有选中项消失时保留原 fallback 回调。 | 静态关闭 |
| 跟进：首次迁移补默认项 | 已保存 legacy（包括字符串 `[]`）直接 restoreLegacy→merge，不按长度重置，不补 8/10；无保存字符串时才保留首次 OEM 默认初始化。 | 静态关闭 |
| 跟进：实际列表名称 | restoreLegacy 优先读取 row.sourceName；merge 为实际 bean 保存 getSourceName；legacyJson 写回 bean 名称。管理页原厂备注仍与独立包分开，不按名称强映射。 | 本次实际列表迁移/刷新链保留名称 |
| 跟进：迟到点击索引 | soundItemSelect 在任何 get(0)/get(position) 前拒绝负索引和 index≥实际 size；getNextSourceName 同样有界。 | 越界路径关闭；不宣称所有异步点击竞态已验 |

首项播放问题曾有明确链：`membership → merge → directoryChanged → onPageSelect(0,next) → DockCardMediaHolder → MediaManager.pauseAndPlaySource → controlMediaPlay → AIDL play`。最终源码已在 directoryChanged 用 `current != null` 限制 listener；empty→1 的 previous/current 为 null，因此该链不再成立。显式点击源图标仍沿既有选源流程。首次 none 状态未自动抢选，继续由 initSoundIconView 的 restoredId 恢复。

网易能力变化现在只更新 hasNetEaseSource、保留原诊断，然后 merge→refreshView；不预插入/删除 8，不在合并前刷新 adapter。明确移除的 8 受 OEM_MEMBERS 过滤；能力不可用时实际表过滤，能力恢复时按持久成员选择重建。成员是否“已加入”始终读取当前 iconList。

## 静态状态矩阵

| 场景 | 已核对的处理与边界 |
| --- | --- |
| 2→1、1→0 后收起 | compact 有界；空表 getNextSourceName 返回空串，点击索引越界直接返回。 |
| 删除最后一项 | membership 无最后项 Toast 阻止；empty stamp 退休先前选择/连接，旧外部回调不再 accepts。 |
| 空目录保留入口、0→1 | SourceBar 在 iconList 为空时显示独立 ＋ 并保留其布局宽度；按钮调用 picker；添加首项不发播放/启动命令。父容器最终触摸/像素未验。 |
| 空目录重启 | OEM_MEMBERS=[] 持久过滤；legacy=[] 不触发默认填充；restoredId=0、showCurIcon(0) 不创建 bean；holder 初始 next=0 被 selectExternal 消费，避免 OEM 模式/播放/新 CardMediaInfo(0)。 |
| 唯一外部源卸载 | 包广播先退休连接、清卡，再刷新成员；merge 无项时进入 empty，保留其它明确移除项的删除状态。重新安装后的加入行为继续服从现有 members 策略，不在本次扩大承诺。 |
| 旧 OEM source / metadata / 歌词回调 | allowOemSource 同时要求 permitsAnonymousOem 与真实成员；metadata/info 受 OEM 与当前选择限制；guardLegacy 检查 stamp 和 empty/external；匿名歌词入队与应用门禁均拒绝 empty。 |
| 首次升级，legacy 为 0/1/2/3 或更多项 | 保存值直接 restoreLegacy，合法 OEM 去重并按实际顺序进入 merge；不额外插 8/10；没有保存值才默认初始化。 |
| 小卡有效词、无词、状态、几何失败 | finally 统一隐藏进度，状态不产生 HOST_PRESENT / VIEW_DRAW 成功；歌手栏只显示 ARTIST。 |
| 大卡、大小卡切换、销毁/重附着 | progress 独立还原，宿主 beforeHostUpdate/afterHostUpdate 与 SourceCard 重画链已读；实际主题、遮挡、几何及切换观感继续未验证。 |

Media3 两种 service action 只增加发现证据，不放入 legacy browser endpoint 列表；active sessions 只在已有 MEDIA_CONTENT_CONTROL 权限下使用当前 Context 用户查询，没有新增权限。发现、管理加入和显式选择的副作用边界已分别追踪；不以“发现到”冒充“连接、控制、歌词已可用”。

## 接收边界

本轮只支持当前字节的静态接收。尚无当前 V2.0.13 的实车、重启、0/1 项操作、myMusic 连接、大小卡像素或长时间稳定性验收；上车旧版本的历史证据不替代这些验证。汽水/风火轮严格源端供词合同、自然匹配拒绝及暂缓的网易偶发空词问题不在本次修复结论内。

`INDEPENDENT-REVIEW.json.inputs` 绑定当前生产路径及摘要，`artifacts` 绑定本报告、原报告和已有隔离生成/组合证据；生产路径不重复进入 immutable artifacts。主线批准会改变 release-plan 的 reviewed 字段，该后续状态必须由批准/冻结收据自行绑定，不能继续冒充本报告审查时的原始 inventory。
