# Car1 吒友升级后观察恢复与跨应用跟随调查

**结论：V221 已有持续观察实现，车上责任也持续运行；升级后旧选择的身份锚点不能自动推进，是已证实的代码缺口。现有日志与该缺口高度吻合，但不能把每条 identity 唯一解释成更新时间不符。独立网易云应用与吒友之间切换失败属于另一条尚未闭环的 OEM/跨应用链路。**

本目录交付基于当前 StrictAppOwner r3 的可审最小候选，已完成隔离 44 源／194 类生成。未改生产、未上车，不能声称实际故障已修复。精确差异见 CURRENT-TO-CANDIDATE.patch；验证分层见 VALIDATION-BOUNDARIES.md；跨应用专报见 CROSS-APP-OEM.md。

## 实际桌面与证据口径

车上桌面 APK SHA256 为 `6759773f4dd202cb2d2a3b578b4a6f7220ff3371808162f3e9b660f8e15b4ddd`，与本地 `out/multiwindow-05.33.33-20261112-162212652.apk` 和对应 release 记录相符，确认为 V221。不能从 OEM package versionName 或旧 PM 时间推断增强版本。根回执已快照在 inputs/provenance/patches/car1-coldstart-root-20261112/。

已从这份实际 APK 直接读取 DEX，非仅阅读仓库源码。SelectedObservationOwner、SourceRuntime、PackageReceiver、PlaybackSourceFollower、BrowserSession 的反汇编哈希逐一匹配 release 构建输入（analysis/v221-smali-input-comparison.json）。Owner、PackageReceiver、Follower 与 r2 对照相同；Runtime/Browser 已有后续差异。故障解释使用 V221，候选使用当前 r3，二者不混用。

权威日志是 raw-2230/lyrics 下 adb pull 原始字节，不与顶层同名 shell 重定向辅助历史合并累计。events 有 597 个 NUL、health 有 3574 个 NUL；解析器按实际时间戳正则定位，原始字节不改。事件 writer 时间不等于 wall_ms 观察时间，同进程先按 monotonic/世代建立因果。

截图和媒体会话原文保留在 `.work/car1-coldstart-2203-20261112`，本目录只保留 RAW-MEDIA-REFERENCES.json 哈希引用，不交歌曲或歌词内容。

## 2026-11-12 升级前后责任时间线（UTC+8）

`io.neta.music` 为 version 0.0.10/code10、UID10062、user0 已安装启用，firstInstallTime 为 2026-11-09 17:21:22，lastUpdateTime 为 **2026-11-12 22:02:47**。user10 未安装。用户报告约 22:03 冷启音乐应用，未点桌面卡片，约 22:28/29 在应用内播放。桌面进程 `12047-98107504816` 的保留事件早在 17:25 已存在；这是桌面存活时音乐应用冷启，不能写成桌面进程全新冷启。

| 观察时间 | 同一桌面责任内的证据 |
|---|---|
| 22:02:30.041–.049 | selection12，旧选择显式 origin1；Owner 已进入 observed，desktop1/card1/observation34，Browser 接上公开会话 |
| 22:02:47.290 | Browser failed/closed，恰邻 PM update 22:02:47 |
| 22:02:48.467 | Owner invalidated identity，随后持续 identity；observation35→36 |
| 22:02:53.785–54.111 | 多次 invalidation/identity，connection34→37，selection12 不变 |
| 22:03:54.148 | identity 仍在，累计 count1643 |
| 22:28:23.198 / .359 | availability ok 后 card_observation_handoff=session_missing；不是成功交还 |
| 22:28:50.553 / 22:29:54.649 | identity 累计 count2429/2466 |
| 22:46 同窗采集 | io.neta.music active、PLAYING(state3)、metadata 存在；截图应用在播放而桌面卡“等待播放器连接” |

原始日志 physical line1586/1588/1589、1596/1597、1599/1600 是上述关键节点；机器可复核摘录位于 analysis/retained-window-lines.txt 与 selected JSON。17:44 在早期选择里已出现 identity，count1608 等是跨旧选择的累计原因计数，不能称为本次升级独有次数。

22:46:51–22:47:25 的六条采集命令均 exit0。media-session 的开始/结束为 22:46:51.123–52.550，SHA256 `06fe9521942355f7b16b3d7913a3fdb6a1ffd53006d418b8404ec35127d4429a`；所属进程2738/UID10062/user0。此快照不能反推 22:28 当时已有同一会话。名为 media_session-2230 的另一文件实际配对设备时间 22:40:58，不能拿文件名当时钟。health 尾部停在 22:26:21，较晚状态依据 events、同窗 dumpsys 和实际截图。

health 的 failure_stage/reason 存储值有 +1 编码：44/5 解码后为 stage43/reason4 identity，不能误读为 signer5。card 的 session_missing 是 cardWaiting 统一失败结果，也不能证明 Android 没会话。dumpsys 的系统堆栈不证明调用者 getActiveSessions 的遍历顺序；telecom 的 null 状态不能只凭这个堆栈定位为此次阻断者。

## 已证实的恢复缺口

V221 SelectedObservationOwner.smali 中 anchor（350 行起）捕获 expectedUid/expectedUpdated；packagesChanged（2375 行起）清 token/订阅/证明并失效，但 invalidate(false) 保留旧 expectedUpdated。selectedIdentity（1635 行起）在 1674 附近先拒绝版本时戳差异，再做当前安装/UID/签名校验；read（864 行起）在 956 行 getActiveSessions 之前调用它。run（2547 行起）仍按 2 秒重调度。因此会话后来存在也不能越过前置身份闸门。

同 key/selection 的 restored rebind 不刷新锚点，已是 EXPLICIT 的责任也不会经普通恢复调用 anchor。PackageReceiver 先使 Owner 失效，随后关闭 Browser 并清旧 explicitRecovery 锚点；旧 follower 的 selectedRecoveryStamp 需要旧 Browser/旧版本仍合格，也不能修复此次合法更新时间推进。followPublic 遇同一所选意图只触发 cardWaiting 并返回 false，不能替 Owner 更新身份。

因此“合法更新后同一选择永久带着旧版本锚点”是代码层面确定的缺口；日志时间邻近、选择未变、持续 identity 与之高度吻合。旧日志未记录 expected/current UID、更新时间、首次安装时间、签名检查结果，无法从 reason=identity 唯一排除其它身份失配。本候选新增独立诊断正是补足这个区分。

## 候选和验证范围

候选只在收到所选包变更后复核；保持 UID/firstInstallTime/固定 catalog signer，不回退版本，要求新 lastUpdateTime 两次稳定观察至少相隔150ms。提交先调用原 invalidate 撤销 StrictAppOwner 和旧观察证明，仅推进 expectedUpdated。既有全局会话、PLAYING、唯一 token、成员、CardLease 与 Follower 门槛继续生效。

首次安装时间已贯穿 Owner 的 Proof/Seed/Identity、Browser 的两个构造器/Seed/valid、Runtime 恢复参数以及 Follower Watch/seed。StrictAppSelectionOwner.java 与 QQ 接口未变；旧 Strict 调用按序保留；Owner.read 完整方法体未变。诊断使用 music_identity v1 加严格导出器，避开 stages47–56。

冻结基线与最终候选均通过真实 android.jar 编译、D8 min API28、候选 DEX 反汇编、类型闭包、生成/已声明宿主静态检查，194 类目录不变，16 个生成文件有差异；基线生成194文件逐一等于冻结生产前像。未执行独立 SDK 成员继承解析、完整宿主反射 ABI、API28 strict readback 专项、设备或运行验收；不得把生成器通过写成这些专项全部通过。主线需在 Car2 45/197 上融合后统一复验。

跨应用/OEM 问题仍未修复。其可见断点、实际 V221 OEM 调用入口、原厂合同和最小缺口见 CROSS-APP-OEM.md。
