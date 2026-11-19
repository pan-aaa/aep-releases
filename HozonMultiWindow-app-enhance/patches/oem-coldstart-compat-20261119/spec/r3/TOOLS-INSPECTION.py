"""Hash and statically inspect root's four formal tools; never execute them."""
from pathlib import Path
import ast, hashlib, json

P = Path(__file__).resolve().parent
R = P.parents[3]
T = R / 'patches/oem-coldstart-compat-mainline-20261120'
A = R / 'patches/oem-coldstart-compat-20261119/author-r3'
pins = {}
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def read(path): return json.loads(path.read_bytes())
def pin(path, expected=None):
    path = path if isinstance(path, Path) else R / path
    row = dict(path=path.relative_to(R).as_posix(), sha256=sha(path), bytes=path.stat().st_size)
    if expected is not None: assert row['sha256'] == expected, row['path']
    if row['path'] in pins: assert pins[row['path']] == row
    pins[row['path']] = row
    return row
def save(name, value):
    path = P / name
    assert not path.exists()
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

expected = dict(
    integrate='11980606d85a84a53ff0f1c4ebdeb2fe69224eb7472d79f31fcdb028dad8b383',
    prepare_validation='2884e39a8a73dd29a9bc810e43be6938ca7d39b48f0e28ebaacbbbab70618ab1',
    prepare_commit='0cf944d4b72f33b9069876831df47d2fa50f49d60576ebe175df93f9dead4f26',
    verify_commit='acc23b86e6d9a098322819b17bcd2c106ea0a5461f0645e40bbd90a859111391')
texts = {}
for name, digest in expected.items():
    path = T / (name + '.py'); pin(path, digest)
    texts[name] = path.read_text(encoding='utf-8'); ast.parse(texts[name])
source_pins = P / 'SOURCE-INPUT-PINS.json'
pin(source_pins, '0342369e6e2bbb1acd9f274175e083cdec3c51e901f998f6952bc4a6ed99561f')
for row in read(source_pins): assert pin(row['path'], row['sha256'])['bytes'] == row['bytes']
for name in ['SOURCE-RESULT.json', 'SOURCE-REVIEW-SEAL.json']: pin(P / name)
assert read(P / 'SOURCE-RESULT.json')['accepted'] is True
integrate = texts['integrate']
tree = ast.parse(integrate)
functions = {node.name: node for node in tree.body if isinstance(node, ast.FunctionDef)}
body = {name: ast.get_source_segment(integrate, node) for name, node in functions.items()}
assert "A = R / 'patches/oem-coldstart-compat-20261119/author-r3'" in integrate
assert "SOURCE_SEAL = '76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d'" in integrate
assert "sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]" in integrate
for token in ["for axis in ['standards', 'spec']", "/ axis / 'r3'", "result['accepted'] is True and result['findings'] == []", "all(counts[level] == 0", "sha(pins_path) == result['inputPinsSha256']", "len(rows) == result['inputPinsCount']", "check_pins(rows)", "assert required <="]:
    assert token in body['reviews']
apply = body['apply']
for token in ["check_pins([baseline['carriedInventory']])", "before_inputs == read(R / baseline['carriedInventory']['path'])", "inventory() == before_inputs", "len(before_inputs) == baseline['inputCount'] == 14737", "len(seal['changedFiles']) == 5", "verification['staticStatus'] == 'passed'", "v['status'] == 'passed'", "v['hostClasses'] == 3", "read(A / 'validation/READBACK-MISMATCHES.json') == []", "cfg['sourceSealSha256'] == SOURCE_SEAL and cfg['changedValues'] == 4", "count == 4 and encoded == new", "len({row['productionPath'] for row in changed}) == 6", "inventory() == expected"]:
    assert token in apply
for review in ['SOURCE-RESULT.json', 'GENERATED-RESULT.json', 'TOOLS-RESULT.json']:
    assert apply.index("reviews('" + review) < apply.index("target.write_bytes((R / row['candidatePath']).read_bytes())")
assert apply.index('preserve()') < apply.index("target.write_bytes((R / row['candidatePath']).read_bytes())")
for name in expected: assert repr(name + '.py') in apply or name == 'integrate'
generate = body['generate']
assert "'--install'" in generate and 'productionGeneratorExecutions=1' in generate
assert "assert result.returncode == 0" in generate and 'capture_output=True' in generate
assert "check_pins(application['reviews'])" in generate and 'inventory() == expected' in generate
inspect = body['inspect']
for token in ["production['installed'] is True and candidate['installed'] is False", "len(candidate_sources) == 50", 'current.keys() == isolated.keys() and old.keys() <= current.keys()', "row['sha256'] == isolated[owner]['sha256'] == sha(R / row['path'])", "node.name in ['canonical_class', 'normalized']", "['_const4_literal', '_const16_literal']", 'assert len(nodes) == 4', "['SourceRuntime', 'OemConnectionRecovery']", "semantic == audit['strictCanonicalChanged']", 'assert not semantic or any(', "removedClasses=[]"]:
    assert token in inspect
finalize = body['finalize']
for token in ["reviews('PRODUCTION-RECEPTION.json', required)", "v['hostClasses'] == 3", "v['sdkDefinitions'] == 6270", "read(validation / 'READBACK-MISMATCHES.json') == []", "plan['reviewed'] is False and len(plan['allowedChanges']) == 252", 'actual - allowed.keys() <= changed | host_paths', 'updated == changed | host_paths', "== {'allowedChanges', 'featureGeneration'}", '== expected', 'verify_versions(', 'check_changes(', 'check_feature_generation(', 'check_historical_hosts(', 'len(protected) == 14', 'unrelatedFilesPreserved=3', 'reviewed=False, releaseApproved=False, fullApkBuilt=False, runtimeVerified=False']:
    assert token in finalize
assert finalize.index("reviews('PRODUCTION-RECEPTION.json', required)") < finalize.index('plan_path.write_bytes(')
assert finalize.index('preserve()') < finalize.index('plan_path.write_bytes(')
prepare = texts['prepare_validation']
for token in ["author-r3'", "template = A / 'validate_candidate.py'", "generation['installed'] is True", "assert run_ast(source) == run_ast(adapted)", "sum(isinstance(node, ast.Assert)", "path=R/row['path'].split('/candidate/',1)[1];assert sha(path)==row['sha256']", 'hostLocalsReadbackRetained=True']:
    assert token in prepare
commit = texts['prepare_commit']
for token in ["not receipt['runtimeVerified'] and not receipt['releaseApproved'] and not receipt['fullApkBuilt']", "inventory.items()", "preserved.items()", "not {R / relative for relative in preserved} & files", "path.suffix in suffixes", "assert b'\\0' not in data", "gitBlobSha1=", "COMMIT-PATHS.z"]:
    assert token in commit
verify = texts['verify_commit']
for token in ["sys.argv[1] in ['stage', 'post']", "expected == set(rows) | {manifest_relative}", 'actual == expected_blobs', "git('rev-parse', 'HEAD^')", "git('diff-tree'", "current == read(P / 'PRODUCTION-INPUTS-FINAL.json')", 'preserved.items()']:
    assert token in verify

for name in ['BASELINE.json', 'PRODUCTION-INPUTS-BEFORE.json', 'capture_baseline.py']: pin(T / name)
baseline = read(T / 'BASELINE.json'); carried = baseline['carriedInventory']
assert pin(carried['path'], carried['sha256'])['bytes'] == carried['bytes']
assert read(T / 'PRODUCTION-INPUTS-BEFORE.json') == read(R / carried['path'])
assert len(read(T / 'PRODUCTION-INPUTS-BEFORE.json')) == baseline['inputCount'] == 14737
preservation = R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json'
pin(preservation); protected = read(preservation)['unrelatedFiles']; assert len(protected) == 3
for path, row in protected.items(): assert pin(path, row['sha256'])['bytes'] == row['bytes']
plan_path = R / 'metadata/release-plan.json'; pin(plan_path); plan = read(plan_path)
assert plan['reviewed'] is False and len(plan['allowedChanges']) == 252
pin(plan['previousRecord']['path'], plan['previousRecord']['sha256'])
pin(R / 'metadata/aep.json')
previous = R / 'patches/neta-upstream-compat-mainline-20261119'
pin(previous / 'regenerate_features_relative.py', '28430e6a7e0d87bbde272f3057014aef8c1f8ffb84b663de995093b92bd2b24c')
pin(previous / 'INTEGRATION.json')
if (A / 'validate_candidate.py').exists(): pin(A / 'validate_candidate.py')
pin(Path(__file__))
rows = sorted(pins.values(), key=lambda row: row['path']); save('TOOLS-INPUT-PINS.json', rows)
pins_path = P / 'TOOLS-INPUT-PINS.json'
result = dict(axis='Spec', revision='r3', verdict='ACCEPT_FORMAL_TOOLS_STATIC', accepted=True, findings=[], counts=dict(P1=0, P2=0, P3=0), P1=0, P2=0, P3=0,
    inputPins='TOOLS-INPUT-PINS.json', inputPinsFile=pins_path.relative_to(R).as_posix(), inputPinsSha256=sha(pins_path), inputPinsCount=len(rows),
    formalTools={name + '.py': digest for name, digest in expected.items()}, sourceSealSha256=sha(A / 'SOURCE-SEAL.json'),
    applicationFiles=6, configurationHashBindings=4, modifiedHostClasses=3, reviewAxes=2,
    sourceGeneratedAndToolsReviewPinsRequiredBeforeApply=True, productionReceptionRequiredBeforeFinalize=True,
    strictCanonicalRecomputed=True, semanticGeneratedFamilies=['SourceRuntime', 'OemConnectionRecovery'],
    preservedUnrelatedFiles=3, historicalProtected=14, metadataAllowedFields=['allowedChanges', 'featureGeneration'],
    reviewed=False, releaseApproved=False, runtimeVerified=False, productionWrites=False,
    rootToolsExecuted=False, generatorExecuted=False, validatorExecuted=False, testsRun=False, deviceOperations=0)
save('TOOLS-RESULT.json', result)
print(json.dumps(dict(verdict=result['verdict'], resultSha256=sha(P / 'TOOLS-RESULT.json'), inputPinsSha256=sha(pins_path), inputPinsCount=len(rows))))
