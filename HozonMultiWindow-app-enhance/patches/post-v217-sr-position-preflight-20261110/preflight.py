"""Read current integration preimages only; do not apply or approve the candidate."""
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parent.parent
CANDIDATE = PROJECT / 'patches/sr-position-observer-candidate-20261110-r2'
EXPECTED = '89874752c40ea956f61d54ca9a0261220d6fbe37b777d382efcf7b9655dece42'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    assert digest(CANDIDATE / 'SHA256.json') == EXPECTED, 'candidate seal differs'
    inputs = json.loads((CANDIDATE / 'INPUTS.json').read_text(encoding='utf-8'))
    sources = []
    for row in inputs['files']:
        path = Path(row['source'])
        actual = digest(path)
        sources.append({'path': str(path), 'expectedSha256': row['sha256'],
                        'actualSha256': actual, 'matches': actual == row['sha256']})
    integration = json.loads((CANDIDATE / 'INTEGRATION.json').read_text(encoding='utf-8'))
    hosts = []
    for row in integration['hosts']:
        path = PROJECT / 'target/decoded' / row['path']
        actual = digest(path)
        hosts.append({'path': str(path), 'expectedSha256': row['sourceSha256'],
                      'actualSha256': actual, 'matches': actual == row['sourceSha256']})
    new_paths = [PROJECT / 'target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java',
                 PROJECT / 'scripts/offline_sr_position_export.py',
                 PROJECT / 'scripts/_sr_position_io.py']
    new_paths += [PROJECT / row['target'] for row in integration['generatedClasses']
                  if '/sr/util/SrSurfacePositionDiagnostics' in row['target']
                  or 'TurnDiagnostics$SrPositionEntry' in row['target']]
    absent = [{'path': str(path), 'absent': not path.exists()} for path in new_paths]
    passed = all(row['matches'] for row in sources + hosts) and all(row['absent'] for row in absent)
    result = {'status': 'passed-preimages-only' if passed else 'preimage-conflict',
              'candidateSealSha256': EXPECTED, 'sources': sources, 'hosts': hosts,
              'newPaths': absent, 'independentReview': 'pending',
              'productionApplicationApproved': False, 'productionChanged': False,
              'runtimeVerified': False, 'srRecoveryProven': False}
    destination = HERE / 'CURRENT-PREIMAGES.json'
    assert not destination.exists(), 'preserve the previous preflight observation'
    destination.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(json.dumps({'status': result['status'], 'sourceCount': len(sources),
                      'hostCount': len(hosts), 'absentPaths': len(absent),
                      'productionChanged': False}, ensure_ascii=False))
    return 0 if passed else 1


if __name__ == '__main__':
    raise SystemExit(main())
