"""Resolve the protected external inputs of the internal SR sample only."""
from pathlib import Path
from release_contract import ROOT, located, require, previous_apk_input


def resolve_inputs(plan, previous):
    path_root = ROOT
    if plan.get('featureProfile') == 'sr-sample':
        workspace = ROOT.parents[3]
        require(ROOT == workspace / '.work/sr-sample-20261125/writer/project',
                'SR build must run in the dedicated sample project')
        path_root = workspace / 'HozonMultiWindow-app-enhance'
        require(path_root.resolve() == path_root and not path_root.is_symlink(), 'Invalid SR reference root')
    relatives = {'keystore': '.local/app-enhance-signing.keystore',
                 'authorProfile': '.local/aep/author-profile.json', 'authorKey': '.local/aep/author-private.pem',
                 'original': 'input/original.apk'}
    inputs = {name: located(relative, path_root) for name, relative in relatives.items()}
    inputs['previousApk'] = previous_apk_input(path_root, plan['previousApkPath'], previous['apk'])
    if plan.get('featureProfile') == 'sr-sample':
        for name, path in inputs.items():
            require(path.is_file(), 'Required existing SR reference missing: ' + name)
    return inputs
