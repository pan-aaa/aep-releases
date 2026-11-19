# root具体合入与绑定步骤

本页是交接，不表示命令已执行。所有生产/Git/批准/冻结由root负责，完整构建仍只交原builder。当前 `candidate/` 是可审metadata预览；最终唯一可应用对象为root最终输入材料化产生的 `materialized/metadata/`。

## 最少需要root提供或替换的输入

| 位置 | root需要填入的真实内容 | 不能替代为 |
| --- | --- | --- |
| `BUSINESS-BINDING.template.json`的六个path/SHA角色 | 成员r2及最终同轮候选合入后的实际generation、validation、sourceSnapshot、actualHostInputs、ABI、readbackMismatches；逐项真实evidence | 被拒绝的v1、旧2dmdukg6报告、虚构五命令或模板值 |
| `ROOT-PARAMETERS.template.json` | business binding SHA、两份应用前metadata SHA、expectedCumulativeWhitelist、真实requiredEvidence、delegate两个角色的SHA | 当前观察值或全零摘要 |
| root最终descriptionPrefix | 定稿prefix实际path/SHA | 本目录捕获后才产生的AEP-PREFIX作为自身前置输入 |
| 五个最终批准pin | metadata应用、完整FINAL库存、FINAL snapshot、最终独审RESULT、最终独审SEAL各自实际SHA | 旧V225 pins、候选STATIC-CHECK或准备清单 |

推荐integration为 `patches/v226-mainline-integration-20261118/`，review为 `patches/v226-production-independent-review-20261118/`；两者由root创建维护。若另选目录，只在参数中统一替换，不修改driver逻辑。materialized固定为 `patches/v226-release-preparation-20261118/materialized`，避免错用旧冻结。

`expectedCumulativeWhitelist` 必须来自最终实际合同；这里故意为null。旧观察是250，不据此预填最终值。新driver的source/class数量沿原loader从受pin的真实generation推导，宿主数量从真实validation与host map核对；SDK 6270、五条原命令标签及严格回读条件没有参数化放宽。

## 最终输入schema和证据要求

`V226-METADATA-BINDING.json` 沿旧binding的六角色path/SHA、非空evidence、必要的trustedPreimages。仅在最终业务输入实核后设 `businessInputsFinalized=true`，`productionReviewed=false` 保持。验证固定在integration的 `validation-candidate/REPORT.json`，同目录必须有实际host map、ABI、strict readback差异及 `candidate-host.dex`。

snapshot必须覆盖全部生成Java/generated、配置、生成脚本及host contracts、`scripts/build_release.py`、`scripts/export_oem_package.py`、两份metadata与实际诊断导出器。进入production snapshot的每个路径都必须属于完整发行库存；不要把docs混入snapshot来迁就delegate角色。`musicDelegateSchema`和`musicDelegateExporter`可都指向真实的 `scripts/export_delegate.py`（它声明并校验字段语义），两个角色的SHA都必须正确。人类可读schema及v10暂停说明应作为独立evidence pin；其他随包schema/exporter同样固定，不能遗漏delegate独立出口。

requiredEvidence应聚合v10、11/18两轮修补、成员r2的实际最终两轴接收/应用，以及选源/顺序调查若产生同轮候选时的完整接收、最终生成和验证、历史保护与已有运行边界记录；旧V225整版审查只可作旧范围来源，不能成为V226整版接收。

当前有效成员候选为 `patches/coldstart-closeout-20261118-r2/candidate/SourceDirectory.java`，本worker实际摘要为 `cf6cfb2bae53e21933bd1adf74be2579036016b5e820c79ae4869c20dcec5a14`。它修改members/membership两方法；v1单方法候选已因跨签名继承与Add身份更新缺口拒绝，不得应用。主线更新通知时为规格/工具审0项、规范仍复核、未应用/未新生成；末次重哈希则实际观察生产SourceDirectory已等于r2字节。正式接收/应用/新生成仍须真实最终收据，不能由文件相等推断完成。`patches/coldstart-selection-intent-20261118/` 仍评估selected_key/ordered_keys临时不可见被fallback永久覆盖，可能同轮追加候选，当前不得冻结最终业务集合或生产pins。

成员合入后，root在自己的 `AEP-DESCRIPTION-PREFIX.txt` 中复制本目录 `DESCRIPTION-PREFIX.txt`，根据实际接收修改两处：

1. `【待合入修补】` 改为 `【成员意图修补】`。
2. 将“r2尚待最终审查、合入及新生成绑定，实车待验。”改为实际完成的源码/生成绑定说明，保留实车待验及签名/Add/merge/卸载语义边界；`【仍在评估】`按选源/顺序调查的最终同轮范围更新。若集合尚未决定或r2未合入则停止材料化，不能把v1当最终修补或保留待合入说明却计为已交付。

然后把root新prefix的path/SHA放入最终参数；不要修改本目录初始预览、INPUTS或原前像来掩盖变化。

## 本目录可直接复核的静态命令

从工程根执行，均不运行发行候选、生成器或应用：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v226-release-preparation-20261118/adapt_v225.py' --check
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v226-release-preparation-20261118/preview_metadata.py' --check
```

`inspect_preparation.py` 可在正式seal前刷新真实静态记录，发现root并行变化会列出observedDrift，不把旧观察提升为新pin。正式seal后该助手拒绝写入。

## root最终输入到位后的材料化

复制模板到root integration并填写，不要直接传template。下面参数路径按上述推荐目录；`$taskRootSha`必须为该真实文件当时的摘要。

```powershell
$taskRootParameters = 'patches/v226-mainline-integration-20261118/ROOT-PARAMETERS.json'
$taskRootSha = (Get-FileHash -LiteralPath $taskRootParameters -Algorithm SHA256).Hash.ToLowerInvariant()
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v226-release-preparation-20261118/capture_preimages.py' --root-parameters $taskRootParameters --expected-root-parameters-sha256 $taskRootSha
$taskBinding = 'patches/v226-mainline-integration-20261118/V226-METADATA-BINDING.json'
$taskBindingSha = (Get-FileHash -LiteralPath $taskBinding -Algorithm SHA256).Hash.ToLowerInvariant()
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v226-release-preparation-20261118/prepare_metadata_candidate.py' --root-parameters $taskRootParameters --expected-root-parameters-sha256 $taskRootSha --binding $taskBinding --expected-binding-sha256 $taskBindingSha
```

root需检查每条退出码；前一条失败即停止。捕获/材料化都只写本目录、拒绝替换现有输出；不得删除旧正式封存以重跑。`materialized/RESULT.json`、MANIFEST、METADATA-CHANGES及两份diff是真实后像依据。原exact allowlist/方法/outside/生成/历史保护门禁仍实际调用，但这一步不批准、不出包。

## root应用助手的最少改点

已实际读取的旧 `patches/v225-mainline-integration-20261115/apply_metadata.py` 可由root复制到新integration后最小适配：

1. `C` 改为本目录的 `materialized`；旧V225 binding文件名改为V226；候选修订V225→V226，应用前修订V224→V225。
2. root的prefix文件名继续用 `AEP-DESCRIPTION-PREFIX.txt`，内容必须与最终参数descriptionPrefix相同。
3. 其余校验与两份前像均先备份、后写两份metadata的顺序保持；保留原full inventory比较、原合同检查及reviewed=false。

其输出格式已与新freeze driver保持一致：`metadata-before/metadata/*`、`METADATA-APPLICATION.json`、`FINAL-RELEASE-INPUTS.json`和`FINAL-PRODUCTION-SNAPSHOT.json`。应用前要已有真实 `PRODUCTION-SNAPSHOT.json`；这不是本worker产出的文件。不要直接运行旧目录的助手。

旧 `finalize_business.py` 硬编码旧generation、旧V224冻结及原组合应用合同，**不能仅改版本重用**。root应将成员最终生成/验证与v10、11/18修补应用合同聚合，形成真实新binding和snapshot；本目录不猜其报告路径、生产库存或摘要。

## 候选封存、整版接收与批准

材料化完成后，root可先运行 `prepare_driver_checks.py`，再运行 `seal.py`，两者使用同一组 `--root-parameters` / `--expected-root-parameters-sha256`。前者真正执行的唯一子进程是driver的 `--help`，它只产生实际帮助输出；后者只封候选，不是release FREEZE。此worker未运行这两个步骤，也没有伪造PREPARATION-CHECK、RESULT、MANIFEST或SEAL。

正式seal后本目录除未来 `REVIEW-RECEIPT.json` 和 `FREEZE.json` 外不得再写。最终review必须绑定：本driver/MANIFEST/SEAL、ROOT-PINS、两份实际metadata、完整FINAL库存/snapshot、root参数、全部实际证据；Standards/Spec未决为0，manualReviewComplete=true，freezeDriverReviewed=true，审查期production不变，所有运行/跨源根治/新包声明按真实状态保持false。返回原driver要求的真实AUDIT、METADATA-STATE、PRODUCTION-SNAPSHOT等格式。

root接收后将五个真实SHA分别传给新driver的 `--metadata-application-sha`、`--final-release-inputs-sha`、`--final-production-snapshot-sha`、`--review-result-sha`、`--review-seal-sha`，才可调用 `--approve`。批准只允许唯一reviewed字段转换。随后root精确提交，再 `--freeze`，同组参数 `--check`。源码commit由root实际Git结果写入新FREEZE，不能用本任务开头的main值代填。

以上批准/冻结步骤本worker均未执行。不得覆写或复用 `patches/v225-release-freeze-20261115/`。原唯一builder收到root最终启动通知后才能用原默认完整入口执行，不运行本目录的任何替代build；成品后同冻结复核和相邻V225内容比较仍必需。
