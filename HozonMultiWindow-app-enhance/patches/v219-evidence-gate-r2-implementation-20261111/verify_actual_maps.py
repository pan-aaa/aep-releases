"""Execute candidate historical resolver on actual 1253-row maps, and replay the real R1 failure expression."""
import ast
import builtins
import copy
import difflib
import hashlib
import json
import symtable
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
R1 = ROOT/'patches/v219-const16-verifier-candidate-20261111'


def require(ok,message):
    if not ok:
        raise ValueError(message)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def dump(node):
    return ast.dump(node,include_attributes=False)


def function(module,name):
    return next(n for n in module.body if isinstance(n,ast.FunctionDef) and n.name == name)


def located(relative):
    return ROOT/relative


require(Path.cwd().resolve() == ROOT and not __import__('sys').flags.optimize,'Wrong cwd or flags')
contract = read(HERE/'CANDIDATE.json')
base_path = ROOT/'patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json'
r1_path = ROOT/contract['preservedR1Freeze']['path']
failed_path = ROOT/'patches/v219-sr-routing-diagnostics-release-20261111/FAILED-SHA256.json'
require(sha(base_path) == 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e','Wrong base')
require(sha(r1_path) == contract['preservedR1Freeze']['sha256'],'Wrong real R1 freeze')
require(sha(failed_path) == 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19','Wrong failed manifest')
base,r1 = read(base_path),read(r1_path)
old_inv_path = ROOT/r1['originalAudit']/'invocation.json'
require(sha(old_inv_path) == read(failed_path)['files'][old_inv_path.relative_to(ROOT).as_posix()]['sha256'],'Original invocation changed')
old_inv = read(old_inv_path)
review_path = ROOT/r1['independentReview']['path']
require(sha(review_path) == r1['independentReview']['sha256'],'Wrong real R1 review')
review = read(review_path)
old_tree = ast.parse((HERE/'r1/scripts/reverify_release.py').read_bytes())
new_tree = ast.parse((HERE/'candidate/scripts/reverify_release.py').read_bytes())
trimmed = copy.deepcopy(new_tree)
for name in ('resolve_v219_historical_evidence','validate_v219_r2'):
    trimmed.body.remove(function(trimmed,name))
route = ast.parse("""
if freeze_path == ROOT / 'patches/verify-const16-v219-r2-20261111/FREEZE.json':
    return validate_v219_r2(old_audit, freeze_path, plan_path, config, receipt)
""").body[0]
validate = function(trimmed,'validate')
matches = [n for n in validate.body if dump(n) == dump(route)]
require(len(matches) == 1,'New route not exact')
validate.body.remove(matches[0])
require(dump(trimmed) == dump(old_tree),'R1/prior routes or common run changed')
require(dump(function(new_tree,'validate_v219_r2')) == dump(function(ast.parse((HERE/'validate_v219_r2.fragment.py').read_bytes()),'validate_v219_r2')),'New gate fragment mismatch')
require(dump(function(new_tree,'resolve_v219_historical_evidence')) == dump(function(ast.parse((HERE/'historical_evidence.fragment.py').read_bytes()),'resolve_v219_historical_evidence')),'Resolver fragment mismatch')
require((HERE/'candidate/scripts/verify_release.py').read_bytes() == (HERE/'r1/scripts/verify_release.py').read_bytes()
        and sha(HERE/'candidate/scripts/verify_release.py') == 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073','Full verifier changed')
assertions = sum(isinstance(n,ast.Assert) for n in ast.walk(ast.parse((HERE/'candidate/scripts/verify_release.py').read_bytes())))
require(assertions == 70,'Final assertions changed')
symbols = symtable.symtable((HERE/'candidate/scripts/reverify_release.py').read_text(encoding='utf-8'),'candidate','exec')
known = {s.get_name() for s in symbols.get_symbols()}|set(dir(builtins))
for scope in symbols.get_children():
    require(not {s.get_name() for s in scope.get_symbols() if s.is_global() and s.is_referenced()}-known,'Unresolved module globals')
namespace = dict(ROOT=ROOT,sha=sha,read_json=read,located=located,require=require)
resolver = function(new_tree,'resolve_v219_historical_evidence')
exec(compile(ast.Module(body=[resolver],type_ignores=[]),'candidate-resolver-only','exec'),namespace)
# Proposed current map is derived exclusively from the actual frozen R1 map plus actual candidate file bytes.
# It is NOT a fabricated approval freeze and is never passed to validate/validate_v219_r2.
proposed = dict(r1['inputs'])
for relative,change in contract['changes'].items():
    require(sha(HERE/'candidate'/relative) == change['afterSha256'],'Wrong concrete candidate digest')
    proposed[relative] = change['afterSha256']
require({p for p in proposed if proposed[p] != r1['inputs'][p]} == {'scripts/reverify_release.py'},'Increment exceeds one R1 path')
resolved,coverage = namespace['resolve_v219_historical_evidence'](base,proposed,contract['historicalEvidenceBindings'])
require(len(resolved) == len(coverage) == len(base['evidence']) == 1253,'Lost real evidence rows')
logical = 'scripts/reverify_release.py'
actual_before = base['evidence'][logical]
actual_r1_after = sha(ROOT/logical)
require(actual_r1_after == r1['inputs'][logical] == 'dd2e72ff06e1d08dd6d3257c6ab22bb31c187b33e257062ffd855f2f5400f932','Live R1 changed')
# Exact failed predicate with real current R1 bytes; no gate or synthetic test case is run.
failed_predicate = actual_r1_after == actual_before
require(failed_predicate is False,'Original failure counterexample no longer reproduced')
old_protected = {Path(p).relative_to(ROOT).as_posix():h for p,h in old_inv['protectedHashes'].items()}
approved_protected = dict(old_protected)
for relative in contract['changes']:
    require(old_protected[relative] == base['inputs'][relative],'Unexpected original protected before')
    approved_protected[relative] = proposed[relative]
maps = [('realR1FreezeEvidence',r1['evidence']),('realR1ReviewArtifacts',review['artifacts']),
        ('fixedR1CandidateFiles',{p:r['sha256'] for p,r in read(R1/'SHA256.json')['files'].items()}),
        ('concreteR2PayloadFiles',{p.relative_to(ROOT).as_posix():sha(p) for p in HERE.rglob('*') if p.is_file()})]


def conflicts(initial):
    merged,collisions = dict(initial),[]
    for origin,mapping in maps:
        for p,h in mapping.items():
            if p in merged and merged[p] != h:
                collisions.append(dict(path=p,existing=merged[p],incoming=h,origin=origin))
            merged[p] = h
    evidence_inputs = {p:dict(evidence=h,input=proposed[p]) for p,h in merged.items() if p in proposed and h != proposed[p]}
    evidence_protected = {p:dict(evidence=h,protected=approved_protected[p]) for p,h in merged.items() if p in approved_protected and h != approved_protected[p]}
    intersections = {p:dict(evidence=h,protected=approved_protected[p]) for p,h in merged.items() if p in approved_protected}
    return merged,collisions,evidence_inputs,evidence_protected,intersections


raw_merge,raw_collisions,raw_inputs,raw_protected,raw_intersections = conflicts(base['evidence'])
fixed_merge,fixed_collisions,fixed_inputs,fixed_protected,fixed_intersections = conflicts(resolved)
require(set(raw_inputs) == set(raw_protected) == {logical} and not raw_collisions,'Unexpected actual raw conflict set')
require(not fixed_collisions and not fixed_inputs and not fixed_protected,'R2 actual mapping still conflicts')
unchanged = []
for relative in sorted(base['evidence'].keys()&base['inputs'].keys()):
    if relative != logical:
        require(coverage[relative] == dict(path=relative,sha256=base['evidence'][relative])
                and sha(ROOT/relative) == base['evidence'][relative],'Same-value historical path became an exemption')
        unchanged.append(relative)
require(len(unchanged) == 8,'Wrong retained same-value intersection set')
for relative,pair in fixed_intersections.items():
    require(pair['evidence'] == pair['protected'],'Unexamined protected/evidence intersection')
replay = dict(path=logical,historicalEvidenceSha256=actual_before,actualCurrentR1Sha256=actual_r1_after,
    originalPredicate='sha(current production path) == historical evidence before',originalPredicateResult=failed_predicate,
    originalWouldRaise='V219 fixed evidence changed: scripts/reverify_release.py',
    resolvedHistoricalWitness=coverage[logical],candidateAfterSha256=proposed[logical],
    currentAfterProtectedIndependently=approved_protected[logical] == proposed[logical])
result = dict(status='passed',scope='actual-1253-row-mapping-and-original-failure-expression-regression',
    candidateHashes={p:c['afterSha256'] for p,c in contract['changes'].items()},proposedInputCount=len(proposed),
    proposedInputSetSha256=hashlib.sha256(json.dumps(proposed,sort_keys=True,separators=(',',':')).encode()).hexdigest(),
    originalEvidenceRows=1253,resolvedEvidenceRows=len(resolved),logicalCoverage=coverage,
    originalEvidenceInputOverlap=9,sameValueOverlapsStillChecked=unchanged,exactHistoricalWitnessRows=1,
    originalFailureCounterexample=replay,rawMapDigestConflicts=raw_collisions,rawEvidenceInputConflicts=raw_inputs,
    rawEvidenceProtectedConflicts=raw_protected,resolvedMapDigestConflicts=fixed_collisions,
    resolvedEvidenceInputConflicts=fixed_inputs,resolvedEvidenceProtectedConflicts=fixed_protected,
    completeResolvedEvidenceProtectedIntersections=fixed_intersections,protectedEntries=len(approved_protected),
    consumedActualMapCounts={origin:len(mapping) for origin,mapping in maps},resolvedCombinedEvidenceEntries=len(fixed_merge),
    priorRoutesAndFunctionsAstUnchanged=True,commonRunAstUnchanged=True,fullVerifierBytesUnchanged=True,finalVerifierAssertions=assertions,
    executedOnlyCandidateResolverDefinition=True,syntheticOrUnitCasesRun=False,approvalFreezeFabricated=False,
    fullValidateRun=False,fullInventoryRecomputed=False,oldAuditTreeRehashed=False,productionWrites=False,releaseAccepted=False,
    boundary='Real pinned maps plus concrete candidate source-derived current map. All PRESENT evidence/protected intersections checked; future independent R2 review/freeze evidence does not yet exist and must be checked at formal preflight. No full gate execution or unrelated evidence-file byte sweep.')
with (HERE/'ACTUAL-MAP-VALIDATION.json').open('x',encoding='utf-8') as output:
    json.dump(result,output,ensure_ascii=False,indent=2)
    output.write('\n')
with (HERE/'PROPOSED-INPUTS.json').open('x',encoding='utf-8') as output:
    json.dump(dict(scope='source-derived-candidate-input-map-only',inputs=proposed,inputSetSha256=result['proposedInputSetSha256'],
        isApprovalFreeze=False,frozen=False),output,ensure_ascii=False,indent=2)
    output.write('\n')
print(json.dumps(dict(status='passed',candidateReverifySha256=proposed[logical],proposedInputSetSha256=result['proposedInputSetSha256'],
    originalEvidenceRows=1253,retainedLogicalRows=len(coverage),sameValueOverlapsStillChecked=len(unchanged),
    originalFailureReproduced=not failed_predicate,rawConflicts=len(raw_protected),resolvedConflicts=len(fixed_protected),
    checkedProtectedIntersections=len(fixed_intersections),commonRunAstUnchanged=True,finalVerifierAssertions=70,
    fullValidateRun=False,productionWrites=False),ensure_ascii=False,indent=2),flush=True)
