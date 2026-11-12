# V223 冻结驱动准备回报

2026-11-13，Asia/Shanghai。本目录为新独占候选，等待root metadata实际应用、最终固定SHA及一次整版独立审查。生产/Git未写入，未重复物化57292或root应用89841，未执行approve/freeze/check/build；不存在本候选生成的发行FREEZE或批准收据。

实际准备检查：固定Python、项目根cwd运行 `verify_candidate.py`，终端chunk `238c55`，exit0；其真实 `freeze_inputs.py --help` exit0、stderr为空。AST解析本候选三份Python，捕获并重核六份真实原模板/受控门禁源字节；重核实际materialized MANIFEST全部载荷，取得45源/197类及238累计白名单。命令和输出hash在PREPARATION-CHECK.json、help stdout/stderr；源摘要及原字节在ORIGINS.json与sources/。

追加只读核对chunk `b9794e` exit0：实际候选featureGeneration确为最终qko0s5l6/206a192a…，计划JSON原字节等于既有indent2/newline编码；原业务snapshot metadata键只有feature-generation.json和release-plan.json。新driver不要求业务snapshot包含aep.json：该子快照完整原keys保留，两metadata仍分别在fullinputs、application rows、候选字节中精确核验。

最终驱动保留原三阶段、方法与非方法摘要、历史宿主、完整真实库存、全部证据和唯一builder约束。新增的本地8线程只改变读取调度；每文件路径安全检查与SHA同池执行，第二次只枚举完整keys，契约前后完整重读并严格等值，不缓存旧摘要，不改生产共享脚本。尚未运行完整库存或基准测试，不能声称并行运行等价已验证；需最终独审审阅INVENTORY-EQUIVALENCE.md与实际代码。

最终独审按原53de真实schema核验list MANIFEST、每份载荷bytes/SHA、RESULT两轴openFindings、independentAuditExitCode/manualReviewComplete及运行/批准边界。ROOT-PINS.files必须含新driver、候选MANIFEST/SEAL及root三份metadata最终文件；RESULT须明确freezeDriverReviewed=true。不沿用旧V222 findings或mayApproveNewFreeze，不填未知摘要和计数。

本候选封存由seal.py创建RESULT/MANIFEST/SEAL，再单独seal.py --check；这只是准备材料封存，不是发行--freeze。最终实际摘要、载荷数与字节数以该命令真实输出为准并回传root。任何候选后续修改均须重新封存/重新独审，不能事后修改获审driver。

后续准确命令及参数依赖见README.md。仅root在metadata应用与整版独审通过后运行approve，提交获审生产并建立新FREEZE；唯一builder还须root另行启动授权，完整入口仍是scripts/build_release.py一次。累计比较继续1857，面向用户逐版说明继续相邻V222，不把候选语法/帮助检查或诊断增加当作发行/实车问题已解决。
