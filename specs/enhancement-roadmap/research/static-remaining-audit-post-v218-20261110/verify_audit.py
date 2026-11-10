"""Verify this report's data references; seal only this research directory."""
from __future__ import annotations

import argparse
import hashlib
import json
import re
from datetime import datetime, timezone
from pathlib import Path

OUT = Path(__file__).resolve().parent
ROOT = Path('E:/muwindown').resolve()


def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write(name: str, data: object) -> None:
    (OUT / name).write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', 'utf-8')


def validate() -> dict:
    failures = []
    live_control_updates = []
    checked = 0
    manifest = json.loads((OUT / 'SOURCE-MANIFEST.json').read_text('utf-8'))
    references = json.loads((OUT / 'REFERENCES.json').read_text('utf-8'))
    by_path = {item['path']: item for item in manifest['sources']}
    for item in manifest['sources']:
        for record in [item] + item.get('previousSnapshots', []):
            snapshot = OUT / record['snapshot']
            checked += 1
            if not snapshot.is_file() or sha(snapshot) != record['sha256']:
                failures.append('Snapshot changed: ' + record['snapshot'])
        source = ROOT / item['path']
        checked += 1
        if not source.is_file() or sha(source) != item['sha256']:
            if item['path'] in {
                'specs/enhancement-roadmap/map.md',
                'specs/enhancement-roadmap/research/25-dispatch-ownership-20261110.md',
            }:
                live_control_updates.append({'path': item['path'], 'capturedSha256': item['sha256'],
                                             'currentSha256': sha(source) if source.is_file() else None})
            else:
                failures.append('Current source drifted: ' + item['path'])
    for key, item in references.items():
        checked += 1
        if item != by_path.get(item['path']):
            failures.append('Reference differs from manifest: ' + key)
    report = (OUT / 'REPORT.md').read_text('utf-8')
    anchors = []
    for match in re.finditer(r'\b([A-Z][A-Z0-9]*):L(\d+)(?:[–-](\d+))?', report):
        key, start, end = match.groups()
        start, end = int(start), int(end or start)
        checked += 1
        if key not in references or not 1 <= start <= end <= references[key]['lines']:
            failures.append('Invalid line reference: ' + match.group(0))
        anchors.append(match.group(0))
    rows = re.findall(r'^\| (\d{2}) ', report, flags=re.MULTILINE)
    checked += 1
    if rows != [f'{i:02}' for i in range(1, 15)]:
        failures.append('Report must contain all fourteen ordered domains exactly once')
    decision = json.loads((OUT / 'DECISION.json').read_text('utf-8'))
    checked += 1
    if decision['newStaticProductPatchConfirmedReady'] or decision['overallRoadmapComplete']:
        failures.append('Decision does not match reported limited conclusion')
    compare = json.loads((OUT / 'OWNERSHIP-CURRENT-SOURCE-COMPARISON.json').read_text('utf-8'))
    checked += 1
    if (compare['selectedClassCount'], compare['methodCount'], compare['equalCount'], compare['changedCount']) != (7, 43, 41, 2):
        failures.append('Ownership comparison count mismatch')
    loggers = json.loads((OUT / 'LOGGER-CURRENT-COMPARISON.json').read_text('utf-8'))
    checked += 1
    if len(loggers['files']) != 2 or not all(item['equal'] for item in loggers['files']):
        failures.append('Logger comparison mismatch')
    extract = json.loads((OUT / 'V218-RECEIPT-EXTRACT.json').read_text('utf-8'))
    checked += 1
    if sha(ROOT / extract['source']) != extract['sourceSha256']:
        failures.append('V218 extracted receipt changed')
    for path in OUT.rglob('*.json'):
        checked += 1
        try:
            json.loads(path.read_text('utf-8-sig'))
        except (ValueError, UnicodeError) as exc:
            failures.append(f'JSON invalid: {path.relative_to(OUT)}: {exc}')
    return {'status': 'passed' if not failures else 'failed',
            'checkedAtUtc': datetime.now(timezone.utc).isoformat(),
            'checks': checked, 'capturedSources': len(manifest['sources']),
            'historicControlSnapshots': sum(len(item.get('previousSnapshots', [])) for item in manifest['sources']),
            'referenceIds': len(references), 'lineReferences': len(anchors), 'domains': rows,
            'failures': failures, 'liveControlPlaneChangesAfterSnapshot': live_control_updates,
            'scope': 'Explicit selected source/snapshot hashes, JSON parse, line bounds, fourteen-domain presence, selected comparison counts and V218 receipt digest only. Later map/dispatch changes are reported separately; other source drift fails.',
            'semanticIndependentReview': False, 'runtimeOrBuildVerification': False}


def seal() -> None:
    payload = []
    excluded = {'SEAL.json', 'SEAL-RECEIPT.json'}
    for path in sorted(OUT.rglob('*')):
        if path.is_file() and path.relative_to(OUT).as_posix() not in excluded:
            payload.append({'path': path.relative_to(OUT).as_posix(), 'bytes': path.stat().st_size,
                            'sha256': sha(path)})
    write('SEAL.json', {'scope': 'Explicit exact file set of this new audit directory only', 'files': payload})
    write('SEAL-RECEIPT.json', {'status': 'sealed', 'sealSha256': sha(OUT / 'SEAL.json'),
        'payloadFiles': len(payload), 'payloadBytes': sum(item['bytes'] for item in payload),
        'reportSha256': sha(OUT / 'REPORT.md'), 'decisionSha256': sha(OUT / 'DECISION.json'),
        'verificationSha256': sha(OUT / 'VERIFY.json'), 'verifyStatus': 'passed'})


def verify_seal(expected_seal: str | None) -> None:
    seal_path = OUT / 'SEAL.json'
    receipt = json.loads((OUT / 'SEAL-RECEIPT.json').read_text('utf-8'))
    manifest = json.loads(seal_path.read_text('utf-8'))
    failures = []
    if expected_seal is not None and sha(seal_path) != expected_seal:
        failures.append('Seal differs from independently supplied expected digest')
    if sha(seal_path) != receipt['sealSha256']:
        failures.append('Seal manifest digest mismatch')
    expected = {item['path'] for item in manifest['files']}
    actual = {path.relative_to(OUT).as_posix() for path in OUT.rglob('*') if path.is_file()}
    actual -= {'SEAL.json', 'SEAL-RECEIPT.json'}
    if expected != actual:
        failures.append('Unexpected/missing payload set: ' + str(sorted(expected ^ actual)))
    for item in manifest['files']:
        path = OUT / item['path']
        if not path.is_file() or path.stat().st_size != item['bytes'] or sha(path) != item['sha256']:
            failures.append('Payload mismatch: ' + item['path'])
    fresh = validate()
    failures.extend(fresh['failures'])
    print(json.dumps({'status': 'passed' if not failures else 'failed',
        'sealSha256': sha(seal_path), 'payloadFiles': len(expected),
        'payloadBytes': receipt['payloadBytes'], 'freshReadOnlyChecks': fresh['checks'],
        'capturedSources': fresh['capturedSources'], 'liveControlPlaneChangesAfterSnapshot': fresh['liveControlPlaneChangesAfterSnapshot'],
        'failures': failures}, ensure_ascii=False, indent=2))
    raise SystemExit(bool(failures))


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument('mode', choices=['check', 'seal', 'audit'])
    parser.add_argument('--expected-seal')
    args = parser.parse_args()
    if args.mode == 'audit':
        verify_seal(args.expected_seal)
        return
    result = validate()
    write('VERIFY.json', result)
    print(json.dumps(result, ensure_ascii=False, indent=2))
    if result['failures']:
        raise SystemExit(1)
    if args.mode == 'seal':
        seal()


if __name__ == '__main__':
    main()
