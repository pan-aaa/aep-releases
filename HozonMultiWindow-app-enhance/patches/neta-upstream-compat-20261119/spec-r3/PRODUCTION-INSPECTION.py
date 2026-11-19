"""Reviewer static inspection of existing production artifacts; runs no tools."""
from pathlib import Path
import ast, hashlib, json, re, sys, zipfile

R = Path(__file__).resolve().parents[3]
A = R / 'patches/neta-upstream-compat-20261119/author-r3'
S = Path(__file__).resolve().parent
P = R / 'patches/neta-upstream-compat-mainline-20261119'
V = P / 'validation-candidate'
assert sys.dont_write_bytecode and not sys.flags.optimize
pins, digests = {}, {}

def sha(path):
    path = Path(path).resolve()
    if path not in digests:
        h = hashlib.sha256()
        with path.open('rb') as stream:
            for part in iter(lambda: stream.read(1024 * 1024), b''):
                h.update(part)
        digests[path] = h.hexdigest()
    return digests[path]

def pin(path):
    path = Path(path).resolve()
    rel = path.relative_to(R).as_posix()
    row = dict(path=rel, sha256=sha(path), bytes=path.stat().st_size)
    pins[rel] = row
    return row

def read(path):
    return json.loads(Path(path).read_bytes())

def verify(row):
    path = R / row['path']
    assert sha(path) == row['sha256'], str(path)
    if 'bytes' in row:
        assert path.stat().st_size == row['bytes'], str(path)
    return path

seal = S / 'STATIC-REVIEW-SEAL.json'
assert sha(seal) == '71acb1c14421d003ff12b03055cddc0cdd619d4fb3f978bad72e91767aace1e5'
for row in read(seal)['files']:
    pin(verify(row))
pin(seal)
assert sha(P / 'integrate.py') == '9b375d15097ffd509598c15da9102f4e3193226807fefb184469addb206b45ca'
assert sha(A / 'SOURCE-SEAL.json') == '3f085b21777358d228f23c3a8844a02d4021f47e2716aac5f9f7c60ceadc9026'
assert sha(A / 'VERIFICATION.json') == '740850a8c6ff10a754e96c97741dd6ae76900e2459e1dea7cc9678a3c7415a4a'
author = read(A / 'VERIFICATION.json')
assert author['staticStatus'] == 'passed' and author['authorStaticAccepted'] is True
execution = read(P / 'PRODUCTION-GENERATION.json')
gp = R / execution['report']
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
assert sha(gp) == execution['sha256'] == '0d7c2e1b4eed5619d920b2c6cbef93f19d62ee12b724028c52e588de7d7123f2'
g = read(gp)
cgp = A / 'candidate-generation-wyhy_p7b/report.json'
assert sha(cgp) == '753cdcbb1263c47a5d9aad5ede09ba83e7d33977e294346ec7f1872d0d155231'
c = read(cgp)
d = read(P / 'GENERATED-DELTAS.json')
oldgp = verify(d['previousGeneration'])
old = read(oldgp)
assert g['status'] == c['status'] == old['status'] == 'passed'
assert g['installed'] is True and c['installed'] is False
for value in [g, c, old]:
    assert value['inputsUnchanged'] and not value['stubInDex']
    assert all(row['exitCode'] == 0 for row in value['commands'])
    assert not value['closure']['unresolvedClasses'] and not value['staticChecks']['errors']
assert len(g['commands']) == 9
sources = {row['path']: row['sha256'] for row in g['sources']}
candidate_sources = {'target/java/' + row['path'].split('/target/java/', 1)[1]: row['sha256'] for row in c['sources']}
seal_sources = {'target/java/' + row['path'].split('/target/java/', 1)[1]: row['sha256'] for row in read(A / 'SOURCE-SEAL.json')['sourceClosure']}
assert len(sources) == 49 and sources == candidate_sources == seal_sources
for row in g['sources'] + c['sources']:
    pin(verify(row))
for row in read(A / 'SOURCE-SEAL.json')['changedFiles']:
    assert sha(R / row['productionPath']) == sha(R / row['candidatePath']) == row['candidateSha256']
current = {row['class']: row for row in g['generated']}
isolated = {row['class']: row for row in c['generated']}
previous = {row['class']: row for row in old['generated']}
assert len(current) == 211 and current.keys() == isolated.keys() == previous.keys()
for owner, row in current.items():
    assert row['sha256'] == isolated[owner]['sha256'] == sha(R / row['path']) == sha(R / row['generatedPath']) == sha(R / isolated[owner]['generatedPath']), owner
    assert sha(R / previous[owner]['generatedPath']) == previous[owner]['sha256'], owner
    for path in [row['path'], row['generatedPath'], isolated[owner]['generatedPath']]:
        pin(R / path)
for row in g['classInputs']:
    path = R / g['work'] / row['path']
    assert sha(path) == row['sha256']
    pin(path)
for row in g['dex'] + [g['configuration']] + g['compileOnlyStubs'] + g['hostContracts'] + [g['driver']]:
    pin(verify(row))
for rel, digest in g['generatorScripts'].items():
    assert sha(R / rel) == digest
    pin(R / rel)
external = []
for name, row in g['tools'].items():
    path = Path(row['path'])
    assert sha(path) == row['sha256'], name
    external.append(dict(name=name, path=row['path'], sha256=row['sha256'], bytes=path.stat().st_size))
print('source49/generated211/tools pinned', flush=True)

# Exact accepted driver adaptations; neither driver is executed.
adapter = verify(execution['adapter'])
pin(adapter)
template = verify(execution['adapterTemplate'])
pin(template)
assert sha(template) == 'ab108a2081cbc4f39d3b4181d447b71e74d66f17fdf2df3a505db93e09e6c907'
assert adapter.read_text('utf-8') == template.read_text('utf-8').replace('totalGenerationAttempt=2', 'totalGenerationAttempt=1')
vt = read(P / 'VALIDATION-TEMPLATE.json')
pin(verify(vt['template']))
pin(verify(vt['driver']))
assert (P / 'validate_production.py').read_text('utf-8') == (R / vt['template']['path']).read_text('utf-8').replace('PRODUCTION-GENERATION-R2-EXECUTION.json', 'PRODUCTION-GENERATION.json')
vr = read(P / 'PRODUCTION-VALIDATION-DRIVER.json')
orig = R / vr['template']
assert sha(orig) == vr['templateSha256'] == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
pin(orig)
before = "    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'"
after = '    gp=R/' + repr(execution['report']) + '\n    assert sha(gp)==' + repr(execution['sha256'])
assert orig.read_text('utf-8').count(before) == 1
assert hashlib.sha256(orig.read_text('utf-8').replace(before, after).encode()).hexdigest() == vr['adaptedSha256']

# Apply only the four current pure comparator AST nodes to existing files.
sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali
canon_source = R / 'scripts/verify_release.py'
assert sha(canon_source) == 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073'
nodes = [node for node in ast.parse(canon_source.read_bytes()).body
         if isinstance(node, ast.FunctionDef) and node.name in ['canonical_class', 'normalized']
         or isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in node.targets)]
assert len(nodes) == 4
ns = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
          _historical_normalized=lambda text, sig: (canonical_smali(text), None))
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(canon_source), 'exec'), ns)
def canonical(path):
    return ns['canonical_class'](Path(path).read_bytes(), ns['normalized'], canonical_smali)

changes = []
for owner, row in sorted(current.items()):
    if row['sha256'] == previous[owner]['sha256']:
        continue
    bef, aft = canonical(R / previous[owner]['generatedPath']), canonical(R / row['generatedPath'])
    changes.append(dict(owner=owner, path=row['path'], beforeSha256=previous[owner]['sha256'], afterSha256=row['sha256'],
        semanticChanged=bef != aft, methodsAdded=sorted(aft[2].keys() - bef[2].keys()),
        methodsRemoved=sorted(bef[2].keys() - aft[2].keys()),
        methodsChanged=sorted(k for k in bef[2].keys() & aft[2].keys() if bef[2][k] != aft[2][k]),
        fieldsChanged=bef[1][1] != aft[1][1], otherClassRowsChanged=bef[1][0] != aft[1][0]))
assert changes == d['classes'] and len(changes) == d['rawChangedClasses'] == 7
assert sum(row['semanticChanged'] for row in changes) == d['semanticChangedClasses'] == 3
assert d['addedClasses'] == d['removedClasses'] == []
v = read(V / 'REPORT.json')
assert v['status'] == 'passed' and v['sourceGenerationSha256'] == sha(gp) and v['canonicalSourceSha256'] == sha(canon_source)
assert v['selectedClasses'] == v['generatedClasses'] == 211 and v['hostClasses'] == 0
assert v['actualTargetDefinitions'] == 11316 and v['sdkDefinitions'] == 6270
assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
assert v['parameterWordChecks'] and v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
abi = read(V / 'SDK-ACTUAL-HOST-ABI.json')
assert abi['errors'] == abi['unresolvedInheritedMembers'] == []
assert read(V / 'READBACK-MISMATCHES.json') == []
host = read(V / 'ACTUAL-HOST-INPUTS.json')
actual = {p.relative_to(R).as_posix(): sha(p) for p in (R / 'target/decoded').glob('smali*/**/*.smali')}
assert len(actual) == 11316 and actual == host
owners = set()
for path in actual:
    owner = re.search(rb'^\.class[^\r\n]* (L[^\r\n ]+;)', (R / path).read_bytes(), re.M).group(1).decode()
    assert owner not in owners
    owners.add(owner)
with zipfile.ZipFile(g['tools']['android']['path']) as archive:
    assert sum(name.endswith('.class') for name in archive.namelist()) == 6270
print('drivers/deltas/current host11316/SDK6270 verified', flush=True)
readback = {re.search(rb'^\.class[^\r\n]* (L[^\r\n ]+;)', p.read_bytes(), re.M).group(1).decode(): p for p in (V / 'readback').rglob('*.smali')}
assert readback.keys() == current.keys()
for owner, row in current.items():
    copied = V / 'smali' / (owner[1:-1] + '.smali')
    assert sha(copied) == row['sha256']
    assert canonical(R / row['generatedPath']) == canonical(readback[owner]), owner
    pin(copied)
    pin(readback[owner])
    pin(V / 'readback-locals' / (owner[1:-1] + '.smali'))
expected_dex = '0e9d1e712138b79df435c254f03799e9ba0f2aca116fda04c35b0ec6b9414464'
assert sha(V / 'candidate-host.dex') == v['assembledDexSha256'] == expected_dex == sha(A / 'validation/candidate-host.dex')
plan = read(R / 'metadata/release-plan.json')
assert plan['reviewed'] is False and len(plan['allowedChanges']) == 252
assert (R / 'metadata/release-plan.json').read_bytes() == (P / 'before/metadata/release-plan.json').read_bytes()
for path in [gp, cgp, oldgp, A / 'SOURCE-SEAL.json', A / 'VERIFICATION.json', A / 'REVISION-DELTA.json',
             P / 'PRODUCTION-GENERATION.json', P / 'GENERATED-DELTAS.json', P / 'integrate.py', P / 'validate_production.py',
             P / 'PRODUCTION-VALIDATION-DRIVER.json', P / 'VALIDATION-TEMPLATE.json', P / 'APPLICATION.json',
             P / 'before/metadata/release-plan.json', V / 'REPORT.json', V / 'SDK-ACTUAL-HOST-ABI.json',
             V / 'ACTUAL-HOST-INPUTS.json', V / 'READBACK-MISMATCHES.json', V / 'candidate-host.dex', canon_source,
             R / 'scripts/snapshot_log_methods.py', R / 'scripts/release_contract.py',
             R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/aep_runtime.py', Path(__file__)]:
    pin(path)
for folder in [R / g['work'] / 'logs', R / g['work'] / 'driver', V / 'logs', V / 'driver']:
    for path in folder.rglob('*'):
        if path.is_file():
            pin(path)
for path in [P / 'production-generation.stdout.txt', P / 'production-generation.stderr.txt', V / 'HostRuntimeDex.java']:
    pin(path)
reception = dict(axis='Spec', revision='r3', status='formal-production-artifacts-statically-received', accepted=True,
    findings=[], P1=0, P2=0, P3=0, generationSha256=sha(gp), inputPins=sorted(pins.values(), key=lambda row: row['path']),
    evidence=dict(sourceClosure=49, sourceCandidateAndInstalledByteEqual=True, generatedClasses=211,
        generatedCandidateAndInstalledByteEqual=True, addedClasses=[], removedClasses=[], rawChangedClasses=7,
        semanticChangedClasses=3, generationCommandsExitZero=9, validationCommandsExitZero=5,
        actualHostDefinitions=11316, actualHostManifestCurrent=True, sdkDefinitions=6270,
        actualAbiErrors=0, actualAbiUnresolvedInheritedMembers=0, strictExistingReadbackPairsCompared=211,
        strictExistingReadbackEqual=True, assembledDexSha256=expected_dex, finalIntegrationDriverUnmodified=True,
        releasePlanStillBeforeFinalize=True, reviewed=False, releasePlanSha256=sha(R / 'metadata/release-plan.json'),
        previousStaticSealFilesVerified=11), verifiedExternalToolHashes=external, productionWrites=False,
    generationExecutedByReviewer=False, validatorExecutedByReviewer=False, unitTestsRun=False,
    syntheticEvents=False, fullApkBuilt=False, deviceOperations=0, runtimeVerified=False,
    boundary='Static reception of existing production generation/validation outputs only. Pure current strict canonical helpers were applied to existing readbacks. No generator, validator, packaging, synthetic events, or device operation was run by the reviewer.')
out = S / 'PRODUCTION-RECEPTION.json'
with out.open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(reception, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(accepted=True, path=out.relative_to(R).as_posix(), sha256=sha(out), bytes=out.stat().st_size,
                     inputPins=len(pins), strictReadbackPairs=211, rawChanges=7, semanticChanges=3), ensure_ascii=False), flush=True)
