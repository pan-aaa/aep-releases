# 采集版发行与生成工具（Task 1）

本次按采集优先实现发行工具。固定上一发行是 Pan `multiwindow-05.33.33-20261106-185723972`，产品 `V1.3.1`、增强 `V2.0.4`。唯一完整入口仍是 `scripts/build_release.py` 调用既有 `.tools/app-enhance/scripts/build_aep.py`，保留 apktool、签名、16 KB 对齐、最终 APK 运行库、AEP create 自检、AEP structure 六阶段及原身份/兼容/日志/NNP断言。没有重写 AEP 打包流程。

## 文件与接口

- `metadata/release-plan.json`：显式发行计划，初始 `reviewed=false`。固定上一发行记录路径、摘要及 buildId；版本、日志生成目录和摘要均由配置提供。
- `metadata/feature-generation.json`：当前只允许 collection 包，输出 `smali_classes3`、min API 28，无编译桩。将来增加包必须明确扩展此配置。
- `scripts/regenerate_features.py [--install]`：递归扫描 `target/java`，仅排除既有 `RoadTestLog.java`、`SrLogStore.java`；其余 Java 必须属于配置包。所有 `.class`（包括内部类）送入 D8，使用 RuntimeDex.java 与最终核验一致的 APKtool 2.12.1/API 28/opcodes/default BaksmaliOptions 反汇编。
- `scripts/release_contract.py --describe-changes`：只输出相对 Pan 1857 的实际变化、可用原文基线和方法摘要。不会更改任何允许列表或 `reviewed` 状态。
- `scripts/release_contract.py`：按已审核计划执行文件精确清单、宿主方法覆盖、历史快照和生成闭包检查；不构建 APK。
- `scripts/build_release.py [--plan metadata/release-plan.json]`：唯一完整发行入口。未审核计划、缺少证据、任何额外或失效允许项、修改中输入均拒绝。
- `scripts/verify_release.py <本次审计目录>`：由唯一入口执行。重新提取最终签名 APK 全部 DEX，也重新提取上一签名 APK；记录全类/方法差异和所有非 DEX、非签名 ZIP 条目差异。

所有命令在 `E:/muwindown/HozonMultiWindow-app-enhance` 执行，Python 固定为：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B scripts/regenerate_features.py --install
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B scripts/release_contract.py --describe-changes
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B scripts/release_contract.py
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B scripts/build_release.py
```

生成器每次独立创建 `.work/feature-generation-*`，保存命令/版本/工具 SHA、源码、class/D8闭包、ABI、平台/宿主引用、静态检查和 `report.json`。生成成功不等于发行授权。`--install` 只安装该次生成类，不删除旧类；如果配置包存在本次闭包外残留 smali，直接拒绝，要求单独审查。未运行单元测试与 ADB。

## 协调者填写发行授权

所有写入者停止后，运行生成器并审查生成类。将 stdout 给出的 report 路径与 SHA 填入 `featureGeneration.report`、`featureGeneration.sha256`。日志继续使用原独立生成器，旧五类完整断言保留。

`allowedChanges` 必须与上一发行 `inputFilesSha256` 到当前 decoded 的完整变化集合精确相等，路径统一用相对 decoded 的 `/` 路径，不接受通配符、缺项或无实际变化的冗余项。新增生成类逐文件填写：

```json
{
  "path": "smali_classes3/com/hozonauto/multiwindow/collection/NavCollector.smali",
  "beforeSha256": null,
  "afterSha256": "<审查后当前完整文件SHA256>"
}
```

修改宿主同时填写完整文件与逐方法授权；方法摘要为 `.method` 至 `.end method` 的原始 UTF-8 字节摘要，包含换行。新增/移除方法的对应旧/新摘要为 null。骨架为移除全部方法后，去空白行、注释行并逐行 strip 的文本；可从 `--describe-changes` 获取观察值并逐项审查：

```json
{
  "path": "smali_classes3/com/hozonauto/sr/util/SrUnityHelper.smali",
  "beforeSha256": "<Pan1857记录中的完整文件SHA256>",
  "afterSha256": "<当前完整文件SHA256>",
  "beforeFile": "patches/logging-hosts/smali_classes3/com/hozonauto/sr/util/SrUnityHelper.smali",
  "methods": [
    {"signature": "sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V", "beforeSha256": "<旧方法SHA>", "afterSha256": "<新方法SHA>"}
  ],
  "outsideMethodsBeforeSha256": "<旧骨架SHA>",
  "outsideMethodsAfterSha256": "<新骨架SHA>"
}
```

`methods` 按 signature 排序，必须与实际变化完整相等。六宿主原文件和 manifest 不修改，历史快照检查改为在保留宿主上重放原 capture，再按显式方法 overlay 检查目标宿主。其他宿主（例如 MainActivity）的可信原文放入 `metadata/release-preimages/<上一发行buildId>/<decoded相对路径>`，必须与上一发行记录的完整文件摘要相等；最终核验还会确认它与重新提取的上一发行 DEX 内容一致。

`allowedArchiveChanges` 是最终 APK 所有非 DEX、非签名条目的精确差异列表，格式 `{path,beforeSha256,afterSha256}`。仅排除 `META-INF/MANIFEST.MF` 与该目录签名 SF/RSA/DSA/EC 文件，AndroidX版本与Kotlin模块等其他 META-INF 内容仍检查。采集版没有资源/Manifest/资产/SO变化时保持空列表。任何资源变化必须明确审核产物字节摘要，不允许自动从失败结果更新白名单。所有原厂 SO 还独立逐字节与 input/original.apk 对照，target 的 SO 也与最终 ZIP 对照。

计划填写并完成审查后才设置 `reviewed=true`。`--describe-changes` 仅为观察工具，不构成授权，不会设置该字段。最终检查要求类集合不减、仅出现已生成的新类、原类 DEX 分区不变，实际方法变化只能来自授权宿主；源码/生成 smali/最终 DEX 三方一致。

## 静态门禁覆盖与限制

检索当前工程与历史交接材料未发现可直接调用的既有 G7/G8 实现。旧交接明确指出原门禁编号不存在 G7/G8。这里按本工单的具体语义新增 `smali_static_checks.py`，不宣称历史门禁已完整实现，也不将它命名为完整 G9/G10。

确定性错误：寄存器超出 frame（包括 p 寄存器映射）、普通 invoke 超五个字或寄存器超过 v15、range 连续性/最多255字、调用描述符参数槽数、J/D 连续宽参数、宽值边界、boolean 字段读写 opcode、局部类成员 static/instance 与 public/private/package/protected 调用方、move-result 邻接与返回类型。生成时查全部生成方法，发行前和最终 APK 查新增类及授权宿主修改方法。

未证明：完整指令格式/控制流数据流、实际接收者类型、protected接收者细则、所有外部继承成员的解析、反射字符串契约、JNI、Android运行时验证及视觉/采集效果。继承到外部平台的未解析成员列为诊断；ART 与真实生命周期仍须后续授权设备验证。编译桩须显式文件+SHA+host路径/SHA+方法/字段声明，产物不得混入DEX；本采集版不需要桩。

## 已执行与剩余整合

已执行：5个新增/修改脚本 Python AST 解析通过；`git diff --check` 通过；原六宿主完整 snapshot capture 在保留副本重放通过（14个保护文件，当前0 overlay）。未新增或运行任何单元测试，未执行完整 APK/AEP 构建、ADB、安装、提交或发布。

2026-11-07追加：真实生成 `.work/feature-generation-489uryn3` 通过（未安装），随后 `.work/feature-generation-_ldl3z66` 通过并按协调者授权安装8个smali到classes3。4个Java经递归javac/D8得到8类；无编译桩、无未解析类型。新增类与四宿主7方法静态检查70方法/806调用/75布尔字段/221宽操作数/240局部成员，0错误；34条继承诊断为按钮继承的Android TextView/View方法。证据 `.work/collection-host-static-preflight.json`。后续协调者又修改采集Java，此两次生成只保留历史诊断，发行前必须重新生成，不能沿用旧报告。检查并修复了 verify_release 中局部变量遮蔽 definition 函数的问题。

历史源码重生成与安装：`.work/feature-generation-cr9m3121/report.json`，SHA256 `cb6f571a1bcd79133437104291deea08908295edd8277cb7c6a8a55967e9b77c`。8类、71个生成方法、579次调用、86次布尔字段访问、240宽操作数，0静态错误、0未解析类型，全部生成命令退出0、输入未变。此后协调者修订了采集回调许可；该报告仅为历史记录。

当前最终源码生成：`.work/feature-generation-uqkpx0rx/report.json`，SHA256 `55dc1905db524e72b70fb082a0c2b722c5584935c83c5540ec335372b9244924`。8类、78方法、640调用、116布尔字段、357宽操作数，0静态错误、0未解析类型，8个命令全部退出0，输入未变且无编译桩混入。规范轴最后增量因账户并发调度中断，由协调者按原发现完成复核；规格轴独立复核0未决项。唯一完整发行终态以[采集包记录](collection-package.md)为准。

后续更新：独立验收发现快照配额释放早于complete，修复后最新生成改为 `.work/feature-generation-ey_v2t9k/report.json`，SHA256 `dba7835e7357a8082ea2c6afba68e7cb4ef731fc18e57e0876b1c508d5e59666`。78方法/646调用/116布尔字段/357宽操作数，静态0错误；仅NavCollector及其Runnable生成类发生所审查差异。上段uqk为被替代1034候选历史。新的111940565唯一完整入口已正常退出0，最终全DEX/AEP核验通过；85相关方法/908调用静态0错误，见交付记录。

待协调者：完成采集Java/宿主接线后生成安装；审查方法/新增类并填发行计划与元数据版本；运行只读合同检查；唯一执行完整发行入口；处理真实最终核验结果并归档。运行成功的生成/全量构建不能描述成实车采集或UI已验证。
