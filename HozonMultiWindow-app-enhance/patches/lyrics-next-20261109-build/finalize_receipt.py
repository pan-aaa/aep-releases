"""Receive one completed V214 build and compare it with the signed V213 package."""
from pathlib import Path
from datetime import datetime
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
from reverify_release import inventory, tree_digest


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def digest(data):
    return hashlib.sha256(data).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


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
    entry, build, final, invocation = [read(audit / x) for x in
                                     ['entry-result.json', 'build-result.json', 'final-verification.json', 'invocation.json']]
    assert entry['buildExitCode'] == entry['finalVerificationExitCode'] == entry['exitCode'] == build['exitCode'] == final['exitCode'] == 0
    assert entry['buildId'] == build['buildId'] == invocation['buildId']
    assert build['historicalOutUnchanged'] and build['protectedHostsUnchanged'] and not build['entryRerun']
    assert final['historicalOutUnchanged'] and final['identityAndCompatibilityUnchanged'] and len(final['finalFeatureClasses']) == 94
    assert len(final['allDexExtracted']) == 3 and sum(r['classes'] for r in final['allDexExtracted']) == 11200
    assert all(r['instructionsBranchesRegistersExceptionsAndFieldsMatch'] for r in final['comparisons'])
    assert len(final['comparisons']) == 126 and len(final['nativeLibrariesUnchanged']) == 9
    assert final['independentStructureExitCode'] == 0 and final['aepCreate']['payloadVerified'] and final['aepCreate']['apkSignatureVerified']
    assert not final['independentStructure']['payloadVerified'] and not final['independentStructure']['envelopeVerified']
    frozen_path = ROOT / 'patches/lyrics-next-20261109/FREEZE.json'
    frozen = read(frozen_path)
    assert sha(frozen_path) == 'ccf242a1823468337b5b1195dcf614aa3f14a783c1e4f0b5d34655d060c4bb25'
    assert inventory() == frozen['inputs']
    for path, expected in frozen['evidence'].items():
        assert sha(ROOT / path) == expected, path
    for path, expected in invocation['protectedHashes'].items():
        assert sha(Path(path)) == expected, path
    artifacts = []
    for row in final['artifacts']:
        p = Path(row['path'])
        assert p.parent == ROOT / 'out' and sha(p) == row['sha256'] and p.stat().st_size == row['size']
        artifacts.append({'path': p.relative_to(ROOT).as_posix(), 'sha256': row['sha256'], 'size': row['size']})
    assert len(artifacts) == 4
    actual_new = {p.name for p in (ROOT / 'out').iterdir() if p.is_file()} - invocation['outBefore'].keys()
    assert actual_new == {Path(row['path']).name for row in artifacts}
    for name, row in invocation['outBefore'].items():
        stat = (ROOT / 'out' / name).stat()
        assert stat.st_size == row['size'] and stat.st_mtime_ns == row['mtimeNs'], name

    old_receipt_path = ROOT / 'patches/music-ui-next-20261109-reverified/RECEPTION.json'
    assert sha(old_receipt_path) == 'dcdd3810a6ef21a2fc5b8e3859799d195192f703af20bd7f2174d973944490cb'
    old_receipt = read(old_receipt_path)
    for row in old_receipt['evidence']:
        assert sha(ROOT / row['path']) == row['sha256'], row['path']
    old_final_path = ROOT / old_receipt['newAudit'] / 'final-verification.json'
    old_final = read(old_final_path)
    old_apk = Path(old_final['finalApk'])
    new_apk = Path(final['finalApk'])
    assert sha(old_apk) == old_final['sha256'] == 'a1bd11c9039167078ae4c09f777e8dbb61385c625a8b5079247d0dbd9f8cda2a'
    changed_archive, same_entries = [], 0
    with zipfile.ZipFile(old_apk) as old, zipfile.ZipFile(new_apk) as new:
        assert set(old.namelist()) == set(new.namelist())
        for name in sorted(old.namelist()):
            left, right = old.read(name), new.read(name)
            if left != right:
                assert name == 'classes3.dex' or name.startswith('META-INF/'), name
                changed_archive.append({'path': name, 'beforeSha256': digest(left), 'afterSha256': digest(right)})
            else:
                same_entries += 1
        layouts = []
        for name in ['res/layout/dock_card_item_media.xml', 'res/layout/dock_card_media_cover_or_lyric.xml']:
            assert old.read(name) == new.read(name)
            layouts.append({'path': name, 'sha256': digest(new.read(name)), 'sameAsV213': True})
        for row in old_final['allDexExtracted']:
            assert digest(old.read(row['dex'])) == row['sha256']
        for row in final['allDexExtracted']:
            assert digest(new.read(row['dex'])) == row['sha256']

    normalized = load_normalizer(read(ROOT / 'metadata/build-baseline.json'), canonical_smali)
    source = (ROOT / 'scripts/verify_release.py').read_bytes()
    node = next(n for n in ast.parse(source).body if isinstance(n, ast.FunctionDef) and n.name == 'canonical_class')
    namespace = {'re': re, 'parse_methods': parse_methods, 'outside_methods': outside_methods}
    exec(compile(ast.Module(body=[node], type_ignores=[]), 'received-final-canonical-class', 'exec'), namespace)
    canonical = namespace['canonical_class']
    old_classes = {r['class']: r for r in old_final['comparisons']}
    new_classes = {r['class']: r for r in final['comparisons']}
    deltas = []
    for owner in final['finalFeatureClasses']:
        a = canonical(Path(old_classes[owner]['final']).read_bytes(), normalized, canonical_smali)
        b = canonical(Path(new_classes[owner]['final']).read_bytes(), normalized, canonical_smali)
        assert a[0] == b[0] == owner and a[1] == b[1]
        methods = sorted(k for k in a[2].keys() | b[2].keys() if a[2].get(k) != b[2].get(k))
        if methods:
            deltas.append({'class': owner, 'outsideMethodChange': False, 'changedMethods': methods})
    expected = read(ROOT / 'patches/lyrics-next-20261109/GENERATION-SEMANTIC-DELTA.json')
    assert sorted(deltas, key=lambda x: x['class']) == sorted(expected['semanticChanges'], key=lambda x: x['class'])
    host_owner = 'Lcom/hozonauto/netahome/dockcard/media/LyricHost;'
    host = canonical(Path(new_classes[host_owner]['final']).read_bytes(), normalized, canonical_smali)[2]
    present = next(body for signature, body in host.items() if signature.startswith('present(') and 'Ljava/lang/String;)Z' in signature)
    assert '->timed()Z' in present and '->setStatus(Ljava/lang/String;)V' in present
    assert '\\u7b49\\u5f85\\u6b4c\\u8bcd\\u5f00\\u59cb' in present or '等待歌词开始' in present
    assert any('->applyProgressPolicy(Z)V' in body for body in host.values())
    view_owner = 'Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;'
    assert canonical(Path(old_classes[view_owner]['final']).read_bytes(), normalized, canonical_smali) == canonical(Path(new_classes[view_owner]['final']).read_bytes(), normalized, canonical_smali)
    engine_owner = 'Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;'
    assert canonical(Path(old_classes[engine_owner]['final']).read_bytes(), normalized, canonical_smali) == canonical(Path(new_classes[engine_owner]['final']).read_bytes(), normalized, canonical_smali)
    write('V213-TO-V214-FINAL-DELTA.json', {'status': 'passed', 'oldSignedApk': old_final['sha256'], 'newSignedApk': final['sha256'],
          'archiveChangedEntries': changed_archive, 'archiveUnchangedEntries': same_entries, 'layouts': layouts,
          'generatedClassesCompared': 94, 'semanticChanges': deltas, 'semanticallyUnchanged': 88,
          'smallLyricViewAndEngineUnchanged': True, 'waitingStatusInFinalHost': True,
          'firstLinePreviewIncluded': False, 'pixelAcceptance': False})

    # Read the actual compiled XML in the final signed APK; no resource rebuild.
    aapt = Path(cfg['sdk']) / 'build-tools' / cfg['buildTools'] / 'aapt.exe'
    layout_commands = []
    for row in layouts:
        command = [str(aapt), 'dump', 'xmltree', str(new_apk), row['path']]
        p = subprocess.run(command, cwd=ROOT, capture_output=True)
        stem = Path(row['path']).stem
        (HERE / (stem + '.xmltree.txt')).write_bytes(p.stdout)
        (HERE / (stem + '.xmltree.stderr.txt')).write_bytes(p.stderr)
        assert p.returncode == 0 and b'E: ' in p.stdout
        layout_commands.append({'command': command, 'exitCode': p.returncode})
    write('LAYOUT-FINAL-READBACK.json', {'status': 'passed', 'commands': layout_commands, 'layouts': layouts,
          'sourceAndFinalClassComparisons': 126, 'wiredHost': new_classes[host_owner], 'wiredView': new_classes[view_owner],
          'boundary': 'Actual signed resources and smali wiring checked; no device pixel evidence.'})

    old_freeze = read(ROOT / 'patches/verify-fields-v213-20261109/FREEZE.json')
    old_tree = tree_digest(ROOT / old_freeze['originalAudit'])
    assert old_tree == old_freeze['originalAuditTree']
    old_failure = read(ROOT / old_freeze['originalAudit'] / 'entry-result.json')
    assert old_failure['buildExitCode'] == 0 and old_failure['finalVerificationExitCode'] == old_failure['exitCode'] == 1
    evidence = {}
    for directory in [audit, HERE]:
        for p in directory.iterdir():
            if p.is_file() and p.name not in ['RECEPTION.json', 'SHA256.json', 'RESULT.md']:
                evidence[p.relative_to(ROOT).as_posix()] = sha(p)
    for path in [frozen_path, old_receipt_path, old_final_path,
                 ROOT / 'patches/lyrics-next-20261109/GENERATION-SEMANTIC-DELTA.json',
                 ROOT / 'patches/lyrics-next-20261109/production-verification.json']:
        evidence[path.relative_to(ROOT).as_posix()] = sha(path)
    for binding in [frozen['inputs']['metadata/release-plan.json']]:
        assert binding == sha(ROOT / 'metadata/release-plan.json')
    assert inventory() == frozen['inputs']
    receipt = {'schemaVersion': 1, 'status': 'passed', 'at': datetime.now().astimezone().isoformat(timespec='milliseconds'),
          'revision': 'V2.0.14', 'buildId': entry['buildId'], 'audit': audit.relative_to(ROOT).as_posix(),
          'command': read(HERE / 'BUILD-COMMAND.json')['command'], 'cwd': str(ROOT), 'entryRunCount': 1,
          'entryExitCode': entry['exitCode'], 'buildExitCode': entry['buildExitCode'], 'finalVerificationExitCode': entry['finalVerificationExitCode'],
          'freeze': {'path': frozen_path.relative_to(ROOT).as_posix(), 'sha256': sha(frozen_path),
                     'inputCount': len(frozen['inputs']), 'inputSetSha256': frozen['inputSetSha256'],
                     'precheckExitCode': 0, 'postcheckExitCode': 0},
          'generation': read(ROOT / 'metadata/release-plan.json')['featureGeneration'],
          'combined': read(ROOT / 'patches/lyrics-next-20261109/production-verification.json')['combinedVerification'],
          'artifacts': artifacts, 'allDexExtracted': final['allDexExtracted'], 'sourceFinalClassComparisons': len(final['comparisons']),
          'finalFeatureClasses': len(final['finalFeatureClasses']), 'finalChangesFromV213': deltas,
          'finalArchiveChangesFromV213': changed_archive, 'layoutsVerified': layouts, 'originalNativeSOs': len(final['nativeLibrariesUnchanged']),
          'identityAndCompatibilityUnchanged': True, 'enhancementId': final['aepCreate']['enhancementId'],
          'activationMode': final['aepCreate']['activationMode'], 'authorKeyFingerprint': final['aepCreate']['authorKeyFingerprint'],
          'certificateSha256': final['runtime']['signature']['certificateSha256'],
          'aepCreate': {'payloadVerified': True, 'apkSignatureVerified': True, 'envelopeVerified': False},
          'aepIndependentStructure': {'exitCode': 0, 'headerVerified': True, 'loaderSchemaVerified': True,
                                     'payloadVerified': False, 'envelopeVerified': False, 'apkSignatureVerified': False},
          'historicalOutUnchanged': True, 'historicalOutFiles': len(invocation['outBefore']),
          'v213FailurePreserved': {'audit': old_freeze['originalAudit'], 'tree': old_tree,
                                  'buildExitCode': 0, 'finalVerificationExitCode': 1, 'entryExitCode': 1},
          'releaseNotes': 'patches/lyrics-next-20261109-build/RELEASE-NOTES.md',
          'firstLinePreviewIncluded': False, 'productionChanged': False, 'freezeChanged': False, 'entryRerun': False,
          'unitTestsRun': False, 'deviceAccess': False, 'installed': False, 'published': False, 'runtimeVerified': False,
          'boundary': 'Full local release and signed APK/DEX/resources/runtime/identity/SO/AEP create+structure verified; no ART/device/pixel/long-term or AEP full-envelope verification.',
          'evidence': dict(sorted(evidence.items()))}
    write('RECEPTION.json', receipt)
    rows = '\n'.join('| ' + Path(r['path']).name + ' | ' + str(r['size']) + ' | `' + r['sha256'] + '` |' for r in artifacts)
    result = ('# V214 完整出包回执\n\n状态：通过。唯一完整入口1次，build/final/entry均0；冻结前检/后检均0。\n\n'
              + '构建ID：`' + entry['buildId'] + '`。审计：`' + audit.relative_to(ROOT).as_posix() + '`。\n\n'
              + '最终三DEX共11200类，126类源/成品比较通过，94功能类完整。独立对照V213最终包：88功能类语义保持、6类符合四源改动；归档内容仅classes3.dex及签名文件变化，两份音乐布局保持且已读取最终编译XML。原厂9个SO、身份/兼容、运行库/入口检查通过。\n\n'
              + 'AEP生成自检通过，独立structure检查通过；未声称执行full信封解密。原V213失败审计22417文件及原失败退出码保持，既有out文件保持。\n\n'
              + '| 文件 | 字节数 | SHA256 |\n| --- | ---: | --- |\n' + rows + '\n\n'
              + '本包只含等待首句提示及原厂取词失败细分。新提出的下一行预览首句未纳入。详见[易读更新说明](RELEASE-NOTES.md)。\n\n'
              + '未执行单测、设备操作、安装、导入、重启或发布；实车像素、严格身份、生命周期和长期稳定性未验。\n')
    (HERE / 'RESULT.md').write_text(result, encoding='utf-8')
    seal = {'schemaVersion': 1, 'algorithm': 'sha256', 'files': [
        {'path': p.relative_to(HERE).as_posix(), 'size': p.stat().st_size, 'sha256': sha(p)}
        for p in sorted(HERE.iterdir()) if p.is_file() and p.name != 'SHA256.json']}
    write('SHA256.json', seal)
    print(json.dumps({'status': 'passed', 'buildId': entry['buildId'], 'audit': receipt['audit'],
                     'receiptSha256': sha(HERE / 'RECEPTION.json'), 'sealSha256': sha(HERE / 'SHA256.json'),
                     'artifacts': artifacts}, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()
