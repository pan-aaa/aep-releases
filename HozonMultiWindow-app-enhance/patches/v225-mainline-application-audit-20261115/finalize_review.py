"""Bind the completed static review without modifying any reviewed input."""
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def save(name, value):
    path = HERE / name
    assert path.parent == HERE and not path.exists()
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

bound = json.loads((HERE / 'INPUTS.json').read_bytes())
verification = json.loads((HERE / 'STATIC-VERIFICATION.json').read_bytes())
assert verification['contractExact'] and verification['planUniqueReviewedBooleanOnly']
assert verification['frozenProductionFilesMatched'] == 14724
assert verification['candidateJavaInputsCompared'] == 49
assert verification['boundInputsCount'] == len(bound) == 18363
identities = {
    'patches/v225-mainline-integration-20261115/apply_mainline.py': 'a736d29af77c48d2b5ed3deb7d010b9b8ef4f7e286e3f574cb0e3d372795738f',
    'patches/v225-mainline-integration-20261115/APPLICATION-CONTRACT.json': 'ddafccca32ba8d59bd75de1952986c0bbdd8dedd283b515b5c11a180f1910f1c',
    'patches/coldstart-combined-mainline-prep-20261115/SEAL.json': 'f6000ba9721cd82155d286ed9e70c2d88d1bdd1ebe3458f27021dc23c18be6cd',
    'patches/cross-app-authority-isolation-20261115/SEAL.json': '70072553f024a291727994434c44c6f9539f8cb3a14d62ec05bff0b04e44ca19',
    'patches/v225-album-tie-resolution-20261115-r2/SEAL.json': 'ca53b606496bdfb2d343a0067012c7bff1b6e5201efcc67679faf56858c17f9e',
    'patches/v224-release-freeze-20261113/FREEZE.json': '9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5',
    'metadata/release-plan.json': verification['planBeforeSha256'],
    'patches/v225-mainline-integration-20261115/V224-PLAN-BEFORE.json': verification['planBeforeSha256'],
    'scripts/regenerate_features.py': verification['productionGeneratorSha256'],
}
for review in verification['reviewsAtAuditTime']:
    assert review['present']
    assert review['counts']['P1'] == review['counts']['P2'] == 0
    expected = identities['patches/v225-album-tie-resolution-20261115-r2/SEAL.json'] if '-r2/' in review['path'] else identities['patches/cross-app-authority-isolation-20261115/SEAL.json']
    actual_report = json.loads((ROOT / review['path']).read_bytes())
    assert actual_report['candidateSealSha256'] == review['candidateSealSha256'] == expected
    identities[review['path']] = review['sha256']
for row in verification['contractFiles']:
    identities[row['source']] = row['after']['sha256']
    target = ROOT / row['path']
    if row['before'] is None:
        assert not target.exists()
    else:
        identities[row['path']] = row['before']['sha256']
for rel, expected in identities.items():
    assert bound[rel]['sha256'] == expected
    assert digest(ROOT / rel) == expected, 'Input changed after audit: ' + rel
integration = ROOT / 'patches/v225-mainline-integration-20261115'
assert not (integration / 'APPLICATION.json').exists()
assert not (integration / 'before').exists()
report = HERE / 'REPORT.md'
assert not report.exists()
report.write_bytes((HERE / 'REVIEW.md').read_bytes())
evidence = {name: digest(HERE / name) for name in (
    'REVIEW.md', 'REPORT.md', 'INPUTS.json', 'STATIC-VERIFICATION.json',
    'audit_application.py', 'finalize_review.py')}
save('RESULT.json', {
    'scope': 'v225-exact-mainline-application-independent-static-audit',
    'reviewDate': '2026-11-15',
    'status': 'passed-static-application-audit',
    'counts': {'P1': 0, 'P2': 0},
    'axes': {
        'Standards': {'counts': {'P1': 0, 'P2': 0}, 'findings': []},
        'Spec': {'counts': {'P1': 0, 'P2': 0}, 'findings': []},
    },
    'reviewedScript': {'path': 'patches/v225-mainline-integration-20261115/apply_mainline.py', 'sha256': identities['patches/v225-mainline-integration-20261115/apply_mainline.py']},
    'reviewedContract': {'path': 'patches/v225-mainline-integration-20261115/APPLICATION-CONTRACT.json', 'sha256': identities['patches/v225-mainline-integration-20261115/APPLICATION-CONTRACT.json']},
    'candidateSealSha256': identities['patches/v225-album-tie-resolution-20261115-r2/SEAL.json'],
    'manifestLoadsFullyRehashed': verification['candidateManifests'],
    'frozenProductionFilesMatched': 14724,
    'candidateJavaPathsCompared': 49,
    'contractFiles': 17,
    'contractFileKinds': {'java': 9, 'scripts': 4, 'docs': 4},
    'boundInputs': len(bound),
    'allBoundInputsRehashedAtAuditFinish': True,
    'materialIdentitiesRehashedAtFinalization': len(identities),
    'planUniqueReviewedBooleanOnly': True,
    'reviewIdentityBindingsMatched': True,
    'reviews': verification['reviewsAtAuditTime'],
    'scriptReviewGateBoundary': 'Script checks counts; this audit binds actual review report hashes and candidate seals. Root records these identities before apply.',
    'productionWrites': False,
    'productionApplied': False,
    'unitTestsRun': False,
    'simulatedRows': False,
    'deviceOperations': 0,
    'gitWrites': False,
    'generatorExecutions': 0,
    'wholeReleaseApproved': False,
    'runtimeVerified': False,
    'evidence': evidence,
})
print(json.dumps({'status': 'review-finalized', 'resultSha256': digest(HERE / 'RESULT.json'), 'reviewSha256': evidence['REVIEW.md'], 'counts': {'P1': 0, 'P2': 0}}, ensure_ascii=False))
