"""Resolve explicit reviewed external inputs by name. Never read private key or VIN content."""
from pathlib import Path
from phase_freeze import authority, plain, require
from release_contract import previous_apk_input

RELATIVES = {'keystore': '.local/app-enhance-signing.keystore',
             'authorProfile': '.local/aep/author-profile.json', 'authorKey': '.local/aep/author-private.pem',
             'original': 'input/original.apk'}


def resolve_inputs(workspace, phase, authority_path, authority_sha, previous_apk, *, previous_apk_path):
    approved = authority(authority_path, authority_sha, workspace, phase)
    root = plain(approved['referenceRoot'])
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
