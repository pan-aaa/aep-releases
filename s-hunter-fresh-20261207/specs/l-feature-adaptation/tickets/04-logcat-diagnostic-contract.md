---
title: logcat 诊断事件与预算约定
tags:
  - wayfinder:grilling
Status: open
Claimed by:
Mode: HITL
---

# logcat 诊断事件与预算约定

Blocked by: 01 — [首批可见功能选择](01-visible-first-batch.md)

## 问题（Question）

首批及后续功能共用的 logcat 契约，怎样在可关联、可扩展和有界开销之间确定事件封套与输出预算？本票只决定诊断契约；首批组成已由 [首批可见功能选择](01-visible-first-batch.md)决定，阶段门槛由 [阶段交付与验收节奏](03-delivery-validation-cadence.md)决定。

## 已确认约束（2026-12-07，用户确认）

- **全局约束：所有新增功能必须带诊断日志**，覆盖首批 SR 命名，以及音乐三条独立研究链路中后续获选的发现/添加、单一音源播放控制/会话恢复、歌词最小切片，也约束后续新增功能。研究范围不等于全部进入首批。共同字段为 tag/module/feature/event/result/reason/session/seq，沿用脱敏、限频、容量边界；不得因功能新增而绕开日志预算，也不要求每个底层调用输出。通用字段要求已确认，具体封套版本/关联细节及预算数值仍待冻结。
- 首批必须先具备清晰、可扩展且便于主线读取的诊断基础；复杂音乐功能可以后置，其后置不推迟共同字段、命名层级、模块边界及失败可观察性。module 至少覆盖 sr_naming、music_source、playback、session_restore、lyrics；尚未纳入或未执行的能力只预留契约，不伪造功能启动或成功日志。屏幕/卡片模式仅作场景字段，不能替代 SR 状态、识别依据或命名分支。
- 按 session/seq 关联关键可观察业务步骤：启动/session、SR 分支识别、当前页面/故障卡片状态、按钮常显决策、点击前后命名档位、自动切分支、偏好保存结果及异常/失败原因。一次点击的前后状态与结果必须能关联；无用户点击的自动切分支也要可追溯。
- 为后续功能保留扩展字段，明确限频、容量与敏感数据边界；不要求每次底层调用都输出。logcat 不等于持久文件、完整采集留存或分享成功回执。
- 启动默认 PILOT 与正向识别结果应可区分；停车不证明识别为 PILOT。已关闭的 [首批交互与通过标准](02-first-batch-interaction-acceptance.md)记录 NNP 消失/暂未知时保持上次已确认分支、明确 PILOT 才切回、双分支分别恢复最近保存的有效档位，以及用户确认的首次各用 0 档（PILOT 显示 LCC、NNP 显示 NNP）；日志应区分“识别未知但分支保持”“正向识别触发切分支”“首次采用分支 0 档”和“恢复该分支已保存档位”。交互已决不替代本票的技术预算冻结。
- 音乐新增功能至少记录功能启动/发现、候选结果、添加/移除/选择/持久化及其结果、权限/可用性失败、切换/恢复失败；用上述共同字段关联事件与结果/原因。单一音源控制/恢复若获选，还须关联控制请求、可观察状态/回执和恢复结果；歌词最小切片若获选，还须关联供词可用性、显示/退出结果及失败分类，不输出歌词正文或敏感媒体负载。三条链路都沿用同一封套与脱敏、限频、容量边界，不要求每个底层调用输出。候选输出采用必要计数及白名单/脱敏标识，不倾倒全量已安装应用或会话对象。未支持或未执行路径如实区分，不能据日志宣称完整控制/歌词/会话恢复已实现；实际接口与首批边界由 [首批音乐边界与通过标准](05-third-party-music-minimal-slice.md)和 [第三方音乐音源可移植性研究](../research/third-party-music-portability.md)（研究结论待接收，本轮未接收结论）核实。

## 全局字段与命名分层（已确认约束）

共同字段必须齐备且含义稳定；具体 tag 字面值、feature/event 枚举拼写、result/reason 字典、版本及关联细节在实施前冻结，以下分层不以具体预算已定为前提。

| 字段 | 全局语义与命名要求 |
| --- | --- |
| tag | 稳定的产品诊断入口，便于主线筛选；实际 tag 值待冻结，不随屏幕模式或音源包名改变。 |
| module | 稳定模块命名空间，至少 sr_naming、music_source、playback、session_restore、lyrics；新增模块须登记，不将模块全塞入一个泛化音乐标记。 |
| feature | 模块内业务能力名称，区分命名、发现/管理、单源控制、恢复、歌词等能力；不使用曲名、包名或对象串作动态名称。 |
| event | 关键可观察步骤名称，与 result/reason 分开；按操作/状态边界记录，前后步骤可由 session/seq 关联。 |
| result | 受控结果枚举，明确请求、成功、失败、跳过、不支持、未知等状态；请求发出或日志出现不等于业务成功。 |
| reason | 受控原因码；无异常使用约定空原因码，失败、拒绝、跳过或状态保持须给出适用分类，不直接写异常全文或敏感负载。 |
| session | 一次诊断生命周期的关联标识，不使用车辆/账号身份；与媒体播放会话的身份概念分开。跨重启按实际边界对照，具体生成/重置规则待冻结。 |
| seq | 诊断 session 内步骤顺序，前后结果及丢弃缺口应可解释；递增、重置和缺口规则待冻结。 |

屏幕区域、页面/卡片模式、可见性和 bounds 仅作有界场景扩展字段；sr_naming 仍分别记录 observed_branch 与 effective_branch，不从场景推断 SR 状态。新增功能不得删减封套或改写既有语义；枚举与扩展字段均使用白名单，沿用脱敏、限频和容量边界。

## 分模块必要事件与受控原因码草案（待冻结）

下表规定每个链路必须具备的观察集合；事件名和原因码拼写为待冻结草案，不是已实现日志或动态结论。实际功能未纳入/未执行时不得模拟事件；相关路径真正接入后才按此契约输出，并先确认业务/状态证据。

| module 与接入阶段 | 必要事件集合（草案） | 适用的受控 reason 分类（草案） |
| --- | --- | --- |
| sr_naming：既定首批 | session_start、branch_observed、page_card_state、button_visibility、naming_before/after、branch_switched/held、preference_saved/loaded、operation_failed。 | startup_default、positive_nnp、positive_pilot、observation_unknown_hold、persistence_failed、restore_failed。 |
| music_source：首批发现/添加 | feature_start、discovery_started/completed、candidates_result、source_added/removed/selected、preference_saved/loaded、availability_checked、source_switch_failed；候选采用必要计数与脱敏标识。 | invalid_candidate、permission_denied、source_unavailable、source_identity_mismatch、persistence_failed、switch_failed。 |
| playback：研究决定纳入时接入，复杂能力可后置 | feature_start、supported_actions、control_request、dispatched、observed_or_timeout、playback_state、source_switch_result；能力门控、请求、派发与可观察生效分开，unsupported 时禁用并记录结果。 | no_active_session、session_not_visible、session_ambiguous、permission_denied、source_unavailable、source_identity_mismatch、command_unsupported、command_failed、state_unconfirmed、control_timeout。 |
| session_restore：研究决定纳入时接入，复杂能力可后置 | feature_start、restore_started、saved_state_loaded、reconnect_result、restore_result、restore_failed；记录恢复依据与结果，不复用诊断 session 充当媒体会话。 | no_saved_state、saved_state_invalid、permission_denied、source_unavailable、source_identity_mismatch、reconnect_failed、restore_failed。 |
| lyrics：原则后置，低风险最小切片待研究 | feature_start、provider_availability、track_match_result、lyrics_result、lyric_displayed/cleared、lyric_failed；只记录可用性与结果，不输出歌词正文。 | lyrics_unavailable、track_identity_missing、track_mismatch、provider_unavailable、permission_denied、progress_unavailable、display_failed。 |

播放控制诊断须体现 [首批音乐边界与通过标准](05-third-party-music-minimal-slice.md)的标准媒体会话适配决策：supported_actions 只输出目标实际公开的有界白名单 action/command 集合及权限/唯一会话门控结果；control_request 关联用户请求；dispatched 仅表示实际派发，不代表生效；observed_or_timeout 用受控 result 区分 observed 与 timeout，并关联同一目标的状态/曲目观察证据。无对应 action/command、权限或唯一 session 合同时清晰禁用，以 unsupported 或适用失败结果及受控 reason 记录，不伪造派发/成功；真实派发失败与观察超时分别表达。会话身份仅用脱敏关联值，不输出原始会话对象/令牌或敏感媒体负载。具体事件/原因码拼写、观察与超时预算待冻结；S 权限与会话可见性仍待研究，不以日志规划宣称兼容。

成功/正常无失败原因使用约定码（拟 none）；未知失败只使用受控兜底分类（拟 unclassified_failure）并保留有界计数，不倾倒原始异常。原因分类按实际事件选用，权限不足、不可用、不支持、无保存值与真正保存/恢复失败分别表达；不将无有效保存值一律报成恢复故障。所有模块保留失败结果/原因与关联步骤，具体字典、限频/容量数值和扩展审批方式仍待冻结。

## 待冻结的契约草案（不是已决答案）

- 关联封套：在已确认的 tag/module/feature/event/result/reason/session/seq 共同字段之上，拟增加 schema_version、单调时间等扩展字段；点击、自动切分支或音源管理操作可用关联键或起始 seq 连接前后事件。session 边界、seq 递增/重置和丢弃后的缺口规则需在实施前冻结，不借用车辆身份作为 session。
- 业务字段：拟分别表达 observed_branch（包括未知）、effective_branch 与来源（启动默认/正向 NNP/正向 PILOT/未知时保持），以及页面、卡片可见、按钮常显判据、before/after 命名档位、保存成功/失败及受控 reason 原因码（不另建并列 reason_code 字段）。新增功能通过 tag/module/feature/event 层级和白名单扩展字段接入，不重写已定义字段语义；不以全局屏幕模式替代 SR 分支。
- 限频：状态/页面/卡片事件按变化输出，重复状态去重；重复失败按窗口聚合并保留计数。启动、用户点击、自动分支变化、保存结果和失败不静默采样；若预算耗尽，必须通过有界摘要报告被抑制事件与数量。避免逐帧、逐底层调用或全量对象输出。
- 容量：实施前须给出每事件类与全局的窗口/速率上限、单条字节数、单事件分段数，以及使用队列时的最大条数/总字节和溢出策略。只允许有上限的分段与缓冲，截断/丢弃须可计数，不允许无界重试/堆积；logcat 环形缓冲不承诺整场 session 永久保留。上述预算数值目前未确认，不能写成已验收指标。
- 敏感数据边界：仅输出白名单枚举、状态和必要的有界诊断值；不输出 VIN、设备/账户标识、凭据/令牌、原始车辆或 SR 负载、精确位置/轨迹、完整导航目的地等敏感内容。不把 exception/message 或任意扩展对象原样拼入日志；只保留脱敏、限长的失败分类/原因。扩展字段沿用同一白名单与容量约束。

## 待确认项与完成条件

主线需确认或另行授权冻结实际 tag、feature/event/result/reason 字典、事件封套版本、关联/缺口规则及具体限频/容量数值，并明确哪些技术预算可由后续实施者在约束内确定。本票保持 open；现有边界不代表用户已选择一组数值，也不要求本轮实现或运行日志采集。
