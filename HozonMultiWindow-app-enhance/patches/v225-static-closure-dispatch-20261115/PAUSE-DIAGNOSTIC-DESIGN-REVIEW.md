# 暂停边界诊断设计核对

2026-11-15。root已对照生产HistoricalLyricProvider.observe、McLyricEngine.retireHistoricalPause、现有writer与专辑导出器读取新SCHEMA。可继续准备候选；本记录不是实现独审通过、生产应用或运行验收。

- v10/stage58与当前v9/stage57不冲突。仅新增pause_phase/pause_cause两枚举，沿用已有Trace和writer预算；不采集内容或源端token，不新增线程、定时器、控制或取词动作。
- observe前置、超5秒未进入retire和retire首个失败组可区分现有39缺失/折叠的静态分支。必须保留原条件顺序及短路，getter只在原本应执行时求值一次；旧39过滤和成功/失败结果保持。
- **专用exporter不能照搬专辑的非零request/flow门槛。** Run初建Trace以及缓存命中可合法request=0；缺失Track/sender早期原因也可能flow=0。必须接受这些已有合法0值，count仍须为正，不能制造request补足字段。
- phase/cause仅影响新stage58抑制身份，不改旧stage的sameTrace、计数或输出。若count仍按原source/stage/reason汇总，须明确它不是单独cause的次数，不能误读为精确因果计数。
- 缺行仍受原节流、预算、轮转影响，不能由0行推断未发生。当前无真实v10样本，不生成样本凑覆盖；旧真实日志输出兼容及真实SDK/ABI/严格回读用于确认候选静态接入。

上述非零门槛差异与计数语义已发作者落实。候选固定后再以精确前后像开展独立审查，未获审前不写生产或重包。
