"""Read-only real-corpus old/candidate comparison; writes evidence only in this directory."""
import ast
import hashlib
import json
import re
import sys
import zipfile
from datetime import datetime
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
FAILURE = ROOT / 'patches/v219-sr-routing-diagnostics-release-20261111'
AUDIT = ROOT / '.work/release-20261111T022726137'
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from aep_runtime import canonical_smali
from release_contract import outside_methods, load_normalizer
from snapshot_log_methods import parse_methods


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(block)
    return h.hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8') as output:
        json.dump(value, output, ensure_ascii=False, indent=2)
        output.write('\n')


assert Path.cwd().resolve() == ROOT and not sys.flags.optimize
started = datetime.now().astimezone().isoformat(timespec='milliseconds')
manifest_path = FAILURE / 'FAILED-SHA256.json'
assert sha(manifest_path) == 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'
sealed = read(manifest_path)['files']
consumed = {}


def sealed_bytes(path):
    raw = path.read_bytes()
    relative = path.relative_to(ROOT).as_posix()
    assert sealed[relative] == dict(sha256=digest(raw), sizeBytes=len(raw)), relative
    consumed[relative] = sealed[relative]
    return raw


frozen = json.loads(sealed_bytes(FAILURE / 'FREEZE.snapshot.json'))
previous_sweep = json.loads(sealed_bytes(FAILURE / 'ALL-REVIEWED-METHODS.json'))
analysis = json.loads(sealed_bytes(FAILURE / 'FAILURE-ANALYSIS.json'))
base_raw = (HERE / 'before/metadata/build-baseline.json').read_bytes()
assert digest(base_raw) == frozen['inputs']['metadata/build-baseline.json']
baseline = json.loads(base_raw)
for relative in ('scripts/release_contract.py', 'scripts/snapshot_log_methods.py'):
    assert sha(ROOT / relative) == frozen['inputs'][relative]
assert sha(ROOT / '.tools/app-enhance/scripts/aep_runtime.py') == sha(FAILURE / 'tool-snapshots/.tools/app-enhance/scripts/aep_runtime.py')


def normalizer(path):
    namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                     _historical_normalized=load_normalizer(baseline, canonical_smali))
    wanted = {'_const4_literal', '_const16_literal'}
    nodes = []
    for node in ast.parse(path.read_bytes()).body:
        if isinstance(node, ast.FunctionDef) and node.name in ('canonical_class', 'normalized'):
            nodes.append(node)
        elif isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id in wanted for t in node.targets):
            nodes.append(node)
    assert len(nodes) == (4 if 'candidate/' in path.as_posix() else 3)
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), namespace)
    return namespace


old = normalizer(HERE / 'before/scripts/verify_release.py')
new = normalizer(HERE / 'candidate/scripts/verify_release.py')
row_re = re.compile(r'^(const/16 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')
other_changes = 0
transformed_rows = []
all_methods = []
classes = []
old_mismatches, new_mismatches, closed_pairs = [], [], []
artifact_rows = json.loads(sealed_bytes(AUDIT / 'build-result.json'))['artifacts']
artifacts_before = {}
for row in artifact_rows:
    path = Path(row['path'])
    assert sha(path) == row['sha256'] and path.stat().st_size == row['size']
    assert sealed[path.relative_to(ROOT).as_posix()] == dict(sha256=row['sha256'], sizeBytes=row['size'])
    artifacts_before[path.relative_to(ROOT).as_posix()] = dict(sha256=row['sha256'], sizeBytes=row['size'])
record_path = ROOT / 'out/multiwindow-05.33.33-20261111-022802529.json'
record = json.loads(sealed_bytes(record_path))
with zipfile.ZipFile(ROOT / 'out' / record['apk']) as archive:
    for row in record['runtime']['dex']:
        path = AUDIT / 'final-extracted' / row['dex']
        raw = sealed_bytes(path)
        assert archive.read(row['dex']) == raw and digest(raw) == row['sha256']

for class_row in previous_sweep['classes']:
    source = ROOT / class_row['source']
    final = ROOT / class_row['final']
    source_raw, final_raw = sealed_bytes(source), sealed_bytes(final)
    assert digest(source_raw) == class_row['sourceSha256'] and digest(final_raw) == class_row['finalSha256']
    owner, left = parse_methods(source_raw)
    other, right = parse_methods(final_raw)
    assert owner == other == class_row['owner'] and left.keys() == right.keys()
    copies = {}
    for side, path, raw in [('source', source, source_raw), ('final', final, final_raw)]:
        destination = HERE / 'frozen-inputs' / side / (owner[1:-1] + '.smali')
        destination.parent.mkdir(parents=True, exist_ok=True)
        if destination.exists():
            assert destination.read_bytes() == raw, 'Preserve existing identical corpus snapshot'
        else:
            with destination.open('xb') as output:
                output.write(raw)
        copies[side] = dict(path=destination.relative_to(ROOT).as_posix(), sha256=digest(raw), sizeBytes=len(raw),
                            sealedOriginal=path.relative_to(ROOT).as_posix())
    before_c = old['canonical_class'](source_raw, old['normalized'], canonical_smali)
    after_c = new['canonical_class'](source_raw, new['normalized'], canonical_smali)
    final_before_c = old['canonical_class'](final_raw, old['normalized'], canonical_smali)
    final_after_c = new['canonical_class'](final_raw, new['normalized'], canonical_smali)
    assert before_c[1] == after_c[1] == final_before_c[1] == final_after_c[1]
    for signature in left:
        outputs = {}
        for side, raw_method in [('source', left[signature]['text']), ('final', right[signature]['text'])]:
            before, padding_before = old['normalized'](raw_method, signature)
            after, padding_after = new['normalized'](raw_method, signature)
            assert padding_before == padding_after
            a, b = before.splitlines(), after.splitlines()
            assert len(a) == len(b)
            for index, (x, y) in enumerate(zip(a, b)):
                if x == y:
                    continue
                matched, updated = row_re.fullmatch(x), row_re.fullmatch(y)
                if not (matched and updated and matched[1] == updated[1]):
                    other_changes += 1
                    raise AssertionError(('Non-const16 normalized row changed', owner, signature, x, y))
                value = int(matched[2], 16 if '0x' in matched[2] else 10)
                assert -32768 <= value <= 32767 and y == matched[1] + str(value)
                transformed_rows.append(dict(owner=owner, signature=signature, side=side, row=index,
                                             before=x, after=y, signed16Value=value))
            outputs[side] = dict(before=before, after=after)
        original_equal = outputs['source']['before'] == outputs['final']['before']
        proposed_equal = outputs['source']['after'] == outputs['final']['after']
        if not original_equal:
            old_mismatches.append(dict(owner=owner, signature=signature))
            source_rows, final_rows = outputs['source']['before'].splitlines(), outputs['final']['before'].splitlines()
            assert len(source_rows) == len(final_rows)
            for x, y in zip(source_rows, final_rows):
                if x != y:
                    a, b = row_re.fullmatch(x), row_re.fullmatch(y)
                    assert a and b and a[1] == b[1]
                    av = int(a[2], 16 if '0x' in a[2] else 10)
                    bv = int(b[2], 16 if '0x' in b[2] else 10)
                    assert av == bv and -32768 <= av <= 32767
                    closed_pairs.append(dict(owner=owner, signature=signature, source=x, final=y, signed16Value=av))
        if not proposed_equal:
            new_mismatches.append(dict(owner=owner, signature=signature))
        all_methods.append(dict(owner=owner, signature=signature, originalEqual=original_equal, candidateEqual=proposed_equal,
            sourceBeforeSha256=digest(outputs['source']['before'].encode()), sourceAfterSha256=digest(outputs['source']['after'].encode()),
            finalBeforeSha256=digest(outputs['final']['before'].encode()), finalAfterSha256=digest(outputs['final']['after'].encode())))
    assert after_c == final_after_c
    classes.append(dict(owner=owner, methods=len(left), metadataFieldsAndMethodSetsUnchanged=True, candidateWholeClassEqual=True,
                        inputs=copies))
assert len(classes) == 184 and len(all_methods) == 1631 and len(old_mismatches) == 5 and len(closed_pairs) == 18
assert old_mismatches == [dict(owner=r['owner'], signature=r['signature']) for r in previous_sweep['methodDifferences']]
assert not new_mismatches and not other_changes
for relative, row in consumed.items():
    path = ROOT / relative
    assert path.stat().st_size == row['sizeBytes'] and sha(path) == row['sha256'], ('Read evidence drift', relative)
for relative, row in artifacts_before.items():
    assert sha(ROOT / relative) == row['sha256'] and (ROOT / relative).stat().st_size == row['sizeBytes']
report = dict(status='passed', startedAt=started, endedAt=datetime.now().astimezone().isoformat(timespec='milliseconds'),
    classes=len(classes), methods=len(all_methods), originalMismatchingMethods=len(old_mismatches),
    candidateMismatchingMethods=len(new_mismatches), closedLiteralPairs=len(closed_pairs),
    otherNormalizedLinesChanged=other_changes, transformedRealConst16Rows=len(transformed_rows),
    matchingMethodsRemainMatching=1626, methodSetsAndClassMetadataUnchanged=True,
    baselineFileSha256=digest(base_raw), historicalNormalizedSourceSha256=digest(baseline['normalizedSource'].encode()),
    originalVerifierSha256=sha(HERE / 'before/scripts/verify_release.py'), candidateVerifierSha256=sha(HERE / 'candidate/scripts/verify_release.py'),
    originalMismatches=old_mismatches, closedPairs=closed_pairs, transformedRows=transformed_rows,
    classResults=classes, methodResults=all_methods, artifactsBeforeAndAfter=artifacts_before,
    originalFailureManifestSha256=sha(manifest_path), consumedSealedEvidence=consumed,
    unitTestsAddedOrRun=False, fullFinalVerifierRun=False, compilerRun=False, decoderRun=False,
    productionEdits=False, originalAuditWrites=False, candidateApplied=False, releaseAccepted=False,
    scope='Actual frozen 184 classes / 1631 methods only. Both old and candidate normalizers are extracted definitions, never the verifier module entry. Real-row changes are exactly signed16 const/16 spelling; malformed/out-of-range rejection is enforced in candidate source and reviewed structurally, without synthetic unit cases. Full OEM/archive/native/identity/AEP/closure and V218 acceptance are not executed here.')
save('FROZEN-METHOD-COMPARISON.json', report)
print(json.dumps({k:report[k] for k in ('status', 'classes', 'methods', 'originalMismatchingMethods',
    'candidateMismatchingMethods', 'closedLiteralPairs', 'otherNormalizedLinesChanged', 'transformedRealConst16Rows', 'releaseAccepted')},
    ensure_ascii=False, indent=2), flush=True)
