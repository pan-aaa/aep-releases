"""Assemble independent axis reports and bind the exact read-only source set."""
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json

ROOT = Path('E:/muwindown')
HERE = Path(__file__).resolve().parent
CANDIDATE = HERE.parent / 'logging-isolation-evidence-r2-20261110'
OLD = HERE.parent / 'logging-isolation-evidence-next-20261110'
OLD_REVIEW = HERE.parent / 'logging-isolation-independent-review-20261110'
assert Path.cwd() == ROOT


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write(name, value):
    with (HERE / name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


standards = read(HERE / 'standards/STANDARDS.json')
spec = read(HERE / 'spec/SPEC.json')
tools = read(HERE / 'TOOLS.json')
for report in (standards, spec, tools):
    assert report['findingCount'] == 0 and report['findings'] == []
cli = read(HERE / 'CLI-REVIEW.json')
assert cli['status'] == 'passed' and cli['commandCount'] == 11
assert cli['runtimeRuns'] == cli['timingSamples'] == 0
assert read(HERE / 'CLI-RUN.json')['exitCode'] == read(HERE / 'BINDINGS-RUN.json')['exitCode'] == 0
assert read(HERE / 'CANDIDATE-BEFORE.json') == read(HERE / 'CANDIDATE-AFTER.json')
expected = '7886526900da7da66f5725f1aae759fb2f961aed5d5d8acea45202c4b598e712'
assert sha(CANDIDATE / 'SHA256.json') == expected

sources = {CANDIDATE / 'SHA256.json', OLD / 'SHA256.json', ROOT / 'specs/enhancement-roadmap/spec.md'}
for folder in (CANDIDATE, OLD):
    for item in read(folder / 'SHA256.json')['files']:
        path = folder / item['path']
        assert path.stat().st_size == item['size_bytes'] and sha(path) == item['sha256']
        sources.add(path)
for name in ('REVIEW.json', 'FINDINGS.json', 'FINDING-TRACE.json', 'COVERAGE.json',
             'STANDARDS.json', 'SPEC.json', 'SOURCE-BINDINGS.json', 'SEAL-RECEIPT.json'):
    sources.add(OLD_REVIEW / name)
for item in read(CANDIDATE / 'INPUTS.json')['inputs']:
    sources.add(Path(item['original']))
source_rows = {path.relative_to(ROOT).as_posix(): {'sizeBytes': path.stat().st_size,
                                                'sha256': sha(path)}
               for path in sorted(sources)}
write('REVIEW-SOURCES.json', {'scope': 'Explicit consumed immutable candidates, prior failed review and fixed spec/source originals; no evolving production inventory.',
                             'files': source_rows, 'candidateModified': False})

evidence_names = ['standards/STANDARDS.json', 'standards/REPORT.md', 'spec/SPEC.json',
                  'spec/REPORT.md', 'TOOLS.json', 'EXACT-SCOPE.json', 'EXACT-DIFF.patch',
                  'SOURCE-BINDINGS.json', 'REVIEW-SOURCES.json', 'CLI-REVIEW.json',
                  'CLI-RUN.json', 'BINDINGS-RUN.json', 'CANDIDATE-BEFORE.json', 'CANDIDATE-AFTER.json']
evidence = {name: sha(HERE / name) for name in evidence_names}
review = {'status': 'passed', 'independentReview': True,
          'scope': 'Exact B-SPEC-001 offline logging-isolation r2 patch; static source and allowed existing CLI only',
          'atUtc': datetime.now(timezone.utc).isoformat(),
          'candidate': str(CANDIDATE), 'candidateSealSha256': expected,
          'candidatePayloadFiles': 42, 'candidatePayloadBytes': 279655,
          'verifierSha256': sha(CANDIDATE / 'verify_logging_evidence.py'),
          'beforeVerifierSha256': sha(CANDIDATE / 'before/verify_logging_evidence.py'),
          'oldFailedReviewSha256': sha(OLD_REVIEW / 'REVIEW.json'),
          'standards': {'status': 'passed', 'findingCount': 0, 'findings': [], 'report': 'standards/STANDARDS.json'},
          'spec': {'status': 'passed', 'findingCount': 0, 'findings': [], 'report': 'spec/SPEC.json'},
          'tools': {'status': 'passed', 'findingCount': 0, 'findings': [], 'report': 'TOOLS.json'},
          'B_SPEC_001': {'resolution': 'closed-by-static-data-flow-review',
                         'beforeCompleteRequired': True, 'captureExitZeroAndStreamsRequired': True,
                         'managedRegularFullCapturesRequired': True,
                         'afterCompleteDoesNotReplaceBefore': True,
                         'afterIncompleteDoesNotBlockSufficientBeforeChoice': True,
                         'otherIndependentConstraintsPreserved': True,
                         'dynamicReproduction': False,
                         'scopeBoundary': 'The entire after inventory must still exist for old run() dispatch to call analyze; this unchanged missing-artifact boundary is not repaired by r2.'},
          'exactDiffChangedMethods': ['Bundle.__init__', 'Bundle.inventory', 'Bundle.analyze_inventories'],
          'selectionModelAstUnchanged': True, 'otherIndependentChecksAstUnchanged': True,
          'caseCount': 9, 'sourceAnchors': 55, 'fixedSourceSnapshots': 6,
          'actualCliCalls': 11, 'authorExistingCliRecordsRehashed': 8,
          'cliRecorderExitCode': 0, 'bindingAuditExitCode': 0,
          'actualIsolationRuns': 0, 'actualTimingSamples': 0, 'runtimeBranchExercised': False,
          'behavior': 'unverified', 'performanceThreshold': 'unknown', 'performance': 'unverified',
          'candidateBeforeAfterEqual': True, 'candidateModified': False,
          'oldFailurePreserved': True, 'productionWrites': False, 'deviceOperations': False,
          'gitOperations': False, 'networkOperations': False, 'unitTestsRun': False,
          'finalReleaseReview': False, 'productionApplicationApproved': False,
          'ticket04': 'open; not modified', 'evidence': evidence}
write('REVIEW.json', review)
with (HERE / 'RESULT.md').open('x', encoding='utf-8') as stream:
    stream.write('''# 日志隔离 r2 独审结果

审查通过：规范 0、规格 0、工具 0 项发现。固定候选 42 payload / 279655 B；候选 seal 与工具摘要保持主线交接值。旧失败 REVIEW 和原始材料只读保留。

B-SPEC-001 已由静态数据流审查关闭：只有 before 声明完整、捕获命令成功、stdout/stderr 引用/角色/实体有效、各受管普通文件具有匹配完整捕获时，才进入原选卷比较。实体字节由入口、使用及最终摘要复核绑定。缺证保持 missing/unverified；错误角色、实体或摘要仍 Invalid 拒收。after.complete 不能替代 before，也不会阻断足够 before 已可确定的比较。非受管文件缺字节仍保留原 missing。

精确 diff 与独立 AST 核对均只改变三个方法，原选卷模型和其他独立约束保持。F10 旧固定名豁免不套用 F1；容量、哨兵、严格年龄、UTF-8、失败、路径和计时等既有检查保持。一个既有边界仍在：整个 after artifact 缺失时，run() 不调用 analyze；本轮没有扩大修改这一旧行为。

实际完成 11 次只读 CLI：两次固定 seal、help、定义检查、既有 not_run 静态包结构 exit0 / 证据 exit3，以及无效控制元数据 exit2。原始 argv、起止时间、退出码、stdout/stderr 与摘要已保存；作者既有 8 条 CLI 记录亦逐条重核。九类场景无真实隔离运行，计时样本为 0，没有执行新选择分支或动态复现。行为/性能继续未验证，性能阈值 unknown，工单04 open。

未修改候选、生产、既有封存或工单；未做设备、网络、Git、writer、故障注入、单元测试或发行操作。本结论只接收离线工具的精确静态修复，不是生产应用或出包批准。

封存后从 E:/muwindown 以固定 Python 运行本目录 seal_review.py audit --sources --expected-seal-sha256 <SHA256.json实际摘要>，可独立只读重算本审查与显式来源。摘要及实际封存终态见 SEAL-RECEIPT.json。
''')
print(json.dumps({'status': 'passed', 'standardsFindings': 0, 'specFindings': 0,
                  'toolsFindings': 0, 'reviewSha256': sha(HERE / 'REVIEW.json'),
                  'explicitSourceBindings': len(source_rows), 'actualCliCalls': 11,
                  'runtimeRuns': 0, 'runtimeBranchExercised': False}, ensure_ascii=False, indent=2))
