# Standards（规范）

范围：固定基线4515468的封存before与四份Java候选，逐hunk审查；本任务明确不新建代理，故同一审查者分开执行两轴。

发现0项，无阻碍。未发现仓库专门编码规范；按spec.md的Java权威源、最小改动、有界本地诊断、隐私及不新增单测约束核对。LyricHost仅增6行；分类函数由ExternalLyrics原样移至HistoricalLyricsClient，六个命名常量数值与原值完全相同，消除重复且不扩展接口层次。OEM追加同attempt细分，旧计数保留；record仍走128项后台队列和既有按原因限频，未写异常正文或元数据。Fowler坏味道基线未发现本次新增的必要问题。

证据：EVIDENCE-CHECKS.json，原始候选封存清单142项绑定及真实SDK javap。编译/DEX结果属于静态证据，不代表设备效果。
