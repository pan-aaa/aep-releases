"""Finalize V218 release evidence or verify the immutable seal read-only."""
from pathlib import Path
from datetime import datetime, timezone
import argparse
import hashlib
import json
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
FREEZE = ROOT / 'patches/v218-mainline-integration-20261110/FREEZE.json'
FREEZE_PIN = 'd0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018'
EXCLUDED = {'SHA256.json', 'SEAL.json'}


def at():
    return datetime.now(timezone.utc).isoformat()


def sha(path):
    digest = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            digest.update(block)
    return digest.hexdigest()


def read(path):
    return json.loads(Path(path).read_bytes())


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def binding(path):
    return dict(sizeBytes=Path(path).stat().st_size, sha256=sha(path))


def material():
    driver = read(HERE / 'DRIVER-RESULT.json')
    assert driver['status'] == 'passed' and driver['fullBuildInvocations'] == 1
    assert driver['precheckExitCode'] == driver['releaseExitCode'] == driver['postcheckExitCode'] == 0
    assert driver['freezeUnchanged'] and driver['frozenInputChanges'] == 0
    assert len(driver['newAudits']) == 1
    for label in ['freeze-before', 'entry', 'freeze-after']:
        row = read(HERE / (label + '-result.json'))
        assert row['exitCode'] == 0
        for stream in ['stdout', 'stderr']:
            assert sha(HERE / (label + '.' + stream + '.log')) == row[stream + 'Sha256']
    frozen = read(HERE / 'inputs/patches/v218-mainline-integration-20261110/FREEZE.json')
    assert sha(HERE / 'inputs/patches/v218-mainline-integration-20261110/FREEZE.json') == FREEZE_PIN
    assert frozen['revision'] == 'V2.0.18' and frozen['frozen']
    assert len(frozen['inputs']) == 14634
    assert read(HERE / 'INPUTS-BEFORE.json') == read(HERE / 'INPUTS-AFTER.json') == frozen['inputs']
    assert read(HERE / 'FROZEN-INPUT-DELTA.json')['count'] == 0
    audit = ROOT / '.work' / driver['newAudits'][0]
    entry = read(audit / 'entry-result.json')
    final = read(audit / 'final-verification.json')
    build = read(audit / 'build-result.json')
    assert entry['exitCode'] == entry['buildExitCode'] == entry['finalVerificationExitCode'] == 0
    assert final['exitCode'] == final['independentStructureExitCode'] == build['exitCode'] == 0
    assert build['historicalOutUnchanged'] and build['protectedHostsUnchanged']
    assert final['historicalOutUnchanged'] and final['identityAndCompatibilityUnchanged']
    assert not final['runtimeVerified'] and not final['finalFeatureStaticChecks']['errors']
    assert len(final['finalFeatureClasses']) == 136
    record = read(ROOT / 'out' / (entry['buildId'] + '.json'))
    assert record['target'] == 'ep32-2.0.0' and record['aep']['activationMode'] == 'vin'
    assert record['aep']['enhancementId'] == 'com.hozonauto.multiwindow'
    assert record['aep']['payloadVerified'] and record['aep']['apkSignatureVerified']
    assert not record['aep']['envelopeVerified']
    structure = read(audit / 'aep-structure.stdout.json')
    assert structure['headerVerified'] and structure['loaderSchemaVerified']
    assert not structure['payloadVerified'] and not structure['envelopeVerified'] and not structure['apkSignatureVerified']
    delta = read(HERE / 'V217-DELTA.json')
    assert delta['status'] == 'passed' and delta['newSha256'] == final['sha256']
    assert delta['sourceInputChangeCount'] == 21 and delta['resourcesManifestAndNativePreserved']
    assert delta['existingClassCount'] == 11237
    assert delta['compilerInvocations'] == 0
    for i, row in enumerate(delta['toolCommands']):
        assert row['exitCode'] == 0
        for stream in ['stdout', 'stderr']:
            assert sha(HERE / ('v217-dex-%02d.%s.log' % (i, stream))) == row[stream + 'Sha256']
    artifacts = []
    for item in final['artifacts']:
        path = Path(item['path'])
        assert binding(path) == dict(sizeBytes=item['size'], sha256=item['sha256'])
        artifacts.append(dict(path=path.relative_to(ROOT).as_posix(), **binding(path)))
    assert len(artifacts) == len({row['path'] for row in artifacts}) == 4
    return driver, frozen, audit, entry, final, build, record, delta, artifacts


def verify(expected, sources=False):
    assert not sys.flags.optimize
    assert len(expected) == 64 and all(c in '0123456789abcdef' for c in expected)
    assert sha(HERE / 'SHA256.json') == expected
    manifest = read(HERE / 'SHA256.json')
    seal = read(HERE / 'SEAL.json')
    assert seal['status'] == 'sealed' and seal['manifestSha256'] == expected
    total = 0
    for relative, item in manifest['files'].items():
        path = ROOT / relative
        assert path.resolve().is_relative_to(ROOT.resolve())
        assert binding(path) == item, relative
        total += item['sizeBytes']
    payload = {p.relative_to(ROOT).as_posix() for p in HERE.rglob('*')
               if p.is_file() and p.relative_to(HERE).as_posix() not in EXCLUDED}
    assert payload <= manifest['files'].keys()
    assert len(manifest['files']) == seal['immutableFiles'] and total == seal['immutableBytes']
    assert sha(HERE / 'RELEASE-RECEIPT.json') == seal['receiptSha256']
    driver, frozen, audit, entry, final, build, record, delta, artifacts = material()
    assert not manifest['files'].keys() & frozen['inputs'].keys()
    receipt = read(HERE / 'RELEASE-RECEIPT.json')
    assert receipt['status'] == 'passed' and receipt['fullBuildInvocations'] == 1
    assert receipt['artifacts'] == artifacts and receipt['buildId'] == entry['buildId']
    if sources:
        sys.path.insert(0, str(ROOT / 'scripts'))
        from reverify_release import inventory
        assert sha(FREEZE) == FREEZE_PIN and inventory() == frozen['inputs']
        for relative, value in frozen['evidence'].items():
            assert sha(ROOT / relative) == value, relative
    return dict(status='passed', checkedAtUtc=at(), revision='V2.0.18', buildId=entry['buildId'],
                manifestSha256=expected, receiptSha256=seal['receiptSha256'],
                immutableFiles=len(manifest['files']), immutableBytes=total,
                inputCount=14634, currentSourcesChecked=sources,
                fullBuildInvocations=1, independentAepStructureExitCode=0,
                runtimeVerified=False, realSrPositionPositiveSamples=0, srRepairIncluded=False)


def finalize():
    assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
    assert not (HERE / 'RELEASE-RECEIPT.json').exists() and not (HERE / 'SHA256.json').exists()
    driver, frozen, audit, entry, final, build, record, delta, artifacts = material()
    assert sha(FREEZE) == FREEZE_PIN
    assert (HERE / 'DELIVERY.md').is_file() and (HERE / 'VALIDATION.md').is_file()
    limitations = [
        '车1最新基线仍V215，V218没有设备导入/挂载/运行验收；未执行设备命令。',
        'SR位置诊断真实正样本0；本版不含SR位置恢复修复。',
        '仅保存Surface自身及两级父层共3项，已知远父卡14baa1b不在内；完整父链仍缺失。',
        '无上游跨异步回调的事件/调用者因果ID；顺序快照不能证明现场根因或最终事务。',
        'RT/native层身份、RenderNode animationMatrix、内部场景和像素未验证。',
        '音源跟随/封面/暂停保词和栏布局仍待驻车验收；新V215截图根因未定。',
        '偶发无词、严格原生供词、第三方循环/收藏、长期稳定性和生命周期仍保留待办。',
        'AEP生成自检及独立structure通过；未执行AEP full信封解密或单元测试。']
    receipt = dict(status='passed', checkedAtUtc=at(), revision='V2.0.18', originalVersion='V1.3.1',
        buildId=entry['buildId'], project=str(ROOT), target=record['target'],
        approvedSourceCommit=frozen['sourceCommit'], freezeCommitAsDispatched='4c19b56',
        gitOperationsPerformed=False, fullBuildInvocations=1, entryRerun=False,
        buildAudit=audit.relative_to(ROOT).as_posix(), exclusiveBuilderEvidence=HERE.relative_to(ROOT).as_posix(),
        freeze=dict(path=FREEZE.relative_to(ROOT).as_posix(), sha256=FREEZE_PIN, inputCount=14634,
                    inputSetSha256=frozen['inputSetSha256'], boundEvidenceCount=len(frozen['evidence']),
                    precheckExitCode=0, postcheckExitCode=0, unchanged=True),
        exitCodes=dict(uniqueEntry=0, fullBuild=0, finalVerification=0, independentAepStructure=0, signedV217Comparison=0),
        artifacts=artifacts, finalDex=final['allDexExtracted'],
        verifiedSourceClassCount=len(final['comparisons']), featureClassCount=136,
        finalFeatureStaticErrors=0, oemNativeLibraryCount=len(final['nativeLibrariesUnchanged']),
        identityAndCompatibilityUnchanged=True, authorCredentialsRegenerated=False,
        activationCodeRegenerated=False, enhancementId=record['aep']['enhancementId'],
        activationMode=record['aep']['activationMode'],
        v217Comparison=dict(path=(HERE / 'V217-DELTA.json').relative_to(ROOT).as_posix(),
            sha256=sha(HERE / 'V217-DELTA.json'), sourceInputChanges=delta['sourceInputChangeCount'],
            changedExistingClasses=len(delta['changedClasses']), addedClasses=len(delta['addedClasses']),
            semanticUnchangedExistingClasses=delta['semanticUnchangedExistingClasses'],
            archiveChangedEntries=delta['archiveChangedEntries'], resourcesManifestAndNativePreserved=True),
        sourceBarLayoutRepairIncluded=True, healthDiagnosticsIncluded=True, healthExporterR7Included=True,
        sourceFollowIncluded=True, coverRaceRepairIncluded=True, pauseRetentionIncluded=True,
        srDiagnosticsIncluded=True, srPositionDiagnosticsIncluded=True,
        realSrPositionPositiveSamples=0, strictNativeComplete=False, srRepairIncluded=False,
        frozenInputsUnchanged=True, historicalOutUnchanged=True,
        unitTestsRun=False, runtimeVerified=False, deviceDeployed=False, remotelyPublished=False,
        validation=(HERE / 'VALIDATION.md').relative_to(ROOT).as_posix(), limitations=limitations)
    save('RELEASE-RECEIPT.json', receipt)
    paths = {FREEZE}
    paths.update(ROOT / relative for relative in frozen['evidence'])
    paths.update(ROOT / item['path'] for item in artifacts)
    paths.update(p for p in HERE.rglob('*') if p.is_file())
    for folder in [audit, ROOT / delta['work'], ROOT / '.work' / (entry['buildId'] + '-logs')]:
        if not folder.exists():
            continue
        for path in folder.rglob('*'):
            if path.is_file() and not ({'temp', 'java-home', 'cache', 'home', '__pycache__'} & set(path.relative_to(folder).parts)):
                paths.add(path)
    old_receipt_path = ROOT / 'patches/v217-health-follow-cover-retain-release-20261110/RELEASE-RECEIPT.json'
    paths.add(old_receipt_path)
    paths.update(ROOT / item['path'] for item in read(old_receipt_path)['artifacts'])
    values = {p.relative_to(ROOT).as_posix(): binding(p) for p in sorted(paths)}
    assert not values.keys() & frozen['inputs'].keys(), 'Do not seal evolving production inputs'
    assert not any(p.endswith('/SHA256.json') and p.startswith(HERE.relative_to(ROOT).as_posix() + '/') for p in values)
    save('SHA256.json', dict(algorithm='SHA-256', files=values,
                             excludes=['this release SHA256.json', 'this release SEAL.json'],
                             currentProductionInputsExcluded=True))
    result = dict(status='sealed', sealedAtUtc=at(), revision='V2.0.18', buildId=entry['buildId'],
                  manifestSha256=sha(HERE / 'SHA256.json'), receiptSha256=sha(HERE / 'RELEASE-RECEIPT.json'),
                  immutableFiles=len(values), immutableBytes=sum(v['sizeBytes'] for v in values.values()),
                  integrityOnlyNotSignatureAuthentication=True, fullBuildInvocations=1,
                  runtimeVerified=False, realSrPositionPositiveSamples=0, srRepairIncluded=False)
    save('SEAL.json', result)
    print(json.dumps(result, ensure_ascii=False))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument('--finalize', action='store_true')
    group.add_argument('--verify', action='store_true')
    parser.add_argument('--expected-sha256')
    parser.add_argument('--sources', action='store_true')
    args = parser.parse_args()
    if args.verify:
        parser.error('--verify requires --expected-sha256') if not args.expected_sha256 else None
        print(json.dumps(verify(args.expected_sha256, args.sources), ensure_ascii=False))
    else:
        assert not args.expected_sha256 and not args.sources
        finalize()
