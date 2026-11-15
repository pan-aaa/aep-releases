"""Read finished original artifacts, compare uncompressed V224 payloads, seal receipts."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import hashlib
import json
import re
import struct
import sys
import zipfile

R = Path(__file__).resolve().parents[2]
P = Path(__file__).resolve().parent
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            value.update(block)
    return value.hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def artifact(path):
    assert path.is_file() and path.resolve().is_relative_to(R / 'out')
    return dict(path=str(path), size=path.stat().st_size, sha256=sha(path))


def zip_content(path):
    rows, owners = {}, {}
    with zipfile.ZipFile(path) as archive:
        entries = archive.infolist()
        assert len({v.filename for v in entries}) == len(entries), 'Duplicate archive name'
        for entry in entries:
            if entry.is_dir():
                continue
            digest, total = hashlib.sha256(), 0
            with archive.open(entry) as stream:
                for block in iter(lambda: stream.read(1048576), b''):
                    digest.update(block)
                    total += len(block)
            assert total == entry.file_size
            rows[entry.filename] = dict(uncompressedBytes=total, sha256=digest.hexdigest())
            if re.fullmatch(r'classes\d*\.dex', entry.filename):
                dex = archive.read(entry)
                assert dex[:4] == b'dex\n' and len(dex) == struct.unpack_from('<I', dex, 32)[0]
                strings_count, strings_offset = struct.unpack_from('<II', dex, 56)
                types_count, types_offset = struct.unpack_from('<II', dex, 64)
                classes_count, classes_offset = struct.unpack_from('<II', dex, 96)
                for index in range(classes_count):
                    type_index = struct.unpack_from('<I', dex, classes_offset + index * 32)[0]
                    assert type_index < types_count
                    string_index = struct.unpack_from('<I', dex, types_offset + type_index * 4)[0]
                    assert string_index < strings_count
                    offset = struct.unpack_from('<I', dex, strings_offset + string_index * 4)[0]
                    for _ in range(5):
                        byte = dex[offset]
                        offset += 1
                        if not byte & 128:
                            break
                    else:
                        raise ValueError('Invalid DEX descriptor string length')
                    owner = dex[offset:dex.index(b'\0', offset)].decode('ascii')
                    assert owner.startswith('L') and owner.endswith(';') and owner not in owners
                    owners[owner] = entry.filename
    return dict(sorted(rows.items())), dict(sorted(owners.items()))


def main():
    assert Path.cwd() == R and Path(sys.executable).resolve() == PY.resolve()
    assert sys.dont_write_bytecode and not sys.flags.optimize
    assert not any((P / name).exists() for name in ('FINAL-RECEIPT.json', 'MANIFEST.json', 'SEAL.json'))
    auth = read(P / 'AUTHORIZATION-AND-PINS.json')
    execution = read(P / 'EXECUTION.json')
    assert execution['status'] == 'passed-original-default-entry-and-freeze-checks'
    assert execution['entryInvocations'] == 1 and execution['fullBuildRepeated'] is False
    assert execution['entryExitCode'] == execution['freezePrecheckExitCode'] == execution['freezePostcheckExitCode'] == 0
    for name, row in auth['pins'].items():
        assert sha(R / name) == row['sha256'], name
    audit = Path(execution['auditDirectory'])
    assert audit.parent == R / '.work'
    inv, entry, build, final = (read(audit / name) for name in
                              ('invocation.json', 'entry-result.json', 'build-result.json', 'final-verification.json'))
    assert entry['exitCode'] == entry['buildExitCode'] == entry['finalVerificationExitCode'] == build['exitCode'] == final['exitCode'] == 0
    assert build['historicalOutUnchanged'] is build['protectedHostsUnchanged'] is True
    assert build['entryRerun'] is build['cleanupRetried'] is False
    assert final['identityAndCompatibilityUnchanged'] is final['historicalSixHostSnapshotsUnchanged'] is True
    assert final['independentStructureExitCode'] == 0 and final['runtimeVerified'] is False
    assert final['finalFeatureStaticChecks']['errors'] == []
    assert inv['releasePlan'] == 'metadata/release-plan.json'
    assert inv['releasePlanSha256'] == sha(R / inv['releasePlan'])
    build_id = inv['buildId']
    assert entry['buildId'] == build['buildId'] == build_id
    record_path = R / 'out' / (build_id + '.json')
    record = read(record_path)
    sidecar_path = R / 'out' / (build_id + '.aep.json')
    sidecar = read(sidecar_path)
    assert record['id'] == sidecar['releaseId'] == build_id
    assert sidecar == record['aep']
    apk, aep = R / 'out' / record['apk'], R / 'out' / sidecar['file']
    products = [artifact(path) for path in (apk, aep, record_path, sidecar_path)]
    assert len(products) == 4 and len({v['path'] for v in products}) == 4
    assert products[0]['sha256'] == record['sha256'] == sidecar['apkSha256']
    assert products[0]['size'] == record['filesize'] == sidecar['apkSize']
    assert products[1]['sha256'] == sidecar['sha256'] and products[1]['size'] == sidecar['filesize']
    assert {v['path']: v for v in products} == {v['path']: v for v in final['artifacts']}
    assert {v['path']: v for v in products} == {v['path']: v for v in build['artifacts']}
    required_checks = {'apktool', 'signature', 'zipalign16K', 'finalApkRuntime', 'aepCreateSelfCheck', 'aepStructure'}
    assert required_checks <= set(record['checks'])
    assert record['runtime']['allDexScanned'] is record['runtime']['runtimeClassVerified'] is True
    assert sidecar['payloadVerified'] is sidecar['apkSignatureVerified'] is sidecar['headerVerified'] is True
    assert sidecar['envelopeVerified'] is False
    structure = read(audit / 'aep-structure.stdout.json')
    assert structure == final['independentStructure']
    assert structure['headerVerified'] is structure['loaderSchemaVerified'] is True
    assert structure['payloadVerified'] is structure['envelopeVerified'] is structure['apkSignatureVerified'] is False

    prior_receipt_path = R / 'patches/v224-final-reception-root-20261114/FINAL-RECEPTION.json'
    assert sha(prior_receipt_path) == '4c3dddcf6f3ac04c9f9af7077f88523b795535892a5ef254245faf0a796e0ae3'
    prior_receipt = read(prior_receipt_path)
    old_products = []
    for row in prior_receipt['artifacts']:
        actual = artifact(Path(row['path']))
        assert actual == row
        old_products.append(actual)
    old_record = read(R / 'out' / (prior_receipt['buildId'] + '.json'))
    old_apk = R / 'out' / old_record['apk']
    old_sidecar = read(R / 'out' / (prior_receipt['buildId'] + '.aep.json'))
    assert old_record['aep'] == old_sidecar
    old_audit = Path(prior_receipt['execution']['auditDirectory'])
    old_final = read(old_audit / 'final-verification.json')
    old_structure = read(old_audit / 'aep-structure.stdout.json')
    assert old_structure == old_final['independentStructure']
    assert old_structure['sha256'] == old_sidecar['sha256']
    assert old_structure['headerSha256'] == old_sidecar['headerSha256']
    assert structure['headerSha256'] == sidecar['headerSha256']
    current_metadata = read(R / 'metadata/aep.json')
    for key in ('name', 'package', 'description', 'compatibility', 'enhancementId', 'activationMode'):
        assert structure['metadata'][key] == current_metadata[key], key
    assert structure['metadata']['description'].startswith('V1.3.1\n【增强修订】V2.0.25')
    assert old_structure['metadata']['description'].startswith('V1.3.1\n【增强修订】V2.0.24')
    assert structure['metadata'].keys() == old_structure['metadata'].keys()
    header_metadata_changes = sorted(key for key in structure['metadata']
                                    if structure['metadata'][key] != old_structure['metadata'][key])
    assert set(header_metadata_changes) <= {'releaseId', 'updateTime', 'description', 'apkSha256', 'apkSize', 'noncePrefix'}
    old_entries, old_owners = zip_content(old_apk)
    new_entries, new_owners = zip_content(apk)
    added_entries, removed_entries = sorted(new_entries.keys() - old_entries.keys()), sorted(old_entries.keys() - new_entries.keys())
    changed_entries = sorted(name for name in new_entries.keys() & old_entries.keys() if new_entries[name] != old_entries[name])
    unchanged_entries = sorted(name for name in new_entries.keys() & old_entries.keys() if new_entries[name] == old_entries[name])
    signing = {'META-INF/APP-ENHA.RSA', 'META-INF/APP-ENHA.SF', 'META-INF/MANIFEST.MF'}
    assert not added_entries and not removed_entries, 'Unexpected archive entry set change'
    assert all(name in signing or re.fullmatch(r'classes\d*\.dex', name) for name in changed_entries), changed_entries
    assert not old_owners.keys() - new_owners.keys(), 'V224 signed classes disappeared'
    assert all(old_owners[name] == new_owners[name] for name in old_owners), 'DEX partition moved'
    added_owners = sorted(new_owners.keys() - old_owners.keys())
    assert set(added_owners) <= set(final['finalFeatureClasses'])
    old_inputs, new_inputs = old_record['inputFilesSha256'], record['inputFilesSha256']
    input_added, input_removed = sorted(new_inputs.keys() - old_inputs.keys()), sorted(old_inputs.keys() - new_inputs.keys())
    input_changed = sorted(name for name in old_inputs.keys() & new_inputs.keys() if old_inputs[name] != new_inputs[name])
    assert not input_removed
    assert all(name.endswith('.smali') for name in input_added + input_changed)
    identity_keys = ['authorKeyFingerprint', 'enhancementId', 'activationMode', 'authorProfileSha256',
                     'platformPublicKeySha256', 'platformConfigSha256', 'keyId', 'recipientKeyId', 'hostMinVersionCode']
    identity = {key: dict(before=old_sidecar[key], after=sidecar[key]) for key in identity_keys}
    assert all(row['before'] == row['after'] for row in identity.values())
    assert old_record['target'] == record['target'] == 'ep32-2.0.0'
    assert old_record['originalApkSha256'] == record['originalApkSha256']
    assert old_record['runtime']['signature']['certificateSha256'] == record['runtime']['signature']['certificateSha256']
    assert old_entries['AndroidManifest.xml'] == new_entries['AndroidManifest.xml']
    resources = [name for name in old_entries if name.startswith('res/') or name == 'resources.arsc']
    native = [name for name in old_entries if name.startswith('lib/') and name.endswith('.so')]
    assert all(old_entries[name] == new_entries[name] for name in resources + native)
    comparison = dict(status='passed-actual-uncompressed-signed-apk-content-comparison',
         previousBuildId=prior_receipt['buildId'], currentBuildId=build_id,
         previousArtifacts=old_products, currentArtifacts=products,
         archiveComparison='Each non-directory ZIP entry was streamed, CRC-checked by zipfile and SHA256 hashed after decompression; not a compressed-size comparison.',
         previousEntryCount=len(old_entries), currentEntryCount=len(new_entries),
         unchangedEntryCount=len(unchanged_entries), changedEntries=changed_entries,
         addedEntries=added_entries, removedEntries=removed_entries,
         changedEntryDetails={name: dict(before=old_entries[name], after=new_entries[name]) for name in changed_entries},
         previousEntryContent=old_entries, currentEntryContent=new_entries,
         signedDexClassInventory=dict(previousClasses=len(old_owners), currentClasses=len(new_owners), addedClasses=added_owners,
                                      removedClasses=[], existingClassDexPartitionsUnchanged=True,
                                      meaning='Descriptors read directly from both signed APK DEX tables; this does not claim that unchanged descriptors have unchanged method bodies.'),
         releaseRecordSourceInputComparison=dict(added=input_added, removed=input_removed, changed=input_changed,
             meaning='Authoritative decoded input hashes from the matching release records, separately labelled from signed archive byte comparison.'),
         androidManifestUnchanged=True, resourcesUnchanged=True, resourceEntries=len(resources),
         nativeLibrariesUnchanged=True, nativeLibraryEntries=len(native), identityUnchanged=True,
         identity=identity, certificateSha256=record['runtime']['signature']['certificateSha256'],
         aepHeaderMetadataChangedFields=header_metadata_changes,
         aepDescriptionRevision='V2.0.25', packageIdentity=sidecar['enhancementId'],
         releaseIdAndAepDescriptionChanged=True, runtimeVerified=False)
    save('V224-V225-ARTIFACT-COMPARISON.json', comparison)
    critical = ['invocation.json', 'entry-result.json', 'build-result.json', 'final-verification.json',
                'aep-structure.stdout.json', 'aep-structure.stderr.txt', 'final-feature-static-checks.json',
                'static-checks.json', 'tool-versions.json', 'integration-result.json', 'build-console.log', 'verify-console.log']
    audit_pins = {name: dict(path=str(audit / name), size=(audit / name).stat().st_size, sha256=sha(audit / name)) for name in critical}
    save('BUILD-AUDIT-PINS.json', dict(auditDirectory=str(audit), files=audit_pins))
    disposition = read(R / auth['releaseDisposition']['path'])
    assert sha(R / auth['releaseDisposition']['path']) == auth['releaseDisposition']['sha256']
    assert disposition['runtimeVerified'] is disposition['deviceDeploymentApproved'] is False
    receipt = dict(status='built-once-and-verified-local-v225-release-awaiting-root-reception',
         at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'), revision='V2.0.25',
         buildId=build_id, sourceRootThread=auth['sourceRootThread'], buildOwnerThread=auth['buildOwnerThread'],
         artifacts=products, execution=dict(entryInvocations=1, entryExitCode=execution['entryExitCode'],
             buildExitCode=build['exitCode'], finalVerificationExitCode=entry['finalVerificationExitCode'],
             freezePrecheckExitCode=execution['freezePrecheckExitCode'], freezePostcheckExitCode=execution['freezePostcheckExitCode'],
             auditDirectory=str(audit), freezeSha256=execution['freezeSha256'], inputSetSha256=execution['inputSetSha256'],
             frozenSourceCommit=auth['frozenSourceCommit'], observedBuildHead=auth['observedHead'],
             originalBuildEntrySha256=auth['pins']['scripts/build_release.py']['sha256'], fullBuildRepeated=False),
         originalBuildChecks=record['checks'], allFinalDexScanned=record['runtime']['allDexScanned'],
         generatedFeatureClasses=len(final['finalFeatureClasses']), historicalHostProtectionPassed=True,
         cumulativeComparisonBaseline=final['previousRelease'], cumulativeAllowedInputChanges=len(final['exactAllowedInputChanges']),
         adjacentComparison=dict(path='V224-V225-ARTIFACT-COMPARISON.json', sha256=sha(P / 'V224-V225-ARTIFACT-COMPARISON.json'),
             changedEntries=changed_entries, addedSignedDexClasses=added_owners, resourcesUnchanged=True,
             androidManifestUnchanged=True, nativeLibrariesUnchanged=True, identityUnchanged=True),
         auditPins=dict(path='BUILD-AUDIT-PINS.json', sha256=sha(P / 'BUILD-AUDIT-PINS.json')),
         aepChecks=dict(create={key: sidecar[key] for key in ['verificationScope', 'payloadVerified', 'envelopeVerified', 'apkSignatureVerified']},
                        independentStructure={key: structure[key] for key in ['verificationScope', 'headerVerified', 'loaderSchemaVerified', 'payloadVerified', 'envelopeVerified', 'apkSignatureVerified']}),
         releaseDisposition=auth['releaseDisposition'], naturalAcceptanceStillOpen=disposition['naturalAcceptanceStillOpen'],
         occasionalBlankLyricsTrackedSeparately=True, finalArtifactsMutuallyMatched=True, sameFreezeBeforeAfter=True,
         metadataWritten=False, gitWritten=False, unitTestsRun=False, deviceOperations=0, installed=False, published=False,
         runtimeVerified=False, aepFullEnvelopeDecryptionExecuted=False,
         priorFailureRetained=auth['priorAttempt'], boundary='Local original full entry and original final-artifact gates passed; natural device acceptance and publication were not performed.')
    save('FINAL-RECEIPT.json', receipt)
    print(json.dumps(dict(status=receipt['status'], buildId=build_id, artifacts=products, changedEntries=changed_entries,
                         addedSignedDexClasses=added_owners, runtimeVerified=False), ensure_ascii=False))


if __name__ == '__main__':
    main()
