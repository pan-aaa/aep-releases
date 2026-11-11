"""Read-only verification of source-only tool candidate; do not load or run compare_signed.py."""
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


def require(ok,message):
    if not ok:
        raise ValueError(message)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def main(expected):
    require(Path.cwd().resolve() == ROOT and not sys.flags.optimize and sys.dont_write_bytecode,'Wrong cwd/Python flags')
    require(re.fullmatch(r'[0-9a-f]{64}',expected) is not None and sha(HERE/'SHA256.json') == expected,'Fixed candidate manifest differs')
    manifest,seal = read(HERE/'SHA256.json'),read(HERE/'SEAL.json')
    require(manifest['scope'] == 'signed-comparison-tool-candidate' and manifest['comparisonRun'] is False
            and manifest['releaseAccepted'] is False and manifest['algorithm'] == 'SHA-256','Wrong candidate scope')
    paths = {p.relative_to(ROOT).as_posix():p for p in HERE.rglob('*')
             if p.is_file() and p.relative_to(HERE).as_posix() not in {'SHA256.json','SEAL.json'}}
    require(paths.keys() == manifest['files'].keys(),'Candidate payload set changed')
    for relative,path in paths.items():
        row = manifest['files'][relative]
        require(path.resolve().is_relative_to(HERE) and not path.is_symlink() and path.stat().st_size == row['sizeBytes']
                and sha(path) == row['sha256'],'Candidate payload changed: '+relative)
    require(seal['manifestSha256'] == expected and seal['payloadFiles'] == len(paths)
            and seal['payloadBytes'] == sum(p.stat().st_size for p in paths.values()),'Seal counts/digest differ')
    for key in ('comparisonRun','fullFinalVerifierRun','unitTestsAddedOrRun','syntheticSuccessInputsCreated',
                'largeAuditTreesReplayed','productionWrites','gitOperations','deviceOperations','candidateApplied','releaseAccepted','runtimeVerified'):
        require(seal[key] is False,'Candidate scope overclaim: '+key)
    contract,inspection = read(HERE/'CONTRACT.json'),read(HERE/'SOURCE-INSPECTION.json')
    require(sha(HERE/'CONTRACT.json') == seal['contractSha256'] and sha(HERE/'SOURCE-INSPECTION.json') == seal['sourceInspectionSha256'],
            'Contract/inspection differs')
    require(inspection['status'] == 'passed' and inspection['comparisonRun'] is False and inspection['largeAuditTreesReplayed'] is False
            and inspection['syntheticSuccessInputsCreated'] is False and inspection['unresolvedGlobals'] == {},'Source inspection incomplete')
    require(sha(HERE/'compare_signed.py') == seal['comparisonScriptSha256'] == contract['comparisonScriptSha256']
            == inspection['comparisonScriptSha256'],'Comparison candidate source differs')
    for row in contract['sources'].values():
        path = HERE/row['snapshot']
        require(sha(path) == row['sha256'] and path.stat().st_size == row['sizeBytes'],'Source snapshot mismatch')
    for name in ('previousVerifierCandidateManifest','oldManifest','failureManifest','baseFreeze'):
        reference = contract[name]
        path = ROOT/reference['path']
        require(sha(path) == reference['sha256'],'Fixed source manifest changed: '+name)
    require(contract['previousVerifierCandidateManifest']['sha256'] == '20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2'
            and contract['oldManifest']['sha256'] == 'd2e7ebe0a90c2043e256f781a18ab2230e30956a4335f19ae7c905243c77e5d9'
            and contract['failureManifest']['sha256'] == 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19',
            'Wrong fixed historical source')
    require(contract['expectedOldClasses'] == 11242 and contract['historicalTransitiveProofCount'] == 26
            and contract['expectedNativeLibraries'] == 10,'Coverage contract differs')
    original = ROOT/'patches/v219-sr-routing-diagnostics-release-20261111/compare_v218.py'
    require(sha(original) == sha(HERE/'before/compare_v218.py') == contract['oldComparatorSha256'],'Original failed comparator changed')
    before = (HERE/'before/compare_v218.py').read_text(encoding='utf-8').splitlines(keepends=True)
    after = (HERE/'compare_signed.py').read_text(encoding='utf-8').splitlines(keepends=True)
    difference = ''.join(difflib.unified_diff(before,after,fromfile='before/compare_v218.py',tofile='candidate/compare_signed.py'))
    require((HERE/'diffs/compare_signed.py.diff').read_text(encoding='utf-8') == difference,'Candidate diff differs')
    for path in HERE.glob('*.py'):
        ast.parse(path.read_bytes())
    print(json.dumps(dict(status='passed',scope='source-only-signed-comparison-tool-candidate',
        manifestSha256=expected,sealSha256=sha(HERE/'SEAL.json'),comparisonScriptSha256=contract['comparisonScriptSha256'],
        payloadFiles=len(paths),payloadBytes=seal['payloadBytes'],sourceSnapshots=len(contract['sources']),
        inspectedGates=inspection['inspectedGateCount'],comparisonRun=False,largeAuditTreesReplayed=False,
        productionWrites=False,releaseAccepted=False,readOnly=True),ensure_ascii=False,indent=2),flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--expected-sha256',required=True)
    main(parser.parse_args().expected_sha256)
