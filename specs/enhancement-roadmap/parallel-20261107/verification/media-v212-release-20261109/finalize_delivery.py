"""Seal one completed canonical build; never build, sign, install, or alter production."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import argparse
import hashlib
import json
import os

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
EXPECTED_FREEZE = 'b13098b04327e79883de348421b3eaaa3487a4bcc3561d1ff669d6ba09f93447'


def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(4 * 1024 * 1024), b''):
            value.update(block)
    return value.hexdigest()


def write(name, value):
    path = (HERE / name).resolve()
    assert path.is_relative_to(HERE)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    return path


def item(path, kind):
    return {'kind': kind, 'path': str(path.resolve()), 'size': path.stat().st_size, 'sha256': sha(path)}


parser = argparse.ArgumentParser()
parser.add_argument('--driver-exit-code', type=int, required=True)
args = parser.parse_args()
assert args.driver_exit_code == 0, 'Preserve failed run; do not issue a successful delivery'
assert not (HERE / 'RELEASE-RECEIPT.json').exists(), 'Preserve sealed release receipt'
commands = read(HERE / 'COMMAND-EXIT-CODES.json')
assert commands['status'] == 'passed' and commands['buildInvocations'] == 1
assert commands['freezeBefore']['exitCode'] == commands['buildEntry']['exitCode'] == commands['freezeAfter']['exitCode'] == 0
assert len(commands['auditDirectories']) == 1
audit = Path(commands['auditDirectories'][0])
assert audit.parent == ROOT / '.work'
invocation = read(audit / 'invocation.json')
build = read(audit / 'build-result.json')
entry = read(audit / 'entry-result.json')
final = read(audit / 'final-verification.json')
assert build['exitCode'] == entry['buildExitCode'] == entry['finalVerificationExitCode'] == entry['exitCode'] == final['exitCode'] == 0
assert invocation['buildId'] == build['buildId'] == entry['buildId']
assert build['historicalOutUnchanged'] and build['protectedHostsUnchanged'] and not build['entryRerun']
assert final['historicalOutUnchanged'] and final['identityAndCompatibilityUnchanged']
assert final['historicalSixHostSnapshotsUnchanged'] and not final['runtimeVerified']
assert len(final['finalFeatureClasses']) == 94 and not final['finalFeatureStaticChecks']['errors']
assert final['independentStructureExitCode'] == 0
assert all(row['originalUnchanged'] for row in final['nativeLibrariesUnchanged'])

record_path = ROOT / 'out' / (invocation['buildId'] + '.json')
record = read(record_path)
apk_path = ROOT / 'out' / record['apk']
aep_path = ROOT / 'out' / record['aep']['file']
result_path = ROOT / 'out' / (invocation['buildId'] + '.aep.json')
result = read(result_path)
structure = read(audit / 'aep-structure.stdout.json')
header = structure['metadata']
assert result == record['aep'] == final['aepCreate']
assert structure['headerVerified'] and structure['loaderSchemaVerified']
assert not structure['payloadVerified'] and not structure['envelopeVerified'] and not structure['apkSignatureVerified']
assert result['payloadVerified'] and result['apkSignatureVerified']
assert result['activationMode'] == header['activationMode'] == 'vin'
assert header['releaseId'] == result['releaseId'] == record['id'] == invocation['buildId']
assert header['schemaVersion'] == 2
assert result['enhancementId'] == header['enhancementId']

artifacts = [item(apk_path, 'final-signed-apk'), item(record_path, 'release-record'),
             item(aep_path, 'aep'), item(result_path, 'author-create-self-check')]
actual = {row['path']: row for row in artifacts}
for row in final['artifacts']:
    assert actual[row['path']]['sha256'] == row['sha256'] and actual[row['path']]['size'] == row['size']
for row in build['artifacts']:
    assert actual[row['path']]['sha256'] == row['sha256'] and actual[row['path']]['size'] == row['size']
assert len(actual) == len(final['artifacts']) == len(build['artifacts']) == 4
assert actual[str(apk_path)]['sha256'] == record['sha256'] == result['apkSha256'] == header['apkSha256']
assert actual[str(apk_path)]['size'] == record['filesize'] == result['apkSize'] == header['apkSize']
assert actual[str(aep_path)]['sha256'] == result['sha256']
assert actual[str(aep_path)]['size'] == result['filesize']

write('ARTIFACTS.json', artifacts)

theme_classes = {'Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;',
                 'Lcom/hozonauto/netahome/dockcard/media/LyricHost;'}
theme_comparisons = [row for row in final['comparisons'] if row['class'] in theme_classes]
assert len(theme_comparisons) == 2 and all(row['instructionsBranchesRegistersExceptionsAndFieldsMatch'] for row in theme_comparisons)
for row in theme_comparisons:
    source = Path(row['final'])
    destination = HERE / 'final-apk-theme' / source.name
    destination.parent.mkdir(exist_ok=True)
    destination.write_bytes(source.read_bytes())
write('FINAL-APK-CHECK.json', {
    'status': 'passed', 'finalApk': actual[str(apk_path)], 'allDexExtracted': final['allDexExtracted'],
    'featureClasses': len(final['finalFeatureClasses']), 'canonicalClassComparisons': len(final['comparisons']),
    'themeClassComparisons': theme_comparisons, 'staticErrors': final['finalFeatureStaticChecks']['errors'],
    'originalNativeLibraries': final['nativeLibrariesUnchanged'],
    'runtime': final['runtime'], 'identityAndCompatibilityUnchanged': True,
    'buildChecks': final['buildChecks'], 'runtimeVerified': False,
})
write('AEP-CHECK.json', {'status': 'passed', 'generationSelfCheck': result,
                       'independentStructureExitCode': 0, 'independentStructure': structure,
                       'fullEnvelopeDecryptionRun': False, 'runtimeVerified': False})

commands.update({'driverExitCode': args.driver_exit_code, 'buildExitCode': build['exitCode'],
                 'finalVerificationExitCode': entry['finalVerificationExitCode'],
                 'entryExitCode': entry['exitCode'], 'independentStructureExitCode': 0,
                 'audit': str(audit), 'buildId': invocation['buildId']})
write('COMMAND-EXIT-CODES.json', commands)
audit_artifacts = [item(p, 'canonical-audit') for p in sorted(audit.iterdir()) if p.is_file()]
write('AUDIT-ARTIFACTS.json', audit_artifacts)
freeze = ROOT / 'patches/theme-next-20261109/FREEZE.json'
assert sha(freeze) == EXPECTED_FREEZE == sha(HERE / 'FREEZE-SNAPSHOT.json')
plan = read(ROOT / 'metadata/release-plan.json')
entry_pid = commands['buildEntry']['pid']
build_children = [row['ProcessId'] for row in read(HERE / 'PROCESS-SNAPSHOT.json')
                  if row['ParentProcessId'] == entry_pid and row['Name'] == 'python.exe']
verify_children = [row['ProcessId'] for row in read(HERE / 'FINAL-VERIFIER-PROCESS.json')
                   if row['ParentProcessId'] == entry_pid and row['Name'] == 'python.exe']
assert len(build_children) == len(verify_children) == 1
receipt = {
    'status': 'passed', 'at': datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'),
    'buildId': invocation['buildId'], 'audit': str(audit),
    'driverPid': read(HERE / 'LAUNCH.json')['driverPid'], 'entryPid': entry_pid,
    'buildAepPid': build_children[0], 'finalVerifierPid': verify_children[0],
    'buildInvocations': 1, 'freezeSha256': EXPECTED_FREEZE,
    'inputSetSha256': read(HERE / 'FREEZE-SNAPSHOT.json')['inputSetSha256'], 'frozenInputs': 14580,
    'productVersion': plan['productVersion'], 'enhancementRevision': plan['enhancementRevision'],
    'activationMode': 'vin', 'identityAndCompatibilityUnchanged': True,
    'themeColorFixIncluded': True, 'sodaSmallCardRepairIncluded': True,
    'neteaseAvailabilityDiagnosticsIncluded': True,
    'freezeBeforeExitCode': 0, 'buildExitCode': 0, 'finalVerificationExitCode': 0,
    'entryExitCode': 0, 'freezeAfterExitCode': 0, 'driverExitCode': 0,
    'artifacts': artifacts, 'auditEvidence': audit_artifacts,
    'historicalOutUnchanged': True, 'productionInputsUnchanged': True,
    'runtimeVerified': False, 'unitTestsRun': False, 'installed': False, 'published': False,
    'boundary': 'Final signed APK/DEX/SO/signature and AEP create/structure checked. Four actual outputs; .aep.json is author-create-self-check, not a publishing index. No device, upload or AEP full envelope decryption.',
}
write('RELEASE-RECEIPT.json', receipt)
text = f'''# V2.0.12 正式出包结果

构建、最终验包和冻结前后检查全部通过。固定入口仅调用一次，实际 PID {receipt['entryPid']}，build-id 为 {receipt['buildId']}。

产品 V1.3.1、增强 V2.0.12、VIN 模式。歌词主题色修复、外部小卡修复、网易可用性诊断均在本次冻结范围内。作者/增强身份、APK 证书、原厂 SO 与兼容条件由最终验包确认保持。

审计目录：`{audit}`。冻结前检、build、最终核验、入口、冻结后检、驱动退出码均为 0；冻结 SHA256 保持 `{EXPECTED_FREEZE}`，14580 项输入一致。

最终签名 APK 重新提取全部 DEX，与 94 个功能类及宿主比较通过；两份主题类在成品内的比较结果及源码快照见 FINAL-APK-CHECK.json 和 final-apk-theme/。AEP 生成自检及独立 structure 检查通过，未执行 full 信封解密或设备验收。

APK、同次发行记录、AEP、打包自检回执四件文件的完整路径、字节数和 SHA256 见 ARTIFACTS.json。同名 .aep.json 为 author-create-self-check 打包回执；本次没有生成或验证应用中心发布索引，没有执行应用中心导入或上传。

没有重建、重签或修改冻结输入；旧输出和全部审计材料保持。未安装、未操作设备、未运行单元测试。实车主题切换效果仍待验收。
'''
(HERE / 'RESULT.md').write_text(text, encoding='utf-8')
files = [p for p in HERE.rglob('*') if p.is_file() and p.name not in ['MANIFEST.json', 'DELIVERY-CHECK.json']]
manifest = {Path(os.path.relpath(p, ROOT)).as_posix(): sha(p) for p in sorted(files)}
manifest_path = write('MANIFEST.json', manifest)
for relative, expected in manifest.items():
    assert sha(ROOT / relative) == expected
write('DELIVERY-CHECK.json', {'status': 'passed', 'files': len(manifest), 'artifacts': len(artifacts),
                             'releaseReceiptSha256': sha(HERE / 'RELEASE-RECEIPT.json'),
                             'manifestSha256': sha(manifest_path), 'runtimeVerified': False})
print(json.dumps({key: receipt[key] for key in ['status', 'buildId', 'entryPid', 'audit',
                                             'freezeBeforeExitCode', 'buildExitCode', 'finalVerificationExitCode',
                                             'entryExitCode', 'freezeAfterExitCode', 'artifacts']}, ensure_ascii=False))
