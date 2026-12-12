"""Resolve the explicitly reviewed 1.2.1 original and accepted comparison inputs."""
import hashlib
import json
import re
import stat
from pathlib import Path

TARGET_BASE = 'stock-30814-2bed85df'
MAINTENANCE_ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
STOCK_SHA256 = '2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
STOCK_SIZE = 187988471
STOCK_PATH = Path('E:/muwindown/HozonMultiWindow-app-121/com.hozonauto.multiwindow-3.08.14.1910.9231940.P-30814.apk.1')
STOCK_DECODE = {
    'decodeStart': {'path': 'E:/muwindown/.work/version-portability/DECODE-START.json',
                    'sha256': '49cd13f56ab8e1b721f443c2c58c682eabaf49cadea810d504c7a270ca5d9a88'},
    'decodeResult': {'path': 'E:/muwindown/.work/version-portability/DECODE-RESULT.json',
                     'sha256': 'fc4941648cac8d987c68979f8545f21ef73bc00df8e6f245bb9e82ab1b9d566b'},
}
OEM_RECORD_PATH = Path('E:/muwindown/.work/version-portability/common/stock-30814-2bed85df-oem.json')
OEM_RECORD_SHA256 = 'c1d1a4cf0d3e5d89003caf926fbc2c956bdaef6780c67a14ef1822a25c4c8cc3'
RELEASE_TARGET = 'stock-30814'
IDENTITIES = {'full': 'com.hozonauto.multiwindow',
              'sr-sample': 'com.hozonauto.multiwindow.sr-sample'}
SELECTION_PATH = 'metadata/profiles/shared/legacy121/current.json'
SELECTION_SHA256 = 'bddadaf5681e07b63c65c394f397c41b2ba11981ba8c75f062dd7b3f8b4deea0'
RESOURCE_SELECTION_PATH = 'metadata/profiles/shared/legacy121/resources/current.json'
RESOURCE_SELECTION_SHA256 = '0ac88357009c5f0a46a00ba9d60faee4ffea2b4018ccedc5e9098df0919e2bb3'
FULL_ASSEMBLY_DESTINATION = Path('E:/muwindown/.work/desktop-statusbar-parity/out/full-statusbar-r5-20261202')
FULL_ASSEMBLY_RECEIPT = {
    'path': str(FULL_ASSEMBLY_DESTINATION / '.isolation-receipt.json'),
    'sha256': '52ca7c3604654f4667c3d41052475fcee2328661f990ea115ac748246f5ac8e8',
}
FULL_ASSEMBLY_PLAN_SHA256 = '5e7613f0265f7c4585f164302467d7e3ce4a9e7b7687caebc053268f8c49bb3d'
FULL_ASSEMBLY_METADATA = {
    'path': str(FULL_ASSEMBLY_DESTINATION / 'metadata/aep.json'),
    'sha256': '05b8297dc00a6a5606c9cd2991720a0fbbe0d21d649a83852c792ee773f8eec1',
}
COMPATIBILITY_EVIDENCE = {
    'schemaVersion': 1,
    'role': '121-stock-compatibility-reference',
    'preflight': {
        'path': 'E:/muwindown/.work/version-portability/metadata/full-package-managed-inputs/r121/build-baseline.release-firmware-corrected.json',
        'sha256': '5467ddb9d848dbe78930079e2fd5feda479841067239a48b03519f22580bb8cb',
    },
    'metadata': {
        'path': 'E:/muwindown/.work/version-portability/metadata/full-package-managed-inputs/r121/aep.release-firmware-corrected.json',
        'sha256': 'be971e73b08baf322be0b2cc375051d4afb9b60ac8eb0c64560f0a624b2e396d',
    },
}
EXPECTED_COMPATIBILITY = {
    'allOf': [{'property': 'ro.hozon.car.code', 'equals': '5'}],
    'stockPackageVersionName': '3.08.14.1910.9231940.P',
    'stockApkSha256': STOCK_SHA256,
}
ACCEPTED_BASELINES = {
    'full': {
        'recordPath': Path('E:/muwindown/HozonMultiWindow-app-enhance/out/1.2.1/full/multiwindow-full-stock30814-20261130-153600.json'),
        'recordSha256': '4944dcce70335c12c2cbe047c66b5d1a3a54bf552a336ebe3691e7eda486d217',
        'buildId': 'multiwindow-full-stock30814-20261130-153600',
        'apkSha256': '757648e4cca4cd982d568a9c819365788fc07a225a95741de339e4dbc6ebcdcb',
        'apkSize': 188826902,
    },
    'sr-sample': {
        'recordPath': Path('E:/muwindown/HozonMultiWindow-app-enhance/out/1.2.1/sr/multiwindow-sr-stock30814-20261130-153601.json'),
        'recordSha256': '15159e0418f63d46d8acb4c70635a8da134d9b0b76fba9bd5cfa533cec97c23d',
        'buildId': 'multiwindow-sr-stock30814-20261130-153601',
        'apkSha256': '49f3dcf7ecff0f898792e071ac9faf1432b0f5250428c60d272f32b93e707398',
        'apkSize': 188384534,
    },
}
_AUTHORITY = None
_CURRENT_PLAN = None


def require(value, message):
    if not value:
        raise ValueError(message)


def is_legacy121(plan):
    return (isinstance(plan, dict) and plan.get('targetBase') == TARGET_BASE
            and plan.get('stockApkSha256') == STOCK_SHA256)


def configure_authority(value):
    global _AUTHORITY
    _AUTHORITY = value


def configure_plan(value):
    global _CURRENT_PLAN
    _CURRENT_PLAN = value


def current_plan_is_legacy121():
    return is_legacy121(_CURRENT_PLAN)


def current_decoded_root():
    if not current_plan_is_legacy121():
        return None
    binding = _CURRENT_PLAN.get('materializedInput')
    if not isinstance(binding, dict):
        return None
    value = binding.get('decodedRoot')
    return Path(value) if isinstance(value, str) and Path(value).is_absolute() else None


def materialized_input(plan):
    """Bind the first 1.2.1 Full verifier to its independently accepted assembly receipt."""
    require(is_legacy121(plan) and plan.get('featureProfile') == 'full',
            'Only the selected 1.2.1 Full assembly may use this materialized input')
    binding = plan.get('materializedInput')
    require(isinstance(binding, dict) and set(binding) == {
        'destination', 'receipt', 'planSha256', 'decodedRoot', 'metadata'},
        '121 materialized input binding schema differs')
    destination = Path(binding['destination'])
    require(destination == FULL_ASSEMBLY_DESTINATION
            and binding['receipt'] == FULL_ASSEMBLY_RECEIPT
            and binding['planSha256'] == FULL_ASSEMBLY_PLAN_SHA256
            and binding['decodedRoot'] == str(destination / 'target/decoded')
            and binding['metadata'] == FULL_ASSEMBLY_METADATA,
            '121 Full materialized input differs from the accepted assembly')
    receipt_path = _binding_file(binding['receipt'], 'Accepted Full assembly receipt')
    receipt = json.loads(receipt_path.read_text(encoding='utf-8'))
    require(receipt.get('destination') == str(destination)
            and receipt.get('planSha256') == FULL_ASSEMBLY_PLAN_SHA256
            and receipt.get('phases') == ['assembly']
            and receipt.get('status') == 'materialized-not-release-approved'
            and receipt.get('built') is False and receipt.get('generated') is False
            and receipt.get('releaseApproved') is False,
            'Accepted Full receipt is not the unchanged assembly-only result')
    metadata_path = _binding_file(binding['metadata'], 'Accepted Full AEP metadata')
    metadata = json.loads(metadata_path.read_text(encoding='utf-8'))
    require(metadata.get('compatibility') == EXPECTED_COMPATIBILITY
            and metadata.get('enhancementId') == IDENTITIES['full']
            and metadata.get('activationMode') == 'vin'
            and metadata.get('package') == 'com.hozonauto.multiwindow',
            'Accepted Full metadata differs from the 1.2.1 identity')
    decoded = _plain_directory(binding['decodedRoot'], 'Accepted Full decoded directory')
    return {'decodedRoot': decoded, 'metadataPath': metadata_path, 'metadata': metadata,
            'receiptPath': receipt_path, 'receipt': receipt}


def _plain_file(value, label):
    require(isinstance(value, str) and value and Path(value).is_absolute(), label + ' must be an absolute path')
    path = Path(value)
    for item in (path, *path.parents):
        if item.exists() or item.is_symlink():
            require(not item.is_symlink() and not getattr(item, 'is_junction', lambda: False)()
                    and not (getattr(item.lstat(), 'st_file_attributes', 0) & stat.FILE_ATTRIBUTE_REPARSE_POINT),
                    label + ' traverses a reparse point')
    require(path.is_file(), label + ' is not an existing regular file')
    return path


def _plain_directory(value, label):
    require(isinstance(value, str) and value and Path(value).is_absolute(),
            label + ' must be an absolute path')
    path = Path(value)
    for item in (path, *path.parents):
        if item.exists() or item.is_symlink():
            require(not item.is_symlink() and not getattr(item, 'is_junction', lambda: False)()
                    and not (getattr(item.lstat(), 'st_file_attributes', 0)
                             & stat.FILE_ATTRIBUTE_REPARSE_POINT),
                    label + ' traverses a reparse point')
    require(path.is_dir(), label + ' is not an existing directory')
    return path


def _binding_file(binding, label):
    require(isinstance(binding, dict) and set(binding) == {'path', 'sha256'},
            label + ' binding schema differs')
    require(isinstance(binding['sha256'], str) and re.fullmatch('[0-9a-f]{64}', binding['sha256']),
            label + ' SHA-256 is invalid')
    path = _plain_file(binding['path'], label)
    require(hashlib.sha256(path.read_bytes()).hexdigest() == binding['sha256'], label + ' bytes changed')
    return path


def resolve(plan):
    """Validate the dual-baseline shape without changing the OEM bootstrap fields."""
    require(is_legacy121(plan), 'Not the pinned 1.2.1 stock-30814 target')
    profile = plan.get('featureProfile')
    require(profile in IDENTITIES and plan.get('enhancementId') == IDENTITIES[profile],
            '1.2.1 profile/stable enhancement identity differs')
    require(plan.get('purpose') == 'package-assembly' and plan.get('activationMode') == 'vin',
            '1.2.1 release purpose or activation mode differs')
    require(plan.get('previousRecord') is None and plan.get('previousEnhancedRelease') is None,
            'OEM bootstrap previousRecord fields must remain null')
    require(plan.get('target') == RELEASE_TARGET, '1.2.1 release target differs')
    oem = plan.get('oemComparisonRecord')
    require(isinstance(oem, dict) and set(oem) == {'path', 'sha256'}
            and oem['path'] == 'metadata/baselines/stock-30814-2bed85df-oem.json'
            and oem['sha256'] == OEM_RECORD_SHA256,
            'Initial OEM comparison binding differs')
    selection = plan.get('selection')
    require(isinstance(selection, dict) and set(selection) == {'path', 'sha256'}
            and selection == {'path': SELECTION_PATH, 'sha256': SELECTION_SHA256},
            'Accepted 1.2.1 selection binding differs')

    stock = plan.get('originalStock')
    require(isinstance(stock, dict) and set(stock) == {
        'schemaVersion', 'role', 'targetBase', 'path', 'sha256', 'size', 'decodeStart', 'decodeResult'},
        'Original 1.2.1 stock binding schema differs')
    require(stock['schemaVersion'] == 1 and stock['role'] == 'oem-original'
            and stock['targetBase'] == TARGET_BASE and stock['path'] == str(STOCK_PATH)
            and stock['sha256'] == STOCK_SHA256 and stock['size'] == STOCK_SIZE,
            'Original 1.2.1 APK is not the pinned OEM input')
    for name in ('decodeStart', 'decodeResult'):
        require(stock[name] == STOCK_DECODE[name], 'Original stock decode evidence path/hash differs')
        _binding_file(stock[name], 'OEM ' + name)
    original = _plain_file(stock['path'], 'Original 1.2.1 APK')
    require(original.stat().st_size == stock['size'], 'Original 1.2.1 APK size differs')
    oem_record_path = _plain_file(str(OEM_RECORD_PATH), 'Original OEM comparison record')
    oem_record = json.loads(oem_record_path.read_text(encoding='utf-8-sig'))
    import oem_comparison
    oem_comparison.validate_oem_record(oem_record, {})
    for name in ('decodeStart', 'decodeResult'):
        require(oem_record['decoded'][name]['sha256'] == stock[name]['sha256'],
                'Original stock decode evidence differs from the OEM comparison record')

    baseline = plan.get('comparisonBaseline')
    require(isinstance(baseline, dict) and set(baseline) == {
        'schemaVersion', 'role', 'targetBase', 'featureProfile', 'enhancementId', 'releaseTarget', 'record', 'apk'},
        'Accepted enhanced comparison binding schema differs')
    require(baseline['schemaVersion'] == 1 and baseline['role'] == 'accepted-enhanced-comparison'
            and baseline['targetBase'] == TARGET_BASE and baseline['featureProfile'] == profile
            and baseline['enhancementId'] == IDENTITIES[profile]
            and baseline['releaseTarget'] == RELEASE_TARGET,
            'Accepted enhanced comparison profile/target differs')
    expected = ACCEPTED_BASELINES[profile]
    record_binding = baseline['record']
    require(isinstance(record_binding, dict) and set(record_binding) == {'path', 'sha256', 'buildId'},
            'Accepted enhanced record binding schema differs')
    require(Path(record_binding['path']) == expected['recordPath']
            and record_binding['sha256'] == expected['recordSha256']
            and record_binding['buildId'] == expected['buildId'],
            'Accepted enhanced record is not the exact received 1.2.1 baseline')
    record_path = _binding_file({'path': record_binding.get('path'), 'sha256': record_binding.get('sha256')},
                                'Accepted enhanced record')
    record = json.loads(record_path.read_text(encoding='utf-8-sig'))
    require(record.get('id') == record_binding['buildId'] and record.get('target') == RELEASE_TARGET
            and record.get('originalApkSha256') == STOCK_SHA256,
            'Accepted enhanced record identity/stock differs')
    require(record.get('aep', {}).get('enhancementId') == IDENTITIES[profile]
            and record.get('aep', {}).get('activationMode') == 'vin',
            'Accepted enhanced record stable identity or VIN mode differs')
    apk_binding = baseline['apk']
    require(isinstance(apk_binding, dict) and set(apk_binding) == {'path', 'sha256', 'size'},
            'Accepted enhanced APK binding schema differs')
    apk_path = _plain_file(apk_binding.get('path'), 'Accepted enhanced APK')
    require(apk_path == expected['recordPath'].parent / record.get('apk')
            and apk_path == Path(record_binding['path']).parent / record.get('apk')
            and apk_binding['sha256'] == record.get('sha256')
            and apk_binding['size'] == record.get('filesize')
            and apk_binding['sha256'] == expected['apkSha256']
            and apk_binding['size'] == expected['apkSize']
            and apk_path.stat().st_size == apk_binding['size'],
            'Accepted enhanced APK does not match its small record binding')
    return {'profile': profile, 'original': original, 'recordPath': record_path,
            'record': record, 'previousApk': apk_path, 'stockSha256': STOCK_SHA256,
            'stockSize': STOCK_SIZE, 'oemRecordPath': oem_record_path,
            'oemRecord': oem_record, 'selection': selection}


def compatibility_evidence(plan):
    """Return only the pinned 1.2.1 compatibility facts; never borrow 1.3.1 preflight."""
    require(plan.get('compatibilityEvidence') == COMPATIBILITY_EVIDENCE,
            '121 compatibility evidence binding differs')
    preflight_path = _binding_file(COMPATIBILITY_EVIDENCE['preflight'], '121 build preflight')
    metadata_path = _binding_file(COMPATIBILITY_EVIDENCE['metadata'], '121 AEP metadata')
    preflight_doc = json.loads(preflight_path.read_text(encoding='utf-8-sig'))
    metadata = json.loads(metadata_path.read_text(encoding='utf-8-sig'))
    require(preflight_doc.get('purpose') == 'package-assembly-draft-not-build-approval'
            and preflight_doc.get('buildReady') is False and preflight_doc.get('releaseReady') is False,
            '121 preflight is evidence only and must remain non-authorizing')
    values = preflight_doc.get('preflight')
    require(isinstance(values, dict) and values.get('compatibility') == EXPECTED_COMPATIBILITY
            and metadata.get('compatibility') == EXPECTED_COMPATIBILITY
            and metadata.get('activationMode') == 'vin',
            '121 full compatibility object differs from the pinned stock metadata')
    resolved = resolve(plan)
    previous = resolved['record']
    require(values.get('authorKeyFingerprint') == previous.get('aep', {}).get('authorKeyFingerprint')
            and values.get('authorProfileSha256') == previous.get('aep', {}).get('authorProfileSha256')
            and values.get('platformPublicKeySha256') == previous.get('aep', {}).get('platformPublicKeySha256')
            and values.get('platformConfigSha256') == previous.get('aep', {}).get('platformConfigSha256')
            and previous.get('runtime', {}).get('signature', {}).get('certificateSha256')
            == [values.get('certificateSha256')],
            '121 preflight author/profile/platform/certificate differs from accepted same-profile record')
    require(values.get('authorDisplayName') == 'Pan'
            and values.get('legacyAuthorProfileSha256')
            == '7074b57c5e236cb8ca81ceab622c9b9878b0f14d1980f9e587f7761d9eb89871',
            '121 author display/profile transition differs from the accepted input')
    command = preflight_doc.get('command')
    require(isinstance(command, list) and len(command) > 2
            and all(isinstance(item, str) and item for item in command)
            and isinstance(preflight_doc.get('normalizedSource'), str),
            '121 original producer command/normalizer evidence is absent')
    return {'preflight': values, 'compatibility': EXPECTED_COMPATIBILITY,
            'preflightPath': str(preflight_path), 'metadataPath': str(metadata_path),
            'previousRecord': resolved['recordPath'], 'command': command,
            'normalizedSource': preflight_doc['normalizedSource']}


def validate_oem_selection(root, plan, current_files, *, phase):
    """Validate the received stock-to-maintained selection independently of the incremental baseline."""
    import package_inputs_legacy121
    profile = resolve(plan)
    slot = 'sr' if profile['profile'] == 'sr-sample' else 'full'
    current_path = external_input_path(_AUTHORITY, 'project', SELECTION_PATH,
                                       SELECTION_SHA256, phase=phase)
    return validate_oem_selection_inputs(root, plan, current_files, profile, current_path)


def validate_oem_selection_inputs(root, plan, current_files, profile, current_path, *, maintained_successor=None, successor_binding=None):
    """Same OEM comparison, with an explicitly bound selection locator."""
    import package_inputs_legacy121
    slot = 'sr' if profile['profile'] == 'sr-sample' else 'full'
    selection = plan['selection']
    project_root = current_path.parents[4]
    maintained = package_inputs_legacy121.load_profile(project_root, slot, selection)
    if maintained_successor is not None or successor_binding is not None:
        if successor_binding.get("kind") == "fresh-l121-ego-passive-diagnostics":
            from l121_ego_diagnostics import selection_successor
        else:
            from l121_ribbon_successor import selection_successor
        require(slot == 'full' and maintained_successor is not None and successor_binding is not None, 'Incomplete 121 successor selection binding')
        expected_successor = selection_successor(successor_binding)
        require(maintained_successor == expected_successor, 'Unbound 121 successor selection projection')
        maintained = expected_successor
    require(maintained['profileId'] == profile['profile']
            and maintained['enhancementId'] == plan['enhancementId'],
            'OEM maintained selection identity differs from release profile')
    stock_files = package_inputs_legacy121.stock_inventory()
    selection_data = json.loads(current_path.read_text(encoding='utf-8-sig'))
    source_preimages = {row['targetPath']: row['source']
                        for row in selection_data['profiles'][slot].get('sourcePreimages', [])}
    expected_decoded = {}
    expected_sources = {}
    for operation in maintained['operations']:
        path = operation['path']
        if path.startswith('target/decoded/'):
            relative = path[len('target/decoded/'):]
            require(relative not in expected_decoded, 'Repeated OEM decoded operation: ' + path)
            expected_decoded[relative] = (operation['action'], operation.get('beforeSha256'),
                                          operation['afterSha256'])
            before = stock_files.get(relative)
            require(operation.get('beforeSha256') == before
                    and (operation['action'] == 'add') == (before is None),
                    'OEM decoded operation does not match the exact stock preimage: ' + path)
            actual = current_files.get(relative)
            require(actual == operation['afterSha256'],
                    'OEM decoded operation output differs from the current profile: ' + path)
        elif path.startswith('src/'):
            source_path = Path(root) / path
            actual = hashlib.sha256(source_path.read_bytes()).hexdigest() if source_path.is_file() else None
            if operation['action'] == 'edit':
                binding = source_preimages.get(path)
                require(isinstance(binding, dict) and binding['sha256'] == operation['beforeSha256'],
                        'OEM source edit has no exact retained original preimage: ' + path)
                preimage = project_root / binding['path']
                require(preimage.is_file() and hashlib.sha256(preimage.read_bytes()).hexdigest()
                        == operation['beforeSha256'], 'OEM source preimage bytes differ: ' + path)
            else:
                item = package_inputs_legacy121.source_request(project_root, maintained, path)
                require(hashlib.sha256(item).hexdigest() == operation['afterSha256'],
                        'OEM source addition differs from its selected provider: ' + path)
            require(actual == operation['afterSha256'],
                    'OEM source operation differs from the current source: ' + path)
            require(path not in expected_sources, 'Repeated OEM source operation: ' + path)
            expected_sources[path] = (operation['action'], operation.get('beforeSha256'),
                                      operation['afterSha256'])
    actual_decoded = {path for path in stock_files.keys() | current_files.keys()
                      if stock_files.get(path) != current_files.get(path)}
    require(actual_decoded == set(expected_decoded),
            'OEM stock-to-maintained decoded change set differs: ' + str({
                'unexpected': sorted(actual_decoded - set(expected_decoded)),
                'stale': sorted(set(expected_decoded) - actual_decoded)}))
    return {'role': 'oem-to-maintained-selection', 'profile': profile['profile'],
            'operationCount': len(maintained['operations']),
            'decodedOperationCount': len(expected_decoded),
            'sourceOnlyOperationCount': len(expected_sources),
            'selection': selection, 'targetBase': TARGET_BASE, 'componentProfile': slot}


def _approved_rows():
    require(isinstance(_AUTHORITY, dict), 'Independent phase authority is not configured')
    ref = _AUTHORITY.get('manifest')
    require(isinstance(ref, dict) and set(ref) == {'path', 'sha256'}, 'Authority manifest binding is absent')
    manifest_path = _plain_file(ref['path'], 'Authority manifest')
    raw = manifest_path.read_bytes()
    require(hashlib.sha256(raw).hexdigest() == ref['sha256'], 'Authority manifest digest changed')
    manifest = json.loads(raw.decode('utf-8-sig'))
    require(manifest.get('roots') and isinstance(manifest.get('files'), list), 'Authority manifest shape differs')
    return manifest


def require_authorized_input(path, *, phase, workspace):
    """Return the authority-pinned phase path for one exact input file."""
    manifest = _approved_rows()
    expected = Path(path).resolve(strict=True)
    matches = []
    for row in manifest['files']:
        if phase not in row.get('phases', []):
            continue
        source_root = Path(manifest['roots'].get(row.get('root'), ''))
        source = source_root / row.get('path', '')
        try:
            source_matches = source.resolve(strict=True) == expected
            target = Path(workspace) / row.get('destination', '') if row.get('action') == 'copy' else None
            target_matches = target is not None and target.resolve(strict=True) == expected
            if not source_matches and not target_matches:
                continue
        except OSError:
            continue
        if row.get('action') == 'copy':
            target = Path(workspace) / row['destination']
            require(target.is_file() and hashlib.sha256(target.read_bytes()).hexdigest() == row['sha256'],
                    'Phase-copied input differs from its exact declared bytes: ' + str(target))
            matches.append((target, row['sha256']))
        elif row.get('action') == 'read':
            require(source.is_file() and hashlib.sha256(source.read_bytes()).hexdigest() == row['sha256'],
                    'Phase read input differs from its exact declared bytes: ' + str(source))
            matches.append((source, row['sha256']))
    require(len(matches) == 1, 'Input lacks one exact phase declaration: ' + str(path))
    return matches[0]


def require_external_reference(authority, path, expected_sha256, *, phase):
    """Require an exact read row for every external file used by a 1.2.1 phase."""
    configure_authority(authority)
    manifest = _approved_rows()
    expected = Path(path).resolve(strict=True)
    matches = []
    for row in manifest['files']:
        if row.get('action') != 'read' or phase not in row.get('phases', []):
            continue
        root = Path(manifest['roots'].get(row.get('root'), ''))
        candidate = root / row.get('path', '')
        try:
            if candidate.resolve(strict=True) == expected:
                matches.append(row)
        except OSError:
            continue
    require(len(matches) == 1 and matches[0].get('sha256') == expected_sha256,
            'External 1.2.1 input lacks one exact authority-pinned read row: ' + str(path))
    return expected


def external_input_path(authority, root_name, relative_path, expected_sha256, *, phase):
    """Resolve one named external reference through the active phase manifest."""
    configure_authority(authority)
    manifest = _approved_rows()
    require(root_name in manifest['roots'], 'Missing reviewed input root: ' + root_name)
    expected = Path(manifest['roots'][root_name]) / relative_path
    require_external_reference(authority, expected, expected_sha256, phase=phase)
    return expected


def resolve_authorized_path(value, root):
    """Resolve old absolute report paths only through the current phase's exact manifest rows."""
    if not isinstance(value, str) or not Path(value).is_absolute():
        return None
    manifest = _approved_rows()
    expected = Path(value).resolve(strict=False)
    matches = []
    for row in manifest['files']:
        if _AUTHORITY.get('stage') == 'release-inputs-reviewed' and 'release' not in row.get('phases', []):
            continue
        if _AUTHORITY.get('stage') == 'verification-inputs-reviewed' and 'verification' not in row.get('phases', []):
            continue
        source_root = Path(manifest['roots'].get(row.get('root'), ''))
        source = source_root / row.get('path', '')
        if source.resolve(strict=False) != expected:
            continue
        if row.get('action') == 'copy':
            target = Path(root) / row['destination']
            require(target.is_file(), 'Phase copy for historical 1.2.1 path is missing: ' + str(target))
            require(hashlib.sha256(target.read_bytes()).hexdigest() == row['sha256'],
                    'Phase copy differs from its exact source binding: ' + str(target))
            matches.append(target)
        elif row.get('action') == 'read':
            require(source.is_file() and hashlib.sha256(source.read_bytes()).hexdigest() == row['sha256'],
                    'Phase read reference changed: ' + str(source))
            matches.append(source)
    require(len(matches) == 1, 'Historical absolute path lacks one exact current phase input: ' + value)
    return matches[0]
