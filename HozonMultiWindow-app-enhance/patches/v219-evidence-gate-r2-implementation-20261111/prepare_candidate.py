"""Produce exact R2 reverify candidate from fixed applied R1 bytes; no production mutation."""
import ast
import difflib
import hashlib
import json
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
R1 = ROOT/'patches/v219-const16-verifier-candidate-20261111'
DESIGN = ROOT/'patches/v219-evidence-gate-r2-candidate-20261111'
PREFIX = HERE.relative_to(ROOT).as_posix()


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(relative,raw):
    path = HERE/relative
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open('xb') as output:
        output.write(raw)


def replace_once(text,before,after):
    assert text.count(before) == 1,before
    return text.replace(before,after)


assert Path.cwd().resolve() == ROOT and not __import__('sys').flags.optimize
assert sha(DESIGN/'DESIGN-SHA256.json') == 'ccaf961216756314a1baee6b85721afcf437f5bf85e9436794c6111b57bf05ea'
assert sha(R1/'SHA256.json') == '20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2'
assert sha(ROOT/'scripts/reverify_release.py') == 'dd2e72ff06e1d08dd6d3257c6ab22bb31c187b33e257062ffd855f2f5400f932'
assert sha(ROOT/'scripts/verify_release.py') == 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073'
for relative in ('scripts/verify_release.py','scripts/reverify_release.py'):
    save('r1/'+relative,(ROOT/relative).read_bytes())
    save('before/'+relative,(R1/'before'/relative).read_bytes())
for relative in ('scripts/build_release.py','metadata/build-baseline.json'):
    save('before/'+relative,(ROOT/relative).read_bytes())
original = (ROOT/'scripts/reverify_release.py').read_bytes()
text = original.decode('utf-8').replace('\r\n','\n')
module = ast.parse(text)
node = next(n for n in module.body if isinstance(n,ast.FunctionDef) and n.name == 'validate_v219')
gate = '\n'.join(text.splitlines()[node.lineno-1:node.end_lineno])+'\n'
gate = replace_once(gate,'def validate_v219(', 'def validate_v219_r2(')
gate = gate.replace('patches/v219-const16-verifier-candidate-20261111/',PREFIX+'/')
gate = replace_once(gate,"    # V219-only verification repair; all prior contracts and public run remain exact.\n",
    "    # R2 preserves the complete R1 gate and routes; historical before evidence is resolved separately.\n")
gate = replace_once(gate,"    current = inventory()\n",'''    r1_reference = {'path': 'patches/verify-const16-v219-20261111/FREEZE.json',
                    'sha256': 'bc7dacb3b4c1aa0aec2565eea00e5021c9191adda9d815316c834fc1f615f2f8'}
    failed_precheck_reference = {'path': 'patches/verify-const16-v219-20261111/PREFLIGHT-FAILED.json',
                                'sha256': '82c598ba7db962ba3db21dce98f822b176e00cc9e2055af744b8e38539fb17f6'}
    require(receipt['preservedR1Freeze'] == r1_reference and receipt['failedPrecheck'] == failed_precheck_reference,
            'V219 R2 does not preserve exact R1 failure')
    require(sha(located(r1_reference['path'])) == r1_reference['sha256']
            and sha(located(failed_precheck_reference['path'])) == failed_precheck_reference['sha256'],
            'V219 R2 preserved R1 proof changed')
    r1 = read_json(located(r1_reference['path']))
    precheck = read_json(located(failed_precheck_reference['path']))
    require(precheck['exitCode'] == 1 and precheck['rootSession'] == 88631
            and precheck['terminalChunk'] == '70472e' and precheck['fullEntryStarted'] is False,
            'V219 R2 original preflight failure changed')
    current = inventory()
    require({p for p in r1['inputs'].keys() | current.keys() if r1['inputs'].get(p) != current.get(p)}
            == {'scripts/reverify_release.py'}
            and r1['inputs']['scripts/reverify_release.py'] == 'dd2e72ff06e1d08dd6d3257c6ab22bb31c187b33e257062ffd855f2f5400f932'
            and current['scripts/verify_release.py'] == 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073',
            'V219 R2 incremental repair exceeds reverify gate')
''')
gate = replace_once(gate,"    for relative in allowed:\n",'''    require(candidate['preservedR1Freeze'] == r1_reference and candidate['failedPrecheck'] == failed_precheck_reference
            and candidate['historicalEvidenceBindings'] == receipt['historicalEvidenceBindings']
            and candidate['incrementalChanges'] == {'scripts/reverify_release.py': {
                'beforeSha256': r1['inputs']['scripts/reverify_release.py'],
                'afterSha256': current['scripts/reverify_release.py']}}, 'V219 R2 fixed candidate linkage differs')
    for relative in allowed:
''')
gate = replace_once(gate,"    for axis in ('standards', 'spec', 'tools'):\n",'''    require(review['preservedR1Freeze'] == r1_reference and review['failedPrecheck'] == failed_precheck_reference
            and review['historicalEvidenceBindings'] == receipt['historicalEvidenceBindings'],
            'V219 R2 review omits exact historical/current separation')
    for axis in ('standards', 'spec', 'tools'):
''')
gate = replace_once(gate,"    mandatory[comparison_relative] = comparison_expected\n",'''    prior_candidate_relative = 'patches/v219-const16-verifier-candidate-20261111/SHA256.json'
    prior_candidate_sha = '20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2'
    require(sha(located(prior_candidate_relative)) == prior_candidate_sha, 'V219 R2 prior candidate proof changed')
    prior_candidate = read_json(located(prior_candidate_relative))
    prior_comparison_relative = 'patches/v219-const16-verifier-candidate-20261111/FROZEN-METHOD-COMPARISON.json'
    require(comparison_expected == prior_candidate['files'][prior_comparison_relative]['sha256']
            and sha(located(prior_comparison_relative)) == comparison_expected,
            'V219 R2 changed the reused unchanged-verifier comparison')
    mandatory[comparison_relative] = comparison_expected
    mandatory[prior_candidate_relative] = prior_candidate_sha
    mandatory[prior_comparison_relative] = comparison_expected
    mandatory[r1_reference['path']] = r1_reference['sha256']
    mandatory[failed_precheck_reference['path']] = failed_precheck_reference['sha256']
''')
gate = replace_once(gate,"    evidence = {}\n    for mapping in (original['evidence'], receipt['evidence'], review['artifacts'], mandatory):\n",'''    historical, historical_coverage = resolve_v219_historical_evidence(
        original, current, receipt['historicalEvidenceBindings'])
    require(len(historical_coverage) == len(original['evidence']) == 1253,
            'V219 R2 historical logical coverage is incomplete')
    evidence = {}
    for mapping in (historical, receipt['evidence'], review['artifacts'], mandatory):
''')
save('validate_v219_r2.fragment.py',gate.encode('utf-8'))
helper = (HERE/'historical_evidence.fragment.py').read_text(encoding='utf-8').rstrip()+'\n\n\n'
route = "    if freeze_path == ROOT / 'patches/verify-const16-v219-20261111/FREEZE.json':\n"
new_route = "    if freeze_path == ROOT / 'patches/verify-const16-v219-r2-20261111/FREEZE.json':\n        return validate_v219_r2(old_audit, freeze_path, plan_path, config, receipt)\n"
candidate = replace_once(text,route,new_route+route)
candidate = replace_once(candidate,'def run(old_audit_value, freeze_value, plan_path):',
    helper+gate+'\n\n'+'def run(old_audit_value, freeze_value, plan_path):')
candidate_bytes = candidate.replace('\n','\r\n').encode('utf-8')
ast.parse(candidate_bytes)
save('candidate/scripts/reverify_release.py',candidate_bytes)
save('candidate/scripts/verify_release.py',(ROOT/'scripts/verify_release.py').read_bytes())
save('diffs/reverify_release.from-r1.diff',''.join(difflib.unified_diff(original.decode().splitlines(keepends=True),
    candidate_bytes.decode().splitlines(keepends=True),fromfile='r1/scripts/reverify_release.py',tofile='candidate/scripts/reverify_release.py')).encode('utf-8'))
for relative in ('scripts/verify_release.py','scripts/reverify_release.py'):
    save('diffs/'+Path(relative).name+'.from-base.diff',''.join(difflib.unified_diff(
        (HERE/'before'/relative).read_bytes().decode().splitlines(keepends=True),
        (HERE/'candidate'/relative).read_bytes().decode().splitlines(keepends=True),
        fromfile='before/'+relative,tofile='candidate/'+relative)).encode('utf-8'))
save('FROZEN-METHOD-COMPARISON.json',(R1/'FROZEN-METHOD-COMPARISON.json').read_bytes())
analysis = read(DESIGN/'EVIDENCE-CONFLICT-ANALYSIS.json')
witness = analysis['exactHistoricalEvidenceResolution']['scripts/reverify_release.py']['beforeWitness']
bindings = {'scripts/reverify_release.py':dict(origin='baseFreeze.evidence',logicalPath='scripts/reverify_release.py',
    historicalSha256=witness['sha256'],beforeWitness=witness,witnessManifest=dict(path=R1.relative_to(ROOT).as_posix()+'/SHA256.json',
        sha256='20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2'))}
changes = {p:dict(beforeSha256=sha(HERE/'before'/p),afterSha256=sha(HERE/'candidate'/p))
           for p in ('scripts/verify_release.py','scripts/reverify_release.py')}
contract = dict(schemaVersion=1,scope='verification-only-candidate',revision='V2.0.19',candidateRevision='r2',
    changes=changes,incrementalChanges={'scripts/reverify_release.py':dict(beforeSha256=sha(HERE/'r1/scripts/reverify_release.py'),
                                                                      afterSha256=changes['scripts/reverify_release.py']['afterSha256'])},
    preservedR1Freeze=dict(path='patches/verify-const16-v219-20261111/FREEZE.json',sha256='bc7dacb3b4c1aa0aec2565eea00e5021c9191adda9d815316c834fc1f615f2f8'),
    failedPrecheck=dict(path='patches/verify-const16-v219-20261111/PREFLIGHT-FAILED.json',sha256='82c598ba7db962ba3db21dce98f822b176e00cc9e2055af744b8e38539fb17f6'),
    historicalEvidenceBindings=bindings,baselineSha256=sha(HERE/'before/metadata/build-baseline.json'),
    methodComparisonReuse=dict(path=(R1/'FROZEN-METHOD-COMPARISON.json').relative_to(ROOT).as_posix(),sha256=sha(R1/'FROZEN-METHOD-COMPARISON.json'),
        verifierUnchanged=True,newMethodComparisonRun=False),
    futureFreezePath='patches/verify-const16-v219-r2-20261111/FREEZE.json',originalEvidenceRows=1253,
    candidateApplied=False,fullFinalVerifierRun=False,fullValidateRun=False,unitTestsAddedOrRun=False,productionWrites=False,releaseAccepted=False)
save('CANDIDATE.json',(json.dumps(contract,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
print(json.dumps(dict(status='candidate-produced',changes=changes,incrementalChanges=contract['incrementalChanges'],
    historicalWitnesses=1,productionWrites=False,fullValidateRun=False),ensure_ascii=False,indent=2),flush=True)
