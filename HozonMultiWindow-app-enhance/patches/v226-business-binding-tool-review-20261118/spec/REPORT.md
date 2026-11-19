# V226 业务绑定聚合候选：规格审查

结论：**不接收当前工具候选**。P1=0，P2=2，P3=0。审查对象为 `patches/v226-business-binding-tools-20261118/`，入口 SHA-256 为 `b389562f81fcd5ff2864b3f88319de629427a60f331258b91c6c1ad068b588ce`。本结果只覆盖工具规格。

## P2 · CBB-SPEC-01：root 生成汇总缺少精确绑定

`finalize_business.py:260-263` 只要求最终汇总的 status，并在可选 generation 字段存在时比对。真实已接收的 `common.py:143-146` 采用精确对象 `{status,generationSha256,contractSha256,reviews}`。因此当前格式的过期或错误 generationSha256、contractSha256、reviews 不会在这里被拒绝，仍可被固定为最终业务证据。

应从当前实际 generation execution、CONTRACT 和两份当前 generated receipt pin 构造精确预期汇总，要求 root 汇总整体相等，并与真实 `INTEGRATION.generatedReviewReception` 相等。

## P2 · CBB-SPEC-02：读取真实集成工具未产出的字段

`finalize_business.py:275-278` 读取 `integration['generatedReviewPins']`。真实已接收的 `finalize_production.py` 写的是 `generatedReviewReception=generated_review_summary`，没有 generatedReviewPins。真实成功的 INTEGRATION 会在聚合阶段触发 KeyError，无法产生四份绑定输出。

应在聚合候选中消费真实 generatedReviewReception，并按前项精确校验；无需修改已接收的生产集成工具。

## 其余已核对范围

静态核对了 16 个真实最终角色、固定 C02 r2/封存与候选源码、source/tool 两轴必需覆盖、当前生成与验证闭包、原五命令/SDK/host/ABI/readback、完整库存与精确累计变化、metadata 前像、外部 descriptionPrefix、原 loader 的参数与 snapshot 要求，以及四份 `xb` 独占输出。该范围未发现其他可操作问题。

历史证据清单与原准备保护清单分别描述 52 份文档及 45 份原准备文件。本轮只审阅清单和所需格式来源；依主线要求未重复遍历或复算无关历史/完整生产库存。全部实际读取输入共 12 份，逐项 path/bytes/SHA 见 RESULT.json；交付前重新核对。

候选未执行、未导入、未测试；未运行 generation、Git、设备或 build，未写生产、metadata、候选及原准备目录。仅写本审查独占目录。真实最终生成、两轴生成接收、metadata 应用、整版独审、审批、冻结、精确提交、完整 builder 与自然装车验收均不在本结果中获得接收。

原候选及问题应保留；未来 r2 另做窄差分接收。
