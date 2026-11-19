# V2.0.26 发行准备方案

2026-11-18，Asia/Shanghai。主线唯一生产/Git写者：`01a1de30-b0e5-7c60-a4f1-314b6aa48cb0`；唯一完整builder：`01a1b52c-b023-7ea1-a393-445e36c96569`。本工作仅写本目录。

## 本次已形成的可审对象

- `candidate/metadata/aep.json`、`candidate/metadata/release-plan.json` 及 `diffs/*.json.diff` 是实际字节候选。plan只改 `enhancementRevision` 为 `V2.0.26`，`reviewed=false`。AEP只改description，历史正文逐字保留。
- `freeze_inputs.py`、`_v226_inputs.py` 是新目录中的驱动候选。`capture_preimages.py`、`prepare_metadata_candidate.py`、`seal.py` 提供最终输入到位后的材料化与候选封存步骤。
- `sources/` 保留实际读到的V225原脚本与五份当前发行门禁；`ADAPTATION.json` 固定每处原文、替换次数、前后SHA；`diffs/*.py.diff` 可直接审查。
- `adapt_v225.py --check` 只复核文本适配；`preview_metadata.py --check` 只复核metadata预览；`inspect_preparation.py` 只读真实文件/解析AST并写本目录的静态记录。它们不是功能生成器，也不运行候选发行脚本。

## metadata范围

保留产品 `V1.3.1`、包名/稳定增强ID `com.hozonauto.multiwindow`、target `ep32-2.0.0`、VIN模式、全部兼容条件和Pan1857 `previousRecord`。不读取或修改作者私钥、profile、平台配置、签名材料或激活码。

新说明区分v10/stage58暂停边界诊断、11月18日三项已接收源码修补、尚待主线最终接收/合入的 `SourceDirectory.members()/membership()` r2两方法候选。v1因跨签名继承及显式Add不更新身份被拒绝，禁止集成。r2除null保留外要求saved/catalog signer相等才join；仅真实Add可更新异签同包记录，新增/替换时安装检查失败须在prefs写前return。明确真实运行待验；不宣称匹配、多源、冷启动根治。恢复仍依赖真实merge，选源/顺序fallback持久覆盖另在 `patches/coldstart-selection-intent-20261118/` 评估，可能同轮另有候选，因此最终业务集合仍开放。

相邻本地成品比较改用V225 `multiwindow-05.33.33-20261115-191709351`；累计变更合同仍为Pan1857，车辆实际挂载另按现场证据记录。旧description中V224比较等文字以历史段明确保留，不能当作V226现状。

## 最小驱动适配

1. V225→V226的修订、scope、helper模块与business binding文件名；材料化目录改为本目录下 `materialized/`。
2. 相邻成品由V224改为实际V225；receipt和record使用本次实际读到的摘要，不改Pan1857常量。
3. 捕获脚本旧 `246` 项常量改为root显式 `expectedCumulativeWhitelist`。参数必须为正整数，捕获前计划数量及材料化后精确累计数量均必须等于它；最终原 `check_changes` 仍逐项核对集合、原始前像、方法及outsideMethods摘要。模板为null，不能猜250通过。
4. 初始预览与最终捕获分开：当前 `INPUTS.json`、`before/` 不会被未来捕获覆盖；未来只排他新建 `FINAL-PREIMAGES.json`、`final-before/`、`preview/` 和 `materialized/`。
5. 原83个driver require全部保留；完整库存两次实读、生成闭包/脚本连续性、历史保护、真实SDK/host/严格回读、两轴零未决、驱动已审、五个root pin、唯一reviewed转换、不可覆写FREEZE等门禁保留。AST结构等价仅是静态证据，不冒充发行入口运行。

## 主线收束顺序

1. 主线完成成员r2最终两轴接收，确认选源/顺序调查是否追加同轮候选，再做最小合入和既有唯一受控生成/真实静态核验；固定最终报告、全部累计项、14历史保护及当前生产库存。当前旧48源/209类/14733输入/250项只能作为观察基线，v1不可接收为最终修补。
2. 主线在自己的新integration目录建立真实business binding、snapshot、验证材料与参数，按 `ROOT-HANDOFF.md` 填模板。将成员说明状态按实际接收结果定稿，再固定prefix摘要。
3. 主线用固定Python执行本目录最终捕获、材料化；只接收 `materialized/metadata/`，不能把当前 `candidate/` 直接写入生产。运行原合同而保持reviewed=false。
4. 主线按原应用助手最小适配，只应用两份metadata并生成真实应用收据、完整FINAL库存及snapshot。候选准备封存与最终两轴审查必须覆盖新metadata、驱动、root参数、最终组合、schema/exporter及独立music_delegate出口。
5. 主线接收审查后，才使用五个实际pin批准、精确提交、新冻结及冻结前检；不编辑旧V225冻结。之后交原唯一builder执行唯一默认完整入口。此worker未执行上述任何发行动作。
6. 同冻结后检、四成品接收、最终签名APK相对V225真实内容比较、装车后的自然验收逐项完成；未到运行终态时只报告本地候选事实。

具体命令、原助手最少替换点与所需JSON字段见 `ROOT-HANDOFF.md`；硬阻断和验收矩阵见 `REPORT.md`。
