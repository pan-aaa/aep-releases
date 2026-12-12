"""Read-only verification of this finite roadmap audit and its captured inputs."""
from pathlib import Path
import hashlib
import json
import re
import sys

BASE = Path(__file__).resolve().parent
ROOT = Path('E:/muwindown').resolve()


def digest(data):
    return hashlib.sha256(data).hexdigest()


def main():
    manifest_bytes = (BASE / 'INPUTS.json').read_bytes()
    manifest = json.loads(manifest_bytes)
    report_bytes = (BASE / 'REPORT.md').read_bytes()
    report = report_bytes.decode('utf-8-sig')
    errors = []
    drift = []
    inputs = {}
    for item in manifest['files']:
        rel = item['sourceRelativePath']
        snapshot = (BASE / item['snapshotRelativePath']).resolve()
        if not snapshot.is_relative_to(BASE / 'inputs'):
            errors.append(f'snapshot_outside_inputs:{rel}')
            continue
        data = snapshot.read_bytes()
        if digest(data) != item['sha256'] or len(data) != item['bytes']:
            errors.append(f'snapshot_integrity:{rel}')
        lines = data.decode('utf-8-sig').splitlines()
        if len(lines) != item['lineCount']:
            errors.append(f'line_count:{rel}')
        inputs[rel] = lines
        source = ROOT / rel
        if not source.is_file() or digest(source.read_bytes()) != item['sha256']:
            drift.append(rel)

    tickets = sorted(p for p in inputs if re.fullmatch(
        r'specs/enhancement-roadmap/tickets/\d\d-[^/]+\.md', p))
    expected_ids = [f'{i:02d}' for i in range(1, 15)]
    actual_ids = [Path(p).name[:2] for p in tickets]
    matrix_ids = re.findall(r'^\| (\d\d) ', report, re.MULTILINE)
    if actual_ids != expected_ids:
        errors.append(f'ticket_inputs:{actual_ids}')
    if matrix_ids != expected_ids:
        errors.append(f'matrix_coverage:{matrix_ids}')
    for required in ['specs/enhancement-roadmap/map.md',
                     'specs/enhancement-roadmap/spec.md']:
        if required not in inputs:
            errors.append(f'missing_required:{required}')

    checked_references = []
    for path_text, line_text in re.findall(
            r'\]\((E:/muwindown/[^)\n]+):(\d+)\)', report):
        source = Path(path_text).resolve()
        if not source.is_relative_to(ROOT):
            errors.append(f'reference_outside_root:{path_text}')
            continue
        rel = source.relative_to(ROOT).as_posix()
        line = int(line_text)
        if rel not in inputs:
            errors.append(f'uncaptured_reference:{rel}')
        elif not 1 <= line <= len(inputs[rel]):
            errors.append(f'invalid_line:{rel}:{line}')
        elif not inputs[rel][line - 1].strip():
            errors.append(f'empty_anchor:{rel}:{line}')
        checked_references.append({'sourceRelativePath': rel, 'line': line})

    categories = ['已实际落地主线', '已封存已审待合入',
                  '已有明确方案可静态实施但未派单',
                  '真实契约/实车证据阻塞', '用户仅研究不授权实施']
    for category in categories:
        if category not in report:
            errors.append(f'missing_category:{category}')
    suggestions = re.findall(r'\*\*建议下一工单 ([A-Z])：', report)
    if suggestions != ['A', 'B']:
        errors.append(f'suggestions:{suggestions}')

    statuses = {}
    for path in tickets:
        matches = [s for s in inputs[path] if s.startswith('Status: ')]
        statuses[Path(path).name[:2]] = matches[0].removeprefix('Status: ') if matches else None
    result = {
        'status': 'passed-snapshot-integrity-and-coverage' if not errors else 'failed',
        'verificationScope': 'Audit deliverable only; no candidate, build, runtime, or product verification.',
        'capturedAt': manifest['capturedAt'],
        'inputManifestSha256': digest(manifest_bytes),
        'reportSha256': digest(report_bytes),
        'capturedFiles': len(inputs),
        'capturedBytes': sum(item['bytes'] for item in manifest['files']),
        'requiredTicketCount': 14,
        'matrixTicketCount': len(matrix_ids),
        'ticketStatusesAtSnapshot': statuses,
        'categoryCount': len(categories),
        'suggestedTicketIds': suggestions,
        'checkedReferenceCount': len(checked_references),
        'checkedReferences': checked_references,
        'liveSourceDriftSinceCapture': drift,
        'errors': errors,
        'productConclusionsManuallyReviewed': True,
        'sourceSealPayloadsReaudited': False,
        'compilations': 0,
        'builds': 0,
        'deviceOperations': 0,
        'networkDownloads': 0,
        'gitOperations': 0,
        'productionWrites': False,
        'unitTestsRun': 0,
        'newChats': 0,
        'newAgents': 0,
    }
    destination = BASE / 'VERIFICATION.json'
    destination.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(json.dumps({key: result[key] for key in [
        'status', 'capturedAt', 'capturedFiles', 'capturedBytes',
        'requiredTicketCount', 'matrixTicketCount', 'categoryCount',
        'suggestedTicketIds', 'checkedReferenceCount',
        'liveSourceDriftSinceCapture', 'errors', 'reportSha256']}, ensure_ascii=False, indent=2))
    return 1 if errors else 0


if __name__ == '__main__':
    sys.exit(main())
