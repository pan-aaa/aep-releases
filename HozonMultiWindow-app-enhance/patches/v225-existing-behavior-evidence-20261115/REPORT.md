# V225 接续：暂停与既有功能证据核查

2026-11-15，工程 `E:/muwindown/HozonMultiWindow-app-enhance`。本轮只读固定本地资料，只写本独占目录；未连接 ADB、控制播放、安装、重启、打包、模拟车辆/媒体、运行单元测试、修改生产或 Git。遵循 app-enhance/SOP 与 systematic-debugging；适用源码及输出目录逐级检查未发现 AGENTS.md，检查清单见 `AGENTS-CHECK.json`。

结论：**原五秒暂停清词修订、车2 rest/相邻句180ms过渡、吒友循环/收藏接线已在 V223；当前及组合/跨源候选保留了这些实现。本轮没有证实新的纯超时清词代码缺陷，也没有取得这些项目的完整 V223 自然运行验收。** 不重复实现，不以取消身份检查补足证据。

## 输入与实际版本

`INPUTS.json` 固定141个实际输入文件的大小与 SHA-256，包括现有报告、源码、候选、真实日志、视频和既有最终APK回读资料。`SOURCE-COMPARISON.json` 和 `LOCAL-LOG-SUMMARY.json` 是本轮重新读取实际字节生成的摘要，不是旧报告的状态翻写。

实际读取并重算 `out/multiwindow-05.33.33-20261113-034027526.apk`，207398918 B，SHA-256 `9352c2815f85b91486dd1335511227e11c1056df12e31eeb6ac457d79f9f0481`，与 V223 最终接收记录一致。已保留的最终核验 `final-verification.json` exitCode=0、APK摘要一致；本次选取的17个相关类在该记录中均为完整执行定义比较 match。实际保留的这些 smali 文件也已绑定哈希。本轮没有重新解包/汇编或重跑完整APK核验，**上述属于已有最终回读证据的复核，不是新实车运行**。

生产 release-plan 仍是 V2.0.24；车1最近只读接收证据为 V223。本轮没有探测当前在线状态。V223 freeze、同次 feature-generation-qko0s5l6/report.json、当前源码和实际APK摘要分别核对，不能把 V224 生产状态当作车端已装 V224。

## 暂停链路与边界

原缺陷 `urgent-bug-triage-20261110/evidence/08-pause-cause.md` 的路径是 `Run.observe` 将超过5000ms的暂停采样当成显示寿命，随后 close→Session.close→disconnect 清文档。该旧缺陷不能作为本轮新发现。

| 边界 | 当前实际方法与条件 | 核查结果 |
| --- | --- | --- |
| 5秒采样到期 | `HistoricalLyricProvider.Run.observe` :121–143 | 同一个 last、documentSent、PAUSED 才尝试 `retireHistoricalPause`；成功后本地 session=null，普通 `close` 不再发真实 disconnect。 |
| 退休入场 | `McLyricEngine.retireHistoricalPause` :502 | 要求当前历史provider/session、同Track/ingress/attached host、原sample、真实已确认暂停、位置不变、selection仍接受、原lease尚有效、合格timed文档；成功只转为 PausedDisplay，不续sample或租约。 |
| 退休失败 | 同方法 :506–523；Run.close :252 | 全部原门槛仍生效。失败后close可清文档。它不证明存在一个“身份等全部合格仍仅因过5秒必清”的新路径；需要实际失败窗口区分文档、样本、位置、selection、host等因素。 |
| 保留展示 | `retainedPause` :566、`displayDocument` :579 | 保留资格逐次核host/Track/ingress/暂停sample/位置/selection，**没有5秒或15秒展示TTL**。 |
| 重复迟到暂停 | `APPLY_STATE` :96、`onProgress` :343、`pausedDocumentAt` :534 | 已持有/即将退休的同位置文档拒绝迟到重复样本改写；新真实位置/播放状态仍可使旧展示失效。 |
| 实际清除 | `clearTrack` :400、`disconnect` :491、`setPosition` :429、`connect` :437 | 切源、元数据/Track变更、seek、显式断开、provider替换及真实进度/播放改变仍清；不是单凭等待五秒。 |
| ingress/host/selection | `onNativeIngress` :173、`refreshTrack` :371、`release` :697；`SelectionGuard.accepts` :38 | 原生入口改变代次并取消旧请求；detach/rebind清Track；Stamp要求同一对象。不能因保词放宽。 |
| 15秒活动lease | `render` :619、`scheduleExpiry` :656；LyricProtocol.LEASE_MS | 清的是未退休的活动provider。成功退休后session=null，Held文档独立显示。若运行线程长期延迟导致退休前lease已过期，原安全门槛会拒绝；现有材料未证明该时序实际发生，不能据此猜改lease。 |
| 30秒原词窗口 | `render` :624；NATIVE_LEASE_MS=30000 | 原厂匿名nativeWindow仍有独立寿命；只见native窗口到期时不能叫“五秒修复失效”。没有用它替代完整provider保留验收。 |
| rest显示资格 | `pauseDocumentAvailable` :553、`LyricHost.retainsRestDocument` :233、`SmallLyricView.retainsRest` :45 | 当前同doc/session/Track/Stamp的合法timed空行可提供独立保留资格；hidden、cleared、retired、几何无效均拒绝；rest仍不冒充当前唱词确认。 |
| 外部真实会话路线 | `ExternalLyrics.Binding.refresh/valid`、`validState` :163、`present` :313 | PAUSED的合法原时钟没有5秒过期规则；PLAYING才做时钟投影越界检查。token/元数据/身份失效、STOPPED/不可读状态仍取消文档，属于另一条路线。 |

HistoricalLyricProvider、McLyricEngine、LyricHost、SmallLyricView、LyricProtocol、SelectionGuard 的当前字节全部等于 V223 freeze；组合和跨源候选也逐字相同。ExternalLyrics 在组合中确有临时失败重试增量，不能称整文件相等；本轮逐方法核 `validState`、`position`、`present`、`stop`、Binding.valid/close，在两个候选中都与当前相等。跨源候选对 PlaybackSourceFollower 的4处改动不直接改这些暂停方法，公开候选真正提交新选择时旧Stamp正常失效。最终整合后的自然切源/暂停仍要回归。

## 实际日志覆盖

只定点读取 `.work` 中7组、20个既有文件，总计34101053 B。原始敏感行未复制；所有输出只含路径、哈希、数值和固定枚举。解析使用当前现有严格health/frame/neta解析器；基础 music_diag 使用既有字段与枚举验证。每组内完全相同的数值行去重；不同组可能重叠，**不可把各组计数相加当独立事件数**。

| 既有窗口 | 去重基础诊断 | 去重health / PAUSED | PAUSED采样age>5s且有文档 | 去重v8 frame | repair38/39/40 |
| --- | ---: | ---: | ---: | ---: | --- |
| 11/10两份“paused”logcat | 0 | 0 / 0 | 0 | 0 | 0 / 0 / 0 |
| 车1 11/12 health与晚间跟随 | 1426 | 743 / 71 | 26 | 0 | 0 / 0 / 0 |
| 车1 11/12三故障两窗口 | 1134 | 182 / 6 | 0 | 0 | 0 / 0 / 0 |
| 车2 11/12原视频窗口 | 6184 | 227 / 35 | 30 | 0 | 0 / 0 / 0 |
| 车1 V223 11/13自然跨源 | 1006 | 14 / 1 | 0 | 187 | 0 / 0 / 0 |
| 车1 V223部署尾日志 | 94 | 0 / 0 | 0 | 0 | 0 / 0 / 0 |
| 车1 11/15最近V223留存卷 | 1727 | 6 / 0 | 0 | 0 | 0 / 0 / 0 |

38=`native_pause_receipt`，39=`pause_document_retire`，40=`pause_display_invalidated`。这些固定窗口中三阶段**真实行均为0**，不能制造一条补证，也不能把零行解释为功能失败或回调没发生。未找到可关联的39成功/失败完整窗口。

已有较长外部暂停观察：车2 request58 在 health 采样中有8条PAUSED，观察跨度211720ms，文档external、display=SUBMITTED；车1request10有8条、跨度211907ms。具体数字及原行号见 `pausedIdentityGroups`。它们是同一诊断身份下的抽样跨度，**不等于期间连续无播放/切换的完整证明**；不是OEM退休路径，不是V223自然暂停验收，也没有同期视觉连续录制。

V223跨源187条v8中有90条draw、82条submit，证明该留存窗口有真实新schema落盘。唯一PAUSED health为external路线、document=none、sample_age≤5s；无法验证暂停保词。最近11/15卷无PAUSED health。本轮扫描的neta_control有效行也为0。日志有节流、预算、轮转和机会采样，以上均是留存覆盖结论。

## 车2与吒友已有实现

车2r2 `CHANGESET.json` 的7 Java+3脚本共10个实际应用路径，其当前字节与候选after逐字相等，且全部等于V223冻结输入。原r2 RESULT保留当时 `productionIntegrated=false`/未独审状态；**本轮以实际V223输入和最终回读补充“后来已入版”，不篡改旧状态**。rest资格修订和180ms过渡都不需再实现。

已查看现有两张接触表，查看前尺寸133153 B/266820 B均≤1048576 B。旧异常画面确有A句之后全区空白，再出现B/C，正常复看保留邻句。原视频零基104至133帧为空白、134帧恢复，首空白至恢复约1.001s；正常视频没有录到完整A→B开头。原软件证据明确为V220、APK `b954ef60…`，不是V223。两次请求28/58不同，不能据此认定同文档或同候选。它们支持旧问题和验收场景，不支持新修后视觉通过。

吒友融合 `neta-mode-favorite-v223-fusion-20261113` 是已经集成的no-op。原报告固定11个操作已存在、4新文件相等、3处Owner差异已协调、52文件before/after相等；本轮重新核 NetaControls/State/Diagnostics、SourceCard 等与V223冻结/同次generation一致。SourceRuntime整文件相对V223的既有V224差异保留，不能覆盖；其 `handleClick`/`refreshNetaControls` 及Browser `netaState`/`netaClick` 在组合/跨源中与当前相等。实际按钮路由、控制对象创建/释放、metadata能力读取仍在位。

协议静态依据仅到0.0.9/code9；不能仅凭“0.0.10”版本号升级能力。模式/收藏原融合运行验证为false、新控制样本0；本轮也未找到真实回执链。completed仅ACK、metadata达到值不证明广播因果；源端无expected-song compare-and-set，收藏不能承诺端到端原子性。

SR用户确认V223正常作为已接收的业务反馈，仅保留新包回归，不在本轮猜改渲染代码。

## 接续决定

没有需要本工作者直接修的确定新暂停代码缺陷；暂停、车2画面、吒友控制的运行项继续按 `ACCEPTANCE.md` 标为未验证/样本阻塞。已有V223足以开始这些功能的自然验证，不需要为同一实现另出一个“重复修复”包。组合/跨源本轮新行为的整体验收需要最终新包构建、实际装车之后执行；本轮无权宣称已经完成。

本地核查可复现命令：`E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B patches/v225-existing-behavior-evidence-20261115/audit_local.py`。它仅重新读取固定路径并写本目录摘要，不生成媒体或合成诊断，不执行应用、设备、网络或测试。
