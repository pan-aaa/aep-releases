# V2.0.4 长期日志采集首版

> 历史文档提示（2026-12-12）：当前L包的NavLogStore已经迁移到系统logcat，标识为MWEnhance/module=nav/event=navcollect，不再写本文旧nav-collection路径，也不再承诺本文的文件持久化/轮转行为。SR环境采集与显示门控分离已进入L121/L131完整包；本批已完成离线验包，尚未安装实车。当前包和边界见[双版本更新公告](SR环境采集更新公告-20261212.md)及[SR环境采集与诊断优化](SR环境采集与诊断优化-20261212.md)。

本版按用户 2026-11-07 的顺序调整，先交付独立采集包，歌词与其余路线图工单后续继续。产品版本仍为 V1.3.1，增强修订为 V2.0.4。

> 当前替代包为[V2.0.6采集包](collection-v206-package.md)，1327包已完成完整构建及独立最终核验，可安排首次驻车设备验收。本页1119旧包仍保留G05，不再作为装车推荐；原构建与独立验收通过事实保留。后续平台拦截与授权恢复的历史见[阶段记录](../../specs/enhancement-roadmap/research/09-interrupted-static-status.md)。本页采集协议与资源预算继续适用于新包。

## 本次产物与终态

冻结采集版：`multiwindow-05.33.33-20261107-111940565`，目标 `ep32-2.0.0`，产品V1.3.1／增强V2.0.4。完整打包六阶段及最终全DEX核验均退出 **0**，唯一完整入口于2026-11-07 11:44:19北京时间正常结束。当时交付的1119采集包已包含快照配额修复；当前使用建议以上方后续更新为准。实际导入、采集与长期运行尚未执行；不使用已被替代的1034候选。

| 产物 | 大小（字节） | SHA-256 |
| --- | ---: | --- |
| [AEP](<E:/muwindown/HozonMultiWindow-app-enhance/out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1107-1119.aep>) | 207077779 | `657d9b53dfc8f6886b3329851ff8c1e3f3c0fbf6aee132033ab664cb91578697` |
| [最终签名 APK](E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261107-111940565.apk) | 207071238 | `7e239ecc32fc8160b6706aa97d9baaee0a3c46747baa964237aedc4eeb45bc2b` |
| [发行记录](E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261107-111940565.json) | 2143039 | `2c065ed85099e23211c8287fdefdc31db5a01a5dac0523d7fb8823f7fd54199b` |

审计目录：`E:/muwindown/HozonMultiWindow-app-enhance/.work/release-20261107T111852811/`。entry-result.json的buildExitCode、finalVerificationExitCode、exitCode均为0；final-verification.json与[发行摘要](../../specs/enhancement-roadmap/evidence/collection-v204-release.json)保存完整证据。三个DEX共11114类，原类及DEX分区保留，只有八新增类与四宿主七方法变化；源/生成/成品一致。85方法静态0错误，非DEX/非签名载荷差异0；原厂SO、身份/兼容条件、旧日志与历史快照通过。AEP create自检和独立structure通过，未执行full信封解密或设备运行。

当前NavCollector SHA-256：`2aab9e8c2aec3894f252803ab2b0e8895b9004d712fc0aa7d950897b7d06f372`。生成 `.work/feature-generation-ey_v2t9k/report.json`，SHA-256 `dba7835e7357a8082ea2c6afba68e7cb4ef731fc18e57e0876b1c508d5e59666`，四Java/八类编译及静态检查通过。配额覆盖complete的编码/入队/丢弃/失败处理，之后才由finally释放。宿主没有额外修改。

### 被替代候选与中断证据

1034候选 `multiwindow-05.33.33-20261107-103420406` 已撤销上车交付资格。它的六阶段构建退出0，原后处理会话失效后，在 `.work/release-verify-recovery-20261107T105419879/` 对同一产物用原验证器恢复，11:07:45退出0；恢复记录明确原完整入口退出码未知，没有伪造正常终态。之后独立验收确认worker在complete前释放快照配额，可使尚未处理完快照超过四份。脚本通过不证明该并发预算正确，因而必须修复重建。

旧候选及其摘要、边界与原成功记录保存在[被替代候选证据](../../specs/enhancement-roadmap/evidence/collection-v204-1034-superseded.json)。历史文件不删除，不以其SHA代替新1119候选。独立structure检查不等于AEP full解密或设备验证。

## 使用与首次上车检查

1. 驻车后通过既有增强导入流程导入本次 AEP，核对本次发行 ID 和挂载 APK 摘要。沿用现有作者/增强身份与兼容条件。本文不表示已经执行设备操作。
2. 进入车况第二页，找到原四按钮附近的两行“采集/关闭”文字。背景透明，入口可见且可点击；若当前位置与现有内容冲突或容器未就绪，按钮不显示且采样等待入口恢复。不要通过盲点点击代替入口验收。
3. 第一次使用默认关闭。驻车点击一次开启：先显示等待；有近期有效输入、可靠关联的输出及成功写入回执后才显示进行中。长按查看原因、最后成功时刻和失败/丢弃计数。
4. 回读 `Download/zq-log/Mutwindown/nav-collection/` 的新 `navcollect-<随机会话>-<八位卷号>.jsonl` 文件。确认存在完整样本，`valid=true`，时间推进，实际输入与输出不是全部缺失；仅存在 `kind=health` 行不能算采集质量通过。
5. 再次点击关闭，等“正在停止”结束。关闭确认后观察本通道文件不再增长；既有 F1/F10 仍各按原开关工作。关闭保存失败会显示“已停止，本次关闭未保存”，再次点击重试保存关闭，不应误当下次重启必定关闭。
6. 分别验证开启后的重启恢复与主动关闭后的重启仍关闭。已存开启时本次健康状态不继承，先等待入口、SR 与新的写入回执。
7. 短样本合格后再自然用车积累，不要求行驶中操作。定期回收本通道文件；容量达到上限会覆盖旧卷，不保证连续保存三天。

当前仅授权本地实现与出包。装车、挂载、上述点击、重启和回读的执行结果必须另行记录，不用离线构建成功代替。

## 实现与资源预算

| 项目 | 本版行为 |
| --- | --- |
| 开关 | 独立 `nav_collection_v1/enabled_intent`，默认 false；后台单写线程用 commit 返回值确认保存 |
| 四态 | 关闭、等待、进行中、异常；文字与原因同时提供，不单靠颜色 |
| 有效期 | 输入回调和成功写入均在 3 秒内；门控关闭立即撤销健康 |
| 样本 | 最多 1 Hz，每条完整 JSON 含换行不超过 16,384 UTF-8 字节 |
| 诊断 | 最多 1 Hz，每条最多 512 字节，单槽合并；不刷新有效样本健康 |
| 内存边界 | 最多 4 个尚未处理完的采样快照、4 条待写样本、1 条健康槽和单写线程在途记录；不将这些载荷预算称为整个进程堆上限 |
| 数组 | 8 车道、64 decision 点、16 动态、16 静态、64 输出点；还受各组编码预算限制；actual/recorded/truncated 可辨 |
| 容量 | 5 卷，每卷 10,000,000 字节，共 50,000,000 字节；锁文件、偏好及 F1/F10 另计 |
| 年龄 | 追加时清理 mtime 超过 3 天的本通道卷；关闭期间无定时清理 |
| 低空间 | 可用空间低于 100 MB 暂停，达到 150 MB 才恢复；失败后至少 30 秒才尝试新写入 |
| 落盘 | 单写线程、独立文件锁、完整行写入、flush 与 fd.sync 成功后给回执；部分写入失败后弃用该卷，新卷恢复，失败卷末行可能不完整 |
| 停止 | 撤销采样资格并换 generation，清队列与健康槽；等待在途复制退出及串行写入/保存结束才显示关闭 |

峰值预算为 16,896 B/s，50 MB 约 49 分钟；实际保留时长取决于样本大小。3 天只是年龄上限。需要跨日保留时，应先测实际字节分布再决定降低频率或增加容量。

## 数据契约

每条样本带 `schema_version=1`、实现标识 `V2.0.4-collection-1`、随机 session、sequence、控制 generation、墙钟毫秒和本地 elapsedRealtime 毫秒。实现标识不是发行 buildId；对应发行通过源/生成摘要与发行记录关联。源 `source_time` 原样保存，单位未知，禁止与本地时间直接相减求传感器延迟。

`input.lanes.rows` 顺序为 state、color、type、ID、C0/C1/C2/C3、laneWidth、laneLineWidth、startX/startY/endX/endY。`input.decision.rows` 为 XYZ。动态目标为 id、type、XYZ、长宽高、heading、isHighlight；静态目标为 id、type、XYZ。`output.rows` 为生成后 n_x/n_y/n_z，`lengths` 保存各自原长度。只读取白名单数值；非有限和缺失字段写 null，不无差别序列化 OEM 对象。

车道是核心输入；decisionInfo、动态和静态组是辅助信息，缺失可辨但不单独否决核心采样。来源时间未推进、车道缺失/不完整、核心输出无效、输入发生变化、宿主处理重叠、未完成发送或处理均不计有效样本。`valid` 表示本版数据链质量门槛，不是算法正确或车辆真值。

`state` 是处理时对现有状态/选项的观察，明确 `atomic=false`。`observations` 四项依次为 PILOT raw、PILOT normalized、NNP raw、NNP normalized，每项为 `[value,elapsed_ms]`；本次尚未观察则为 null/0。暂停 normalized 仍为 3。`nnp_override` 仅表示同次显示覆写调用返回的参数。

`kind=health` 记录 SR 门控、初始化、暂停、当前 SR 页标志、已有回调/worker计数及失败/丢弃数。仅已有回调触发，不创建车辆订阅或无数据心跳。callback 没有进入时没有健康行，不能据缺日志断言具体传感器故障。

`previous_write_seq/start_ms/complete_ms` 是本次编码时最近一次已成功样本写入的回执，可能与相邻行不同，按 seq 关联；健康行不更新它。最后一条样本可能没有后续行承载回执。不得据此声称每行都已有持久的独立回执。

## 关联与边界

原回调先复制有界输入，经包裹原 Runnable 的 token 关联同次处理；处理前后再次比对白名单。原 cached 线程池可能并行访问共享输出，采集器记录 worker 重叠并否决其健康，不改宿主线程调度。仍标记 `input_atomic=false`：不能证明上游在两次读取之间没有瞬时改写，也不证明传感器时钟可靠。

发送调用返回仅为 `send_returned=true`，`unity_ack=null`、`rendered=unknown`。坐标、单位、Unity消费、LCC视觉和导航算法均保持其原证据边界。本版不改导航产点算法、LCC显隐、原厂 SO、Manifest、资源或原四按钮。

LCC覆盖仅指已接入PILOT/NNP raw与normalized观察、车道字段及当前输出/门控记录。静态路径不以NNP激活作为采样条件，真实LCC且NNP未激活可进入采样；SR暂停或不是当前页时则只有有界health，无该回调的完整样本。颜色、PILOT/NNP缓存与显示选项不是原子车辆真值，`sLccBandOn`尤其不等于真实LCC激活。

关闭色带的原gate_off分支可能输出三组64长零数组，零数组可满足outputValid，因此valid=true不能解释为有效几何轨迹、蓝线已画或光圈已亮。宿主`sendData2Unity`仅将任务交给`TaskProxy.postBackgroundTask`后返回，所以send_returned连异步发送完成也不证明。本包不记录Unity材质/显隐、车身光圈状态、完整ADAS_SIGNAL流或渲染ACK；本轮没有真实LCC且NNP未激活的车端样本。首次上车须按真实样本和画面分别验证，不能称LCC全链采集完成。

入口先按容器测量的局部矩形验证可用位置，允许回到 SR 页后继续采集；实际显示时再检查全局裁剪和上层可见内容。该检查不能证明 Unity Surface 遮挡或所有 ROM 的画面/字体效果，首次上车必须实际确认。

## 验证记录

- 已实现 Java 四类，完整生成闭包为八类；修复快照配额后固定工具编译/D8/反汇编与静态检查通过，当前生成记录 `.work/feature-generation-ey_v2t9k/report.json`，SHA-256 `dba7835e7357a8082ea2c6afba68e7cb4ef731fc18e57e0876b1c508d5e59666`。
- 宿主范围为四类七方法；无宿主字段、资源、Manifest 或 SO 变化。已独立审查并处理并发配对、停止复制屏障、辅助字段、父触摸区及门控回执问题。
- 2026-11-07 09:56 北京时间首次完整构建中断，日志只到 runtime 完成；未产出新包。用户报告安全系统“Potentially unintended activity”，本地材料未记录更具体触发项。
- 10:18 的第二次构建在复审发现回调交错风险后由协调者主动停止，审计目录 `.work/release-20261107T101843926/` 保留。根因是 gate 观察与 wrap 分别读取全局 epoch；修复为 observeGate 返回同次许可，getData 用局部宽寄存器传入 wrap，门控/入口/开关代际变化后拒绝旧许可。未使用单元测试；以源码交错推演、两轴审查、重新编译/生成及最终包门禁取证。最后增量的规格轴独立复核完成；规范轴因用户并发调度停止，由协调者复核，整包独立验收另行排队。
- 独立验收已完成修复后NavCollector源码、生成闭包与1119最终包终审，在静态/离线范围通过，无未关闭的已确认发行阻塞。配额P2在最终DEX闭环；三DEX11114类、八新增类、四宿主七方法、原九个SO、旧日志、签名/对齐及AEP结构一致。报告于11:54:54生成，交付证据清单于11:59:02复算通过；[独立摘要](../../specs/enhancement-roadmap/evidence/collection-v204-independent.json)固定报告路径和摘要。尚未执行 ADB、安装、采集启用、故障注入或实际回读。
