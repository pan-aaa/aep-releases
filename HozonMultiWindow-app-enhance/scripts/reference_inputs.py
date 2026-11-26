"""Resolve explicit reviewed external inputs by name. Never read private key or VIN content."""
from pathlib import Path
from phase_freeze import authority, plain, require

RELATIVES = {'keystore': '.local/app-enhance-signing.keystore',
             'authorProfile': '.local/aep/author-profile.json', 'authorKey': '.local/aep/author-private.pem',
             'original': 'input/original.apk'}


def resolve_inputs(workspace, phase, authority_path, authority_sha, previous_apk):
    approved = authority(authority_path, authority_sha, workspace, phase)
    root = plain(approved['referenceRoot'])
    require(isinstance(previous_apk, str) and previous_apk and '/' not in previous_apk and '\\' not in previous_apk
            and ':' not in previous_apk and previous_apk.endswith('.apk')
            and previous_apk.rstrip(' .') == previous_apk, 'Previous APK must be an exact filename')
    relatives = dict(RELATIVES, previousApk='out/' + previous_apk)
    result = {}
    for name, relative in relatives.items():
        path = plain(root / relative)
        require(path.resolve().is_relative_to(root.resolve()), 'Reference escapes approved root')
        result[name] = path
    return result
