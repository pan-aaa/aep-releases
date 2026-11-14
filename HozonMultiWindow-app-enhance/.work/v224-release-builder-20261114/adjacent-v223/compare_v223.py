"""Compare actual signed V224 with adjacent V223 after the original complete release succeeds."""
from pathlib import Path
from types import SimpleNamespace
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime
import ast
import hashlib
import json
import os
import re
import struct
import sys
import zipfile
import zlib

P = Path(__file__).resolve().parent
R = Path('E:/muwindown/HozonMultiWindow-app-enhance')
OLD_ID = 'multiwindow-05.33.33-20261113-034027526'
OLD_RECEIPT = R / 'patches/v223-protection-union-recovery-root-20261113/FINAL-RECEPTION.json'
OLD_RECEIPT_SHA = 'b958ff209b404402eec45f82b28baaea70594a77c60b6d2e3c62775d960c1243'
VERIFY_SHA = 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073'
DEX_NAME = re.compile(r'classes\d*\.dex')
SIG_ENTRIES = {'META-INF/APP-ENHA.RSA', 'META-INF/APP-ENHA.SF', 'META-INF/MANIFEST.MF'}


def digest(data):
    return hashlib.sha256(data).hexdigest()


def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            h.update(block)
    return h.hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def json_digest(value):
    return digest(json.dumps(value, sort_keys=True, separators=(',', ':'), ensure_ascii=False).encode())


def release(build):
    record_path = R / 'out' / (build + '.json')
    record = read(record_path)
    sidecar_path = R / 'out' / (build + '.aep.json')
    sidecar = read(sidecar_path)
    assert sidecar == record['aep']
    apk = R / 'out' / record['apk']
    aep = R / 'out' / sidecar['file']
    assert apk.stat().st_size == record['filesize'] == sidecar['apkSize']
    assert sha(apk) == record['sha256'] == sidecar['apkSha256']
    assert aep.stat().st_size == sidecar['filesize'] and sha(aep) == sidecar['sha256']
    artifacts = [dict(path=path.relative_to(R).as_posix(), bytes=path.stat().st_size, sha256=sha(path))
                 for path in (apk, aep, record_path, sidecar_path)]
    entries = {}
    with zipfile.ZipFile(apk) as archive:
        assert len(archive.namelist()) == len(set(archive.namelist())) and archive.testzip() is None
        for info in archive.infolist():
            if info.is_dir():
                continue
            entries[info.filename] = dict(sha256=digest(archive.read(info)), bytes=info.file_size,
                compressedBytes=info.compress_size, compression=info.compress_type, crc32=info.CRC,
                flags=info.flag_bits, extraSha256=digest(info.extra), externalAttributes=info.external_attr,
                timestamp=list(info.date_time))
    return dict(buildId=build, record=record, sidecar=sidecar, apk=apk, aep=aep,
                artifacts=artifacts, entries=entries)


def load_canonical():
    sys.path[:0] = [str(R / 'scripts'), str(R / '.tools/app-enhance/scripts')]
    from snapshot_log_methods import parse_methods
    from aep_runtime import canonical_smali
    baseline = read(R / 'metadata/build-baseline.json')
    verifier = R / 'scripts/verify_release.py'
    assert sha(verifier) == VERIFY_SHA
    namespace = dict(re=re, parse_methods=parse_methods, canonical_smali=canonical_smali)
    historical = next(node for node in ast.parse(baseline['normalizedSource']).body
                      if isinstance(node, ast.FunctionDef) and node.name == 'normalized')
    exec(compile(ast.Module(body=[historical], type_ignores=[]), 'baseline-normalizer', 'exec'), namespace)
    namespace['_historical_normalized'] = namespace['normalized']
    tree = ast.parse(verifier.read_bytes())
    selected = [node for node in tree.body if
                (isinstance(node, ast.FunctionDef) and node.name in {'canonical_class', 'normalized'}) or
                (isinstance(node, ast.Assign) and len(node.targets) == 1 and isinstance(node.targets[0], ast.Name)
                 and node.targets[0].id in {'_const4_literal', '_const16_literal'})]
    assert len(selected) == 4
    exec(compile(ast.Module(body=selected, type_ignores=[]), str(verifier), 'exec'), namespace)
    return namespace, dict(verifierSha256=sha(verifier), baselineSha256=sha(R / 'metadata/build-baseline.json'),
         canonicalSmaliSourceSha256=sha(R / '.tools/app-enhance/scripts/aep_runtime.py'),
         methodParserSha256=sha(R / 'scripts/snapshot_log_methods.py'),
         boundary='Exact existing release canonical_class/normalized AST, including signed const/4 and const/16 '
                  'spelling equivalence only; all retained instruction/register/branch/exception and declaration rows hashed.')


def valid_dex(path, raw):
    assert raw[:4] == b'dex\n' and len(raw) >= 112
    assert struct.unpack_from('<I', raw, 32)[0] == len(raw)
    assert raw[12:32] == hashlib.sha1(raw[32:]).digest()
    assert struct.unpack_from('<I', raw, 8)[0] == zlib.adler32(raw[12:]) & 0xffffffff
    assert path.read_bytes() == raw


def classes_from_signed(release, extraction, tools, namespace, fresh):
    from regenerate_logging import dex_types
    index = {}
    dexes = []
    with zipfile.ZipFile(release['apk']) as archive:
        actual = sorted(name for name in archive.namelist() if DEX_NAME.fullmatch(name))
        assert actual == sorted(row['dex'] for row in release['record']['runtime']['dex'])
        for item in release['record']['runtime']['dex']:
            name = item['dex']
            raw = archive.read(name)
            assert digest(raw) == item['sha256']
            path = extraction / name
            output = extraction / path.stem
            if fresh:
                with path.open('xb') as stream:
                    stream.write(raw)
            valid_dex(path, raw)
            count = tools.disassemble(path, output) if fresh else item['classes']
            files = sorted(output.rglob('*.smali'))
            owners, _ = dex_types(path)
            assert len(files) == len(owners) == count == item['classes']

            def canonical_row(file):
                data = file.read_bytes()
                owner, declaration, methods = namespace['canonical_class'](
                    data, namespace['normalized'], namespace['canonical_smali'])
                return owner, dict(dex=name, fileSha256=digest(data), nonMethodSha256=json_digest(declaration),
                                   methods={signature: digest(body.encode()) for signature, body in methods.items()})

            with ThreadPoolExecutor(max_workers=8) as pool:
                rows = list(pool.map(canonical_row, files))
            assert {owner for owner, _ in rows} == owners and len({owner for owner, _ in rows}) == len(rows)
            for owner, row in rows:
                assert owner not in index
                index[owner] = row
            dexes.append(dict(name=name, sha256=item['sha256'], classes=count, integrityVerified=True,
                              signedDexMatched=True, freshDisassembly=fresh))
            print(json.dumps(dict(stage='signed-dex-indexed', buildId=release['buildId'], dex=name,
                                  classes=count, fresh=fresh)), flush=True)
    return index, dexes


def main():
    assert Path.cwd().resolve() == R and not sys.flags.optimize and sys.dont_write_bytecode
    execution = read(P / 'EXECUTION-RESULT.json')
    assert execution['status'] == 'passed-entry-and-freeze-checks' and execution['entryInvocations'] == 1
    for name in ['entryExitCode', 'freezePrecheckExitCode', 'freezePostcheckExitCode',
                 'buildExitCode', 'finalVerificationExitCode']:
        assert execution[name] == 0
    assert sha(OLD_RECEIPT) == OLD_RECEIPT_SHA
    old_receipt = read(OLD_RECEIPT)
    assert old_receipt['buildId'] == OLD_ID and old_receipt['status'] == 'accepted-local-same-artifact-recovery'
    assert old_receipt['originalEntryExitCode'] == old_receipt['originalFinalVerificationExitCode'] == 1
    assert old_receipt['originalBuildExitCode'] == 0
    old = release(OLD_ID)
    new = release(execution['buildId'])
    assert new['buildId'] != OLD_ID
    for row in old_receipt['artifacts']:
        path = Path(row['path'])
        assert sha(path) == row['sha256'] and path.stat().st_size == row['size']
    audit = Path(execution['auditDirectory'])
    final = read(audit / 'final-verification.json')
    assert final['exitCode'] == final['independentStructureExitCode'] == 0 and final['runtimeVerified'] is False
    assert final['finalApk'] == str(new['apk']) and final['sha256'] == sha(new['apk'])
    assert len(final['finalFeatureClasses']) == 205 and len(final['exactAllowedInputChanges']) == 246
    assert final['identityAndCompatibilityUnchanged'] and final['historicalOutUnchanged']
    assert new['sidecar']['payloadVerified'] and new['sidecar']['apkSignatureVerified']
    assert new['sidecar']['envelopeVerified'] is False
    structure = final['independentStructure']
    assert structure['headerVerified'] and structure['loaderSchemaVerified']
    assert structure['payloadVerified'] is structure['envelopeVerified'] is structure['apkSignatureVerified'] is False
    save('ARTIFACTS.json', dict(baselineRevision='V2.0.23', newRevision='V2.0.24',
                              baseline=old['artifacts'], new=new['artifacts']))
    entries = sorted(old['entries'].keys() | new['entries'].keys())
    changed_payload = {name: dict(old=old['entries'].get(name), new=new['entries'].get(name)) for name in entries
                       if old['entries'].get(name, {}).get('sha256') != new['entries'].get(name, {}).get('sha256')}
    changed_zip_metadata = {name: dict(old=old['entries'].get(name), new=new['entries'].get(name)) for name in entries
                            if old['entries'].get(name) != new['entries'].get(name)}
    assert old['entries'].keys() == new['entries'].keys(), 'Archive entries added/removed'
    assert all(DEX_NAME.fullmatch(name) or name in SIG_ENTRIES for name in changed_payload), 'Unexpected non-DEX payload change'
    assert old['entries']['AndroidManifest.xml']['sha256'] == new['entries']['AndroidManifest.xml']['sha256']
    for name in entries:
        if name.startswith(('res/', 'lib/')) or name == 'resources.arsc':
            assert old['entries'][name]['sha256'] == new['entries'][name]['sha256'], name
    identity_fields = ['enhancementId', 'authorKeyFingerprint', 'activationMode', 'hostMinVersionCode',
                       'authorProfileSha256', 'platformPublicKeySha256', 'platformConfigSha256']
    for name in identity_fields:
        assert old['sidecar'][name] == new['sidecar'][name], name
    assert new['sidecar']['activationMode'] == 'vin'
    assert old['record']['target'] == new['record']['target'] == 'ep32-2.0.0'
    assert old['record']['originalApkSha256'] == new['record']['originalApkSha256']
    assert old['record']['runtime']['signature']['certificateSha256'] == new['record']['runtime']['signature']['certificateSha256']
    old_final_path = Path(old_receipt['audit']) / 'final-verification.json'
    old_final = read(old_final_path)
    old_meta = old_final['independentStructure']['metadata']
    new_meta = structure['metadata']
    metadata_stable = ['package', 'name', 'author', 'compatibility', 'enhancementId', 'activationMode', 'hostMinVersionCode']
    assert all(old_meta[name] == new_meta[name] for name in metadata_stable)
    assert '【增强修订】V2.0.24' in new_meta['description'] and '【增强修订】V2.0.23' in old_meta['description']
    namespace, canonical_evidence = load_canonical()
    from aep_runtime import DexTools
    config = read(R / 'metadata/local-tools.json')
    # Use the same reviewed heap suffix and isolated directories as the complete entry.
    invocation = read(audit / 'invocation.json')
    os.environ.update(invocation['environment'])
    for key in ('_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH'):
        os.environ.pop(key, None)
    args = SimpleNamespace(java=Path(config['jdk']) / 'bin/java.exe',
                           javac=Path(config['jdk']) / 'bin/javac.exe', apktool_jar=R / config['apktoolJar'])
    extraction = P / 'v223-signed-extracted'
    extraction.mkdir()
    tools = DexTools(args, extraction)
    old_classes, old_dex = classes_from_signed(old, extraction, tools, namespace, fresh=True)
    new_classes, new_dex = classes_from_signed(new, audit / 'final-extracted', tools, namespace, fresh=False)
    assert not old_classes.keys() - new_classes.keys(), 'Signed classes removed'
    changed = {}
    for owner in sorted(old_classes.keys() & new_classes.keys()):
        left, right = old_classes[owner], new_classes[owner]
        assert left['dex'] == right['dex'], ('Moved DEX partition', owner)
        method_changes = {name: dict(old=left['methods'].get(name), new=right['methods'].get(name))
                          for name in sorted(left['methods'].keys() | right['methods'].keys())
                          if left['methods'].get(name) != right['methods'].get(name)}
        declaration_changed = left['nonMethodSha256'] != right['nonMethodSha256']
        if method_changes or declaration_changed:
            changed[owner] = dict(dex=left['dex'], nonMethodChanged=declaration_changed,
                                 oldNonMethodSha256=left['nonMethodSha256'], newNonMethodSha256=right['nonMethodSha256'],
                                 methods=method_changes)
    old_inputs = {key.replace('\\', '/'): value for key, value in old['record']['inputFilesSha256'].items()}
    new_inputs = {key.replace('\\', '/'): value for key, value in new['record']['inputFilesSha256'].items()}
    decoded_changes = {name: dict(old=old_inputs.get(name), new=new_inputs.get(name))
                       for name in sorted(old_inputs.keys() | new_inputs.keys()) if old_inputs.get(name) != new_inputs.get(name)}
    affected_owners = {'L' + name.split('/', 1)[1][:-6] + ';' for name in decoded_changes
                       if name.endswith('.smali') and '/' in name}
    assert not (set(changed) | (new_classes.keys() - old_classes.keys())) - affected_owners, 'Signed changes outside actual adjacent source changes'
    save('FULL-ARCHIVE-COMPARISON.json', dict(oldEntries=old['entries'], newEntries=new['entries'],
         changedPayloads=changed_payload, changedZipMetadata=changed_zip_metadata,
         added=[], removed=[], manifestUnchanged=True, resourcesUnchanged=True, nativeLibrariesUnchanged=True))
    save('FULL-DEX-COMPARISON.json', dict(baseline=old_dex, new=new_dex, canonicalEvidence=canonical_evidence,
         baselineClasses=old_classes, newClasses=new_classes, changedClasses=changed,
         addedClasses=sorted(new_classes.keys() - old_classes.keys()), removedClasses=[],
         changedDecodedInputs=decoded_changes, allExistingClassesCompared=True,
         exactMethodAndNonMethodDeclarationsCompared=True, runtimeVerified=False))
    report = dict(status='passed-adjacent-v223-signed-artifact-comparison', at=datetime.now().astimezone().isoformat(),
         baselineRevision='V2.0.23', newRevision='V2.0.24', baselineBuild=OLD_ID, buildId=new['buildId'],
         artifacts=new['artifacts'], baselineArtifacts=old['artifacts'],
         changedArchivePayloadEntries=list(changed_payload), changedZipMetadataEntries=list(changed_zip_metadata),
         baselineClassCount=len(old_classes), newClassCount=len(new_classes),
         changedExistingClasses=len(changed), addedClasses=len(new_classes.keys() - old_classes.keys()),
         changedMethods=sum(len(row['methods']) for row in changed.values()),
         nonMethodChangedClasses=sum(row['nonMethodChanged'] for row in changed.values()),
         manifestResourcesNativeLibrariesUnchanged=True,
         nativeLibraries=[name for name in entries if name.startswith('lib/') and name.endswith('.so')],
         stableIdentityFields=identity_fields, stableHeaderMetadataFields=metadata_stable,
         certificateUnchanged=True, vinActivationUnchanged=True, finalFeatureClasses=205, cumulativeWhitelist=246,
         baselineOriginalRealExitsPreserved=True, baselineOriginalBuildExitCode=0, baselineOriginalEntryExitCode=1,
         baselineOriginalFinalVerificationExitCode=1, runtimeVerified=False,
         evidence={name: sha(P / name) for name in ['ARTIFACTS.json', 'FULL-ARCHIVE-COMPARISON.json', 'FULL-DEX-COMPARISON.json']},
         finalVerificationSha256=sha(audit / 'final-verification.json'),
         boundary='Complete ZIP payload/metadata inventory, all signed DEX/class method+declaration comparison and '
                  'stable AEP identity checks only. Final V224 extraction is the freshly completed original verifier output '
                  'and every DEX is matched to signed APK bytes; V223 is freshly disassembled. '
                  'No runtime/vehicle/ART/all-component/envelope verification or deployment.')
    save('COMPARISON-RESULT.json', report)
    print(json.dumps(report, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()
