"""Seal actual generation, ABI, strict readback and complete integration deltas."""
from pathlib import Path
import ast, difflib, hashlib, json, re, sys

P = Path(__file__).resolve().parent
R = P.parents[2]
sys.dont_write_bytecode = True
sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_bytes())
def save(p, value):
    assert not p.exists(), 'Do not overwrite sealed evidence: ' + str(p)
    p.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
def artifact(p): return dict(path=p.relative_to(R).as_posix(), sha256=sha(p))

gp = (R / sys.argv[1]).resolve()
assert gp.is_relative_to(P)
i, s, g = read(P / 'INPUTS.json'), read(P / 'SOURCE-SEAL.json'), read(gp)
vp = P / 'validation/REPORT.json'
v = read(vp)
assert all(sha(R / x['path']) == x['sha256'] for x in
           i['sourceInputs'] + i['hostInputs'] + i['watchedFiles'] + s['sourceClosure'] + s['hostClosure'])
assert g['status'] == 'passed' and g['installed'] is False and g['inputsUnchanged'] and not g['stubInDex']
assert len(g['sources']) == len(s['sourceClosure']) == 50
assert v['status'] == 'passed' and v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert v['sourceGenerationSha256'] == sha(gp) and v['generatedClasses'] == len(g['generated']) and v['hostClasses'] == 3
assert v['selectedClasses'] == len(g['generated']) + 3
assert all(x['exitCode'] == 0 for x in g['commands'] + v['commands'])
abi = read(P / 'validation/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert read(P / 'validation/READBACK-MISMATCHES.json') == []
actual = read(P / 'validation/ACTUAL-HOST-INPUTS.json')
assert all(sha(R / rel) == digest for rel, digest in actual.items())
assert all(sha(R / x['generatedPath']) == x['sha256'] for x in g['generated'])
assert sha(P / 'INPUTS.json') == s['inputsSha256']
revision = read(P / 'REVISION-DELTA.json')
prior_dex = R / revision['preservedPriorUnionDex']['path']
assert sha(prior_dex) == revision['preservedPriorUnionDex']['sha256']
assert sha(P / 'validation/candidate-host.dex') == sha(prior_dex), 'Label-only revision must retain exact prior union DEX bytes'
tool_seal = read(P / 'TOOL-SEAL.json')
assert tool_seal['sourceSealSha256'] == sha(P / 'SOURCE-SEAL.json')
assert all(sha(R / x['path']) == x['sha256'] for x in tool_seal['tools'])

# Use the exact production strict comparator, as in the validation driver.
canonical_source = R / 'scripts/verify_release.py'
tree = ast.parse(canonical_source.read_bytes())
nodes = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
         or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in n.targets)]
assert len(nodes) == 4 and sha(canonical_source) == v['canonicalSourceSha256']
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                 _historical_normalized=lambda text, sig: (canonical_smali(text), None))
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(canonical_source), 'exec'), namespace)
canonical = lambda data: namespace['canonical_class'](data, namespace['normalized'], canonical_smali)

inventory, raw_deltas, semantic_deltas, new_classes, diff = [], [], [], [], []
for row in g['generated']:
    before, after = R / row['path'], R / row['generatedPath']
    exists = before.exists()
    raw_changed = not exists or sha(before) != row['sha256']
    semantic_changed = not exists or canonical(before.read_bytes()) != canonical(after.read_bytes())
    item = dict(row, baselineSha256=sha(before) if exists else None, newClass=not exists,
                rawChanged=raw_changed, strictCanonicalChanged=semantic_changed)
    inventory.append(item)
    if not exists: new_classes.append(item)
    if raw_changed:
        raw_deltas.append(item)
        diff.extend(difflib.unified_diff(before.read_text(encoding='utf-8').splitlines(True) if exists else [],
                    after.read_text(encoding='utf-8').splitlines(True),
                    fromfile=row['path'] if exists else '/dev/null', tofile=row['generatedPath']))
    if semantic_changed: semantic_deltas.append(item)
assert len(inventory) == len({x['class'] for x in inventory})
dp = P / 'GENERATED-DELTA.diff'
assert not dp.exists()
dp.write_text(''.join(diff), encoding='utf-8', newline='\n')

# Synthetic accessor identities can shift when a private member is newly accessed.
# Match accessor bodies after removing only the declaration's accessor name.
runtime = next(x for x in inventory if x['class'] == 'Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;')
def accessors(path):
    _, methods = parse_methods(path.read_bytes())
    result = {}
    for signature, method in methods.items():
        if re.match(r'access\$[0-9]+\(', signature):
            text = namespace['normalized'](method['text'], signature)[0]
            body = re.sub(r'(?m)^(\.method\s+.*?)(access\$[0-9]+)(\()', r'\1ACCESSOR\3', text)
            result[signature] = dict(signature=signature, normalizedBody=body,
                                     normalizedBodySha256=hashlib.sha256(body.encode()).hexdigest())
    return result
old_access, new_access = accessors(R / runtime['path']), accessors(R / runtime['generatedPath'])
matches = []
for signature, before in old_access.items():
    matching = [name for name, after in new_access.items() if before['normalizedBody'] == after['normalizedBody']]
    matches.append(dict(before=signature, matchingAfter=matching,
                        identicalNormalizedBodySha256=before['normalizedBodySha256'],
                        renumbered=len(matching) == 1 and matching[0] != signature))
bridge_receipt = dict(owner=runtime['class'], baseline=artifact(R / runtime['path']), candidate=artifact(R / runtime['generatedPath']),
    comparison='Exact strict-normalized method body; only access$ numeric declaration name replaced for matching. Other instructions, members and registers retained.',
    oldAccessorCount=len(old_access), newAccessorCount=len(new_access), matches=matches,
    unmatchedNew=[name for name in new_access if not any(name in x['matchingAfter'] for x in matches)])
save(P / 'SOURCE-RUNTIME-ACCESSORS.json', bridge_receipt)

cfg = read(P / 'CONFIGURATION-BINDING.json')
assert sha(R / cfg['productionConfiguration']['path']) == cfg['productionConfiguration']['sha256']
assert sha(R / cfg['candidateConfiguration']['path']) == cfg['candidateConfiguration']['sha256']
assert cfg['changedValues'] == 4 and cfg['allOtherBytesRetained'] and cfg['sourceSealSha256'] == sha(P / 'SOURCE-SEAL.json')
save(P / 'GENERATED-INVENTORY.json', dict(generation=artifact(gp), generatedClasses=len(inventory),
     newClassCount=len(new_classes), rawDeltaCount=len(raw_deltas), strictCanonicalDeltaCount=len(semantic_deltas),
     inventory=inventory, newClasses=new_classes, rawDeltas=raw_deltas, strictCanonicalDeltas=semantic_deltas,
     strictComparatorSource=artifact(canonical_source), generatedDiff=artifact(dp),
     sourceRuntimeAccessors=artifact(P / 'SOURCE-RUNTIME-ACCESSORS.json')))

names = ['DESIGN.md', 'REVIEW-NOTES.md', 'INPUTS.json', 'SOURCE-SEAL.json', 'CANDIDATE.diff',
         'REVISION.md', 'REVISION-DELTA.json', 'R1-TO-R2.diff', 'prepare_revision.py', 'prepare_configuration.py',
         'R2-TO-R3.diff', 'TOOL-HISTORY.json', 'TOOL-SEAL.json', 'seal_tools.py',
         'CONFIGURATION-BINDING.json', 'CONFIGURATION.diff', 'candidate/metadata/feature-generation.json',
         'REFLECTION-CONTRACTS.json', 'verify_reflection.py', 'seal_candidate.py', 'GENERATION-ADAPTER.json', 'VALIDATION-ADAPTER.json',
         'prepare_generation.py', 'prepare_validation.py', 'regenerate_candidate.py', 'validate_candidate.py',
         'GENERATED-INVENTORY.json', 'GENERATED-DELTA.diff', 'SOURCE-RUNTIME-ACCESSORS.json',
         'validation/REPORT.json', 'validation/SDK-ACTUAL-HOST-ABI.json',
         'validation/ACTUAL-HOST-INPUTS.json', 'validation/READBACK-MISMATCHES.json',
         'finalize_verification.py', 'GENERATION-AUTHORIZATION.json']
ga, va = read(P / 'GENERATION-ADAPTER.json'), read(P / 'VALIDATION-ADAPTER.json')
assert ga['guardCount'] == 31 and ga['guardsAstIdentical'] and ga['runFunctionAstIdentical'] and not ga['installArgumentUsed']
assert va['allOriginalGuardsRetained'] and va['runFunctionAstIdentical'] and va['hostLocalsReadbackRetained']
assert read(P / 'REFLECTION-CONTRACTS.json')['status'] == 'passed'
assert read(P / 'GENERATION-AUTHORIZATION.json')['sourceSealSha256'] == sha(P / 'SOURCE-SEAL.json')
out = dict(staticStatus='passed', authorStaticAccepted=True, revision='C03 candidate B r3',
    integrationDecision='Root-owned; independent generated standards/spec acceptance required before integration.',
    baseline='Post-lyrics-r3 49 Java source/3 host baseline; parent reported lyrics commit 2eb23e0aa1793c684a035aeeeb38e3f3a490fc73.',
    sourceFiles=50, modifiedActualHostClasses=3, generatedClasses=len(inventory),
    newClassCount=len(new_classes), newClasses=[x['class'] for x in new_classes],
    generatedRawDeltaCount=len(raw_deltas), generatedStrictCanonicalDeltaCount=len(semantic_deltas),
    actualHostDefinitions=v['actualTargetDefinitions'], sdkDefinitions=v['sdkDefinitions'],
    changedSourceAndHostFiles=s['changedFiles'], configurationChanges=cfg['changes'],
    generation=artifact(gp), validation=artifact(vp), generationCommands=g['commands'], validationCommands=v['commands'],
    allCommandExitsZero=True, installed=False, productionWrites=False, productionInputsUnchanged=True,
    actualTargetUnchangedDuringValidation=True, generatorGuardCount=31, generatorGuardsAstIdentical=True,
    generatorRunFunctionAstIdentical=True, actualSdkHostAbiAccepted=True, readbackMismatches=0,
    priorRevisionUnionDexByteEqual=True, priorRevisionUnionDex=revision['preservedPriorUnionDex'],
    exactFrozenToolSeal=artifact(P / 'TOOL-SEAL.json'), earlierFailedEvidencePreserved=True,
    strictDebugOnlyReadbackEqual=True, hostLocalsReadbackRetained=True, assembledDexSha256=v['assembledDexSha256'],
    artifacts=[artifact(P / name) for name in names] + [artifact(gp)],
    unitTestsRun=False, syntheticEvents=False, upstreamExecuted=False, fullApkBuilt=False, deviceOperations=0,
    runtimeVerified=False, boundary=v['boundary'])
save(P / 'VERIFICATION.json', out)
print(json.dumps(dict(staticStatus='passed', verificationSha256=sha(P / 'VERIFICATION.json'), generatedClasses=len(inventory),
    newClassCount=len(new_classes), rawDeltas=len(raw_deltas), strictCanonicalDeltas=len(semantic_deltas),
    assembledDexSha256=v['assembledDexSha256'])))
