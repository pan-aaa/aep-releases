# root 最终业务输入绑定合同

本合同供 `prepare_metadata_candidate.py --binding <项目相对JSON路径> --expected-binding-sha256 <root实际收据SHA>` 使用；参数必须来自 root 后续明确提供的真实文件。当前只准备驱动，不创建带虚构最终摘要的样例收据，也不运行 materialize。

绑定 JSON 必须含下列字段：

| 字段 | 必需值/含义 |
| --- | --- |
| scope | `v223-metadata-candidate-inputs` |
| sourceThreadId | `01a1b16b-8c6a-7ee3-92f2-d395f939e163` |
| revision | `V2.0.23` |
| businessInputsFinalized | `true`，表示本次业务输入已经固定，非整版批准 |
| productionReviewed | `false`，生产 release-plan 仍未批准 |
| generation | `{path, sha256}`，最终安装生成 report；项目相对 POSIX 路径，45源/197类 |
| validation | `{path, sha256}`，最终 validation-candidate/REPORT.json；197类，五条实际命令退出0，严格回读通过 |
| sourceSnapshot | `{path, sha256}`，最终业务快照；根为路径到 `{sha256, bytes}` 或 SHA 字符串的映射 |
| actualHostInputs | `{path, sha256}`，本次实际 validation 的 ACTUAL-HOST-INPUTS.json |
| abi | `{path, sha256}`，实际 SDK-ACTUAL-HOST-ABI.json，errors/unresolved 均空 |
| readbackMismatches | `{path, sha256}`，实际 READBACK-MISMATCHES.json，值为空列表 |
| evidence | 非空数组，每项 `{path, sha256}`；可含生成/离线/identity/route结果、已有业务独审与 root 接收收据，无需整版已批准 |
| trustedPreimages | 对象，默认可为空；仅在新增差异属于1857已有smali且旧白名单无前像时，映射 decoded相对路径到 `{path, sha256}` |

路径必须指向工程内部普通文件，不能解析到工程外或经过符号链接/junction。驱动会核对每份绑定文件的实际摘要、逐条业务快照和全部当前 smali 集合；generation 各源和生成文件、配置、相关源/stub/工具由原 release_contract 再校验。无需 root 手动填写未来 allowedChanges 数目；它由当前真实文件独立计算并交 root 审核，不替换1857前像。

为避免元数据/整版审查循环，`businessInputsFinalized=true` 只确认当前业务最终组合；`productionReviewed=false` 和候选 `reviewed=false` 明确保持。root 后续可将业务生产和候选元数据合并整版审查；候选驱动不要求先有整版批准，不写 reviewed=true。

`sourceSnapshot` 须包含全部45源、197安装生成类和生成配置，且全部行在物化前后相等。脚本独立枚举完整 target/decoded 用于累计合同，不把局部业务快照当成全部发行输入。物化结果写本准备目录固定的新 `materialized/`，如已存在则停止，不覆盖或重用旧候选。

输入 metadata 必须仍等于本准备的 before 字节及 INPUTS.json 摘要；如 root 在此后合法修改，应另修订准备，不取消精确前像门槛。物化后 root 才能按 METADATA-CHANGES.json 审核并应用两份元数据；未生成正式release-plan时不能把 preview/aep.json 单独当成获审发行元数据。
