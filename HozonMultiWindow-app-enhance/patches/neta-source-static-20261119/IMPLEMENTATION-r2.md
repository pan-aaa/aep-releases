# 隔离候选 r2 交付说明

生产基线由 root 指定为 `9780d5b92b3eeb96e7bdc0069bc6136cf495f75a`。本子代理只写 `patches/neta-source-static-20261119/` 与对应 `.work`；生产源码、smali、metadata、Git、设备均未写入。

## 已封存的四源变化

| 文件 | 变化及边界 |
| --- | --- |
| `NetaSessionLyrics.java` | 小型 package 内 helper。actual Long 1、三个 exact state、完整同 ID、512 字符有界原 artist；两次头围栏。LYRIC 错类型/超界/不同或 parse 拒绝仅否决文档。使用原 parser 与全部原上限。 |
| `ExternalLyrics.java` | Browser 合法绑定现场读取，getter 后立即复制读头；共享原 artist 投影；Binding 局部解析 memo；ready 文档优先并退役网络 Request；每次重新接收/替换使用新本地 epoch；撤销后同 base marker 保持媒体信息。当前/前次合格头或 source marker 才适用纯投影往返预算/命令规则。 |
| `BrowserSession.java` | `onExtrasChanged(Bundle ignored)` 只走被动刷新，不搜索/重试/恢复 controls。原 metadata 字段仍为 raw，delegate 未改；输出副本先匹配实际待发布 metadata 的 id/title/album/duration。同 raw 与同当前合格 publication 返回同副本对象。 |
| `SourceCapabilities.java` | root 追加批准的显式 `sessionLyrics` origin 入口。原 `lyrics` 行为保留；共用原 facts/lyricGeneration/refresh，不从 reason 文本猜来源。 |

`CANDIDATE.json` 固定当前四源、前像、设计和精确 diff；`revisions/r1/` 保留审查拒绝原件，`revisions/r2/SOURCE-SEAL.json` 固定 r2 的 12 项源码/前像/设计证据。r2 关闭了 r1 的普通无身份头曲目变化语义回归和新增投影资格读取异常外逸，并在真实 base/replay 改变时清 publication memo。

## 工具验证的绑定

`GENERATION-ADAPTER-r2.json` 逐项记录原生成器到候选的精确绑定：导入仍读主线脚本，源码改为自己目录中的 49 源候选闭包，临时输出只在自己 `.work`，javap/D8 的同一批 class 文件采用相对于原工作目录的路径以避免 Windows argv 上限。生成断言未改，真实报告 `installed=false`，没有 `--install`。

`VALIDATION-ADAPTER-r2.json` 逐项记录原宿主校验模板到候选报告的精确绑定。原生产模板未修改且仍要求 installed。候选副本明确要求 `installed is False`；原全源与配置 hash 断言保持原样，候选报告中的源路径绑定隔离的 49 源闭包。实际 SDK 全成员解析、原宿主定义/末尾 hash 不变、参数字数、原严格 literal normalizer、API28 选中闭包组装与回读比较均保留。

首轮 r1 的实际 javac 成功，后续 javap 进程创建触发 WinError206；失败报告保留。r2 的实际 javac/javap/D8/反汇编/闭包静态检查已通过。完整 211 类闭包和每类 raw smali/classfile/生产前像 hash、方法与字段清单见 `CLASS-CLOSURE-r2.json`：14 类 raw smali 变化，含两个新 helper 类，其余 197 类逐字节一致。宿主 ABI 与严格回读的最终状态只以另行封存的真实报告为准。

## 证据与限制

源 APK 为当前实际提供的 `io.neta.music` 0.0.13，SHA-256 `f6692ab437fca1bc3123d7d31bb1d68966d0db6cc42560d2b98745869820c034`。原 artist 抗污染链与实际 `MediaSession.setExtras` 发布链见 `API-FACTS.md`。没有本地 0.0.10 APK，也没有当日失败请求同次原始 metadata；不推断版本差分或历史故障根因。

双 getter 仅为观测变化围栏。上游没有 revision/seq/发送时间，不能证明播放代次、源端原子性或未观察到的 ABA；整篇同 ID 文档属于当前源会话声明的录音文档。候选不提交 LyricProtocol、不制造字段、不改 Owner/Follower/StrictProtocol/SourceRuntime/权限/唯一 token/membership/lease/transport。状态只称“音源歌词”，源自身可能先在线回退，这不保证原平台原词。

未构建完整 APK、未运行单元测试或合成应用事件、未使用设备/网络/播放操作；真实静态编译和回读不能证明车机显示、时钟、触控或生命周期运行验收。生产集成与后续正式生成、校验均由 root 独占。
