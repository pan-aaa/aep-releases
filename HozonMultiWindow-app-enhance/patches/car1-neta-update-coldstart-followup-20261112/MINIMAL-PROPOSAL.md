# 已收到所选包变更后的有限恢复候选

候选基于主线已包含 StrictAppOwner r3 的固定前像。44 个 feature Java 源、194 个生成类完整编译与生成通过；不使用旧 V221/r2 整文件覆盖生产。V221 字节码用于解释车上故障，当前 r3 用于候选集成。

`CURRENT-TO-CANDIDATE.patch` 是固定当前生产到候选的精确文本差异；`CHANGES.json` 提供五个文件的前后字节 SHA256；`validation/methods.json` 给出改动成员声明、行号和方法体摘要。字段及构造器签名变化均包含在 patch 中。

| 文件 | 改动目的 |
|---|---|
| SelectedObservationOwner | 包变更通知只置复核标记；run 在普通观察前复核合法版本推进；捕获、校验及传递 firstInstallTime |
| BrowserSession | 普通/恢复构造器、Seed、Proof 接收、valid 与 recoverableSelection 保持首次安装锚点；失配进入原 fail/close 撤销链 |
| SourceRuntime | recoverSelected、acceptObservation 传递旧 Browser/Proof 的首次安装锚点 |
| PlaybackSourceFollower | Watch 身份增加首次安装时间；seedContinued 比较完整 Proof 身份 |
| FollowDiagnostics | 独立 music_identity v1，复用有界 F10 队列和单一写入 Runnable；附严格离线导出器 |

包变更后先按既有 invalidate 撤销旧 StrictAppOwner、观察证明、订阅、token、descriptor。复核只发生在 Owner.run，valid/read/Seed 检查均不能刷新身份。所选包须仍属于当前桌面责任、selection 与成员，且处于非委托状态；原 UID/update/install 锚点必须有效。PM 须显示已安装、已启用、同 UID、同 firstInstallTime，且固定 catalog 单签名仍通过，lastUpdateTime 不得回退。

时戳未变化时清除复核标记，进入普通观察。时戳变大时至少两次观察相同新值，间隔不小于 150ms。提交前再走既有 invalidate（包含 StrictAppSelectionOwner.revoke），保留 origin/selection/UID/firstInstallTime，只推进 expectedUpdated，并重置 explicitPublic。后续仍需原 permission、会话数量上限、全部状态可读、全局唯一 PLAYING、同包唯一 token、成员、CardLease、Proof 与 Follower 等检查，才可能交给卡片。pending 期间 cardDelegated 不会挂起复核。

UID、首次安装时间、签名不符，包缺失/停用、PM 异常、时戳回退均拒绝；后续轮询可重新观察，但绝不自动更新 UID、首次安装时间或 catalog 签名。真实新 selection 仍通过原 anchor 建立新选择。本候选没有无条件 anchor，也不在普通 identity 失败时暗中授权恢复。

`StrictAppSelectionOwner.java`、QQ 绑定/供应者接口、OfflineMusicDiagnostics.java 均未改动。五个改动文件里每一个原 StrictAppSelectionOwner 调用都以同样顺序保留（见 validation/strict-owner-preservation.json）；Owner.read 整个方法体与前像相同。首次安装检查加强 Proof/Seed/Browser 边界，未增加 QQ 能力。

本范围只覆盖已送达 Owner 的所选包变化。广播漏收、无效原锚点、重装/换 UID/换签名后的自动接受、跨 app 跟随和 OEM 仲裁均不在修复范围。身份推进成功也不能证明卡片已恢复，更不能证明实际车辆行为。

主线 Car2 已推进到 45 源／197 类，应将此处五个 Java 的精确方法差异融合后，用主线最新配置统一再生与复验。不要拷回候选里的旧 metadata、OfflineMusicDiagnostics 或整片 target/decoded；不应把隔离 194 类输出当作主线最终生成结果。
