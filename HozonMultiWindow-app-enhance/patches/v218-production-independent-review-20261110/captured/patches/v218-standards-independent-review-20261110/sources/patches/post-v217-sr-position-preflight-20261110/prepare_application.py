"""Prepare method-scoped integration evidence without changing production."""
import difflib
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parent.parent
CANDIDATE = PROJECT / 'patches/sr-position-observer-candidate-20261110-r2'
sys.dont_write_bytecode = True
sys.path.insert(0, str(PROJECT / 'scripts'))
from release_contract import method_delta, outside_methods
from snapshot_log_methods import parse_methods


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def main():
    assert not (HERE / 'APPLICATION-PREFLIGHT.json').exists()
    assert sha((CANDIDATE / 'SHA256.json').read_bytes()) == '89874752c40ea956f61d54ca9a0261220d6fbe37b777d382efcf7b9655dece42'
    integration = json.loads((CANDIDATE / 'INTEGRATION.json').read_bytes())
    proposals = []
    for host in integration['hosts']:
        rel = 'target/decoded/' + host['path']
        before = (PROJECT / rel).read_bytes()
        after = (CANDIDATE / 'candidate' / rel).read_bytes()
        assert sha(before) == host['sourceSha256']
        assert sha(after) == host['candidateSha256']
        # Candidate construction normalized host line endings. Restore untouched
        # production methods byte-for-byte instead of applying that file rewrite.
        normalized = method_delta(before.replace(b'\r\n', b'\n'), after.replace(b'\r\n', b'\n'))
        assert {item['signature'] for item in normalized} == set(host['methods'])
        assert outside_methods(before) == outside_methods(after), rel
        _, old_methods = parse_methods(before)
        _, new_methods = parse_methods(after)
        updated = before.decode('utf-8')
        for signature in host['methods']:
            replacement = new_methods[signature]['text']
            if signature in old_methods:
                original = old_methods[signature]['text']
                assert updated.count(original) == 1, signature
                updated = updated.replace(original, replacement, 1)
            else:
                updated += '\n' + replacement
        proposed = updated.encode('utf-8')
        methods = method_delta(before, proposed)
        assert {item['signature'] for item in methods} == set(host['methods'])
        _, proposed_methods = parse_methods(proposed)
        assert all(row['text'] == proposed_methods[signature]['text']
                   for signature, row in old_methods.items() if signature not in host['methods'])
        assert all(proposed_methods[signature]['text'] == new_methods[signature]['text']
                   for signature in host['methods'])
        assert outside_methods(before) == outside_methods(proposed), rel
        proposals.append((rel, before, proposed, methods))
    for rel in ['target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java',
                'target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java',
                'scripts/offline_sr_position_export.py', 'scripts/_sr_position_io.py']:
        path = PROJECT / rel
        before = path.read_bytes() if path.exists() else None
        after = (CANDIDATE / 'candidate' / rel).read_bytes()
        assert before != after, rel
        proposals.append((rel, before, after, None))
    rows = []
    for rel, before, after, methods in proposals:
        proposal = HERE / 'proposed' / rel
        proposal.parent.mkdir(parents=True, exist_ok=True)
        with proposal.open('xb') as stream:
            stream.write(after)
        if before is not None:
            destination = HERE / 'before' / rel
            destination.parent.mkdir(parents=True, exist_ok=True)
            with destination.open('xb') as stream:
                stream.write(before)
        diff = ''.join(difflib.unified_diff(
            [] if before is None else before.decode('utf-8').splitlines(keepends=True),
            after.decode('utf-8').splitlines(keepends=True), fromfile='current/' + rel,
            tofile='candidate/' + rel))
        destination = HERE / 'diffs' / (rel + '.diff')
        destination.parent.mkdir(parents=True, exist_ok=True)
        with destination.open('x', encoding='utf-8', newline='') as stream:
            stream.write(diff)
        row = {'target': rel, 'candidate': (CANDIDATE / 'candidate' / rel).relative_to(PROJECT).as_posix(),
               'proposedPath': proposal.relative_to(PROJECT).as_posix(),
               'beforeSha256': sha(before) if before is not None else None,
               'afterSha256': sha(after), 'methods': methods}
        rows.append(row)
    result = {'status': 'prepared-only-awaiting-independent-review', 'rows': rows,
              'hostFiles': 5, 'directTargets': len(rows), 'generatedClassesMustBeRegenerated': True,
              'productionChanged': False, 'applicationApproved': False, 'runtimeVerified': False,
              'srRecoveryProven': False}
    with (HERE / 'APPLICATION-PREFLIGHT.json').open('x', encoding='utf-8') as stream:
        json.dump(result, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps({'status': result['status'], 'directTargets': len(rows), 'hosts': 5,
                      'hostMethods': sum(len(r['methods'] or []) for r in rows),
                      'productionChanged': False}))


if __name__ == '__main__':
    main()
