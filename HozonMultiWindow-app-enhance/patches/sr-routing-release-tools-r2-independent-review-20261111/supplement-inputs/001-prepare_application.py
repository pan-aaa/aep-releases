"""Prepare reviewed SR routing changes; preserve production and sealed inputs."""
import difflib
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
MANIFEST = ROOT / 'patches/sr-routing-observation-integration-manifest-20261110'
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import method_delta, outside_methods
from snapshot_log_methods import parse_methods


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def main():
    assert not (HERE / 'PREPARATION.json').exists()
    manifest_bytes = (MANIFEST / 'SHA256.json').read_bytes()
    assert sha(manifest_bytes) == 'ae97740b59b35bc919097eceeeee7b608cdc0d6ec468df09d24abdd8cbd94736'
    for name, row in json.loads(manifest_bytes)['files'].items():
        raw = (MANIFEST / name).read_bytes()
        assert len(raw) == row['bytes'] and sha(raw) == row['sha256'], name
    spec = json.loads((MANIFEST / 'INTEGRATION.json').read_bytes())
    scope = spec['hostScope']
    selected = scope['selectedMethods'] + scope['addedHelpers']
    proposals = []
    # Validate every preimage and candidate before creating proposal files.
    for row in spec['productionFiles']:
        relative = row['productionPath']
        path = ROOT / relative
        before = path.read_bytes() if path.exists() else None
        assert (sha(before) if before is not None else None) == row['beforeSha256'], relative
        assert not row['newPathRequiresAbsent'] or not path.exists(), relative
        candidate = Path(row['candidateArtifact']).read_bytes()
        assert sha(candidate) == row['candidateSha256'] and len(candidate) == row['candidateBytes'], relative
        methods = None
        after = candidate
        if relative.endswith('.smali'):
            signatures = {r['method'] for r in selected if 'target/' + r['file'] == relative}
            assert signatures, relative
            _, old_methods = parse_methods(before)
            _, new_methods = parse_methods(candidate)
            assert {r['signature'] for r in method_delta(before.replace(b'\r\n', b'\n'), candidate.replace(b'\r\n', b'\n'))} == signatures
            assert outside_methods(before) == outside_methods(candidate)
            updated = before.decode('utf-8')
            for signature in sorted(signatures):
                replacement = new_methods[signature]['text']
                if signature in old_methods:
                    original = old_methods[signature]['text']
                    assert updated.count(original) == 1, signature
                    updated = updated.replace(original, replacement, 1)
                else:
                    updated += '\n' + replacement
            after = updated.encode('utf-8')
            methods = method_delta(before, after)
            assert {r['signature'] for r in methods} == signatures
            _, prepared = parse_methods(after)
            assert all(prepared[k]['text'] == r['text'] for k, r in old_methods.items() if k not in signatures)
            assert all(prepared[k]['text'] == new_methods[k]['text'] for k in signatures)
            assert outside_methods(before) == outside_methods(after)
        proposals.append((relative, before, after, methods))
    closure = []
    dex_roots = sorted((ROOT / 'target/decoded').glob('smali*'))
    for row in spec['generatedJavaClosure']['entries']:
        relative = row['productionPath']
        path = ROOT / relative
        before = path.read_bytes() if path.exists() else None
        expected = row.get('beforeSha256')
        assert (sha(before) if before is not None else None) == expected, relative
        suffix = Path(relative).relative_to('target/decoded').parts[1:]
        matches = [str(d / Path(*suffix)) for d in dex_roots if (d / Path(*suffix)).is_file()]
        assert matches == ([] if row['newPathRequiresAbsent'] else [str(path)]), (relative, matches)
        raw = Path(row['candidateArtifact']).read_bytes()
        assert sha(raw) == row['candidateSha256'] and len(raw) == row['candidateBytes'], relative
        closure.append({'path': relative, 'beforeSha256': expected, 'candidateSha256': sha(raw), 'descriptorPathUnique': True})
    rows = []
    for relative, before, after, methods in proposals:
        for prefix, raw in [('before', before), ('proposed', after)]:
            if raw is not None:
                destination = HERE / prefix / relative
                destination.parent.mkdir(parents=True, exist_ok=True)
                with destination.open('xb') as stream:
                    stream.write(raw)
        diff = ''.join(difflib.unified_diff([] if before is None else before.decode('utf-8').splitlines(keepends=True),
                    after.decode('utf-8').splitlines(keepends=True), fromfile='current/' + relative, tofile='proposed/' + relative))
        destination = HERE / 'diffs' / (relative + '.diff')
        destination.parent.mkdir(parents=True, exist_ok=True)
        with destination.open('x', encoding='utf-8', newline='') as stream:
            stream.write(diff)
        rows.append({'target': relative, 'beforeSha256': sha(before) if before is not None else None,
                     'afterSha256': sha(after), 'methods': methods})
    result = {'status': 'prepared-not-applied', 'sourceManifestSha256': sha(manifest_bytes), 'rows': rows,
              'closure': closure, 'directTargets': len(rows), 'hostFiles': 4,
              'hostMethods': sum(len(r['methods'] or []) for r in rows),
              'generatedClosureCount': len(closure), 'productionChanged': False,
              'generatedClassesMustBeRegenerated': True, 'runtimeVerified': False, 'srRecoveryProven': False}
    with (HERE / 'PREPARATION.json').open('x', encoding='utf-8') as stream:
        json.dump(result, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps({k: v for k, v in result.items() if k not in ('rows', 'closure')}, ensure_ascii=False))


if __name__ == '__main__':
    main()
