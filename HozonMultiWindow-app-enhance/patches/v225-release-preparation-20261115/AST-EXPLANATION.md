# V224 → V225 AST 变化解释

AST-CHANGES.json 自动记录每个原/候选的实际摘要、顶层函数、原样函数、变化函数、顶层语句及原/新 assert/require 条件差异。条件清单中的“未逐字匹配”不等于门禁被删除，也不能自动证明语义相等；需结合本说明和完整 diff 审查。当前不以断言数量或语法编译代替独立审查。

调度迁移后，ROOT_THREAD/MAINLINE/sourceRootThread 固定为新调度 `01a1de30-b0e5-7c60-a4f1-314b6aa48cb0`；旧主线 ID 只存在于 V224 原件和迁移前历史副本。参数及业务 binding 的 sourceThreadId 必须等于新调度，approval/freeze 的 sourceRootThread 继续精确核对，不能回退旧主线启动发行。此前完整代码封存已只读归档。

## capture_preimages.py

三个工具函数保持 AST 原样。模块级增加同一主参数加载，替换 V224 专用 generation/metadata/证据 pin 为主会话明确提供并读取实际文件哈希的绑定。旧生产 revision 从 V223 换为 V224、旧累计数量从 238 换为 246，相邻比较凭据升级到已接收的 V224；1857 累计基线和 builder/exporter 固定 pin 保持。

必需证据来自已固定 business binding，并由新 loader 核对主会话 requiredEvidence 的实际摘要和成员关系；不再把 V224 那组旧业务证据当作 V225 必需项。增加正式输出目录不存在检查；真实前缀原件由主会话提供，capture 核对后才复制，不预写最终描述。原始前像/描述尾部、只改 description、原 metadata/累计门禁仍在。

## prepare_metadata_candidate.py

除 materialize 外，九个原工具函数保持 AST 原样，包括路径与前像校验、快照全项重读、SHA 和编码。materialize 新增 root parameters 与捕获结果一致、显式 binding CLI 与参数一致；revision/数量从新固定 generation/validation 交叉核对，快照增加两项 delegate 职责输入。

原完整 before/after inventory、原 load_plan/check_changes/check_feature_generation/check_historical_hosts/verify_versions、1857 可信 beforeFile、method_delta、outsideMethodsBefore/After、禁止意外资源/Manifest/native 变化、输入复读和专属 materialized 输出全部保留。没有把完整扫描换成旧报告摘要，也没有改生产原 contract。

## verify_preparation.py 与 seal.py

只读校验入口增加同一必填参数并核对 INPUTS 中的根参数身份；旧常量来源改为真实 generation 绑定。原真实前像字节/大小/摘要、描述尾部及 preview、一致版本/激活身份、materialized 尚不存在门禁和未来真实 --help 检查继续保留。help 检查额外要求显示新参数。

seal 的 verify_inputs 增加根参数一致；其余四个工具函数 AST 原样。结果文本明确“最终输入已固定但还需授权下一阶段”，不再把同一阶段误写成等待 generation pin。结果继续声明 reviewed/productionWritten/fullBuildStarted/runtimeVerified=false；未来 materialized/ 仍有独立清单。

## freeze 目录

该目录单独的 AST-CHANGES.json 给出原 V224 driver 全部 25 个顶层函数的真实原样/变化清单；没有删除或新增 driver 顶层函数。inventory_paths、inventory、verify_evidence_current、路径安全、candidate 清单和 1857 契约调用方式保持原样；受限 8 reader 调度不变。原库存范围说明逐字节复制，当前没有跑完整库存或性能测试。

verify_business/metadata/review/validate 的变化包括 V225 revision/binding、相邻 V224 基线、从同一根参数导出的实际 sources/classes、明确 review scope、root parameter/helper 证据、materialized 根参数一致。main/parser 的变化使未知 integration/review/generation/validation/binding 成为必填参数所固定的真实输入，并把同一根参数写入 approval/freeze 记录。check_owner_flags 增加同一参数身份校验。原五项 final pin、完整真实输入前后复读、唯一 reviewed 转换、原静态/审查声明边界均保留。

freeze verify 原有“AST 仅常量值变化”证明不适用于参数化实现，已明确改为：真实原/候选/差异 SHA、完整顶层函数集合、逐函数 AST 原样和变化列表、两个 helper 的真实来源/候选/diff SHA。原递归 constant-only compare 及旧 generation/validation/数量常量断言由这套材料和新 loader 的实际绑定检查取代；不能描述为原样保留了 constant-only 证明。必须纳入新的独立整版审查。

## 新增 _v225_inputs.py

两个目录的 helper 字节完全一致。它读取真实主参数和绑定文件，拒绝重复 JSON 键、路径逃逸/链接、错误哈希、缺失角色/证据及报告不一致；强制固定解释器、cwd、-B、非 -O；以实际 generation 数组长度与 validation/宿主清单交叉核对，保留 SDK 6270、五命令和 ABI/严格回读要求。为避免 read_text 的换行转换使捕获与验证不一致，前缀直接按真实 UTF-8 字节解码并要求 LF。

loader 不执行模块、生产 inventory 或任何发行阶段；其 require 条件是新增代码门禁，尚未用最终业务文件执行。它故意不在 approve 之后要求 live metadata 等于旧 preimage，合法 reviewed 转换仍由原 freeze validate 精确约束。
