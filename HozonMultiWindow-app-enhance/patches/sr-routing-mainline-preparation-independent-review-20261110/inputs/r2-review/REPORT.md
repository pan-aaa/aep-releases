# SR observation r2 独立静态复审

结论：**这份固定 r2 的最小合同修订通过静态复审，新增问题 0；SR-OBS-001 在该修订内关闭。** 原候选与原独审的 `changes_required` 历史保留，不回写为通过。此结论只允许主线按精确前像把三个替换文件组合进新候选；不等于生产已应用、APK/AEP 已验收或 SR 已恢复。

固定 r2 清单：`63494254ffb12777a982db7b836a55308f7c53d47e50263c784e97aecf3b33f9`；826 payload，15,178,907 字节，795 来源 pin。原候选清单 `3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849`，原独审清单 `b436a87d827ca04d3fe6f2dd77038de514e6a5c3f0497fa9a8b1e3e9f54a0e6b`。三个固定点重新独立逐字核对；本次只写新的独审目录。

## Standards

通过，新增问题 0。范围仅为 offline exporter、SCHEMA、write_schema 的三个稀疏 overlay。每份完整前像、替换字节数、SHA256 和 unified diff 均重新计算匹配 REVISION。原 787 payload 逐字匹配原独审快照；除这三个逻辑路径外其余 784 项保持；7 份应用 Java/宿主及 164 个 build-r4 文件没有变化。

沿用原复审已核实的 Java 权威源、宿主按方法维护、同一原 Throwable、114 个未选方法与原业务保持等结论；本次没有相应生产变更需要重新编译。没有新增设备、车辆属性、页面强制回写、取消/生命周期门槛或其他业务行为。重复数值协议的判断与原 Standards 结论一致，不把有界协议字段当作风格硬伤。

## Spec

通过，新增问题 0。**关闭 SR-OBS-001/P2 的范围仅是固定 r2 静态生产/消费合同。**

真实生产点仍在 `inputs/r2/inputs/base/candidate/target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity$10.smali:213` 的原 `setOverridePage(index,true)` 返回之后，215–218 传 `0x18`（24）和原 `v0` 给 sRoutePoint。无 fault，EP40/41=false，EP32=true，split_float_layout 存在才走此路径。v0 从原 v1=1 或 v4=0 两支汇合，表示页索引 0/1。Java point 把 originalStage 原样放到 stage15 的 a，把 detail 放到 b；没有转成谓词。

修订消费者为 a24 单列 `b in (0,1)`，原 20/21/22/37 布尔和 101/102 的 missing 保持。独立 AST 核查证明：删掉这一个有界 alternative 后，**整个消费者 AST** 与旧版相同。source/root_source/request_link、请求/调用/事件编号、depth、缺失值、时间、owner、其他路由、ancestry、文件 IO 和错误/退出码逻辑均未改变。新增接受只限 stage15 既有前置校验下的 a24、b0/1，未扩大到其他 a 值、任意 signed page、missing b 或返回点的非 missing detail。

SCHEMA 明确 a24 是 `ep32_set_override_page_return` / `page_index` / `[0,1]`，也明确方法返回不能作为实际字段写入或渲染证明。它新增的七个 stage15Operands 与真实七个生产点逐个对应。生成脚本的说明文本及机器值域与 JSON 完全一致；移除这两个确切变化后，整个 generator AST 与旧版相同；schema 其他结构与旧版相同。

独立枚举四宿主中的全部 39 调用、11 桥接，结果与作者完整清单逐项相同，计数为 wrap3、dispatched6、enter4、exit13、page3、point7、capture2、layout1。七 point 为 20/21/22/24/37/101/102；wrap 来源1–3、enter来源4–7、dispatch原返回/抛出0/1、page阶段10–12、capture phase1/2均匹配固定生产源码。完整 Java 8 emit、2 open、2 header、2 commit 形式及其原字节未变；结合旧独审与本次逐条阅读的 route AST，维持以下合同：

| stage | 生产值域与消费者边界 |
| --- | --- |
| 1 | 来源1/3布尔+missing，2/4双布尔，5原 signed int page+force，6/7双missing；call/depth0 |
| 2/3 | 来源1–3、原void dispatch返回0/抛出1，b missing、call/depth0；接受状态仍unknown |
| 4/5/6 | 来源1–3、a/b missing；入执行call1–16/depth1，return/throw允许准入失败call/depth0 |
| 7 | 来源4 show/ignore，5 signed page/force，6/7 missing；同步显式作用域 |
| 8/9 | 来源4实际出口1–4、5为1–2、6为1、7为1–2；throw a=-1，b missing |
| 10/11/12 | 来源5实际userMove布尔、实际currentPage signed int、原目标page signed int；b missing |
| 15 | 原20/21/22/37布尔；**24原页索引0/1**；101/102 missing；source/root1 |
| 17 | phase1写入位置/phase2独立layout；32 metadata、34 node、最多24，mask/complete/部分读取和几何约束原字节保持 |

作者静态分析的 55 个路由值域分区、97 项检查作为其明确范围内的证据消费，未冒充本独审实现了第二个完整表达式解释器。独立证据是完整字节/AST 差异约束、真实39/11生产点枚举、实际分支/操作数审查和协议逐项匹配。所有新旧范围仍限固定候选，不能升级为任意 ART 状态或运行时数据流证明。

## Tools

在静态完整性与既有隔离证据范围通过，新增问题 0。

- 作者 `seal.py audit` 使用外部固定摘要实际 exit0，826载荷/795来源逐项匹配；本独审又独立重算载荷集合、长度/摘要及当前来源/快照。嵌套 SHA256/SEAL 均正常纳入，只排除根文件。
- 作者 `verify_revision.py` 实际 exit0，三个精确 delta、784不变、7应用不变、164 build-r4不变。作者 `audit_contract.py --variant r2` 未加 --write，实际 exit0、97检查/39host/11bridge/55分区。
- 本独审 `independent_review.py` 实际 exit0，独立字节/AST/生产点/前后封存核查通过。所有实际命令、UTC开始结束、退出码、stdout/stderr 与摘要保存在 commands，未删除失败断言或把旧339项当作充分合同证明。
- 原基线作者合同 exit1（仅point24、schema机器值域、schema阶段说明三项）和 r2 exit0 收据保留。作者早先未收据化的辅助域索引错误 exit1 也保留 CORRECTION：原输出文件不可得，未伪造重建。本独审第一次复审脚本即成功，没有将作者工具错误当作产品/ART失败。
- 应用及 build-r4 未变，原独审所固定的真实 SDK/JDK/D8/OEM public ABI、21生成+4宿主/25类隔离 roundtrip、DEX校验以及原异常传递证据可继续使用；没有为修离线消费者重复编译。

没有 import/执行消费者、生成日志/Observation/运行样本，没有单测、新Java构建、完整APK、Git、网络或设备动作。未证明真实导出返回0、最终APK/AEP、本机ART、SR根因、救机或恢复；实车正样本仍为0。

## 接收边界

主线可以在新候选副本上严格核对 `REVISION.json` 前像后采用三个 replacement，结合原固定候选应用字节，再按主线既有最终包门禁推进。不能覆盖原3fa96c、原b436独审或本次两个封存；不能把 delta 当完整应用。当前旧缺陷历史为“原候选存在，固定r2静态合同已关闭”，生产应用/出包/实车状态仍分别记载。

独立证据见 `EXACT-DELTA.json`、`CONSUMER-BOUNDARIES.json`、`PRODUCTION-CONTRACT-REVIEW.json`、`INDEPENDENT-RESULT.json`。本目录 `verify_review.py --manifest-sha256 <外部固定摘要>` 为只读完整性入口，其通过不是功能或恢复验收。
