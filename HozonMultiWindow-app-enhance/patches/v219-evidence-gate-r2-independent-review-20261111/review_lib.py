"""Bounded independent R2 inspection. Never calls a release gate or writes production."""
import ast
import copy
import hashlib
import json
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
CAND = ROOT / 'patches/v219-evidence-gate-r2-implementation-20261111'
OUT = ROOT / 'patches/verify-const16-v219-r2-20261111'
LOGICAL = 'scripts/reverify_release.py'
BEFORE = 'dd2e72ff06e1d08dd6d3257c6ab22bb31c187b33e257062ffd855f2f5400f932'
AFTER = 'c78a6621d5aca8cb0c38d5b96bf9f70aa617c477493f345f691bedf4b7feb0c5'
VERIFIER = 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073'
CAND_SHA = 'c4fbbcfc0e049b5d7e156f81b6fe8db55687387f63c1c1ea2ed41dece642980b'
CAND_SEAL = '173365318478bdb2a2ee284e7dd31689c345d556dad729af201a9c31ea8724f3'
BASE = {'path': 'patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json',
        'sha256': 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'}
R1 = {'path': 'patches/verify-const16-v219-20261111/FREEZE.json',
      'sha256': 'bc7dacb3b4c1aa0aec2565eea00e5021c9191adda9d815316c834fc1f615f2f8'}
BUILD = 'multiwindow-05.33.33-20261111-022802529'
INPUT_SHA = '9dc2dba71ff9df7f3daa4222cc5bd9ad3167d39edd627a9cbc8c1b868971140b'


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(path):
    with Path(path).open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def load(path):
    return json.loads(Path(path).read_bytes())


def digest_map(values):
    return hashlib.sha256(json.dumps(values, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def located(relative):
    require(isinstance(relative, str) and relative and '\\' not in relative and ':' not in relative,
            'Expected relative POSIX path: ' + str(relative))
    require(all(p not in ('', '.', '..') for p in relative.split('/')), 'Unsafe relative path')
    path = ROOT / relative
    require(path.resolve().is_relative_to(ROOT), 'Path escaped root')
    for part in (path, *path.parents):
        require(not part.is_symlink() and not getattr(part, 'is_junction', lambda: False)(), 'Linked path')
        if part == ROOT:
            break
    return path


def write_new(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def inventory():
    # Independent implementation of the pinned production inventory contract.
    decoded = ROOT / 'target/decoded'
    files = [p for p in sorted(decoded.rglob('*')) if p.is_file()
             and not any(x in {'build', 'dist', '__pycache__'} for x in p.relative_to(decoded).parts)]
    for relative, pattern in (('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')):
        files.extend(sorted((ROOT / relative).rglob(pattern)))
    with ThreadPoolExecutor(max_workers=8) as pool:
        values = list(pool.map(sha, files))
    result = {p.relative_to(ROOT).as_posix(): h for p, h in zip(files, values)}
    require(len(result) == len(files), 'Duplicate production inventory path')
    return dict(sorted(result.items()))


def merged(*maps):
    result = {}
    for mapping in maps:
        for path, value in mapping.items():
            require(path not in result or result[path] == value, 'Evidence digest conflict: ' + path)
            result[path] = value
    return result


def fixed_sources():
    require(Path.cwd().resolve() == ROOT and not sys.flags.optimize and sys.dont_write_bytecode,
            'Use fixed cwd and Python -B without optimization')
    require(Path(sys.executable).resolve() == Path(load(ROOT / 'metadata/local-tools.json')['python']).resolve(),
            'Use the configured Python executable')
    require(sha(CAND / 'SHA256.json') == CAND_SHA and sha(CAND / 'SEAL.json') == CAND_SEAL,
            'Fixed R2 candidate changed')
    manifest = load(CAND / 'SHA256.json')
    actual = {p.relative_to(ROOT).as_posix() for p in CAND.rglob('*') if p.is_file()
              and p.name not in ('SHA256.json', 'SEAL.json')}
    require(actual == manifest['files'].keys(), 'R2 payload file set changed')
    for relative, row in manifest['files'].items():
        path = located(relative)
        require(path.resolve().is_relative_to(CAND) and path.stat().st_size == row['sizeBytes']
                and sha(path) == row['sha256'], 'R2 payload changed: ' + relative)
    for reference in (BASE, R1):
        require(sha(located(reference['path'])) == reference['sha256'], 'Original freeze changed')
    pins = load(CAND / 'SOURCE-PINS.json')['externalReferences']
    for relative, row in pins.items():
        path = located(relative)
        require(path.stat().st_size == row['sizeBytes'] and sha(path) == row['sha256'],
                'Fixed external source changed: ' + relative)
    contract = load(CAND / 'CANDIDATE.json')
    require(contract['futureFreezePath'] == (OUT / 'FREEZE.json').relative_to(ROOT).as_posix()
            and contract['incrementalChanges'] == {LOGICAL: {'beforeSha256': BEFORE, 'afterSha256': AFTER}}
            and contract['preservedR1Freeze'] == R1, 'Wrong R2 incremental contract')
    old = ast.parse((CAND / 'r1/scripts/reverify_release.py').read_bytes())
    new = ast.parse((CAND / 'candidate/scripts/reverify_release.py').read_bytes())
    trimmed = copy.deepcopy(new)
    def function(tree, name):
        return next(n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == name)
    for name in ('resolve_v219_historical_evidence', 'validate_v219_r2'):
        trimmed.body.remove(function(trimmed, name))
    route = ast.parse("if freeze_path == ROOT / 'patches/verify-const16-v219-r2-20261111/FREEZE.json':\n return validate_v219_r2(old_audit, freeze_path, plan_path, config, receipt)").body[0]
    validate = function(trimmed, 'validate')
    routes = [n for n in validate.body if ast.dump(n) == ast.dump(route)]
    require(len(routes) == 1, 'R2 route differs')
    validate.body.remove(routes[0])
    require(ast.dump(old) == ast.dump(trimmed), 'Old routes/common run modified')
    require(sha(CAND / 'candidate/scripts/verify_release.py') == VERIFIER
            and sum(isinstance(n, ast.Assert) for n in ast.walk(ast.parse(
                (CAND / 'candidate/scripts/verify_release.py').read_bytes()))) == 70,
            'Final verifier changed')
    namespace = dict(ROOT=ROOT, sha=sha, located=located, read_json=load, require=require)
    node = function(new, 'resolve_v219_historical_evidence')
    exec(compile(ast.Module(body=[node], type_ignores=[]), 'fixed-r2-resolver-only', 'exec'), namespace)
    return contract, manifest, namespace['resolve_v219_historical_evidence']


def mandatory(contract, manifest):
    values = {p: row['sha256'] for p, row in load(CAND / 'SOURCE-PINS.json')['externalReferences'].items()}
    values.update({p: row['sha256'] for p, row in manifest['files'].items()})
    values[(CAND / 'SHA256.json').relative_to(ROOT).as_posix()] = CAND_SHA
    values[(CAND / 'SEAL.json').relative_to(ROOT).as_posix()] = CAND_SEAL
    return values


def inspect(mode='before', extra=None, check_bytes=True):
    contract, candidate_manifest, resolver = fixed_sources()
    original, r1 = load(located(BASE['path'])), load(located(R1['path']))
    live = inventory()
    proposed = dict(r1['inputs'], **{LOGICAL: AFTER})
    expected_live = r1['inputs'] if mode == 'before' else proposed
    require(live == expected_live and len(live) == 14645, 'Production inventory drift: ' +
            json.dumps(sorted(p for p in live.keys() | expected_live.keys() if live.get(p) != expected_live.get(p))))
    require(digest_map(proposed) == INPUT_SHA, 'Unexpected proposed R2 inventory')
    require({p for p in r1['inputs'].keys() | proposed.keys() if r1['inputs'].get(p) != proposed.get(p)} == {LOGICAL},
            'Incremental scope exceeds one file')
    require({p for p in original['inputs'].keys() | proposed.keys() if original['inputs'].get(p) != proposed.get(p)}
            == set(contract['changes']) == {LOGICAL, 'scripts/verify_release.py'}, 'Overall scope exceeds two tools')
    for p, change in contract['changes'].items():
        require(change == {'beforeSha256': original['inputs'][p], 'afterSha256': proposed[p]}, 'Wrong overall delta')
    failed_manifest = load(located('patches/v219-sr-routing-diagnostics-release-20261111/FAILED-SHA256.json'))
    audit = ROOT / r1['originalAudit']
    inv_path = audit / 'invocation.json'
    require(sha(inv_path) == failed_manifest['files'][inv_path.relative_to(ROOT).as_posix()]['sha256'],
            'Original invocation changed')
    inv = load(inv_path)
    old_protected = {Path(p).relative_to(ROOT).as_posix(): h for p, h in inv['protectedHashes'].items()}
    require(len(old_protected) == len(inv['protectedHashes']) == 14648, 'Protected map changed')
    protected = dict(old_protected)
    for p in contract['changes']:
        require(old_protected[p] == original['inputs'][p], 'Original protected delta differs')
        protected[p] = proposed[p]
    resolved, coverage = resolver(original, proposed, contract['historicalEvidenceBindings'])
    r1_review = load(located(r1['independentReview']['path']))
    require(sha(located(r1['independentReview']['path'])) == r1['independentReview']['sha256'], 'R1 review changed')
    artifacts = merged(r1['evidence'], r1_review['artifacts'], mandatory(contract, candidate_manifest), extra or {})
    require(not artifacts.keys() & proposed.keys(), 'New immutable artifacts overlap production inputs')
    evidence = merged(resolved, artifacts)
    intersections = {p: {'evidence': h, 'protected': protected[p]} for p, h in evidence.items() if p in protected}
    require(all(pair['evidence'] == pair['protected'] for pair in intersections.values()), 'Protected/evidence conflict')
    require(not {p for p in evidence.keys() & proposed.keys() if evidence[p] != proposed[p]}, 'Evidence/input conflict')
    overlaps = sorted(original['evidence'].keys() & original['inputs'].keys())
    require(len(overlaps) == 9 and len(coverage) == len(resolved) == 1253, 'Historical coverage differs')
    same = [p for p in overlaps if p != LOGICAL]
    require(len(same) == 8 and all(coverage[p] == {'path': p, 'sha256': original['evidence'][p]}
                                 and live[p] == original['evidence'][p] for p in same), 'Same-value guard lost')
    raw_conflicts = {p for p in original['evidence'].keys() & protected.keys()
                     if original['evidence'][p] != protected[p]}
    require(raw_conflicts == {LOGICAL} and protected[LOGICAL] == AFTER, 'Original counterexample/protection differs')
    if check_bytes:
        # This is a bounded named evidence/protected read, never a recursive old-audit scan.
        all_live = dict(old_protected)
        for p in contract['changes']:
            all_live[p] = live[p]
        to_hash = merged(all_live, evidence)
        def check(item):
            p, h = item
            actual = live[p] if p in live else sha(located(p))
            require(actual == h, 'Current protected/evidence bytes differ: ' + p)
        with ThreadPoolExecutor(max_workers=8) as pool:
            list(pool.map(check, to_hash.items()))
    build_path = audit / 'build-result.json'
    require(sha(build_path) == failed_manifest['files'][build_path.relative_to(ROOT).as_posix()]['sha256'],
            'Original build receipt changed')
    build = load(build_path)
    require(build['buildId'] == r1['buildId'] == BUILD and build['exitCode'] == 0, 'Wrong original build')
    require(build['artifacts'] == r1['artifacts'] and len(build['artifacts']) == 4, 'Wrong original artifacts')
    if check_bytes:
        for row in build['artifacts']:
            path = Path(row['path']).resolve()
            require(path.parent == ROOT / 'out' and path.stat().st_size == row['size'] and sha(path) == row['sha256'],
                    'Original signed artifact changed')
    result = dict(status='passed', scope='independent-real-maps-and-source-derived-r2-inventory',
                  liveMode=mode, liveInputCount=len(live), liveInputSetSha256=digest_map(live),
                  proposedInputCount=len(proposed), proposedInputSetSha256=digest_map(proposed),
                  incrementalChangedPaths=[LOGICAL], overallChangedPaths=sorted(contract['changes']),
                  originalFailureCounterexample={'historicalSha256': original['evidence'][LOGICAL],
                    'actualLiveSha256': live[LOGICAL], 'oldPredicateResult': live[LOGICAL] == original['evidence'][LOGICAL]},
                  historicalLogicalRows=len(coverage), historicalPhysicalRows=len(resolved), historicalCoverage=coverage,
                  sameValueOverlapsStillChecked=same, completeEvidenceProtectedIntersections=intersections,
                  protectedEntries=len(protected), immutableArtifactEntries=len(artifacts), combinedEvidenceEntries=len(evidence),
                  currentAfterProtectedSha256=protected[LOGICAL], finalVerifierAssertions=70,
                  oldRoutesAndCommonRunUnchanged=True, evidenceBytesChecked=check_bytes,
                  originalSignedArtifactsChecked=check_bytes, fullValidateRun=False, fullFinalVerifierRun=False,
                  oldAuditTreeRehashed=False, approvalFreezeFabricated=False, candidateApplied=False,
                  productionWrites=False, releaseAccepted=False)
    return result, artifacts, proposed, contract, build
