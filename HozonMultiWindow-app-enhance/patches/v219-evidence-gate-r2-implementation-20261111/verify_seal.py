"""Read-only concrete R2 seal/source/record inspection; do not execute resolver again or full validation."""
import argparse
import ast
import copy
import hashlib
import json
import sys
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent


def require(ok,message):
    if not ok:
        raise ValueError(message)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def function(module,name):
    return next(n for n in module.body if isinstance(n,ast.FunctionDef) and n.name == name)


def main(expected):
    require(Path.cwd().resolve() == ROOT and not sys.flags.optimize and sys.dont_write_bytecode,'Wrong cwd or flags')
    require(sha(HERE/'SHA256.json') == expected,'Wrong fixed candidate manifest')
    manifest,seal = read(HERE/'SHA256.json'),read(HERE/'SEAL.json')
    require(manifest['scope'] == 'verification-only-candidate' and manifest['candidateRevision'] == 'r2' and manifest['releaseAccepted'] is False,'Wrong scope')
    files = {p.relative_to(ROOT).as_posix():p for p in HERE.rglob('*') if p.is_file() and p.relative_to(HERE).as_posix() not in {'SHA256.json','SEAL.json'}}
    require(files.keys() == manifest['files'].keys(),'Candidate payload set differs')
    for relative,path in files.items():
        row = manifest['files'][relative]
        require(not path.is_symlink() and path.resolve().is_relative_to(HERE) and path.stat().st_size == row['sizeBytes'] and sha(path) == row['sha256'],'Payload differs: '+relative)
    require(seal['manifestSha256'] == expected and seal['payloadFiles'] == len(files)
            and seal['payloadBytes'] == sum(p.stat().st_size for p in files.values()),'Seal differs')
    contract,validation = read(HERE/'CANDIDATE.json'),read(HERE/'ACTUAL-MAP-VALIDATION.json')
    require(sha(HERE/'CANDIDATE.json') == seal['candidateSha256'] and sha(HERE/'ACTUAL-MAP-VALIDATION.json') == seal['validationSha256'],'Key records differ')
    for relative,row in contract['changes'].items():
        require(sha(HERE/'candidate'/relative) == row['afterSha256'] and sha(HERE/'before'/relative) == row['beforeSha256'],'Delta differs')
    require(validation['status'] == 'passed' and validation['originalEvidenceRows'] == validation['resolvedEvidenceRows'] == 1253
            and len(validation['logicalCoverage']) == 1253 and len(validation['sameValueOverlapsStillChecked']) == 8
            and len(validation['completeResolvedEvidenceProtectedIntersections']) == 14
            and validation['originalFailureCounterexample']['originalPredicateResult'] is False
            and validation['originalFailureCounterexample']['currentAfterProtectedIndependently'] is True
            and not validation['resolvedEvidenceProtectedConflicts'] and not validation['resolvedEvidenceInputConflicts']
            and not validation['resolvedMapDigestConflicts'],'Actual map evidence incomplete')
    old,new = [ast.parse((HERE/p/'scripts/reverify_release.py').read_bytes()) for p in ('r1','candidate')]
    trimmed = copy.deepcopy(new)
    for name in ('resolve_v219_historical_evidence','validate_v219_r2'):
        trimmed.body.remove(function(trimmed,name))
    validate = function(trimmed,'validate')
    route = next(n for n in validate.body if isinstance(n,ast.If) and 'verify-const16-v219-r2-20261111' in ast.unparse(n.test))
    validate.body.remove(route)
    require(ast.dump(trimmed,include_attributes=False) == ast.dump(old,include_attributes=False),'Old routes/functions/run changed')
    verifier = HERE/'candidate/scripts/verify_release.py'
    require(sha(verifier) == 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073'
            and sum(isinstance(n,ast.Assert) for n in ast.walk(ast.parse(verifier.read_bytes()))) == 70,'Final verifier changed')
    pins = read(HERE/'SOURCE-PINS.json')
    for relative,row in pins['externalReferences'].items():
        path = ROOT/relative
        require(path.stat().st_size == row['sizeBytes'] and sha(path) == row['sha256'],'Fixed external evidence changed')
    require(sha(HERE/'FROZEN-METHOD-COMPARISON.json') == contract['methodComparisonReuse']['sha256'],'Reused method evidence changed')
    for key in ('candidateApplied','fullValidateRun','fullFinalVerifierRun','oldAuditTreeRehashed','productionWrites','unitTestsAddedOrRun','releaseAccepted'):
        require(seal[key] is False,'Scope overclaim: '+key)
    print(json.dumps(dict(status='passed',scope='concrete-r2-gate-candidate',manifestSha256=expected,sealSha256=sha(HERE/'SEAL.json'),
        reverifySha256=seal['reverifySha256'],verifierSha256=seal['verifierSha256'],payloadFiles=len(files),payloadBytes=seal['payloadBytes'],
        logicalEvidenceRows=1253,originalFailureReproduced=True,resolvedConflicts=0,checkedProtectedIntersections=14,
        oldRoutesAndCommonRunUnchanged=True,finalVerifierAssertions=70,fullValidateRun=False,candidateApplied=False,readOnly=True),ensure_ascii=False,indent=2),flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--expected-sha256',required=True)
    main(parser.parse_args().expected_sha256)
