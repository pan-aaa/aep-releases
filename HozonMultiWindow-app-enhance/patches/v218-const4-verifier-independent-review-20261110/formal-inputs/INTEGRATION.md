# V218 const/4 候选接收与同成品续验合同

当前状态：candidate-only。主线与现有独审验收后才可接收两工具，再生成新的 verification-only freeze。此文列后续命令，不表示已执行。

## 独立审查入口

读取 `CANDIDATE-r2.json`、`candidate-r2/scripts/`、`diffs-r2/`、`REPORT.md` 和 `CANDIDATE-VERIFICATION-r2.json`。r1 保留历史，不作为接收来源。

审查前可只读复验全部真实方法与固定候选：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v218-final-method-mismatch-independent-20261110/verify_candidate.py' r2 --check
```

生产接收后，前像本应改变；重放固定材料时使用 `r2 --check --snapshots-only`。这仍核固定 source/final 和候选，不验证变更后的实际生产。完整目录验封使用 `seal.py audit --expected-seal <主线接收的seal> --sources`；生产接收后去掉 `--sources`，核本目录原副本及候选即可。

## 独审 REVIEW.json 必须直接满足的字段

真实 review 最终 status 必须为 passed，`verificationOnlyReview=true`、`revision=V2.0.18`。精确内容在 `REVIEW-CONTRACT.json.expectedExactFields`；其中 `inputSetSha256` 是辅助比对值，validate_v218 真正比较 review.inputs 的完整 map。

- `baseFreeze`：`patches/v218-mainline-integration-20261110/FREEZE.json`／SHA `d0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018`。
- `buildId`：`multiwindow-05.33.33-20261110-204843727`。
- `changes`：`CANDIDATE-r2.json` 两工具的 beforeSha256／afterSha256 对象，key 必须为生产相对路径。
- `inputs`：完整 `PROJECTED-INPUTS.json` 内容，14,634 项；相对原冻结只改两工具摘要，所有应用输入和 metadata 不动。
- `standards`、`spec`、`tools`：各 `{status:"passed", findingCount:0, findings:[]}`，必须来自实际审查，不能由当前候选生成脚本填为成功。
- `artifacts`：非空、明确、项目相对不可变证据路径到 SHA256 的映射；至少绑定本候选 seal、r2 候选／diff／验证报告与独审本身证据，不能指向生产 inputs 的 key。

不要把本次 `RESULT.json` 的 1 个已定位核验缺陷当作独审通过收据；它是旧失败归因，不是候选独审 REVIEW。

## 新 verification-only freeze 字段

固定目标路径必须是 `patches/verify-const4-v218-20261110/FREEZE.json`。按 `VERIFICATION-FREEZE-DRAFT.json` 的完整内容生成正式新收据，独审完成、主线接收且实际 inventory 与 PROJECTED-INPUTS 精确一致后，方可设置 frozen=true，并去掉 draft 的 approvalPending／operationalFreeze 字段。

必需键：schemaVersion=1、frozen=true、scope=verification-only、baseFreeze、originalAudit、originalAuditTree、buildId、changes、inputs、inputSetSha256、artifacts、independentReview、evidence。

`originalAudit=.work/release-20261110T204757016`；originalAuditTree 必须为 `{sha256:"a287a12d751d62580451b19c026b6689e487208e06dfb92e3cada8448bd5c903", files:22505}`；artifacts 直接采用草稿中四条原 builder 记录，不替换名字／摘要／大小。

`independentReview={path:<新独审REVIEW项目相对路径>,sha256:<独审REVIEW真实SHA>}`；evidence 非空并绑定候选 seal、各实际 review 证据及两份原失败树收据。所有证据必须保持不可变、不能与 inputs 的 key 重叠。`validate_v218` 将核全部原冻结 evidence、所有新 evidence 和 review.artifacts，核原保护图并只允许两工具替换，核原 audit 全树和四成品真实摘要，再允许 run。

未来 freeze 生成时可直接按下列逻辑构造，不改旧收据：读取草稿 → 核实际 inventory=草稿.inputs → 核真实独审 REVIEW 的上列 exact fields、三轴结论和 artifacts → 填 independentReview 的 path／SHA → 固定新 evidence → 设置 frozen=true → 独占写新路径。随后先执行下方只读 validate，失败不续验。没有授权在本轮写该冻结或更改共享脚本。

## 接收后只读合同验证与唯一续验入口

从工程根执行，只读检查新冻结及所有真实材料，不创建续验 audit：

```powershell
Set-Location -LiteralPath 'E:/muwindown/HozonMultiWindow-app-enhance'
@'
import sys
from pathlib import Path
sys.dont_write_bytecode=True
sys.path.insert(0,str(Path.cwd()/'scripts'))
from reverify_release import validate
root=Path.cwd()
validate(root/'.work/release-20261110T204757016', root/'patches/verify-const4-v218-20261110/FREEZE.json', 'metadata/release-plan.json')
print('V218 verification-only contract passed; no verifier resumed')
'@ | & 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B -
```

上一步实际 exit 0 且主线已准许唯一 builder 续验后，沿原唯一入口使用同成品：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B scripts/build_release.py --verify-existing-audit .work/release-20261110T204757016 --verification-freeze patches/verify-const4-v218-20261110/FREEZE.json
```

run 仍创建独立新 `.work/reverify-*`，保留原失败 audit，执行原完整 verify_release 逻辑，并进行后置冻结／旧输出／保护图检查。只有新完整入口实际终态 exit 0 和最终报告齐全后，才能宣布最终验包通过；本任务未执行以上两条命令。
