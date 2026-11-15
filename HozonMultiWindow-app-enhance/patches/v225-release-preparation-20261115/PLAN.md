# V225 准备与后续阶段边界

当前只授权第 1 步，其余步骤等待主会话后续通知。任何阶段说明都不构成出包、生产修改或设备操作授权。

1. 交付候选代码：在两个新增目录内适配 V224 七个脚本，增加相同的严格参数加载器；保存 V224 原始字节、精确 diff、AST 分析、说明及代码清单。只做解析、内存编译与文件摘要检查，不执行候选模块，不创建运行证据。
2. 主会话闭合最终范围：除偶发歌词空白外，其余当前已列问题处理闭环；明确哪些场景已有业务验收、哪些尚未验证。固定真实六 Java/delegate 组合、generation/validation/snapshot、参数文件、描述前缀及两份 metadata 前像。最终数量取真实报告，不预填历史数值。
3. 主会话另行授权后才 capture：同一份 root parameters 与实际 SHA 传给 capture；真实输入落到 before/、INPUTS 和 description preview。再执行 verify_preparation 和准备 seal；这一步会真实执行原有 driver --help 校验。本次未执行这些动作。该 seal 必须在 live metadata 应用前完成。
4. 主会话另行授权后才 materialize：使用同一参数绑定与 business binding 双重 CLI 参数，调用原 release_contract 和完整 before/after inventory；在 materialized/ 独立生成两份未批准 metadata、原/候选差异和清单，仍不写生产。materialized/ 有自己单独的清单，不包含在上一步准备 seal 的载荷范围。
5. 主会话审查并应用正式 metadata：主会话负责，只接受已审查差异；出具真实 METADATA-APPLICATION、FINAL-RELEASE-INPUTS、FINAL-PRODUCTION-SNAPSHOT。此处不执行、不代写。
6. 按主会话授权准备 freeze candidate：verify_candidate 读取已 materialized 的真实候选及实际输入，执行 driver --help 后生成阶段证据；seal 创建候选清单。独立整版审查需绑定候选 driver/MANIFEST/SEAL 和主会话三份实际文件，包含 freezeDriverReviewed=true。当前代码静态封存不能代替这个候选阶段封存或整版审查。
7. 主会话显式批准才 approve/freeze：所有原始库存、方法/outside-method、可信前像、feature generation、历史宿主、版本、ABI/严格回读、独立审查与 metadata 差异门禁继续执行。approve 的唯一生产写入仍是 reviewed=false 到 true 的精确转换；freeze/check 继续重读完整真实库存，无旧摘要复用。
8. 继续等待主会话单独授权唯一完整构建：业务闭环、静态审查、批准和冻结均不自动启动构建。正式构建沿用唯一 build_release.py，不启动替代入口。构建后按主会话安排完成真实包验收；没有运行证据就保留 runtimeVerified=false。

本次写入范围限定为本目录及 `patches/v225-release-freeze-20261115/`。无新 agents/chats，无单元测试、虚构输入、合成事件、capture、materialize、approve、freeze、build、out 或设备操作。生产总工作记录由主会话维护；本目录记录自身静态准备命令和失败，不写共享总记录。
