"""Record the failed semantic review and preserve successful structural CLI evidence."""
from pathlib import Path
import difflib
import hashlib
import json

R = Path(__file__).resolve().parent
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text(encoding='utf-8-sig'))
def save(name, value):
    with (R / name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
cli = read(R/'CLI-REVIEW.json')
assert read(R/'CLI-REVIEW-RUN.json')['exitCode'] == 0 and cli['commandCount'] == 10
assert all(x['actualExitCode'] == x['expectedExitCode'] for x in cli['commands'])
definitions = read(R/'DEFINITION-REVIEW.json')
assert definitions['caseCount'] == 9 and definitions['anchorCount'] == 55
bindings = read(R/'SOURCE-BINDINGS.json')
C = Path(bindings['candidate'])
assert sha(C/'SHA256.json') == bindings['candidateSealSha256']
assert sha(C/'RECEIPT.json') == bindings['candidateReceiptSha256']
for item in bindings['copies']:
    assert sha(C/item['candidateRelative']) == item['sha256'] == sha(R/item['copy'])
findings = read(R/'FINDINGS.json')['findings']
assert len(findings) == 1 and findings[0]['id'] == 'B-SPEC-001'
source = (R/'tool/verify_logging_evidence.py').read_text(encoding='utf-8')
lines = source.splitlines()
trace = []
for start,end,meaning in [(284,293,'Incomplete inventory records missing material and continues.'),(313,326,'Complete flag protects post-success count and byte limits.'),(363,380,'Choice expectation and assertion have no completeness guard.'),(548,559,'Violated local check becomes failed_observation regardless of missing material.'),(618,623,'Failed observed check selects exit4 even structure-only.')]:
    trace.append({'start':start,'end':end,'meaning':meaning,'source':'\n'.join(str(i+1)+': '+lines[i] for i in range(start-1,min(end,len(lines))))})
save('FINDING-TRACE.json',{'finding':'B-SPEC-001','verifierSha256':sha(R/'tool/verify_logging_evidence.py'),'evidenceLevel':'static-data-flow-only','trace':trace,'runtimeReproduction':'not attempted; no real isolation-run materials and synthetic logs/runs forbidden','candidateChanged':False})
with (R/'REVIEWER-HELPER-FIX.diff').open('x',encoding='utf-8') as stream:
    stream.writelines(difflib.unified_diff((R/'review_definitions.attempt1.py').read_text(encoding='utf-8').splitlines(True),(R/'review_definitions.py').read_text(encoding='utf-8').splitlines(True),fromfile='reviewer-helper-attempt1',tofile='reviewer-helper-corrected'))
save('STANDARDS.json',{'status':'passed','findingCount':0,'findings':[],'reviewMode':'sequential-independent-read-only','sources':['PLAN.md','tool/inputs/contract.md','tool/inputs/ticket04.md','tool/inputs/recommendation.md'],'conclusions':['Fixed consumed author bytes and exact verifier copy retain isolation; verifier opens read-only explicit files and has no subprocess/network/writer call.','Runtime/pixel/persistence/TOCTOU and performance boundaries are stated without replacing missing evidence; structural CLI success is separated from behavior.','Original explicit_payload_only seal does not discover additions; whole-author-directory and six-original integrity were accepted through mainline independent enumeration, not falsely attributed to the seal CLI.','Author R2 seven child calls and recovery are historical process records; none counted again as real isolation runs.','No actionable Fowler smell or additional normative violation is reported for this fixed scope.']})
save('SPEC.json',{'status':'failed','findingCount':1,'findings':findings,'reviewMode':'full-source-and-fixed-definition-review-plus-real-static-cli','casesReviewed':9,'anchorsReviewed':55,'sourceSnapshots':6,'confirmedBoundaries':['F10 legacy fixed names exempt and protected; F1 matching legacy volumes still managed.','Count/byte budget checks require written outcome and declared complete inventories; no overall-directory 20MB claim.','F1 age reasons require append/enabled/non-null and strictly greater than 259200000; future/equal mtime not age-expired, other deletion reasons separate.','F10 record/recovery total32768, F1 262144, separate exact F10 header; strict full-record UTF8/LF and permitted failed partial-record boundary.','Timing grouped by raw clock/thread/scope/stage with nearest rank; actual samples0 and threshold unknown.','Schema keywords and55 bounded source ranges reviewed; structure and old passed static receipt never produce behavior passed.'],'blockingConclusion':'preexisting_volume_choice can turn incomplete-before uncertainty into a false definite violation; candidate not accepted pending corrected independently reviewed revision.'})
coverage={'status':'explicit-limits','actualCliCalls':10,'actualIsolationRuns':0,'actualTimingSamples':0,'syntheticRuntimeRuns':0,'syntheticLogRecords':0,'unitTests':0,'runtimeVerified':['help','fixed definition/source snapshot and55-anchor structure','real static structure exit0','same static evidence exit3 with9unverified cases','parent-path/missing manifest/raw static receipt/digest mismatch/contradictory state/additional property refusal exit2'],'staticallyReviewedOnly':['F1/F10 managed classification/legacy and capacity','volume selection with open B-SPEC-001','strict-age and future-mtime/deletion attribution','record UTF8/truncation/recovery/header/partial-failure handling','lock/failure/path/lifecycle role references and capture claims','runtime Java/DEX binding and environment','timing parse/group/percentile and waiting/F1 diagnostics requirements','all fixed schema keywords and path/reparse/budget guards'],'notRuntimeVerified':['all nine isolation scenarios','runtime-run role links and mechanical violation exit4','timing parse/percentiles/end-to-end latency','record/age/count/selection behavior','active path changes/reparse races','performance threshold/power loss/whole-device/long-term behavior'],'authorFailurePreservation':'R2 seven child CLI completed before recorder summary failed; original outputs and recovered null-timestamp record retained in author payload, not rerun or counted as scenario evidence.','reviewerHelperIncident':'DEFINITION-ATTEMPT1.json preserves overly strict supported-keyword equality failure exit1; original helper retained; actual-schema subset check corrected and executed exit0. No candidate or verifier change.'}
save('COVERAGE.json',coverage)
review={'status':'failed','independentReview':True,'scope':'B offline logging-isolation evidence tool only','candidateSealSha256':bindings['candidateSealSha256'],'candidateReceiptSha256':bindings['candidateReceiptSha256'],'verifierSha256':bindings['verifierSha256'],'standards':{'status':'passed','findingCount':0,'findings':[]},'spec':{'status':'failed','findingCount':1,'findings':findings},'caseCount':9,'sourceAnchors':55,'fixedSourceSnapshots':6,'actualCliCalls':10,'cliRecorderExitCode':0,'actualIsolationRuns':0,'actualTimingSamples':0,'behavior':'unverified','performance_threshold':'unknown','performance':'unverified','productionApplicationApproved':False,'finalReleaseReview':False,'productionWrites':False,'candidateModified':False,'ticket04':'open; reviewer did not modify','evidence':{name:sha(R/name) for name in ('FINDINGS.json','FINDING-TRACE.json','STANDARDS.json','SPEC.json','DEFINITION-REVIEW.json','CLI-REVIEW.json','CLI-REVIEW-RUN.json','COVERAGE.json','SOURCE-BINDINGS.json')}}
save('REVIEW.json',review)
with (R/'RESULT.md').open('x',encoding='utf-8') as stream:
    stream.write('''B 日志隔离证据工具独审未通过：Standards 0、Spec 1项P2（B-SPEC-001）。

verify_logging_evidence.py:375–376 的 preexisting_volume_choice 未受前置清单完整性保护。inventory()接受complete=false并记录缺证，但选卷分支仍从不完整managed_before计算expected，再把实际selected_volume不同记为violated，最终failed_observation/exit4。前置清单若只列较旧可容纳A、漏较新可容纳B，实际writer正确选B也可能被误报。只有足以确定候选集的完整有效前置清单/捕获依据才可作选卷结论；不足应缺证/未验证，其他独立可证检查保留。详见FINDINGS.json/FINDING-TRACE.json。这是静态数据流发现，未伪造run/日志复现，未修候选。

已读九场景、55锚点、schema与全verifier/两Java。确认F10固定旧名豁免、F1匹配旧卷受管、成功路径预算、严格>三天及未来mtime/容量原因区分、完整UTF8和行边界/恢复摘要、未知性能阈值等现有范围。含运行数据分支没有真实材料，静态审读不算运行通过。

同摘要副本保持HERE依赖布局，显式bundle根只在本独审目录。10次实际CLI均预期：help/definition/真实静态structure退出0；同静态证据退出3，九场景缺运行、0run/0timing，behavior/performance均unverified；父路径、缺清单、静态收据直接充包、摘要错、captured无run及额外字段均退出2。执行器exit0。未执行writer、制造故障/计时/日志、单测/设备/网络/Git/新会话代理或编译。

作者seal只校列出的53载荷361173B，不发现未列文件；完整候选目录==53列（排seal自身）与六原来源/快照由主线独立核过，本会话固定实际消费副本并保留这一区别。作者R2七条子命令后汇总失败、从旧输出恢复均原样保留且未重复算运行证据。独审helper首次把支持关键词集合误要求等于实际出现集合退出1，已保留原稿/失败并改为子集后实际退出0；这是审查helper错误，非候选新finding。

旧候选、生产、metadata、A/V217封存均不动。工单04继续open；B修订由主线另线安排。本正式failed独审封存后等待主线接收，再转SR紧急独审。
''')
print(json.dumps({'status':'failed-independent-review','standardsFindings':0,'specFindings':1,'priority':'P2','actualCliCalls':10,'runtimeRuns':0,'timingSamples':0,'reviewSha256':sha(R/'REVIEW.json'),'productionWrites':False}))
