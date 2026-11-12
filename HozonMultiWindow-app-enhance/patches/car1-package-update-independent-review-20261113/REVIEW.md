# 吒友合法包更新恢复：核心与 exporter r2 正式独立审查

日期：2026-11-13，Asia/Shanghai。单 reviewer，按已授权的规范、规格两轴独立审查。结论：接受固定核心候选与固定 exporter r2 的组合，允许 root 在已接受的 Car2 生产基础上实施五个 Java、两个 Python 文件的最小融合。两轴开放问题均为 0；本结论是候选接收，尚非融合后生产接收或整版发行批准。

核心外部 SEAL：`0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a`，2322 载荷、67,321,542 字节。增量外部 SEAL：`56f777b03398ce16b6afd53b1d2230b9fd4b2357c6b5a5720b3c0f4b14deed79`，18 载荷、111,835 字节。原封存与原五 Java 未被增量修改。旧导出器单独不可接收，必须使用本次固定 r2 的 exporter 与同目录 helper。

## 规范轴

独立重新核对所有载荷、69 项溯源快照和 362 项冻结输入。内层 r2 的 SEAL/VERIFY 虽被外层载荷清单按名称排除，均有外层 INPUTS 的明确摘要绑定，且与原封存源一致。当前工作记录自然推进；当前 OfflineMusicDiagnostics 已是接收的 Car2 后像，独立绑定此前正式 Car2 快照。不能把这些已说明差异误判为旧候选漂移，更不能用旧快照覆盖当前文件。

实际仅五个 Java 改变、46 Java 文件集合不变；44 个 feature 编译源、194 类。五个当前生产前像全部等于冻结 baseline。完整 patch 在换行规范化后与逐文件独立重建文本相等。Strict 旧调用有序序列精确保留：Browser 3、FollowDiagnostics 0、Follower 0、Owner 7、Runtime 12；StrictAppSelectionOwner、OfflineMusicDiagnostics 与身份/目录合同在本候选中没有修改。

基线与候选的真实 44 源复制、8 编译合同、194 个 class、194 生成文件，以及候选已安装副本逐项相等；16 生成类改变，没有类集合扩张。两份报告各九条命令均记录退出 0。独立校验实际编译与 D8 输入集合、executedArgv 的精确路径转换、工具摘要、Java 8 class 头、DEX 文件长度/SHA-1/Adler32/类集合及无 stub 混入。81 份冻结宿主与其报告相等。隔离生成器相对冻结原稿只包含已声明的 Windows 路径缩短，内存逆变换恢复原摘要；不能将该生成器复制到生产。

四次作者生成尝试全部保留：命令行过长失败、基线成功、输入改变失败、最终候选成功。作者的 SDK 继承成员仍有待解析记录，未执行完整宿主反射 ABI 和 API 28 strict 专项；已作为 root 融合后必做项，未把 javac/D8/普通反汇编写成这些专项通过。

新 music_identity v1 仅数值身份/epoch/计数，七个固定槽位、饱和计数、同类至少 5 秒限流，沿用容量 16 的单线程队列与 F10 writer；不占 OfflineMusicDiagnostics 47..56，不写歌名、歌词、账号或 token 原文。identity kind=1 只表示版本锚点推进，不能解释为播放器、卡片、QQ 或实车恢复成功。

## 规格轴

`packageRecheck=true` 只有匹配所选包通知这一处。接收路径的 Strict 撤销、旧 Browser 关闭/重连、目录刷新和 follower 通知的顺序保持原样。复核前检查权限、当前 desktop/selection/成员责任，复核要求应用安装且启用、既有锚点有效、同 UID、目录固定单签名、相同 firstInstallTime、lastUpdateTime 不回退。

新更新时间必须两次读到同值且间隔至少 150ms。提交前先 invalidate 撤销旧 Strict/观察证明与订阅，再只推进 expectedUpdated；不刷新 UID、首次安装或固定签名，不恢复 explicitPublic。PM 异常、卸载、禁用、UID/签名/安装身份变化或回退均拒绝并清除稳定候选，继续原有有界周期复核。通知尚未复核时 cardDelegated 提前调度并返回，不能将复核责任挂起。

Proof、Seed、Browser 和 follower Watch 增加首次安装锚点并传递、比较。旧 token/selection/observation/member、最终 issuer 验证和 CardLease 检查保留。Owner.read 的完整方法体与基线相等：权限、最多 64 会话、token 去重及包身份、全状态可读、全局唯一 PLAYING、同包唯一 token、目录/成员/签名门槛均未放宽；只有已证明的原绑定 token 可以暂停续接。Owner.current、selected、valid、offer 和 Runtime.PackageReceiver/卡片 lease 门槛也逐段证明未变。

## 原问题与 r2 关闭

- E1/P2（已关闭）：旧 exporter 整文件读取与集合无界。r2 对路径参数 32、路径长度 4096、普通文件 16、实际读取 40,000,000 字节、物理行 200,000、单行 4096 字节、记录 4096、拒绝明细 256、输入问题 32、输出 4,000,000 字节设预算；读取、长行排空、集合追加及最终序列化都有边界。部分/错误/超限以退出码 2 明示，读取摘要清楚标为实际读取字节，拒绝明细不复制原文。
- E2/P2（已关闭）：旧 parser 拒收合法 F10 ssLog_recovered 尾部。r2 使用完整时间戳/tag/payload 封装与唯一精确恢复尾部，静态核对故障阶段集合与真实 RoadTestLog writer 完全一致；只允许已知 managed grep 前缀、合法日历时间与规范有符号 64 位数字。未知、重复、畸形尾部、歌词 store 尾部、截断标志或不完整行仍拒绝。字段全集和重复键检查保留，恢复计数单独保留。

r2 真实日志收据退出 0，两个真实输入 915,529 字节/2168 物理行、输出 1129 字节；摘要、输入读取量、完整标记、空 stderr 和命令逐项核对。原封装验证含 483 条真实 music_follow 行且无拒绝。真实 music_identity 和恢复尾部正向样本均为 0，不能据此主张正向运行通过。本审查没有重跑 exporter、编译、应用或设备，也没有构造事件、歌词或播放样本。

## 允许的融合与未闭环项

仅允许核心 CHANGES 中五个 Java 后像，以及 r2 的 `export_music_identity.py`、`f10_contract.py` 一起安装至生产 scripts 同目录。保留 Car2 的 OfflineMusicDiagnostics、歌词实现、生成配置及其已审边界，不复制旧 metadata、隔离生成器或 194 smali 树。root 必须统一生成 45 源/197 类并完成完整 SDK 成员、宿主反射 ABI、API 28 strict 汇编/回读与生产后像核验，再进入整版最终独审。

独立网易 `com.netease.cloudmusic.iot` 与吒友 `io.neta.music` 的跨应用/OEM 切源仍未修复；新路由诊断须独立增量审查。漏收包广播、重装、换 UID、换签名自动接收均不在本修复范围。真实 V221 仍是已核对旧包；旧日志与静态锚点缺口有关联，不能唯一证明实车失败原因。歌词/QQ 权限、整版发行和运行效果均不由本结论批准。

## 审计自身记录

独立 audit 最终完整运行退出 0，见 AUDIT.json 与五份细目证据。此前三次审计断言中止均因本审计映射假设，已更正并保留 AUDIT-FAILURE.json：把已接收 Car2 的 OfflineMusicDiagnostics 当旧前像；误要求基线 dry-run 已安装；将真实 work/src、stub-src 编译复制路径当原源路径。这些不是候选执行失败，未删除记录，也未代替作者原失败证据。
