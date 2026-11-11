"""Create candidate-only verifier copies from exact frozen production bytes."""
import ast
import difflib
import hashlib
import json
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
FAILURE = ROOT / 'patches/v219-sr-routing-diagnostics-release-20261111'


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def save(relative, raw):
    path = HERE / relative
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as output:
        output.write(raw)


assert Path.cwd().resolve() == ROOT
frozen_raw = (FAILURE / 'FREEZE.snapshot.json').read_bytes()
assert sha(frozen_raw) == 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'
frozen = json.loads(frozen_raw)
manifest_raw = (FAILURE / 'FAILED-SHA256.json').read_bytes()
assert sha(manifest_raw) == 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'
failure_manifest = json.loads(manifest_raw)['files']
before, after, sources = {}, {}, {}
for relative in ('scripts/verify_release.py', 'scripts/reverify_release.py'):
    raw = (ROOT / relative).read_bytes()
    assert sha(raw) == frozen['inputs'][relative]
    snapshot = FAILURE / 'source-snapshots' / relative
    assert snapshot.read_bytes() == raw
    save('before/' + relative, raw)
    before[relative] = raw
baseline = (ROOT / 'metadata/build-baseline.json').read_bytes()
assert sha(baseline) == frozen['inputs']['metadata/build-baseline.json']
save('before/metadata/build-baseline.json', baseline)
for relative in ('scripts/build_release.py', 'scripts/release_contract.py', 'scripts/snapshot_log_methods.py'):
    raw = (ROOT / relative).read_bytes()
    assert sha(raw) == frozen['inputs'][relative]
    save('before/' + relative, raw)
for relative in ('FREEZE.snapshot.json', 'FAILED-SEAL.json', 'FAILED-RELEASE-RECEIPT.json',
                 'FAILURE-ANALYSIS.json', 'ALL-REVIEWED-METHODS.json', 'ALL-CODE-ITEM-COMPARISON.json'):
    path = FAILURE / relative
    raw = path.read_bytes()
    if relative not in ('FAILED-SEAL.json',):
        row = failure_manifest[path.relative_to(ROOT).as_posix()]
        assert row == dict(sha256=sha(raw), sizeBytes=len(raw))
    save('provenance/' + relative, raw)
    sources[path.relative_to(ROOT).as_posix()] = dict(sha256=sha(raw), sizeBytes=len(raw))

relative = 'scripts/verify_release.py'
text = before[relative].decode('utf-8')
newline = '\r\n' if '\r\n' in text else '\n'
lines = text.replace('\r\n', '\n')
needle = "_const4_literal = re.compile(r'^(const/4 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')"
assert lines.count(needle) == 1
lines = lines.replace(needle, needle + "\n_const16_literal = re.compile(r'^(const/16 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')")
needle = '            line = matched[1] + str(value)\n        rows.append(line)'
replacement = '''            line = matched[1] + str(value)
        elif line == 'const/16' or line.startswith('const/16 '):
            matched = _const16_literal.fullmatch(line)
            if not matched:
                raise ValueError('Invalid const/16 literal form: ' + signature)
            literal = matched[2]
            value = int(literal, 16 if '0x' in literal else 10)
            if not -32768 <= value <= 32767:
                raise ValueError('const/16 literal outside signed 16-bit range: ' + signature)
            line = matched[1] + str(value)
        rows.append(line)'''
assert lines.count(needle) == 1
after[relative] = lines.replace(needle, replacement).replace('\n', newline).encode('utf-8')

relative = 'scripts/reverify_release.py'
text = before[relative].decode('utf-8')
newline = '\r\n' if '\r\n' in text else '\n'
lines = text.replace('\r\n', '\n')
needle = "    receipt = read_json(freeze_path)\n"
replacement = needle + "    if freeze_path == ROOT / 'patches/verify-const16-v219-20261111/FREEZE.json':\n        return validate_v219(old_audit, freeze_path, plan_path, config, receipt)\n"
assert lines.count(needle) == 1
lines = lines.replace(needle, replacement)
fragment = (HERE / 'validate_v219.fragment.py').read_text(encoding='utf-8').rstrip() + '\n\n\n'
needle = 'def run(old_audit_value, freeze_value, plan_path):'
assert lines.count(needle) == 1
after[relative] = lines.replace(needle, fragment + needle).replace('\n', newline).encode('utf-8')

changes = {}
for relative, raw in after.items():
    ast.parse(raw)
    save('candidate/' + relative, raw)
    diff = ''.join(difflib.unified_diff(before[relative].decode('utf-8').splitlines(keepends=True),
        raw.decode('utf-8').splitlines(keepends=True), fromfile='before/' + relative, tofile='candidate/' + relative))
    save('diffs/' + Path(relative).name + '.diff', diff.encode('utf-8'))
    changes[relative] = dict(beforeSha256=sha(before[relative]), afterSha256=sha(raw))
contract = dict(schemaVersion=1, scope='verification-only-candidate', revision='V2.0.19', releaseAccepted=False,
    changes=changes, candidateApplied=False, fullFinalVerifierRun=False, sameArtifactContinuationRun=False,
    historicalBaselineSha256=sha(baseline), originalFailureManifestSha256=sha(manifest_raw),
    baseFreezeSha256=sha(frozen_raw), buildId='multiwindow-05.33.33-20261111-022802529',
    actualToolChain=['scripts/build_release.py', 'scripts/reverify_release.py:run', 'scripts/verify_release.py'],
    missingNamedTool='verify_release_tools.py is absent; actual continuation tool is reverify_release.py',
    futureFreezePath='patches/verify-const16-v219-20261111/FREEZE.json',
    allowedProductionChanges=list(changes), unitTestsAddedOrRun=False)
save('CANDIDATE.json', (json.dumps(contract, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
save('INITIAL-SOURCE-PINS.json', (json.dumps(dict(external=sources, changes=changes,
    originalFailureManifest=dict(path=(FAILURE / 'FAILED-SHA256.json').relative_to(ROOT).as_posix(),
                                 sha256=sha(manifest_raw))), ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
print(json.dumps(dict(status='candidate-copies-created', changes=changes, productionWrites=False), ensure_ascii=False, indent=2), flush=True)
