# 外部歌词有限重试生命周期定点静态审查

2026-11-18。固定 HEAD `df3d80e6ec317ab7bb4b5dff181265e61124fd05`。发现一项 P2 静态恢复缺口，已先通知 root；不是此前已合入 V225 的“临时失败无重试”，也不声称它是两车现场根因。只写本目录；无生产、Git/index、网络、ADB、应用运行、单测、合成事件或完整构建。

## P2：关闭的 Binding 留在 current，后续合法 Browser 发布无法恢复

以下行号均针对 INPUTS.json 固定的 `target/java/com/hozonauto/netahome/dockcard/media/` 源码。不是执行过的设备事件记录，而是源码分支的可达顺序。

1. `ExternalLyrics.observe:38–44` 建立 Binding；`Binding.refresh:166/169` 安排独立的一秒主线程任务。Browser 的 callback 注册于 `sources/BrowserSession.attach:302`，两者是不同任务。
2. 保持原应用、stamp、token 不变，某一次歌词独立任务在 `Binding.valid:102–105` 收到身份拒绝。确有已实现的读取失败入口：`sources/SourceAvailability.inspect:46–48` 将 NameNotFound/Security/IllegalArgument 异常转成不可见；`knownSigner:77–87` 将读取 Exception 转成 false；`identityRejection:53–56` 因而返回拒绝。这里只要求一次拒绝随后真实读取恢复，不推断现场出现过哪种异常。
3. `ExternalLyrics.refresh:112` 仅调用自身 `close:171`。它置 closed、移除自身任务、取消旧 Request、清 song/playback，**没有清 current，也没有调用 Browser.fail/close**；随后直接 return，`166` 的一秒续约不再执行。Browser 的 closed、controller、stamp、token 均不由这条链修改。
4. 读取恢复后，真实 metadata 或暂停/恢复 callback 可由 `BrowserSession:51–55 → valid:364–382 → publish:384–388 → ExternalLyrics.observe` 到达。Browser 重新核对选源、身份、安装时间、授权及适用的 continuation/follower 保护；这些通过时仍可保持原 stamp/token。没有真实包变更就不需要假定包通知或重连；这条序列也不依赖未记录的重连。
5. `ExternalLyrics.observe:41` 只比较 current 是否为空、stamp 和 token，漏掉 current.closed，因此继续使用旧对象；`refresh:112 → valid:103(!closed)` 永远失败。再多次合法 callback 也不能创建 Request。直到外部执行 `stop/close`、换 stamp/token 或重建整个进程才有新 Binding。

已有 Owner 周期不会保证修复这个状态：`SelectedObservationOwner.watchDesktop/run:285–295 → SourceRuntime.reconcileDelegated:775–788 → BrowserSession.reconcileDelegated:279–289`；同 token 的 metadata/playback 无变化时返回 0，不重新 attach；有合法变化时只调用现有 publish，仍被第 5 步挡住。若拒绝恰被 Browser/Owner 自己观察到，可能关闭并重连而恢复；这不否定独立歌词任务先遇拒绝、随后 Browser 读取恢复的可达分支。

违反的是既有 Browser→歌词观察接线：`BrowserSession.publish:384–388` 每次有效发布都调用 `ExternalLyrics.observe`，其 `38–44` 应能建立或刷新当前被验证的观察对象；当前实现却把已终止对象作为可复用对象。V225 既有审查只确认同 token 变化走原 publish、不重新 attach，以及旧结果失效，并未识别这个 closed 占位缺口。此为既有生命周期遗漏，不称重试改动引入的回归。

## 隔离最小草案与边界

`candidate/ExternalLyrics.java` 仅第 41 行增加 `|| current.closed`，保留原 `stop → new Binding → refresh`。不会由歌词计时器、executor 或旧 delivery 自行打开 Binding；必须再次经过现有 Browser 发布与 observe 的主线程/stamp/external/controller 门槛。新 Binding 仍捕获 controller token、目录和 uid，`refresh → valid` 重新检查身份；拒绝条件、严格供词、匹配、传输命令、worker/队列和 15/60 秒分支均不改。

- before SHA-256：`61add9a21be6ccdc4939171e2da562d5d3279277827de500aba65c0783c7e27a`，24644 B。
- after SHA-256：`928291e24bd39323e4aee3858a943b5306e9973ebfa654b281872ef0ff95ccaa`，24662 B。
- `ExternalLyrics.closed-binding.diff` SHA-256：`6387ce83ed8719e0d8532636aa307b7cae4a297e2d832ab6d4541880dbbdcd85`。

这是待独审的源码候选，未编译、未应用。root 唯一负责后续双轴审查、生产生成与静态验证；候选本身不是现场恢复证明。

## 其余指定边界

| 边界 | 可证结论与精确位置 |
| --- | --- |
| 暂停与恢复 | `validState:173–182` 接受合格 PAUSED；暂停不清 request/retryAt/计数。`refresh:135–142` 只有 PLAYING 才执行到期重试；有效恢复后的同一周期能继续。PLAY/PAUSE 不进入 `beforeCommand:55` 的 3..5 范围。上面的 closed 占位是独立例外。 |
| seek 与切曲 | Browser 命令 `403–424 → beforeCommand:52–59` 先 cancel，后等待真实更新时间；`refresh:124–134` 按 song 五字段及真实倒退超过 1000ms 的 replay 判定取消/重置。合法同曲前进进度可复用文档；结果交付前再次 refresh，使用当前时钟呈现。取消过的 Request 不回写文档。 |
| Browser 重绑与关闭 | `observe:41–42` 对新 stamp/token 先 stop；`BrowserSession.compatible:331`、`close:430` 关闭对应歌词；`SourceRuntime.reconnect:721–733/recoverSelected:655–675/acceptObservation:736–765` 先关闭原 Browser 再换 stamp。`SelectionGuard:27–38` 使用新 Stamp 对象和引用相等保护。 |
| worker/UI 旧结果 | `Request.live:208` 同时要求 !closed、当前 Binding/身份、binding.request==this。`start:220–250` 与 `close:271–276` 同对象同步，先关闭则不 post，先 post 则移除；已取出的 UI 回调仍在 `224` 拦截。成功结果在 `230–231` 重读当前元数据/时钟后再验 live，才解析/发布。没有发现跨已取消 Request 的成功文档回写。超时分支只置失败状态，不接收旧文档。 |
| 有限预算 | 计数仅 `refresh:128` 重置、`140` 消耗；`failed:266–269` 与到期分支均检查 `<2`。同一失败请求的自动分支最多两次，暂停不重置。metadata 不稳定置 song=null、invalid-state 取消后的重新准入、真实 replay 和新 Binding 都在已披露的其他生命周期范围，不能把它们的请求算成新“超过整曲三次”缺陷。 |
| 失败分类 | `transientFailure:281–289` 保留明确类型/deadline，排除 cancelled/MatchFailure；`start:255–263` 单列队列拒绝；无词/歧义/无效 LRC 不因此自动重发。诊断 `OfflineMusicDiagnostics.request:126–131` 同 Track 保留 flow、更新 request id。 |

未证明其他可违背现有合同的重试缺陷。18 秒 Request 期限与客户端工作期限、底层取消的实际时延、真实源端 metadata/state 非原子变化、暂停/seek 的实际更新时间、UI 像素和本次缺口的现场发生与否，均不能由本次静态阅读确认。原报告已披露没有主动网络超时看门狗，本轮不将其重复升级成新缺陷。

## 输入、继承证据与实际命令

`INPUTS.json` 固定 12 份相关 Java、7 个 ExternalLyrics 生成类、15 项既有证据。19 项源码/生成类全部逐项匹配最新原生成 `.work/feature-generation-z0e39p5d/report.json`。本轮只重新计算摘要、检查既有记录绑定，没有重新生成或回读 DEX。

继承生成报告 SHA `92faac8819a3d18ae7eeb8f8aca756c1d504baa372f3512ce28088a2e0e2e2a5`；静态验证报告 SHA `66bc5133b4743ca11956554e1da516f30b1c7df8c2818b9f1334523fe501a80d` 与集成收据相符。既有 48 源/209 类、11314 宿主/6270 SDK、五命令退出 0、严格回读相等且 ABI errors/unresolved 为空；现存 DEX 摘要仍为 `f19808b63f10b1df95fe2b799a2766fb2058099534aeb9976c63e51cda35a42f`。这些仅绑定 **before**，不能证明本次 after 已通过编译。V225 原无重试审查及后续组合审查/静态闭合报告也作为带摘要引用保留。

| 本轮实际执行 | 退出码与用途 |
| --- | --- |
| `git rev-parse HEAD` | 0；结果等于固定 HEAD，argv/stdout 在 RESULT.json。 |
| `git diff --quiet -- target scripts metadata out` | 0；冻结时生产路径与 HEAD 一致，argv 在 RESULT.json。 |
| `& 'E:\WorkBuddy\resources\vendor\python\python.exe' -X utf8 -B 'E:\muwindown\HozonMultiWindow-app-enhance\patches\retry-lifecycle-static-20261118\freeze_evidence.py'` | 0；工具 chunk `e8d0e8`，八项绑定检查全部 true，只在本目录独占创建候选及 JSON/diff。 |
| 定点 Get-Content/rg 原文件与候选回读 | 成功读取为 0。探索中三次 rg 调用因错误的候选路径或 Windows `REVIEW-*.md` 路径参数返回 1；后来按实际文件路径重读，不作为验证成功证据。早期全 git status 有历史长路径警告且退出 0，改用以上定点 diff 核对，不清理历史文件。 |

实际候选/JSON/diff 回读 chunk `bf6e7f` 退出 0。没有把本轮摘要脚本或人工分支推演称为测试或真实运行记录。
