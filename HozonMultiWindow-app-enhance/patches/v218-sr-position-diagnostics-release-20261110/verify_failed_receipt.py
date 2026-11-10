"""Seal the real failed release or verify its integrity without changing status."""
from pathlib import Path
from datetime import datetime, timezone
import argparse
import hashlib
import json
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
FOLDER = ROOT / 'patches/v218-mainline-integration-20261110'
FREEZE = FOLDER / 'FREEZE.json'
FREEZE_PIN = 'd0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018'
EXCLUDED = {'SHA256.json', 'SEAL.json'}


def at():
    return datetime.now(timezone.utc).isoformat()


def sha(path):
    value = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            value.update(block)
    return value.hexdigest()


def read(path):
    return json.loads(Path(path).read_bytes())


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def binding(path):
    return dict(sha256=sha(path), sizeBytes=Path(path).stat().st_size)


def check_material(sources=False):
    assert not sys.flags.optimize
    assert not (HERE / 'RELEASE-RECEIPT.json').exists()
    assert not (HERE / 'DELIVERY.md').exists()
    driver = read(HERE / 'DRIVER-RESULT.json')
    assert driver['status'] == 'failed' and driver['fullBuildInvocations'] == 1
    assert driver['precheckExitCode'] == driver['postcheckExitCode'] == 0
    assert driver['releaseExitCode'] == 1 and driver['frozenInputChanges'] == 0 and driver['freezeUnchanged']
    assert len(driver['newAudits']) == 1
    for label, code in [('freeze-before', 0), ('entry', 1), ('freeze-after', 0)]:
        row = read(HERE / (label + '-result.json'))
        assert row['exitCode'] == code
        for stream in ['stdout', 'stderr']:
            assert sha(HERE / (label + '.' + stream + '.log')) == row[stream + 'Sha256']
    frozen_path = HERE / 'inputs/patches/v218-mainline-integration-20261110/FREEZE.json'
    assert sha(frozen_path) == FREEZE_PIN
    frozen = read(frozen_path)
    assert frozen['frozen'] and frozen['revision'] == 'V2.0.18' and len(frozen['inputs']) == 14634
    assert read(HERE / 'INPUTS-BEFORE.json') == read(HERE / 'INPUTS-AFTER.json') == frozen['inputs']
    assert read(HERE / 'FROZEN-INPUT-DELTA.json')['count'] == 0
    audit = ROOT / '.work' / driver['newAudits'][0]
    entry, build = read(audit / 'entry-result.json'), read(audit / 'build-result.json')
    assert entry['exitCode'] == entry['finalVerificationExitCode'] == 1
    assert entry['buildExitCode'] == build['exitCode'] == 0
    assert build['historicalOutUnchanged'] and build['protectedHostsUnchanged']
    assert not (audit / 'final-verification.json').exists()
    error = (audit / 'verify-console.log').read_text(encoding='utf-8')
    assert 'line 104' in error and 'AssertionError' in error
    assert 'sPositionRequest()V' in error and 'CardScrollLayout;' in error
    assert not (HERE / 'COMPARISON-RUN.json').exists()
    assert not (HERE / 'V217-DELTA.json').exists()
    diagnosis = read(HERE / 'FAILURE-DIAGNOSIS.json')
    assert diagnosis['originalNormalizerReproducesFailure'] and diagnosis['singleExactLiteralSpellingDifference']
    assert diagnosis['finalVerificationExitCode'] == 1 and not diagnosis['originalFinalGatePassed']
    follow = read(HERE / 'FAILURE-FOLLOWUP.json')
    assert follow['originalGateEqual'] == 12 and follow['unequalOnlyByExactConst4RadixSpelling'] == 3
    assert follow['originalSelectedMethods'] == 15 and follow['releaseAccepted'] is False
    assert len(follow['differences']) == 3
    for relative, row in follow['bindingSources'].items():
        assert sha(HERE / row['snapshot']) == row['sha256']
        if sources:
            assert sha(ROOT / relative) == row['sha256']
    for row in follow['differences']:
        assert row['exactOtherNormalizedBytesEqual']
        prefix = HERE / row['evidencePrefix']
        left = Path(str(prefix) + '.source.normalized.txt').read_text(encoding='utf-8')
        right = Path(str(prefix) + '.final.normalized.txt').read_text(encoding='utf-8')
        old = 'const/4 ' + row['register'] + ', ' + row['sourceLiteral'] + '\n'
        new = 'const/4 ' + row['register'] + ', ' + row['signedDexLiteral'] + '\n'
        assert left != right and left.count(old) == 1 and left.replace(old, new, 1) == right
        assert int(row['sourceLiteral'], 10) == int(row['signedDexLiteral'], 16) == row['numericalValue']
    structure_run = read(HERE / 'INDEPENDENT-STRUCTURE-RUN.json')
    assert structure_run['exitCode'] == 0
    for stream in ['stdout', 'stderr']:
        assert sha(HERE / ('independent-structure.' + stream + '.json')) == structure_run[stream + 'Sha256']
    structure = read(HERE / 'independent-structure.stdout.json')
    assert structure['headerVerified'] and structure['loaderSchemaVerified']
    assert not structure['payloadVerified'] and not structure['envelopeVerified'] and not structure['apkSignatureVerified']
    record = read(ROOT / 'out' / (entry['buildId'] + '.json'))
    assert record['aep']['payloadVerified'] and record['aep']['apkSignatureVerified']
    assert not record['aep']['envelopeVerified']
    assert record['target'] == 'ep32-2.0.0' and record['aep']['activationMode'] == 'vin'
    assert record['aep']['enhancementId'] == 'com.hozonauto.multiwindow'
    artifacts = []
    for row in build['artifacts']:
        path = Path(row['path'])
        assert sha(path) == row['sha256'] and path.stat().st_size == row['size']
        artifacts.append(dict(path=path.relative_to(ROOT).as_posix(), **binding(path), releaseAccepted=False))
    assert len(artifacts) == 4
    audit_tree = read(HERE / 'ORIGINAL-AUDIT-TREE.json')
    audit_files = read(HERE / audit_tree['filesMap'])
    assert sha(HERE / audit_tree['filesMap']) == audit_tree['filesMapSha256']
    assert audit_tree['originalAudit'] == audit.relative_to(ROOT).as_posix()
    serialized = json.dumps(audit_files, sort_keys=True, separators=(',', ':')).encode()
    assert audit_tree['originalAuditTree'] == dict(sha256=hashlib.sha256(serialized).hexdigest(), files=len(audit_files))
    if sources:
        sys.path.insert(0, str(ROOT / 'scripts'))
        from reverify_release import inventory
        assert sha(FREEZE) == FREEZE_PIN and inventory() == frozen['inputs']
        assert all(sha(ROOT / p) == value for p, value in frozen['evidence'].items())
    return driver, frozen, audit, entry, build, artifacts


def finalize():
    assert Path.cwd().resolve() == ROOT.resolve()
    assert not (HERE / 'SHA256.json').exists() and not (HERE / 'FAILED-RELEASE-RECEIPT.json').exists()
    driver, frozen, audit, entry, build, artifacts = check_material(sources=True)
    receipt = dict(status='failed', releaseAccepted=False, checkedAtUtc=at(), revision='V2.0.18',
        buildId=entry['buildId'], buildAudit=audit.relative_to(ROOT).as_posix(),
        fullBuildInvocations=1, buildExitCode=0, finalVerificationExitCode=1, uniqueEntryExitCode=1,
        independentAepStructureExitCode=0, freezeBeforeExitCode=0, freezeAfterExitCode=0,
        originalAuditTree=read(HERE / 'ORIGINAL-AUDIT-TREE.json')['originalAuditTree'],
        originalAuditTreeReceipt=(HERE / 'ORIGINAL-AUDIT-TREE.json').relative_to(ROOT).as_posix(),
        originalAuditTreeReceiptSha256=sha(HERE / 'ORIGINAL-AUDIT-TREE.json'),
        frozenInputsUnchanged=True, inputCount=14634, inputSetSha256=frozen['inputSetSha256'],
        freezeSha256=FREEZE_PIN, artifacts=artifacts,
        firstFailure=dict(file='scripts/verify_release.py', line=104,
            owner='Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;', signature='sPositionRequest()V',
            sourceInstruction='const/4 v0, 1', actualSignedDexInstruction='const/4 v0, 0x1',
            exactOtherNormalizedBytesEqual=True, numericalValueEqual=True),
        diagnosticOnly=True, originalFinalVerificationStillFailed=True,
        verifierChanged=False, sourceChanged=False, fullVerificationResumed=False,
        repairCandidateProducedHere=False, repairCandidateOwner='Mainline assigned 53de',
        buildRerun=False, featureRegenerationRun=False, finalSignedArtifactsRetained=True,
        sourceCommit=frozen['sourceCommit'], freezeCommitAsDispatched='4c19b56',
        srPositionDiagnosticsIncluded=True, srRepairIncluded=False, realSrPositionPositiveSamples=0,
        completeParentChainCaptured=False, upstreamCausalIdPresent=False,
        unitTestsRun=False, runtimeVerified=False, deviceRun=False, gitOperationsPerformed=False,
        remotelyPublished=False, activationCodeRegenerated=False,
        sourceFollowRuntimeVerified=False, vehicleLatestBaseline='V215 as provided by mainline',
        report=(HERE / 'FAILURE-DELIVERY.md').relative_to(ROOT).as_posix(),
        unexecutedPreparedSuccessPathScripts=['compare_v217.py', 'run_comparison.py',
                                             'prepare_delivery.py', 'verify_release_receipt.py'],
        next='Mainline receives sealed failure, independently reviews separate verifier candidate and any verification-only freeze before explicitly authorizing same-artifact continuation. No automatic continuation.')
    save('FAILED-RELEASE-RECEIPT.json', receipt)
    paths = {FREEZE}
    paths.update(ROOT / relative for relative in frozen['evidence'])
    paths.update(ROOT / row['path'] for row in artifacts)
    paths.update(p for p in HERE.rglob('*') if p.is_file())
    for folder in [ROOT / '.work' / (entry['buildId'] + '-logs')]:
        for path in folder.rglob('*'):
            if path.is_file() and not ({'temp', 'java-home', 'cache', 'home', '__pycache__'} & set(path.relative_to(folder).parts)):
                paths.add(path)
    old = ROOT / 'patches/v217-health-follow-cover-retain-release-20261110/RELEASE-RECEIPT.json'
    paths.add(old)
    paths.update(ROOT / row['path'] for row in read(old)['artifacts'])
    manifest = {p.relative_to(ROOT).as_posix(): binding(p) for p in sorted(paths)}
    audit_files = read(HERE / 'ORIGINAL-AUDIT-FILES.json')
    assert {p.relative_to(audit).as_posix() for p in audit.rglob('*') if p.is_file()} == audit_files.keys()
    for relative, value in audit_files.items():
        path = audit / relative
        manifest[path.relative_to(ROOT).as_posix()] = dict(sha256=value, sizeBytes=path.stat().st_size)
    assert not manifest.keys() & frozen['inputs'].keys()
    save('SHA256.json', dict(algorithm='SHA-256', files=manifest,
        excludes=['this release SHA256.json', 'this release SEAL.json'],
        currentProductionInputsExcluded=True, releaseStatus='failed'))
    seal = dict(status='sealed-failed-release', sealedAtUtc=at(), releaseStatus='failed',
        releaseAccepted=False, revision='V2.0.18', buildId=entry['buildId'],
        manifestSha256=sha(HERE / 'SHA256.json'), receiptSha256=sha(HERE / 'FAILED-RELEASE-RECEIPT.json'),
        immutableFiles=len(manifest), immutableBytes=sum(row['sizeBytes'] for row in manifest.values()),
        fullBuildInvocations=1, finalVerificationExitCode=1, runtimeVerified=False,
        integrityOnlyNotSignatureAuthentication=True)
    save('SEAL.json', seal)
    print(json.dumps(seal, ensure_ascii=False))


def verify(expected, sources=False):
    assert expected and len(expected) == 64 and all(c in '0123456789abcdef' for c in expected)
    assert sha(HERE / 'SHA256.json') == expected
    manifest = read(HERE / 'SHA256.json')
    seal = read(HERE / 'SEAL.json')
    assert seal['status'] == 'sealed-failed-release' and seal['manifestSha256'] == expected
    assert seal['releaseStatus'] == 'failed' and not seal['releaseAccepted']
    total = 0
    for relative, row in manifest['files'].items():
        path = ROOT / relative
        assert path.resolve().is_relative_to(ROOT.resolve()) and binding(path) == row, relative
        total += row['sizeBytes']
    current = {p.relative_to(ROOT).as_posix() for p in HERE.rglob('*')
               if p.is_file() and p.relative_to(HERE).as_posix() not in EXCLUDED}
    prefix = HERE.relative_to(ROOT).as_posix() + '/'
    sealed = {p for p in manifest['files'] if p.startswith(prefix)}
    assert current == sealed
    assert len(manifest['files']) == seal['immutableFiles'] and total == seal['immutableBytes']
    assert sha(HERE / 'FAILED-RELEASE-RECEIPT.json') == seal['receiptSha256']
    driver, frozen, audit, entry, build, artifacts = check_material(sources)
    assert not manifest['files'].keys() & frozen['inputs'].keys()
    receipt = read(HERE / 'FAILED-RELEASE-RECEIPT.json')
    assert receipt['status'] == 'failed' and not receipt['releaseAccepted']
    assert receipt['artifacts'] == artifacts
    audit_files = read(HERE / 'ORIGINAL-AUDIT-FILES.json')
    audit_prefix = audit.relative_to(ROOT).as_posix() + '/'
    assert {p[len(audit_prefix):] for p in manifest['files'] if p.startswith(audit_prefix)} == audit_files.keys()
    assert all(manifest['files'][audit_prefix + relative]['sha256'] == value for relative, value in audit_files.items())
    assert {p.relative_to(audit).as_posix() for p in audit.rglob('*') if p.is_file()} == audit_files.keys()
    return dict(status='passed-integrity-of-failed-release', releaseStatus='failed', releaseAccepted=False,
        checkedAtUtc=at(), manifestSha256=expected, receiptSha256=seal['receiptSha256'],
        immutableFiles=len(manifest['files']), immutableBytes=total,
        fullBuildInvocations=1, buildExitCode=0, finalVerificationExitCode=1,
        independentAepStructureExitCode=0, freezeBeforeExitCode=0, freezeAfterExitCode=0,
        currentSourcesChecked=sources, inputCount=14634, runtimeVerified=False)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument('--finalize', action='store_true')
    group.add_argument('--verify', action='store_true')
    parser.add_argument('--expected-sha256')
    parser.add_argument('--sources', action='store_true')
    args = parser.parse_args()
    if args.verify:
        print(json.dumps(verify(args.expected_sha256, args.sources), ensure_ascii=False))
    else:
        assert not args.sources and not args.expected_sha256
        finalize()
