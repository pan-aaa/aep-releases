"""Opt-in gate shared by the existing two generators, build and verifier."""
from pathlib import Path
from isolation_workspace import digest, plain, read, require, verify_workspace


def entry_preflight(root, phase, authority_path=None, authority_sha=None, mode='required'):
    root = plain(Path(root))
    binding = plain(root / '.isolation-entry.json')
    receipt_path = plain(root / '.isolation-receipt.json')
    require(mode in ('required', 'legacy'), 'Explicit isolation mode required')
    if mode == 'legacy':
        require(not binding.exists() and not receipt_path.exists() and authority_path is None and authority_sha is None,
                'Legacy mode cannot ignore isolation markers or supplied authority')
        return None
    require(binding.is_file() and receipt_path.is_file(), 'Required isolation markers are absent')
    verified = verify_workspace(root, authority_path, authority_sha, phase)
    receipt = read(receipt_path)
    require(phase in receipt['phases'], 'Entry phase was not assembled')
    protected = {str(binding): digest(binding), str(receipt_path): digest(receipt_path),
                 str(plain(Path(authority_path))): authority_sha}
    for key in ('manifest', 'policy'):
        path = plain(Path(receipt[key]))
        protected[str(path)] = digest(path)
    for item in receipt['copyFiles']:
        if phase in item['phases']:
            path = plain(root / item['destination'])
            protected[str(path)] = item['sha256']
    for item in receipt['readReferences']:
        if phase in item['phases']:
            protected[item['source']] = item['sha256']
    for name in ('input_scope.py', 'isolation_workspace.py', 'isolation_entry.py', 'phase_freeze.py', 'reference_inputs.py'):
        path = Path(__file__).with_name(name)
        protected[str(path)] = digest(path)
    return {'scopeId': verified['scopeId'], 'phases': receipt['phases'], 'phase': phase,
            'planSha256': verified['planSha256'], 'protected': protected,
            'authority': {'path': str(Path(authority_path)), 'sha256': authority_sha},
            'boundary': 'Input isolation only; existing review/generation/final APK gates remain mandatory.',
            'releaseApproved': False}


def entry_authority_arguments(argv):
    """Caller-supplied review invocation; no receipt discovery or automatic legacy fallback."""
    import argparse
    if any(item in ('-h', '--help') for item in argv):
        # Delegate presentation to the original parser. This sentinel cannot
        # pass entry_preflight, so help never selects a permissive execution mode.
        return {'mode': 'help-only', 'authority_path': None, 'authority_sha': None}, list(argv)
    parser = argparse.ArgumentParser(add_help=False)
    parser.add_argument('--isolation-mode', choices=('required', 'legacy'), required=True)
    parser.add_argument('--isolation-authority', type=Path)
    parser.add_argument('--isolation-authority-sha256')
    args, remainder = parser.parse_known_args(argv)
    if args.isolation_mode == 'required':
        require(args.isolation_authority and args.isolation_authority_sha256,
                'Caller must supply separately reviewed authority and fixed hash')
    return {'mode': args.isolation_mode, 'authority_path': args.isolation_authority,
            'authority_sha': args.isolation_authority_sha256}, remainder


def forwarded_arguments(gate):
    if gate is None:
        return ['--isolation-mode', 'legacy']
    return ['--isolation-mode', 'required', '--isolation-authority', gate['authority']['path'],
            '--isolation-authority-sha256', gate['authority']['sha256']]
