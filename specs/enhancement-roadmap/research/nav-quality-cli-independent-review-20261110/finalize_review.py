"""Write the two independently read review axes and explicit coverage limits."""
from pathlib import Path
import ast
import hashlib
import json

R = Path(__file__).resolve().parent
C = R.parent / 'nav-quality-cli-20261110'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text(encoding='utf-8-sig'))
def save(name, data):
    with (R / name).open('x', encoding='utf-8') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

assert read(R / 'CLI-REVIEW-RUN.json')['exitCode'] == 0
cli = read(R / 'CLI-REVIEW.json')
assert cli['commandCount'] == 26 and cli['actualCliCommandCount'] == 24
assert all(x['actualExitCode'] == x['expectedExitCode'] for x in cli['commands'])
bindings = read(R / 'SOURCE-BINDINGS.json')
assert sha(C / 'SHA256.json') == bindings['candidateSealSha256']
assert sha(R / 'nav_quality_report.py') == sha(C / 'nav_quality_report.py') == bindings['candidateToolSha256']
for name, expected in bindings['candidateFiles'].items():
    assert sha(C / name) == expected['sha256'] and (C / name).stat().st_size == expected['bytes']
for item in bindings['sources']:
    assert sha(Path(item['originalPath'])) == item['sha256'] == sha(C / item['snapshotPath'])
for item in bindings['copies']:
    assert sha(Path(item['original'])) == item['sha256'] == sha(R / item['snapshot'])
source = (R / 'nav_quality_report.py').read_text(encoding='utf-8')
ast.parse(source)
anchors = {
    'required_identity': ["type(item.get('schema_version')) is not int", "if not integer(item.get('generation')):", "if item.get('revision') != REVISION:", "if not integer(item.get('seq'), 1):"],
    'namespace_and_health': ["'input:' + r['id']", "fields['generation'], fields['elapsed_ms']", "'healthAnchorIsStrictEventId': False"],
    'conflicts_and_duplicates': ["variants.setdefault(record['contentSha256']", "'conflicted': len(variants) > 1", "if len(variants) != 1:", "variant['fields'] if len(variants) == 1 else None"],
    'original_valid_and_counts': ["value is True else 'false' if value is False else 'unknown'", "integer(group.get('truncated'))", "counts[name] > 0", "'validRecomputedOrModified': False"],
    'time_and_intervals': ["'meaning': 'not observed in this supplied input; cause unknown'", "slice_rows[(location['inputId'], *group)]", "'physicalTimeUnit': 'unknown'", "'crossVolumeContinuity': 'not inferred'"],
    'strict_parsing_and_fragments': ["object_pairs_hook=strict_pairs", "parse_constant=reject_constant", "'acquisition_command_text_not_log'", "'tail_leading_fragment_or_invalid_json'", "'head_trailing_fragment_or_invalid_json'"],
    'integrity_and_budgets': ["source.read(524289)", "not 1 <= len(items) <= 128", "stream.readline(min(args.max_line_bytes + 1, remaining + 1))", "records = []", "return 3 if incomplete else 0"],
    'output_and_no_quality_pass': ["output.exists()", "output_must_be_new_directory_under_candidate_runs", "output.mkdir(parents=True, exist_ok=False)", "open('xb')", "'dataQualityVerdict': 'not assessed as pass/fail'"],
}
static_rows = []
for category, values in anchors.items():
    for anchor in values:
        assert anchor in source, anchor
        static_rows.append({'category': category, 'line': source[:source.index(anchor)].count('\n') + 1, 'anchor': anchor})
save('STATIC-REVIEW.json', {'status': 'read-in-full-and-cross-checked', 'toolLines': len(source.splitlines()), 'toolSha256': sha(R / 'nav_quality_report.py'), 'guardEvidence': static_rows, 'javaContractEvidence': [{'file': 'evidence/source/NavSnapshot.java', 'lines': [89, 90, 134, 135, 138, 148, 151, 157, 159], 'meaning': 'Numeric truncated count, original valid gates, complete sample identity and unknown physical/render receipt fields.'}, {'file': 'evidence/source/NavCollector.java', 'lines': [14, 236, 249, 366, 369, 424, 426, 442, 509, 511, 579, 580], 'meaning': 'Session lifetime, reservation sequence and later losses, health lacks strict ID, actual diagnostic event columns and cumulative counters.'}, {'file': 'evidence/source/NavLogStore.java', 'lines': [17, 18, 88, 89], 'meaning': 'Volume rotation does not imply supplied file continuity.'}], 'unobservedBranchesWereNotExecuted': True})

calls = {x['name']: x for x in cli['commands']}
assert calls['no-overwrite']['outputs'] == calls['tails']['outputs']
for name in ('output-boundary', 'duplicate-id', 'input-count-over-hard-limit', 'invalid-namespace', 'unsupported-manifest', 'hard-total-limit', 'zero-record-budget', 'reserved-output-name'):
    assert not calls[name].get('outputs')
record_budget = read(R / 'runs/record-budget/REPORT.json')
assert record_budget['processedBytes'] == read(R / 'runs/tails/REPORT.json')['processedBytes']
assert sum(x['recordsNotParsedByBudget'] for x in record_budget['inputs']) == 224
line_budget = read(R / 'runs/line-budget/REPORT.json')
assert line_budget['issueCounts']['line_byte_budget'] == 113
assert line_budget['summary']['sample']['attributedIdentityAnchors'] == 0
total_budget = read(R / 'runs/total-budget/REPORT.json')
assert total_budget['processedBytes'] == 0 and len(total_budget['inputs']) == 21 and all(not x['inputTrusted'] for x in total_budget['inputs'])

coverage = [
    {'feature': 'Real tail/head/combined ingestion, identity and all original line locations/digests', 'runtime': 'verified', 'evidence': ['reference/tails.json', 'reference/heads.json', 'reference/combined.json']},
    {'feature': 'Duplicate contents with explicit common namespace, absent namespace isolation and distinct explicit namespaces', 'runtime': 'verified', 'evidence': ['reference/repeat.json', 'reference/unscoped-repeat.json', 'reference/separate-namespaces.json']},
    {'feature': 'Input ordering stability and original valid/gates/numeric truncation/diagnostic counters', 'runtime': 'verified-on-existing-real-captures', 'evidence': ['reference/reverse.json', 'reference/tails.json']},
    {'feature': 'Raw source time increased/decreased comparison without physical-unit conversion', 'runtime': 'verified-on-existing-real-captures', 'evidence': ['reference/tails.json'], 'note': '34 decreased and 47 increased per-input comparisons; no physical clock claim. Equal-value branch not demonstrated.'},
    {'feature': 'Tail leading fragments, head trailing EOF fragments and acquisition command text', 'runtime': 'verified', 'evidence': ['reference/tails.json', 'reference/heads.json', 'reference/command-text.json']},
    {'feature': 'Physical-line, line-byte, input-byte and total-byte budgets return 3 and expose incomplete processing', 'runtime': 'verified', 'evidence': ['runs/record-budget/REPORT.json', 'runs/line-budget/REPORT.json', 'runs/input-budget/REPORT.json', 'runs/total-budget/REPORT.json']},
    {'feature': 'Digest mismatch and absent input exclude parsed records and return 3', 'runtime': 'verified-control-metadata-only', 'evidence': ['runs/digest-mismatch/REPORT.json', 'runs/missing-input/REPORT.json']},
    {'feature': 'Existing output, output outside runs, duplicate IDs, count >128, bad namespace, manifest version, CLI hard limits, reserved output name', 'runtime': 'verified-control-metadata-and-arguments-only', 'evidence': ['CLI-REVIEW.json']},
    {'feature': 'Same-key different-content conflict retention and exclusion', 'runtime': 'unverified-no-real-positive-capture', 'static': 'reviewed', 'evidence': ['STATIC-REVIEW.json']},
    {'feature': 'Complete JSON missing generation/revision/session; unsupported record schema/revision', 'runtime': 'unverified-no-real-positive-capture', 'static': 'reviewed', 'note': 'Unsupported manifest version was exercised; it does not cover unsupported log-record schema.'},
    {'feature': 'Duplicate JSON keys, invalid UTF8, nonstandard numeric constants, valid JSON at EOF without LF and interior malformed JSON', 'runtime': 'unverified-no-real-positive-capture', 'static': 'reviewed'},
    {'feature': 'Internal seq holes and source-time equal values', 'runtime': 'unverified-no-real-positive-capture', 'static': 'reviewed', 'note': 'Conflict seq remains observed and no cross-input range is connected by code; no synthetic hole was created.'},
    {'feature': 'Manifest 512KiB limit, unknown/full-file scopes and complete large/whole-trip files', 'runtime': 'unverified-not-supplied', 'static': 'limits-and-scope-handling-reviewed'},
    {'feature': 'Concurrent source edits/growth, filesystem races and hostile links', 'runtime': 'unverified', 'static': 'digest/stat checks and output resolution reviewed; no complete race-elimination claim'},
    {'feature': 'Collector production integration, vehicle runtime, Unity acknowledgement, pixels and whole-trip quality', 'runtime': 'out-of-scope-unverified', 'note': 'Offline tool review only; quality verdict remains unassessed.'},
]
save('COVERAGE.json', {'status': 'explicit-runtime-and-static-boundaries', 'syntheticLogRecords': 0, 'unitTests': 0, 'rows': coverage})
axis = {'status': 'passed', 'findingCount': 0, 'findings': []}
save('STANDARDS.json', dict(axis, reviewMode='sequential-read-only-independent-review', fixedPoint='Exact sealed author payload, not a Git branch', sources=['evidence/spec.md', 'evidence/author/CONTRACT.md', 'PLAN.md'], normativeConclusions=[
    'Candidate and original bytes were fixed before reading and remain unchanged; execution used a byte-identical tool copy and exclusively reviewer-owned outputs.',
    'Explicit local inputs, conservative attribution, no valid() rewrite and honest runtime/pixel/quality boundaries follow the existing project evidence rules.',
    'Budget and exclusive-output behavior are explicit; command failures and incomplete processing remain machine-readable and do not become false quality passes.',
    'Fowler smell heuristics found no actionable issue within this fixed candidate scope; no repository style rule was invented. No applicable AGENTS/CODING_STANDARDS/CONTRIBUTING files were found in the searched authored scope.',
    'No candidate/production edits, unit tests, fabricated log records, device, network, Git, new chat or agent operations were performed.'
]))
save('SPEC.json', dict(axis, reviewMode='sequential-read-only-independent-review', sources=['evidence/author/CONTRACT.md', 'evidence/author/README.md', 'evidence/source/NavSnapshot.java', 'evidence/source/NavCollector.java', 'evidence/source/NavLogStore.java'], conclusions=[
    'Full sample identity types and values are validated without defaults; explicit namespaces define attribution, and absent namespaces isolate each input.',
    'Health elapsed_ms content anchors are not advertised as strict event IDs; canonical content variants retain every raw line digest/location, and conflicts keep all variants while excluding them from unconflicted metrics.',
    'Original valid distribution and gate observations remain separate; numeric input truncation and cumulative diagnostic omission observations retain their original meaning.',
    'Seq ranges and raw source-time comparisons stay per-input and generation; no cross-volume continuity, physical-time unit, dropped-sample count, Unity result or whole-trip valid rate is inferred.',
    'Actual complete real fragments match the independent raw-byte index and all selected CLI refusal/budget behaviors match their documented exit codes.',
    'All unobserved branches remain explicitly runtime-unverified in COVERAGE.json; static review is not represented as CLI coverage.'
]))

tails = read(R / 'reference/tails.json')
heads = read(R / 'reference/heads.json')
combined = read(R / 'reference/combined.json')
review = {'status': 'passed', 'independentReview': True, 'scope': 'isolated navigation quality CLI candidate only', 'candidateSealSha256': bindings['candidateSealSha256'], 'candidateToolSha256': bindings['candidateToolSha256'], 'candidatePayloadCount': 145, 'originalSourceCount': 41, 'standards': dict(axis), 'spec': dict(axis), 'actualCliCommands': 24, 'integrityCommands': 2, 'executionRecorderExitCode': 0, 'independentReferenceReplays': 8, 'referenceTailSummary': tails['summary'], 'referenceHeadSummary': heads['summary'], 'referenceCombinedSummary': combined['summary'], 'evidence': {name: sha(R / name) for name in ('SOURCE-BINDINGS.json', 'CLI-REVIEW.json', 'CLI-REVIEW-RUN.json', 'STATIC-REVIEW.json', 'COVERAGE.json', 'STANDARDS.json', 'SPEC.json')}, 'allClaimedCommandsActuallyExecuted': True, 'unobservedBranchesListed': True, 'productionApplicationApproved': False, 'finalReleaseReview': False, 'productionWrites': False, 'fullBuildStarted': False, 'runtimeOrPixelsVerified': False, 'dataQualityPassClaimed': False, 'syntheticLogRecords': 0, 'unitTests': 0}
save('REVIEW.json', review)
with (R / 'RESULT.md').open('x', encoding='utf-8') as stream:
    stream.write('''A 导航离线质量 CLI 独审通过：Standards 0、Spec 0 项发现。结论仅针对固定隔离工具候选，生产接收仍由主线决定。

固定候选 seal 749860cdcd18de16699863a6920f2f0276af7661e7630845caf1ffbf170790a6；工具 e870773b13536a0093585e78a09096ed4111315fd5c9c1be30d084b63b5d0ecd。独立复核145载荷/41来源，复制同摘要工具后执行24次真实CLI和前后2次候选只读完整性命令，26次均取得预期退出码，执行记录器退出0。

8组回放由另写的原字节行索引逐条复算身份、内容摘要、全部位置和原行摘要，并复算原valid/门槛/数值truncated/诊断省略观察、每输入seq范围和原始source_time比较。21尾片97采样出现→43身份（54重复），108health出现→47内容锚点（61重复）；16尾部首行碎片与5命令错误分开。10头片10采样出现→5身份、42health出现→21锚点，10条EOF截断保留。头尾合供48采样身份、68health锚点，仍不能推全行程。

同namespace重复供给为6采样/7health锚点；无namespace或显式不同namespace均为12/14。输入反序不改归并与指标。预算不足、摘要不符、输入不存在实际返回3；配置、重复输出、runs外输出、重复id、输入数硬上限、namespace/manifest错误、CLI硬上限及保留名实际返回2。0退出的纯命令错误输入仍为0记录且质量未评判，原输出未被覆盖。

静态审读了缺身份不补、冲突全部保留并排除、冲突编号仍属已观察、health非严格ID、按输入隔离seq与未知时间单位等实现。真实材料未出现的同键异值、完整JSON缺身份、未知记录schema、重复键、非法UTF8、内部seq缺口、source_time同值及合法无LF EOF等分支，明确未做运行覆盖；大型全文件、并发变更与恶意竞态亦未验证。详见COVERAGE.json，不以负向manifest版本测试充当未知记录schema覆盖。

没有更改候选、原日志、生产、元数据、已接收V217封存；没有设备、网络、Git、单测、合成日志或新会话/代理。B未启动。本结论不证明数据质量通过、Unity消费、实车或像素效果。
''')
with (R / 'CHECKPOINT.md').open('a', encoding='utf-8') as stream:
    stream.write('\n2026-11-10主线恢复A后已完成：固定145载荷/41来源、同摘要工具复制、24次真实CLI+2次候选完整性命令及8组独立原字节索引对账，记录器exit0；Standards/Spec均0，缺真实覆盖列COVERAGE。状态completed-awaiting-mainline-consumption，准备封存。本目录之外无写入，B未启动。旧queued原文已快照evidence/CHECKPOINT-QUEUED.md。\n')
print(json.dumps({'status': 'passed-independent-review', 'standards': 0, 'spec': 0, 'actualCliCommands': 24, 'integrityCommands': 2, 'independentReferenceReplays': 8, 'reviewSha256': sha(R / 'REVIEW.json'), 'productionWrites': False}))
