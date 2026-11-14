# V224 最终生产组合绑定合同

接口沿用上一版正式元数据物化流程。root 固定真实组合后提供工程相对 POSIX JSON 路径及实际SHA256；准备脚本不生成猜测摘要或批准文件。

必填字段：

| 字段 | 必需内容 |
| --- | --- |
| scope / revision | `v224-metadata-candidate-inputs` / `V2.0.24` |
| sourceThreadId | `01a1b16b-8c6a-7ee3-92f2-d395f939e163` |
| businessInputsFinalized / productionReviewed | `true` / `false` |
| generation | `{path, sha256}`，当前实际已安装报告，46源／205类；固定 `c68fa6c80b7d3622080d4a805d9145f2f0c2c8fd341504bec09811b646e4ceb6` |
| validation | `{path, sha256}`，完整真实生产验证的REPORT.json；205类、五条实际命令均0、strict回读相等、target不变 |
| sourceSnapshot | `{path, sha256}`，路径到 `{bytes, sha256}` 或SHA字符串的实际生产组合快照；至少包含46源、205安装生成类、生成配置、已审资源入口及独立导出器 |
| actualHostInputs / abi / readbackMismatches | 同次实际验证目录下三个真实文件的 `{path, sha256}`；完整host集合与生产一致，ABI errors/unresolved空，readback为空列表 |
| evidence | 非空 `{path, sha256}` 数组，绑定应用／generation／最终验证接收、OEM r3正式独审、JVM环境独审和实际集成、吒友本轮无变化接收等必要证据 |
| trustedPreimages | 映射，通常为空；新增差异若属于1857已有smali且旧白名单缺前像，必须提供与该原摘要一致的真实文件，不能换成V223前像 |

实际generation不得只满足数字：全部源、生成文件、配置、工具、依赖及宿主合同仍由原release_contract核对。6270项真实SDK定义门禁不变；反射对象访问与车端运行限制另记，不以静态ABI取代。

`evidence` 的最低具体路径集合由 `INPUTS.json.requiredEvidence` 固定，包含OEM应用／生成接收、r3独审RESULT和SEAL、JVM独审RESULT和SEAL及主线集成、吒友无变化接收；root可追加最终验证接收，不得用口头通过替代绑定文件。

V223正式接收及四件产物固定在INPUTS.comparisonBaseline；相邻比较不能替换1857累计previousRecord。物化使用原check_changes、check_feature_generation、check_historical_hosts与verify_versions，重新计算完整真实累计白名单，不填写预想246之类数量；已有累计overlay、资源与Manifest／SO约束不得移除。

两份生产metadata必须等于本目录before的精确字节；原入口必须等于已审 `915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49`，其余捕获依赖保持不变。准备前像之后若root有合法新改动，应重新审视准备，不放宽前像判断。

`materialized/` 必须全新。输出包括两份metadata后像、逐文件前后SHA、精确diff、原始root绑定、完整生产前态及未批准结果。候选reviewed保持false，不能把物化成功说成整版审查通过。root精确应用后再做整版独审、批准和新冻结，随后另行授权唯一builder完整构建一次。
