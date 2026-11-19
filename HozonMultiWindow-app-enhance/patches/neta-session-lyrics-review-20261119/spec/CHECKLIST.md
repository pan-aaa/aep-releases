吒友会话歌词候选 Spec 独立审查清单

审查人：coldstart_member_spec_review。只审 Spec 轴，不编辑生产、作者候选或共享日志；无 Git、设备、网络、单元测试、合成事件、完整构建。根指定提交仅作语义基线：9780d5b92b3eeb96e7bdc0069bc6136cf495f75a；比较固定的 baseline/ 与 candidate/ 文件哈希及文本差异。

规格顺序：root 最新指示（2026-11-19）优先，其次 API-FACTS.md 的已核实接口事实，再次 CANDIDATE-DESIGN.md。root 已批准把 Identity 与 document 准入拆开，因此旧设计中“只有完整 ready 文档才恢复 artist”不再作为审查要求。Identity 必须严格 Long1、三种精确 state、完整 String 同 ID、有界原 artist、双 header 和恢复 artist 后双 metadata 围栏；document 另外要求 ready、String LRC 及既有 parser 接受。

| 编号 | 必须满足的行为 | 检查重点 |
|---|---|---|
| S01 | 仅当前合法 io.neta.music controller 路线 | stamp、Binding、token、package、UID/签名与既有 valid 门；没有新权限或路由权力 |
| S02 | V1 类型精确 | VERSION 是 Long(1)，ID/state/artist 是 String；不从 Integer、Number、CharSequence 等转换 |
| S03 | Identity 与 document 分门 | loading/unavailable 同 ID 原 artist 可通过 Identity；不能带入源文档；坏 lyric 不否决合格 Identity |
| S04 | ID 不猜配 | 当前 metadata ID 与 extras 完整 String 精确相等；保留512边界；不截断 source:id 或按 title 匹配 |
| S05 | 原 artist 有界并确来自当前 header | 非空及既有字段边界，双次 header 相等；metadata 恢复后 id/title/artist/album/duration 相等 |
| S06 | 只有 ready+String LRC+既有 parser 接受才用源文档 | parser 的总字符/行/单行/时间戳/全空拒绝边界保持；不放宽至源端131072 |
| S07 | 异步回调 payload 不直接入文档 | onExtrasChanged 忽略参数，仅触发合法 controller 现场双读 |
| S08 | extras 专属入口零 search/retry | 事件只被动刷新；正常 metadata/state/既有定时入口保留原预算；不额外轮询 |
| S09 | 原始 metadata/delegate/控制不变 | 只用 Builder(raw).putString(ARTIST) 的当前 publication 副本；rating、metadata 控制键、原始字段与 delegate 输入保留 |
| S10 | 同一已验证结果供身份与卡片 | BrowserSession 不重复实现检查/parser；publication 不复用跨曲目或过期 projection |
| S11 | 源文档优先与退役 | source 取代搜索时取消旧 Request/frame，旧 worker/MAIN delivery 因 live 门失效；payload 变化退役旧 frame |
| S12 | 相同 payload 局部复用 | 同 Binding/token/Track 代次内不重复 parse 或新建请求；拒绝 memo 同生命周期；无全局缓存 |
| S13 | 失效立即撤下 | missing/type/version/ID/state/fence/parser 拒绝撤源文档；切源、stamp/token、死亡、曲目变化、replay、invalidState、await、close 清空 |
| S14 | 播放时钟门保持 | null/NONE/STOPPED/BUFFERING 不提升；真实 position/time/speed/duration 规则保持；extras 不生成时间/seq |
| S15 | awaitCommand 保持 | extras 不能提前确认下一首/上一首/seek；artist projection 变化不伪装真实曲目变化 |
| S16 | A→B→A 与同ID限制诚实 | 可见切换新建本地代次；不复用旧 A frame；未观察中间 B 的限制不伪称解决 |
| S17 | 回退与网络预算 | 尚未接收源文档的曲目走原预算；同 base 已接收源文档后撤销仅保留有界 base marker 并显示媒体信息，直至恢复或真实 base/replay 变化；不保留旧artist/LRC，不因纯投影重置预算 |
| S18 | origin 状态与诊断诚实 | “音源歌词”与“经验匹配”区分；真实 draw 后标显示；直接文档不记网络 fetch；不写歌词/艺人原文 |
| S19 | 范围 | root已追加允许第四源 SourceCapabilities，旧lyrics(stamp,reason)保持经验前缀，新增明确source状态入口/typed重载并共用facts/generation/refresh，禁止按reason猜origin；其余只helper、ExternalLyrics、BrowserSession，Owner/Follower/SourceRuntime/协议/parser/成员lease/命令不变 |
| S20 | 交付 | 固定前像、完整diff、实际工具编译/D8/ABI结果与hash；审查固定最终候选；静态通过不当实车验收 |

当前状态：r1 拒绝证据完整保留；r2 四文件固定源码与前置集成工具已通过 Spec 审查（P1/P2/P3=0）。独立核验49源码、211 class/smali、9真实工具与5生成脚本及18日志通过。生产生成与实际宿主/SDK/API28接收另列 GENERATED-RECEPTION；此源码接收不声称生产或运行验收完成。
