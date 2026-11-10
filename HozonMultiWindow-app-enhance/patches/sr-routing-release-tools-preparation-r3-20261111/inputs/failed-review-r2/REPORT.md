# V219 release tools r2 independent review

结论：**changes_required**。固定 r2 候选 `516f9f2047c62adc1c7d54db5cebf8b92d8e2203cb31cf82a5bd0ead4b8d612a` 有一项新增 P2：**SR-TOOLS-002**。正常收尾路径会在调用 `relative()` 时抛出 `UnboundLocalError`，阻断整套工具接收。原 SR-TOOLS-001 的核心报告门禁已加入返修源码，但本轮不将该问题标为关闭，不预先接受后续修订。

候选为 `patches/sr-routing-release-tools-preparation-r2-20261111/`，35 payload / 2,593,520 字节。独审唯一写目录为 `patches/sr-routing-release-tools-r2-independent-review-20261111/`。原 r1 `264cc9ee91e56ee3f32ccc1f56d8e9a65631bf72fcb80b4c901f90ca4eed5f4c` 和失败独审 `d98bbb42ec9c6c039656e8ba0709e5a9d1447bc09f5c4dc4a365cdfaca98aee2` 原位保持，payload 均独立重核。

## Standards

0 项独立规范发现。本轮继续按已读 code-review、app-enhance SOP/smali 和主线明确委托，以当前会话只读审查完成；未新建代理。固定基线、历史来源、生产边界和静态/运行结论区分保持。新增作用域错误在 Tools 轴计数，避免重复。

## Spec

0 项独立规格发现，仍仅为工具静态审查。V219 继续是 SR 路由/父链诊断，不宣称 SR 恢复。产品、增强身份、兼容、激活和历史发行基准未扩展；正常 apply/finalize 保持 `reviewed=false`。未提前批准新版本或整包。

独立检查 14,634 项生产输入与 V218 验证冻结 `0e447f595fa4a112f18778c88685fa8ef214d17431c5977b0dadb62d2242b2ed` 一致，inputset `69eaa971c9efb95422e3a7e2b09294a2ee8d9c3c65355c71e1f9296f92446a85`。8 direct targets、4 hosts 的 9 选中方法/12 新助手/114 未选方法保持原边界。36 Java / 144 类仍为固定预期，本轮没有执行实际生成。

## Tools

### SR-TOOLS-002 / P2 — finalize 新 helper 被局部字符串同名遮蔽

固定文件：`patches/sr-routing-release-tools-preparation-r2-20261111/finalize_production.py`。文件摘要和 AST/符号表证据见 `LOCAL-SCOPE-PROOF.json`、`IMPORTED-HELPER-SHADOWS.json`。

- 第 8 行从 common 导入 `relative` 函数。
- 第 24 行在 main 中新建 pointer_reference，调用 `relative(RUN / 'verification.json')`。
- 第 53 行同一 main 中给 `relative` 赋值：`relative = path.removeprefix('target/decoded/')`；这是旧累计 allowlist 循环已有的路径字符串变量。
- Python 以整个函数体判定局部作用域。该赋值使第 24 行的名字也绑定为 main 的局部变量，而它此时尚未赋值。正常通过 environment/reception/generation 等前置条件后，第 24 行必然抛出 `UnboundLocalError`，到不了第 25 行新增报告链检查和第 85 行计划收尾写入。

影响：未来 runner 可能已经完成 apply、中央生成和组合验证，却在收尾处无条件停止，无法写出 production-verification 或推进独立生产验收。当前主线尚未运行生产，本次无生产损害；不因安全停止而把一套必定无法完成收尾的工具判为通过。

这由实际文件的 AST 和 Python `symtable` 静态结果证明：`main.relative` 为 local/assigned/referenced，非 parameter、非函数内 import、非 global；调用行 `[24]`，局部 Store 行 `[53]`。没有执行 candidate main、生成动态代码、构造审批对象或运行单元测试。r1 中未调用该 helper，因此这是 r2 新增引用与旧局部变量的冲突。

修订：在新目录中给该局部相对路径字符串改名，或为导入 helper 使用明确别名；核对该循环的所有引用及各入口作用域。旧 r2 seal 不修改。新修订须独立复审；本报告不替作者修生产或提前放行 r3。

### 原 SR-TOOLS-001 返修审查

源码级返修路径已逐项阅读并独立重建 delta，见 `INDEPENDENT-DELTA.json`、`independent-diffs/` 和 `REVISION-CONTROL-FLOW.json`：

- common 新增 `bound_report`：对同一份读取字节先匹配 reference 原摘要，再解析 JSON；引用 schema 精确为 report/sha256。
- `check_combined_reports` 使用 generation、combined 和 pointer 的固定引用；核 pointer 的本次 execution 路径、passed、组合报告路径/摘要，组合到 generation 的原绑定、静态错误、命令退出及非空实际 inputs。逐项核实际 inputs、combined.dex 和 generation.dex 中全部实际 DEX 原摘要。
- `production_core_artifacts` 强制集合包含 production-verification、RECEPTION、候选 SHA256.json、三个固定报告/pointer、全部生成 DEX 和组合 DEX。generation/combined/RECEPTION/候选摘要来自固定回执或固定报告；production-verification 本身还必须与最终独审的 productionVerificationSha256 相等。
- finalize 源拟保存 combinedPointer，并在写计划前再次核链；但第 24 行的新增作用域错误阻止正常路径到达这些动作。因此不声称本次 finalize 已能执行。
- approve/freeze/--check 共用 `production_core_artifacts`、`check_generation`、既有 release_contract 校验。`--check` 首段 bind 后不直接 return；公共 core 调用位于非条件语句，所有 main 返回均在它之后。
- `final_review` 要求 artifacts 为非空 dict、覆盖整个 core，禁止把生产 inputs 混进不可变证据；合并时要求同路径同摘要，再核实际文件。
- approve 保存 coreArtifacts；freeze/check 要求等于实际重核 core，并核固定独审文件与嵌入副本相同。FREEZE 保存相同 core 和独审引用；--check 要求核心/独审/批准证据完整覆盖。
- 所有 evidence 叠加改用 `merge_evidence`。相同路径不同摘要在赋值前失败，freeze 不再用 dict.update 或直接重采覆盖核心报告摘要；扫描当前文件只允许补充或确认。日志报告取计划的 reportSha256。

这些门禁源码与原 P2 修订方向一致；由于新 002 阻断整套正常收尾，**原 001 本轮保持未关闭，r2 未接收**。本轮没有执行任何新门禁函数来证明动态通过。

### 完整性和无退化核对

- 13 份基础脚本、runner、基线和 support 逐字节等于 r1；运行工具只变 common/finalize/freeze 三份。common 的 r1 全部原字节为 r2 的完整前缀，旧合同未被改写。PINS 中原 library/read/source/baseline/history 锚点保持，新增 r1 和失败独审引用。
- application 写范围仍仅 8 direct + 2 metadata；已有完整或部分 execution 都拒绝覆盖，新前像/回执位于 execution，不污染 candidate seal。本轮候选 execution 不存在。
- previousRecord 仍绑定 2026-11-06 185723972 的真实发行记录 `edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f`。旧 beforeFile 原摘要不刷新，未来 MainActivity$12 前像的现值确实等于该历史输入。
- 预期完整闭包 36 Java/144 类，受影响族 21=9 不变+4 改+8 新。三个源 smali 根实际 `.class` 共 11,241，全局唯一；136 既有生成描述符在正确路径、8 新增缺席、相关族无额外类。81 个 OEM 保护类原摘要保持。
- 累计 ABI scope 282 项，既有方法检查范围不缩小；完整 144 类生成集合另由旧组合入口全选。SDK/OEM ABI、继承成员、宽槽、隔离汇编和实际 SurfaceView 声明原合同保持。组合适配文本独立重建、AST 通过，摘要仍为 `b8ec49a42a2692c86d724ddefc75b156da364efb6b55e00e79038561d65ea32d`，未执行。
- runner 与组合适配入口字节不变，继续从真实末行 JSON 取得报告、非零即停、不用通配符取最新报告，不执行最终批准/冻结/整包/设备动作。
- 独立读取真实 V218 的 production-verification、generation/combined 报告和 pointer，核对其报告字段、原摘要、实际 1 份生成 DEX 和 combined.dex 摘要，保存原字节于 historical-chain-inputs。仅用于真实 schema/证据身份检查，不把 V218 对象改造为 V219 通过回执。没有独立枚举新的 V219 二进制 DEX。
- 对全部 11 份 candidate Python 执行 AST 和符号表静态分析；本轮针对已导入/模块 helper 的函数局部同名调用扫描只找到上述 relative 冲突。它不是全面动态正确性的证明。

## 实际命令与边界

独立完整审查由 record.py 运行 audit_tools.py，exit0/chunk `ded13f`；stdout/stderr、argv、开始结束时间和退出码存入 commands。补充准备/累计 ABI/适配重建 exit0/chunk `fbaa7a`。返修 delta/静态作用域/真实 V218 schema 与旧产物摘要复核 exit0/chunk `31c296`。命令 exit0 只表示审查资料核验完成，结果明确 changes_required，不能解释为 candidate pass。

102 份主来源快照、29 份准备/规范快照及 6 份真实历史报告/产物快照固定在本目录，8 个来源 seal 的 payload 重核。主线自行运行的 verify_delivery --preflight 不在本会话重复运行；它不能检测此类局部名字运行错误。此前 429 限流属于上一轮环境中断事实，本轮没有将其计为代码失败。

一次资料读取误用了 `.diff` 文件名，实际文件带 `.py.diff`，只读命令报找不到；随后直接独立生成差异并全量核对，不用失败读取作通过证据。规范与来源沿用原固定文档；没有执行 Git。

本轮只写此独审目录，原 r1、r1 失败独审、r2 候选及生产保持。无 candidate 导入执行、apply、生成、Java/Android 编译、汇编、approve/freeze/--check、整包、单测、设备或新代理。无新实车正样本，SR 根因/恢复/救机、V219 最终 APK/AEP/签名/多 DEX 均未验证。

Standards 0；Spec 0；Tools 1（新增 SR-TOOLS-002/P2）。整体 changes_required，原 001 未关闭，后续修订及真实生产集成仍须独审。
