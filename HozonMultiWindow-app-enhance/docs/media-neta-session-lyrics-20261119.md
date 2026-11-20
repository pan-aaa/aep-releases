# 吒友原歌手与会话歌词适配进度

> 后续状态（2026-11-20）：本轮修补已随 V2.0.26 完成本地构建与最终成品核验，现可进行实车测试；本页以下内容保留当时结论。见 [V226 交付记录](media-v226-local-release.md)，实车未决项继续开放。

2026-11-19，Asia/Shanghai。root 继续唯一生产、metadata、Git 和共享日志写入，复用作者与规范/规格两路审查并行完成固定候选。

当前状态：四份源码、正式生成、两轴实际产物接收与 metadata 精确绑定均已完成静态集成。未构建完整 APK/AEP，未安装或执行播放操作，运行验收未通过。

## 本轮解决的静态接缝

实际只读取得的 `io.neta.music` 0.0.13/code13，APK SHA-256 为 `f6692ab437fca1bc3123d7d31bb1d68966d0db6cc42560d2b98745869820c034`。沿实际 smali 证实：歌词兼容选项会把当前歌词行写入标准 `metadata.ARTIST`；同一应用另通过当前 MediaSession 的 extras 发布原歌手与整篇 LRC。桌面此前直接使用标准 ARTIST，且尚未消费这套会话文档。

本轮新增小型 `NetaSessionLyrics` helper，修改 `ExternalLyrics`、`BrowserSession` 与 `SourceCapabilities`：

- 原歌手只接收实际 Long1、三个精确合法 state、完整同媒体 ID 和有界 String，并经过两次头与 metadata 观测围栏。歌词还需 ready、合格 String 和既有 parser 接受；拒绝歌词文档时仍可保留合格原歌手。
- Browser 保留 raw metadata 供原委托对账，输出副本只恢复 ARTIST；相同 raw 与当前合格发布复用副本，避免因对象变化取消进度拖动。其余媒体与控制字段保留。
- 合格会话文档优先，接收时退休旧经验请求；文档失效立即退休旧 Request/frame。此前已接收源文档的同 base 失效窗口保持媒体信息，恢复 ready 后使用新的本地代次。extras 回调只触发现场被动重读。
- 明确显示“音源歌词”来源。原权限、身份、签名、实际成员、唯一 token、租约、播放状态和命令确认门继续生效。

源接口没有 revision、序号、发送时间或播放代次。双 getter 只能围住观察到的变化；文档按当前会话声明的同 ID 录音处理。历史请求的标题不符、歌手不符及候选歧义仍需对应原始字段，不能由本适配倒推原因。

## 审查与生成证据

候选 r1 被两路审查拦下，修订了无合格身份头时误用投影变化语义、以及新增 metadata 入口资格读取异常可能截断发布的问题。r2 四源最终接收两轴 P1/P2/P3 均为零，原拒绝材料保留。

隔离 r2 为 49 源/211 类，197 类原始字节不变，14 类变化含两个新增 helper 类。实际 SDK、11314 个原宿主定义的 ABI、五条 API28 汇编/回读命令及严格逐类回读通过，`installed=false`。总证据为 `patches/neta-source-static-20261119/VERIFICATION-r2.json`，SHA-256 `78f976140bc72f4a82dbc893761e4e551c0077f15770860d8bfa58383b77d71c`。

正式首轮原生成器执行退出 2，报告 `.work/feature-generation-j12mij_7/report.json` SHA-256 `75ad325ab7ae5da1a30ad29c5ec015fcf2b6dc03371d1c6151814c37c9a172cb`，`installed=false`。六条实际命令含 javap 全部退出 0；D8 创建进程时发生 WinError206。实际量测其绝对路径命令长 32814 字符，超过 Windows 32767 上限；同批类使用相对于原 work 的路径后为 16778 字符。原失败报告和日志保留，新独占 adapter 仅修 javap/D8 参数写法并记录自身摘要，原生成器及全部 31 个 assert/require 保持。

修订工具获两轴接收；正式生成退出 0，报告 `.work/feature-generation-e2si7wfg/report.json` SHA-256 `929781d323a7e20da764a4d6a6747a3d7a8b367eaa1d89bd33faf1aa94e296de`。实际共两次生成尝试，仅第二次安装生成类一次；九条生成命令退出 0。49 源/211 类逐字节等于受审隔离候选，14 类原始变化中 11 类有 canonical 差异，含两个新增类；其中 Browser 三个旧回调的变化仅对应 synthetic accessor 重编号。

正式验证退出 0：11316 个实际宿主定义、6270 个 SDK 定义，ABI errors/unresolved 均空，五条 API28 汇编/回读命令全 0，211 类严格回读一致且生产在验证期间未变。组装 DEX SHA-256 `ae9d55a6c6ff6ce514577ac70f5fb8c0130019810da4de653869b235b04dafc5`。两轴实际生成接收均无 P1/P2/P3，root 又逐项核对 103 份固定输入。

`finalize_production_r2.py` 退出 0。完整 14737 项生产输入，本轮只有 4 Java、14 smali 和 1 metadata 变化；累计 252 项允许变化、14 项历史保护及三处无关修改摘要保持。release-plan 只更新 `allowedChanges` 与 `featureGeneration`，原 LF、V2.0.25 和 `reviewed=false` 保持，发行未批准。正式接收见 `patches/neta-session-lyrics-mainline-20261119/INTEGRATION.json`。

## 其他事项与出包条件

| 事项 | 当前可证结论 | 尚需完成 |
| --- | --- | --- |
| 冷启动成员/选源意图丢失 | 前轮已静态合入，提交 `9780d5b92b3eeb96e7bdc0069bc6136cf495f75a` | 新代码自然冷启动及跨源运行验收，偶发不跟随继续开放 |
| 吒友原歌手/会话文档 | 本轮正式静态集成与两轴实际产物接收已完成 | 新代码真实显示、生命周期和控件验收 |
| 网易 active/null 与多个 PLAYING | 当前实际 APK 的会话创建不补初态、观察者注册不回放、null audioInfo 回调跳过发布的静态路径已核实 | 19:05 现场具体因果未证明，无安全桌面候选；保持状态完整性及竞争门 |
| 暂停歌词消失 | 18:20 实际窗口首隐藏为宿主 sleep/window/root_hidden；同文档原位置在 24分56.666秒后重新 DRAW | 未捕获持续可见时约五秒清词的故障，原厂路线及新代码运行继续待验 |
| 其他歌名/歌手不符、候选不唯一 | 真实拒绝记录已定位，未放宽匹配 | 对应真实请求字段/回复与曲目事件窗口分析 |
| 滚动、吒友控制、专辑、SR | 原有修补和静态材料保留 | 对应真实运行验收 |

车1在 2026-11-19 19:05 的实际挂载 APK 仍匹配 V223，SHA-256 `9352c2815f85b91486dd1335511227e11c1056df12e31eeb6ac457d79f9f0481`。该现场尚未运行当前修补。正式构建和新代码实车验收仍未完成，出包条件尚未满足。

吒友的最小真实验收矩阵已制定，见 `patches/neta-source-static-20261119/RUNTIME-ACCEPTANCE.md`，当前全部待执行。网易与暂停调查由 root 逐项核对 207 份固定材料后接收，见 `patches/neta-session-lyrics-mainline-20261119/ANALYSES-RECEPTION.json`。原始设备内容留在 ignored `.work`；本文件不含曲名、歌词、账号、token 或车辆识别信息。
