"""Resolve explicit reviewed external inputs by name. Never read private key or VIN content."""
from pathlib import Path
from phase_freeze import authority, plain, require
from release_contract import previous_apk_input
import legacy121_release

RELATIVES = {'keystore': '.local/app-enhance-signing.keystore',
             'authorProfile': '.local/aep/author-profile.json', 'authorKey': '.local/aep/author-private.pem',
             'original': 'input/original.apk'}


def resolve_inputs(workspace, phase, authority_path, authority_sha, previous_apk, *, previous_apk_path=None, plan=None):
    approved = authority(authority_path, authority_sha, workspace, phase)
    legacy121_release.configure_authority(approved)
    root = plain(approved['referenceRoot'])
    if legacy121_release.is_legacy121(plan):
        bindings = legacy121_release.resolve(plan)
        compatibility = legacy121_release.compatibility_evidence(plan)
        evidence = plan['compatibilityEvidence']
        for name in ('preflight', 'metadata'):
            item = evidence[name]
            legacy121_release.require_external_reference(approved, item['path'], item['sha256'], phase=phase)
        legacy121_release.external_input_path(approved, 'project', plan['selection']['path'],
                                              plan['selection']['sha256'], phase=phase)
        resources = legacy121_release.external_input_path(
            approved, 'project', legacy121_release.RESOURCE_SELECTION_PATH,
            legacy121_release.RESOURCE_SELECTION_SHA256, phase=phase)
        original = legacy121_release.require_external_reference(
            approved, bindings['original'], plan['originalStock']['sha256'], phase=phase)
        for key in ('decodeStart', 'decodeResult'):
            item = plan['originalStock'][key]
            legacy121_release.require_external_reference(approved, item['path'], item['sha256'], phase=phase)
        legacy121_release.require_external_reference(approved, bindings['oemRecordPath'],
                                                     legacy121_release.OEM_RECORD_SHA256, phase=phase)
        record_binding = plan['comparisonBaseline']['record']
        legacy121_release.require_external_reference(approved, bindings['recordPath'],
                                                     record_binding['sha256'], phase=phase)
        apk_binding = plan['comparisonBaseline']['apk']
        previous_path = legacy121_release.require_external_reference(approved, bindings['previousApk'],
                                                                     apk_binding['sha256'], phase=phase)
        relatives = dict(RELATIVES)
        result = {}
        for name, relative in relatives.items():
            path = plain(root / relative)
            require(path.resolve().is_relative_to(root.resolve()), 'Reference escapes approved root')
            result[name] = path
        result['original'] = original
        result['previousApk'] = previous_path
        result['previousRecord'] = bindings['recordPath']
        result['legacy121Resources'] = resources
        result['legacy121ResourcesSha256'] = legacy121_release.RESOURCE_SELECTION_SHA256
        return result
    require(isinstance(previous_apk, str) and previous_apk and '/' not in previous_apk and '\\' not in previous_apk
            and ':' not in previous_apk and previous_apk.endswith('.apk')
            and previous_apk.rstrip(' .') == previous_apk, 'Previous APK must be an exact filename')
    previous_path = previous_apk_input(root, previous_apk_path, previous_apk)
    relatives = dict(RELATIVES)
    result = {}
    for name, relative in relatives.items():
        path = plain(root / relative)
        require(path.resolve().is_relative_to(root.resolve()), 'Reference escapes approved root')
        result[name] = path
    result['previousApk'] = previous_path
    return result
