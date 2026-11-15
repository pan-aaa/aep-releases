# V225 builder 调度接续交付

2026-11-15，Asia/Shanghai。新的唯一调度为 `01a1de30-b0e5-7c60-a4f1-314b6aa48cb0`，标题“主线推进与调度接续”。原主线 `01a1b16b-8c6a-7ee3-92f2-d395f939e163` 停止生产/Git写入。原唯一 builder `01a1b52c-b023-7ea1-a393-445e36c96569` 和 `scripts/build_release.py` 不变。

已读取并核对接收索引 `patches/coldstart-recurrence-root-20261114/DISPATCH-SUCCESSION-20261115.md` 和新调度认领状态；索引及接管文件的实际摘要记录在最新 STATIC-CHECK 中，仅作迁移上下文，不作为最终业务参数文件。

准备脚本现已只接受新调度的 root parameters 和 business binding：两份 `_v225_inputs.py`、materializer 的 MAINLINE、freeze driver 的 ROOT_THREAD、准备结果的 sourceRootThread 已统一。未来 approval/freeze 也显式记录并校验同一来源。没有将旧调度继续列作可选来源，没有新增自动出包入口。

迁移前完整代码材料在任何候选修改前均先按原 CODE-MANIFEST 精确核验，再按原字节归档到两个目录的 `history/code-before-dispatch-succession-20261115/`。原代码封存摘要分别为：准备 `c9fdf9fba26059ef652489b39067e7f7d2146db78cca4614df4d0261485a8557`；freeze 候选 `40c79a4d1c4b7ae266698d201017d6fecf1166d34eb95776bfea87694ee310a0`。归档保留各自完整原清单及所有载荷，新 CODE 清单同时固定归档字节；V224 原件和正式封存未修改。

当前实际交付：9 个安全参数化候选脚本、7 份原始副本、7 个适配 diff、2 个新增 helper diff、2 组 AST 变化说明、严格参数契约、阶段计划、命令/失败记录及代码静态清单。这里只做真实文件读取、AST、内存编译和 SHA 检查，未 import/exec 候选、未执行 --help 或发行模式。最新精确文件/摘要以 `patches/v225-builder-readiness-20261115/V225-PREPARATION-DELIVERY-20261115.json`、两份 CODE-MANIFEST/CODE-SEAL 为准。

仍待新调度实际固定：

1. 完成除偶发歌词空白外的全部已列问题闭环，并分别记录业务验收与未验证项；跨源和专辑消歧的临时方案/静态结果不能直接作为最终关闭。
2. 明确最终 integrationDirectory、reviewDirectory、reviewScope；提供新调度 sourceThreadId 的真实 V225-METADATA-BINDING.json 及实际 SHA。
3. 提供最终已安装生成报告、真实生产 validation/ACTUAL-HOST-INPUTS/ABI/readback、sourceSnapshot、完整 evidence 及 requiredEvidence 的实际路径和 SHA；源/类/宿主数从这些固定清单交叉核对，不预填 46/205 等历史数量。
4. 提供最终 `musicDelegateSchema`、`musicDelegateExporter` 的实际文件角色及 SHA，快照必须覆盖它们；原 OEM exporter pin 继续保留。
5. 提供最终 UTF-8/LF 描述前缀实际文件和 SHA，以及 capture 时满足 V224、reviewed=false、246 累计门禁的两份真实 metadata 前像 SHA；builder 不自行改变现有 reviewed=true。
6. 提供完整 root parameters 实际文件及 SHA，随后按阶段单独通知 capture/materialize/正式 metadata 应用/整版审查/approve/freeze；这些条件满足后仍须由新调度单独启动唯一完整构建。

参数字段精确集合、路径安全、同一绑定持续传递及原门禁见 ROOT-BINDING-CONTRACT.md。累计基线保持 1857，相邻发行基线保持 V224；车1此前 V223 是设备状态，不替换发行比较基线。主包应用 ID/激活资料沿用，不重新发明身份。

本次无 capture/materialize/approve/freeze/check/build、单元测试/伪造输入、生产/metadata/Git/out/设备写入，无新代理/聊天。READINESS 原件保持不变；本地资源需要在将来实际构建启动前由新调度与唯一 builder 根据当时状态再核。当前语法和静态检查不构成业务验收。
