# V213 字段顺序验证器修复独立审查

结论：**静态独立审查通过，Standards 0 项阻碍、Spec 0 项阻碍。** 仅支持协调者接收该验证器修复并另行冻结。原完整入口仍是 build=0、finalVerification=1；本报告没有执行续验，不将原成品改记为已通过。

2026-11-09，按主会话委派串行审查规范/规格两轴，不创建代理。范围为 `scripts/verify_release.py`、`scripts/reverify_release.py`，以及本目录 `freeze_inputs.py`。只新增本报告和 `INDEPENDENT-REVIEW.json`，未改被审脚本、应用、冻结或旧失败审计，未运行批准、冻结、续验、DEX、设备、网络或单元测试。

## 路径合同跟进复审

上一轮报告与独立凭据分别保留为 `REVIEW-ATTEMPT.md`、`INDEPENDENT-REVIEW-ATTEMPT.json`；实际冻结后 validate 失败的原记录保留为 `FREEZE-ATTEMPT-FAILED.json`。这些历史记录不作为当前可用 freeze，完整原失败审计未修改，尚未续验。

真实失败原因是原应用 freeze 的 evidence 含 11 个 `../specs/...` 封存路径，原冻结器按 `ROOT / relative` 读取，新增 V213 validate 却把它们交给禁止 `..` 的 located。此次修复只把 original.evidence 独立循环恢复为原解析规则；原应用 freeze 的整个文件 SHA256 仍先硬编码固定，因此此例外不能由新 receipt 或 review 添加任意外部路径。新 receipt.evidence 与 review.artifacts 继续走 located，拒绝越界和链接路径；未对全局 located 或旧 V212 合同放宽。

独立做精确文本逆替换后，恢复字节的 SHA256 恰等于上一轮已审 reverify 版本 `5e9f5dbd3a6591e88421b9b85d951c382ea3ed8b5509020d9886d27bc776942f`，证明没有混入其它改动；verify、字段比较器和 freeze 脚本摘要均未变。原 freeze 的 377 个 evidence 成员逐项重算全部匹配，包括上述 11 个同级 specs 成员。当前与上一轮 inventory 精确只差 reverify；与原 V213 freeze 仍精确只差两验证脚本。

原失败 audit 树仍为 22,417 文件 / `8b1375b2a8ad84e1c1b755b116241f4bf3b91329c0e8fbdbe4b7f314ed830875`，四成品摘要和大小全部保持。本次跟进无新增阻碍；需要主线重新冻结并实际运行 validate，不能把旧 failed freeze 改称通过。

## 比较点与独立证据

原基点为 [V213 FREEZE](../music-ui-next-20261109/FREEZE.json)，SHA256 `04e20b7c9723b1f80a1dab250cb8eaba1d16362f0a484b1ef8b799ee34981c84`。两份 before 副本逐一匹配该 freeze 中对应脚本摘要。独立枚举 14,581 项生产输入，仅下面两项变化，其余 14,579 项完全一致；应用、元数据、`release_contract.py`、生成脚本、历史 normalizer 均未变。

| 文件 | 修复后 SHA256 |
| --- | --- |
| verify_release.py | `44d8f281090081749cb5bf414e8e8180d588dbb9aeef4a4191ea714c6ea798e8` |
| reverify_release.py | `19247aedba98a26aae752f467967715256d830a292fa83fddf5e36692316eca8` |
| freeze_inputs.py（不属于生产 inventory） | `91f77e65ae60d70deec707f7d2383a26ea88ae18d5ec4392ae650e45ed9ea921` |
| 当前输入集合 | `cc1bac9eccce2daa42820c465a9dae0ccce49ee10d112db549ada241b2e72a12` |
| [ACTUAL-CLASS-CHECK.json](ACTUAL-CLASS-CHECK.json) | `f2ae1f0558339ce9e4447e43319e75c4230868d2f5fc6251ae06eb618b6d3ce4` |

独立重算原审计树 22,417 个文件，集合摘要为 `8b1375b2a8ad84e1c1b755b116241f4bf3b91329c0e8fbdbe4b7f314ed830875`。四原产物 `.apk / .aep / .json / .aep.json` 的路径、大小和摘要逐项匹配原 `build-result.json`。未另出包、未更新原产物或旧审计。独立凭据将整个原审计树的逐文件摘要列入 artifacts，因而现有 freeze/validate 的逐证据检查也能锚住独立审查时的完整树。

## Standards（规范）

未发现新增规范阻碍。修复局限于最终比较器和固定成品续验合同；没有改旧共享比较器或生成链，避免使既有输入及生成凭据失效。局部 `canonical_class` 保持返回 owner、outside、methods 的三元结构，方法字典仍位于 index 2，下游实际变更方法集合及 preimage 核对继续生效。

通过 AST 比较确认：`verify_release.py` 除导入变化和新增局部函数外，原先所有顶层语句完全不变。`reverify_release.py` 的原 inventory、tree_digest、run 函数完全不变；validate 去除新增的固定 V213 分派后与 before 完全相同。旧 V212 默认合同、三项原允许变化和默认 freeze 摘要均未被替换或放宽。

## Spec（规格）

### 真实根因与字段比较

[原失败收据](../music-ui-next-20261109-build/RESULT.md)已固定：RoadTestReceiver 的 13 个方法及 10 个字段声明一致，非字段 outside 一致，只有 sReceiver 的源声明位置与最终 DEX field_idx 顺序不同。实际二进制 `static_values_off=0`，无 `<clinit>`；该差异没有字段初值错配证据。

新比较器只将完整字段块按 `name:type` 建立字典。字段声明整行保留，因此类型、修饰符和初值文本均参与比较；附属 annotation 内容以及 `.end field` 同字段绑定为 tuple，块内部顺序不变。重复字段、孤立 terminator、未闭合字段注解等路径显式拒绝。类声明、父类、接口及其它非字段 outside 保留原顺序；方法集合与历史 normalized 内容仍逐项比较。没有使用只比较字段名、删除常量或丢弃注解的方式消除差异。该函数是保守的比较器，未声称替代完整 smali 语法验证。

本审查实际提取函数 AST，以原有真实 source/final 文件执行只读比较，不执行整个验证器。独立复算主线记录的 126 个对照类及全部输入摘要：126 个新比较均相等，仅 RoadTestReceiver 从旧 false 变为新 true，记录结果与重算一致。共比较 874 个字段块，其中 135 个带显式初值、38 个带注解。没有构造测试夹具、执行 DEX 或运行单元测试。主线报告的 11,200 个最终类是本次已有 APK 重提取规模；126 个直接对照通过不等于完整上一发行包对账已经重跑。

### 最终检查链保持

完整最终 DEX 重提取、指定源/宿主比较、日志闭包与常量、上一签名包全部 DEX 对账、类增删及分区、允许方法及 preimage、非 DEX archive 变化、最终静态检查、作者/证书/增强 ID/VIN 模式、所有输入保护和 AEP 独立结构检查均保留原语句。没有提前返回、捕获断言后继续成功、跳过类或复用旧 final-verification 结论。

### 同成品续验合同

`validate_v213` 仅由固定 `patches/verify-fields-v213-20261109/FREEZE.json` 路径进入，固定原 V213 freeze 摘要、原失败 audit、build ID；精确允许两份脚本变化。它同时要求新 inventory 与独立 review、续验 freeze 相同，两份 before 匹配原冻结，证据逐条验 hash，原失败树与 freeze 相同，原失败终态及 release-plan 摘要保持，四原成品与原 build-result 完全一致。

旧 invocation 的 protectedHashes 全部保留，仅两个明确脚本可从原 before 摘要换成 reviewed after 摘要，其他受保护输入不得变化。新 freeze、独立凭据及所有 evidence/artifacts 一并加入保护。run 沿原流程只创建新 audit，重定向原环境中的审计写路径，执行完整 `verify_release.py`；结束后再次 validate、检查历史 out 元数据和全部 protected hash。无 build_aep 或完整重构建调用，旧失败树保持原样。

### freeze 脚本

本目录 `freeze_inputs.py` 仅接受 `--freeze / --check`，冻结前先要求独立 review passed、inputs 等于当前 inventory，artifacts 不与生产路径重叠且逐条 hash 相同，应用输入相对原冻结精确只变两脚本。实际类比较记录须 passed、无 failed 且绑定当前 verifier 摘要。builder seal 的键按 `failure.parent/path` 解析，符合已有 `-build/SHA256.json` 的相对目录契约。

脚本保存原 audit 树摘要、原四产物及独立 review，然后调用新 validate；check 同样调用 validate。没有批准应用新修改、构建或设备操作的入口。本次未执行其任何模式；是否已完成新冻结，以协调者随后运行的真实终态为准。

## 结论边界

可以由主线对上述精确输入生成 verification-only freeze，再授权唯一 builder 续验四个原成品。当前仍不能交付或安装该包：完整最终核验尚未通过。AEP full 信封解密、设备、歌词像素及运行稳定性继续未验证。本报告和独立凭据不属于 release approval，也不替代新续验终态。
