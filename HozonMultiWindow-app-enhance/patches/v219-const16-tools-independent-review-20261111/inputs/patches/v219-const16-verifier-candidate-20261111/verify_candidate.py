"""Read-only candidate seal verification; no builds, final verifier, devices or synthetic cases."""
import argparse
import ast
import difflib
import hashlib
import json
import re
import sys
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
FAILURE = ROOT / 'patches/v219-sr-routing-diagnostics-release-20261111'
FAILURE_SHA = 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'
BASE_SHA = 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'
ALLOWED = {'scripts/verify_release.py', 'scripts/reverify_release.py'}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            value.update(block)
    return value.hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def at(relative):
    require(isinstance(relative, str) and relative and '\\' not in relative and ':' not in relative,
            'Invalid manifest path')
    part = Path(relative)
    require(not part.is_absolute() and '..' not in part.parts, 'Path traversal')
    return ROOT / part


def check_row(path, row):
    require(path.is_file() and not path.is_symlink() and path.stat().st_size == row['sizeBytes']
            and sha(path) == row['sha256'], 'Payload mismatch: ' + str(path))


def dump(node):
    return ast.dump(node, include_attributes=False)


def function(module, name):
    values = [n for n in module.body if isinstance(n, ast.FunctionDef) and n.name == name]
    require(len(values) == 1, 'Missing/duplicate function ' + name)
    return values[0]


def check_ast():
    old = ast.parse((HERE / 'before/scripts/verify_release.py').read_bytes())
    new = ast.parse((HERE / 'candidate/scripts/verify_release.py').read_bytes())
    assignment = next(n for n in new.body if isinstance(n, ast.Assign)
                      and any(isinstance(t, ast.Name) and t.id == '_const16_literal' for t in n.targets))
    exact = ast.parse("_const16_literal = re.compile(r'^(const/16 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')").body[0]
    require(dump(assignment) == dump(exact), 'Strict const16 syntax changed')
    new.body.remove(assignment)
    loop = next(n for n in function(new, 'normalized').body if isinstance(n, ast.For))
    const4 = next(n for n in loop.body if isinstance(n, ast.If))
    expected = ast.parse("""
if line == 'const/16' or line.startswith('const/16 '):
    matched = _const16_literal.fullmatch(line)
    if not matched:
        raise ValueError('Invalid const/16 literal form: ' + signature)
    literal = matched[2]
    value = int(literal, 16 if '0x' in literal else 10)
    if not -32768 <= value <= 32767:
        raise ValueError('const/16 literal outside signed 16-bit range: ' + signature)
    line = matched[1] + str(value)
""").body[0]
    require(len(const4.orelse) == 1 and dump(const4.orelse[0]) == dump(expected), 'const16 branch changed')
    const4.orelse = []
    require(dump(new) == dump(old), 'Other verifier code changed')
    old_r = ast.parse((HERE / 'before/scripts/reverify_release.py').read_bytes())
    new_r = ast.parse((HERE / 'candidate/scripts/reverify_release.py').read_bytes())
    gate = function(new_r, 'validate_v219')
    require(dump(gate) == dump(function(ast.parse((HERE / 'validate_v219.fragment.py').read_bytes()), 'validate_v219')),
            'V219 gate fragment mismatch')
    new_r.body.remove(gate)
    validate = function(new_r, 'validate')
    route = ast.parse("""
if freeze_path == ROOT / 'patches/verify-const16-v219-20261111/FREEZE.json':
    return validate_v219(old_audit, freeze_path, plan_path, config, receipt)
""").body[0]
    matches = [n for n in validate.body if dump(n) == dump(route)]
    require(len(matches) == 1, 'V219 route mismatch')
    validate.body.remove(matches[0])
    require(dump(new_r) == dump(old_r), 'Common/historical continuation changed')


def main(expected):
    require(Path.cwd().resolve() == ROOT and not sys.flags.optimize, 'Wrong cwd or disabled assertions')
    require(re.fullmatch(r'[0-9a-f]{64}', expected) is not None, 'Fixed SHA-256 required')
    require(sha(HERE / 'SHA256.json') == expected, 'Candidate manifest differs from fixed expected digest')
    manifest, seal = read(HERE / 'SHA256.json'), read(HERE / 'SEAL.json')
    require(manifest['scope'] == 'verification-only-candidate' and manifest['releaseAccepted'] is False
            and manifest['algorithm'] == 'SHA-256', 'Wrong candidate manifest scope')
    excluded = {'SHA256.json', 'SEAL.json'}
    paths = {p.relative_to(ROOT).as_posix(): p for p in HERE.rglob('*')
             if p.is_file() and p.relative_to(HERE).as_posix() not in excluded}
    require(paths.keys() == manifest['files'].keys(), 'Candidate payload set changed')
    for relative, path in paths.items():
        require(path.resolve().is_relative_to(HERE) and not path.is_symlink(), 'Candidate path escaped')
        check_row(path, manifest['files'][relative])
    require(seal['manifestSha256'] == expected and seal['payloadFiles'] == len(paths)
            and seal['payloadBytes'] == sum(p.stat().st_size for p in paths.values()), 'Candidate seal mismatch')
    require(all(seal[k] is False for k in ('releaseAccepted', 'candidateApplied', 'fullFinalVerifierRun',
                                         'sameArtifactContinuationRun', 'runtimeVerified')), 'Candidate overclaims acceptance')
    contract = read(HERE / 'CANDIDATE.json')
    require(contract['scope'] == 'verification-only-candidate' and set(contract['changes']) == ALLOWED
            and contract['releaseAccepted'] is False, 'Wrong candidate contract')
    for relative, change in contract['changes'].items():
        before, after = HERE / 'before' / relative, HERE / 'candidate' / relative
        require(sha(before) == change['beforeSha256'] and sha(after) == change['afterSha256'], 'Candidate delta mismatch')
        delta = ''.join(difflib.unified_diff(before.read_bytes().decode('utf-8').splitlines(keepends=True),
                                           after.read_bytes().decode('utf-8').splitlines(keepends=True),
                                           fromfile='before/' + relative, tofile='candidate/' + relative))
        require((HERE / 'diffs' / (Path(relative).name + '.diff')).read_bytes() == delta.encode('utf-8'), 'Diff mismatch')
    check_ast()
    require(sha(FAILURE / 'FAILED-SHA256.json') == FAILURE_SHA, 'Original failure manifest changed')
    require(sha(HERE / 'provenance/FREEZE.snapshot.json') == BASE_SHA, 'Base freeze changed')
    failed, frozen = read(FAILURE / 'FAILED-SHA256.json'), read(HERE / 'provenance/FREEZE.snapshot.json')
    require(failed['releaseAccepted'] is False and contract['originalFailureManifestSha256'] == FAILURE_SHA
            and contract['baseFreezeSha256'] == BASE_SHA, 'Original failure binding changed')
    for relative in ALLOWED:
        require(contract['changes'][relative]['beforeSha256'] == frozen['inputs'][relative], 'Wrong original verifier')
    baseline = HERE / 'before/metadata/build-baseline.json'
    require(sha(baseline) == contract['historicalBaselineSha256'] == frozen['inputs']['metadata/build-baseline.json'],
            'Historical baseline changed')
    compare = read(HERE / 'FROZEN-METHOD-COMPARISON.json')
    expected_counts = dict(classes=184, methods=1631, originalMismatchingMethods=5, candidateMismatchingMethods=0,
                           closedLiteralPairs=18, otherNormalizedLinesChanged=0, matchingMethodsRemainMatching=1626,
                           transformedRealConst16Rows=1794)
    require(compare['status'] == 'passed' and all(compare[k] == v for k, v in expected_counts.items()), 'Incomplete corpus result')
    require(compare['candidateVerifierSha256'] == contract['changes']['scripts/verify_release.py']['afterSha256']
            and compare['originalFailureManifestSha256'] == FAILURE_SHA, 'Comparison version mismatch')
    require(len(compare['classResults']) == 184 and len(compare['methodResults']) == 1631
            and len(compare['closedPairs']) == 18 and len(compare['transformedRows']) == 1794, 'Corpus details missing')
    require(all(m['candidateEqual'] for m in compare['methodResults'])
            and sum(not m['originalEqual'] for m in compare['methodResults']) == 5, 'Method result mismatch')
    for relative, row in compare['consumedSealedEvidence'].items():
        require(failed['files'][relative] == row, 'Consumed source not in fixed failure seal')
    snapshots = set()
    for result in compare['classResults']:
        require(result['metadataFieldsAndMethodSetsUnchanged'] and result['candidateWholeClassEqual'], 'Whole-class mismatch')
        for row in result['inputs'].values():
            path = at(row['path'])
            require(path.resolve().is_relative_to(HERE / 'frozen-inputs'), 'Corpus snapshot escaped')
            check_row(path, row)
            require(failed['files'][row['sealedOriginal']] == {k: row[k] for k in ('sha256', 'sizeBytes')},
                    'Snapshot differs from fixed signed/source evidence')
            snapshots.add(row['path'])
    require(len(snapshots) == 368, 'Wrong snapshot count')
    for row in compare['transformedRows']:
        pattern = r'^(const/16 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$'
        matched = re.fullmatch(pattern, row['before'])
        require(matched is not None, 'Malformed transformed row')
        value = int(matched[2], 16 if '0x' in matched[2] else 10)
        require(-32768 <= value <= 32767 and row['signed16Value'] == value
                and row['after'] == matched[1] + str(value), 'Non-equivalent row transformation')
    audit = read(HERE / 'STRUCTURAL-AND-RANGE-AUDIT.json')
    require(audit['status'] == 'passed' and audit['candidateHashes'] == {p:c['afterSha256'] for p,c in contract['changes'].items()}
            and audit['verifierAssertionsBefore'] == audit['verifierAssertionsAfter'] == 70
            and audit['realConst16Rows'] == 1812 and audit['malformedRealRows'] == audit['outOfRangeRealRows'] == 0,
            'Structural/range audit mismatch')
    for key in ('const4AstUnchanged', 'otherVerifierAstUnchanged', 'historicalContinuationFunctionsUnchanged',
                'commonRunAstUnchanged', 'strictSyntaxFullmatchBeforeNumericUse', 'bareConst16Rejected',
                'numericWrapOrMaskAbsent', 'noSyntheticOrUnitCasesRun', 'approvedFreezeValidationNotExecuted'):
        require(audit[key] is True, 'Structural proof missing: ' + key)
    before, after = read(HERE / 'STATE-BEFORE.json'), read(HERE / 'STATE-AFTER.json')
    require(before['status'] == after['status'] == 'passed', 'Frozen state failed')
    for key in ('inputCount', 'inputSetSha256', 'originalAudit', 'originalAuditTree', 'artifacts', 'allOutputs'):
        require(before[key] == after[key], 'Candidate phase production drift: ' + key)
    require(after['inputCount'] == 14645 and after['inputSetSha256'] == frozen['inputSetSha256'], 'Wrong production input set')
    prefix = after['originalAudit'] + '/'
    hashes = {p[len(prefix):]: row['sha256'] for p,row in failed['files'].items() if p.startswith(prefix)}
    tree = dict(sha256=hashlib.sha256(json.dumps(hashes, sort_keys=True, separators=(',', ':')).encode()).hexdigest(), files=len(hashes))
    require(tree == after['originalAuditTree'], 'Wrong original complete audit tree')
    for path, row in after['artifacts'].items():
        require(compare['artifactsBeforeAndAfter'][path] == dict(sha256=row['sha256'], sizeBytes=row['size']), 'Signed artifact binding differs')
    pins = read(HERE / 'SOURCE-PINS.json')
    require(pins['changes'] == contract['changes'] and pins['currentExternalBindingsActuallyChecked'] is True
            and pins['originalFailureManifest']['sha256'] == FAILURE_SHA
            and pins['api'] == 28 and pins['artVersion'] == -1, 'Source/tool pin mismatch')
    for relative,row in pins['localSnapshotsAndScripts'].items():
        check_row(at(relative), row)
    for relative,row in pins['externalEvidence'].items():
        check_row(at(relative), row)
    for local in ('CANDIDATE.json', 'FROZEN-METHOD-COMPARISON.json', 'STRUCTURAL-AND-RANGE-AUDIT.json',
                  'SOURCE-PINS.json', 'STATE-BEFORE.json', 'STATE-AFTER.json'):
        require(seal['keyFiles'][local] == sha(HERE / local), 'Seal key file differs')
    print(json.dumps(dict(status='passed', scope='verification-only-candidate', manifestSha256=expected,
        payloadFiles=len(paths), payloadBytes=seal['payloadBytes'], classes=184, methods=1631,
        originalMismatchingMethods=5, candidateMismatchingMethods=0, closedLiteralPairs=18,
        productionInputDrift=0, originalAuditTree=tree, candidateApplied=False, fullFinalVerifierRun=False,
        releaseAccepted=False, readOnly=True), ensure_ascii=False, indent=2), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--expected-sha256', required=True)
    main(parser.parse_args().expected_sha256)
