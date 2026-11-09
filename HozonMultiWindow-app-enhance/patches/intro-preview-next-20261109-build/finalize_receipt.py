"""Receive the sole V215 build; verify actual artifacts and final V214-to-V215 delta."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import ast
import hashlib
import json
import re
import subprocess
import sys
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.dont_write_bytecode = True
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from aep_runtime import canonical_smali
from snapshot_log_methods import parse_methods
from release_contract import load_normalizer, outside_methods
from reverify_release import inventory


def digest(data):
    return hashlib.sha256(data).hexdigest()


def sha(path):
    return digest(Path(path).read_bytes())


def read(path):
    return json.loads(Path(path).read_bytes())


def write(name, data):
    with (HERE / name).open('x', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
        f.write('\n')


def main():
    assert Path.cwd() == ROOT and not sys.flags.optimize
    cfg = read(ROOT / 'metadata/local-tools.json')
    assert Path(sys.executable).resolve() == Path(cfg['python']).resolve()
    run = read(HERE / 'RUN-RESULT.json')
    assert run['status'] == 'passed-entry-and-freeze'
    assert run['entryExitCode'] == run['freezePrecheckExitCode'] == run['freezePostcheckExitCode'] == 0
    assert len(run['newAudits']) == 1
    audit = ROOT / run['newAudits'][0]
    entry, build, final, invocation = [read(audit / x) for x in ['entry-result.json', 'build-result.json', 'final-verification.json', 'invocation.json']]
    assert entry['buildExitCode'] == entry['finalVerificationExitCode'] == entry['exitCode'] == build['exitCode'] == final['exitCode'] == 0
    assert entry['buildId'] == build['buildId'] == invocation['buildId']
    assert build['historicalOutUnchanged'] and build['protectedHostsUnchanged'] and not build['entryRerun']
    assert final['historicalOutUnchanged'] and final['identityAndCompatibilityUnchanged']
    assert len(final['allDexExtracted']) == 3 and sum(r['classes'] for r in final['allDexExtracted']) == 11200
    assert len(final['finalFeatureClasses']) == 94 and len(final['comparisons']) == 126
    assert all(r['instructionsBranchesRegistersExceptionsAndFieldsMatch'] for r in final['comparisons'])
    assert len(final['nativeLibrariesUnchanged']) == 9
    assert set(final['buildChecks']) == {'apktool', 'signature', 'zipalign16K', 'finalApkRuntime', 'aepCreateSelfCheck', 'aepStructure'}
    runtime = final['runtime']
    assert runtime['entriesVerified'] and runtime['runtimeClassVerified'] and runtime['allDexScanned'] and runtime['dexZip16k']
    assert runtime['abis'] == ['arm64-v8a'] and runtime['signature']['verified'] and runtime['signature']['contentSignatureVerified']
    assert runtime['signature']['certificateSha256'] == ['30bf79743710d8e97bd6837b789cfa0cd8fe8048e37a3ef9fde6ed0275ccdb0f']
    for library in runtime['libraries'].values():
        assert library['elf16KAligned'] and library['zipStored'] and library['zip16KAligned'] and library['bundleVerified']
    assert all(r['verified'] and r['notInHostCatch'] and r['beforeHostInitialization'] for r in runtime['entries'])
    assert final['independentStructureExitCode'] == 0 and final['aepCreate']['payloadVerified'] and final['aepCreate']['apkSignatureVerified']
    assert not final['independentStructure']['payloadVerified'] and not final['independentStructure']['envelopeVerified']
    frozen_path = ROOT / 'patches/intro-preview-next-20261109/FREEZE.json'
    frozen = read(frozen_path)
    assert sha(frozen_path) == '958931f0b4c2da6c06b34d04078812088cf6a17ff453958c4766fe83d5212e04'
    assert inventory() == frozen['inputs']
    for path, expected in frozen['evidence'].items():
        assert sha(ROOT / path) == expected, path
    for path, expected in invocation['protectedHashes'].items():
        assert sha(Path(path)) == expected, path
    artifacts = []
    for row in final['artifacts']:
        p = Path(row['path'])
        assert p.parent == ROOT / 'out' and sha(p) == row['sha256'] and p.stat().st_size == row['size']
        artifacts.append(dict(path=p.relative_to(ROOT).as_posix(), sha256=row['sha256'], size=row['size']))
    assert len(artifacts) == 4
    actual_new = {p.name for p in (ROOT / 'out').iterdir() if p.is_file()} - invocation['outBefore'].keys()
    assert actual_new == {Path(r['path']).name for r in artifacts}
    for name, row in invocation['outBefore'].items():
        stat = (ROOT / 'out' / name).stat()
        assert stat.st_size == row['size'] and stat.st_mtime_ns == row['mtimeNs'], name

    old_receipt_path = ROOT / 'patches/lyrics-next-20261109-build/RECEPTION.json'
    assert sha(old_receipt_path) == 'fdefbd4e857b42b10b1a708fb2021aa4b3a4682b2472c2c1300ea4d6df148de5'
    old_receipt = read(old_receipt_path)
    old_final_path = ROOT / old_receipt['audit'] / 'final-verification.json'
    old_final = read(old_final_path)
    assert old_final['sha256'] == '392ecfe99be750dc1e96491e10ee8c923bb1ff0f14f473b2fca1525c6f863dc7'
    old_seal_path = old_receipt_path.parent / 'SHA256.json'
    assert sha(old_seal_path) == 'e03028d5ef1e44f6a3586c2ec9a4e9bdddd8bda5ed4ee6b3d20c54f7946b1c55'
    for row in read(old_seal_path)['files']:
        p = old_seal_path.parent / row['path']
        assert sha(p) == row['sha256'] and p.stat().st_size == row['size']
    for path, expected in old_receipt['evidence'].items():
        assert sha(ROOT / path) == expected, path
    for row in old_receipt['artifacts']:
        p = ROOT / row['path']
        assert sha(p) == row['sha256'] and p.stat().st_size == row['size']
    old_apk, new_apk = Path(old_final['finalApk']), Path(final['finalApk'])
    archive_delta, layouts, preserved_entries = [], [], 0
    with zipfile.ZipFile(old_apk) as old, zipfile.ZipFile(new_apk) as new:
        assert set(old.namelist()) == set(new.namelist())
        for name in sorted(old.namelist()):
            left, right = old.read(name), new.read(name)
            if left != right:
                assert name == 'classes3.dex' or (name.startswith('META-INF/') and (name.endswith(('.SF', '.RSA', '.DSA', '.EC')) or name == 'META-INF/MANIFEST.MF')), name
                archive_delta.append(dict(path=name, beforeSha256=digest(left), afterSha256=digest(right)))
            else:
                preserved_entries += 1
        for name in ['res/layout/dock_card_item_media.xml', 'res/layout/dock_card_media_cover_or_lyric.xml', 'res/layout/dock_card_media_type_expand.xml']:
            assert old.read(name) == new.read(name)
            layouts.append(dict(path=name, sha256=digest(new.read(name)), sameAsV214=True))
        for row in final['allDexExtracted']:
            assert digest(new.read(row['dex'])) == row['sha256']
        assert old.read('classes.dex') == new.read('classes.dex') and old.read('classes2.dex') == new.read('classes2.dex')

    normalizer = load_normalizer(read(ROOT / 'metadata/build-baseline.json'), canonical_smali)
    node = next(n for n in ast.parse((ROOT / 'scripts/verify_release.py').read_bytes()).body if isinstance(n, ast.FunctionDef) and n.name == 'canonical_class')
    namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods)
    exec(compile(ast.Module(body=[node], type_ignores=[]), 'received-v215-canonical', 'exec'), namespace)
    canonical = namespace['canonical_class']
    old_classes = {r['class']: r for r in old_final['comparisons']}
    new_classes = {r['class']: r for r in final['comparisons']}
    deltas = []
    expected = read(ROOT / 'patches/intro-preview-next-review-20261109/SMALI-COMPARISON.json')['semanticChanges']
    for owner in final['finalFeatureClasses']:
        a = canonical(Path(old_classes[owner]['final']).read_bytes(), normalizer, canonical_smali)
        b = canonical(Path(new_classes[owner]['final']).read_bytes(), normalizer, canonical_smali)
        assert a[0] == b[0] == owner and a[1][0] == b[1][0]
        fields = sorted(k for k in a[1][1].keys() | b[1][1].keys() if a[1][1].get(k) != b[1][1].get(k))
        methods = sorted(k for k in a[2].keys() | b[2].keys() if a[2].get(k) != b[2].get(k))
        if fields or methods:
            deltas.append(dict(owner=owner, changedFields=fields, changedMethods=methods))
    simplify = lambda rows: sorted([dict(owner=r['owner'], changedFields=r['changedFields'], changedMethods=r['changedMethods']) for r in rows], key=lambda r:r['owner'])
    assert simplify(deltas) == simplify(expected) and len(deltas) == 3
    host_owner = 'Lcom/hozonauto/netahome/dockcard/media/LyricHost;'
    view_owner = 'Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;'
    host = canonical(Path(new_classes[host_owner]['final']).read_bytes(), normalizer, canonical_smali)[2]
    present = next(body for signature, body in host.items() if signature.startswith('present(') and 'Ljava/lang/String;)Z' in signature)
    assert '->setStatus(Ljava/lang/String;Ljava/lang/String;)V' in present and '->isEmpty()Z' in present
    assert '\\u7b49\\u5f85\\u6b4c\\u8bcd\\u5f00\\u59cb' in present or '等待歌词开始' in present
    engine = 'Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;'
    assert canonical(Path(old_classes[engine]['final']).read_bytes(), normalizer, canonical_smali) == canonical(Path(new_classes[engine]['final']).read_bytes(), normalizer, canonical_smali)
    write('V214-TO-V215-FINAL-DELTA.json', dict(status='passed', oldSignedApk=old_final['sha256'], newSignedApk=final['sha256'], archiveChangedEntries=archive_delta, archiveUnchangedEntries=preserved_entries, layouts=layouts,
        generatedClassesCompared=94, semanticChanges=deltas, semanticallyUnchanged=91, firstLinePreviewIncluded=True, openingTimedRestsRetained=True, engineUnchanged=True, pixelAcceptance=False))
    commands = []
    for row in layouts:
        command = [str(Path(cfg['sdk']) / 'build-tools' / cfg['buildTools'] / 'aapt.exe'), 'dump', 'xmltree', str(new_apk), row['path']]
        result = subprocess.run(command, cwd=ROOT, capture_output=True)
        stem = Path(row['path']).stem
        (HERE / (stem + '.xmltree.txt')).write_bytes(result.stdout)
        (HERE / (stem + '.xmltree.stderr.txt')).write_bytes(result.stderr)
        assert result.returncode == 0 and b'E: ' in result.stdout
        commands.append(dict(argv=command, exitCode=0))
    write('LAYOUT-FINAL-READBACK.json', dict(status='passed', commands=commands, layouts=layouts, wiredHost=new_classes[host_owner], wiredView=new_classes[view_owner], devicePixelsVerified=False))

    create = final['aepCreate']
    for key in ['enhancementId', 'activationMode', 'authorKeyFingerprint', 'authorProfileSha256', 'platformPublicKeySha256', 'platformConfigSha256']:
        assert create[key] == old_final['aepCreate'][key]
    metadata = final['independentStructure']['metadata']
    assert metadata['enhancementId'] == metadata['package'] == 'com.hozonauto.multiwindow' and metadata['activationMode'] == 'vin'
    assert 'V2.0.15' in metadata['description'] and metadata['compatibility'] == old_final['independentStructure']['metadata']['compatibility']
    evidence = {}
    for directory in [audit, HERE]:
        for path in directory.iterdir():
            if path.is_file() and path.name not in ['RECEPTION.json', 'SHA256.json', 'RESULT.md']:
                evidence[path.relative_to(ROOT).as_posix()] = sha(path)
    for path in [frozen_path, old_receipt_path, old_final_path, old_seal_path, ROOT / 'patches/intro-preview-next-review-20261109/REVIEW.json', ROOT / 'patches/intro-preview-next-20261109/production-verification.json']:
        evidence[path.relative_to(ROOT).as_posix()] = sha(path)
    assert inventory() == frozen['inputs']
    receipt = dict(schemaVersion=1, status='passed', at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'), revision='V2.0.15', buildId=entry['buildId'], audit=audit.relative_to(ROOT).as_posix(),
        entryRunCount=1, entryExitCode=0, buildExitCode=0, finalVerificationExitCode=0,
        freeze=dict(path=frozen_path.relative_to(ROOT).as_posix(), sha256=sha(frozen_path), inputCount=14581, inputSetSha256=frozen['inputSetSha256'], precheckExitCode=0, postcheckExitCode=0),
        generation=read(ROOT / 'metadata/release-plan.json')['featureGeneration'], combined=read(ROOT / 'patches/intro-preview-next-20261109/production-verification.json')['combinedVerification'],
        artifacts=artifacts, allDexExtracted=final['allDexExtracted'], sourceFinalClassComparisons=126, finalFeatureClasses=94, finalChangesFromV214=deltas, finalArchiveChangesFromV214=archive_delta,
        originalNativeSOs=9, identityAndCompatibilityUnchanged=True, enhancementId=create['enhancementId'], activationMode=create['activationMode'], authorKeyFingerprint=create['authorKeyFingerprint'],
        certificateSha256=runtime['signature']['certificateSha256'], runtimeEntriesVerified=True, native16KAlignmentVerified=True,
        aepCreate=dict(payloadVerified=True, apkSignatureVerified=True, envelopeVerified=False), aepIndependentStructure=dict(exitCode=0, headerVerified=True, payloadVerified=False, envelopeVerified=False, apkSignatureVerified=False),
        historicalOutUnchanged=True, historicalOutFiles=len(invocation['outBefore']), v214ArtifactsAndEvidenceUnchanged=True, firstLinePreviewIncluded=True, leadingTimedRestPreviewIncluded=True, externalPreviewRouteIncluded=True,
        strictNativeLyricsIncluded=False, newSearchDiagnosticsIncluded=False, sourceBarRepairIncluded=False, automaticSourceFollowIncluded=False,
        releaseNotes=(HERE / 'RELEASE-NOTES.md').relative_to(ROOT).as_posix(), productionChanged=False, freezeChanged=False, unitTestsRun=False, deviceAccess=False, installed=False, published=False, runtimeVerified=False,
        boundary='Local complete release/final signed APK+DEX/resources/SDK/runtime/native/identity and AEP create+structure verified. No ART/device/pixel/long-term or full-envelope claim.', evidence=dict(sorted(evidence.items())))
    write('RECEPTION.json', receipt)
    rows = '\n'.join('| ' + Path(r['path']).name + ' | ' + str(r['size']) + ' | `' + r['sha256'] + '` |' for r in artifacts)
    (HERE / 'RESULT.md').write_text('# V215 完整出包回执\n\n通过：唯一完整入口1次，build/final/entry及冻结前后检查全部0。\n\n构建：`' + entry['buildId'] + '`；审计：`' + receipt['audit'] + '`。\n\n最终三DEX共11200类、126类源/成品对账、94功能类、运行库及入口、16KB对齐、原厂9SO、身份和兼容连续性通过。与V214成品独立对照：3功能类变化、91类保持，归档内容仅classes3.dex及签名项变化，三份音乐布局保持并读取最终编译XML。AEP生成自检及独立结构检查通过，旧V214及全部冻结证据保持。\n\n| 文件 | 字节数 | SHA256 |\n| --- | ---: | --- |\n' + rows + '\n\n本包增加首句等待与普通色预览，覆盖前导空时间行及合法第三方路径。没有新增严格原生供词、搜词诊断、展开栏修复或音源自动跟随。未连接、推送或导入车机；真实像素及运行仍待验收。\n', encoding='utf-8')
    files = [dict(path=p.relative_to(HERE).as_posix(), size=p.stat().st_size, sha256=sha(p)) for p in sorted(HERE.iterdir()) if p.is_file() and p.name != 'SHA256.json']
    write('SHA256.json', dict(schemaVersion=1, algorithm='SHA-256', files=files))
    for row in files:
        assert sha(HERE / row['path']) == row['sha256']
    for path, expected in evidence.items():
        assert sha(ROOT / path) == expected
    print(json.dumps(dict(status='passed', buildId=entry['buildId'], audit=receipt['audit'], receiptSha256=sha(HERE / 'RECEPTION.json'), sealSha256=sha(HERE / 'SHA256.json'), artifacts=artifacts), ensure_ascii=False))


if __name__ == '__main__':
    main()
