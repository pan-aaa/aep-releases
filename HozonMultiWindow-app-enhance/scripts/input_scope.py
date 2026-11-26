"""Read-only exact-file isolation preflight; does not generate, copy or approve releases."""
import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import re
import stat

PHASES = ('generation', 'assembly', 'release', 'verification')
ROLES = ('source', 'abi', 'host', 'resource', 'generated', 'tool', 'configuration', 'evidence', 'baseline')


def require(ok, message):
    if not ok:
        raise ValueError(message)


def relative(value):
    require(isinstance(value, str) and value and '\\' not in value and ':' not in value,
            'Expected exact relative POSIX file path')
    require(not any(c in value for c in '*?[]\x00'), 'Globs/recursive selectors forbidden')
    require(all(p not in ('', '.', '..') for p in value.split('/')) and not PurePosixPath(value).is_absolute(),
            'Path traversal/absolute path forbidden')
    require(not any(p.rstrip(' .') != p for p in value.split('/')), 'Ambiguous Windows path')
    require(not any(re.fullmatch(r'(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\..*)?', p, re.I)
                    for p in value.split('/')), 'Windows device path forbidden')
    return value


def plain(path):
    for part in (path, *path.parents):
        if part.exists() or part.is_symlink():
            mode = part.lstat()
            require(not part.is_symlink() and not getattr(part, 'is_junction', lambda: False)()
                    and not (getattr(mode, 'st_file_attributes', 0) & stat.FILE_ATTRIBUTE_REPARSE_POINT),
                    'Reparse point refused: ' + str(part))
    return path


def checked(root, value):
    path = plain(root / relative(value))
    require(path.resolve().is_relative_to(root.resolve()), 'Root escape')
    return path


def digest(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def resolve(spec, phase, destination=None, verify=True):
    require(spec.get('schemaVersion') == 1, 'Unknown isolation schema')
    require(phase in PHASES, 'Unknown phase')
    require(set(spec) == {'schemaVersion', 'scopeId', 'roots', 'files', 'externalServices', 'boundary'},
            'Unknown/missing manifest fields')
    roots = {}
    for key, value in spec['roots'].items():
        require(isinstance(value, str) and Path(value).is_absolute(), 'Root must be absolute')
        root = plain(Path(value))
        require(root.is_dir(), 'Missing approved root: ' + key)
        roots[key] = root
    if destination is not None:
        destination = plain(Path(destination))
        require(destination.is_absolute() and not destination.exists(), 'Destination must be new absolute path')
        require(not any(destination.resolve().is_relative_to(r.resolve()) or r.resolve().is_relative_to(destination.resolve())
                        for r in roots.values()), 'Destination overlaps input root')
    seen, targets, parents, copies, references, excluded, selected, total = {}, {}, {}, [], [], [], [], 0
    # Validate all declarations, even rows outside this phase; no hidden recursive selectors.
    for row in spec['files']:
        require(set(row) == {'root', 'path', 'sha256', 'role', 'phases', 'action', 'destination'}, 'Invalid file row')
        require(row['root'] in roots and row['role'] in ROLES, 'Unknown root/role')
        require(row['phases'] and len(set(row['phases'])) == len(row['phases'])
                and set(row['phases']) <= set(PHASES), 'Unknown/duplicate phase')
        require(row['action'] in ('copy', 'read', 'omit'), 'Unknown action')
        require(re.fullmatch('[0-9a-f]{64}', row['sha256']) is not None, 'Missing digest binding')
        path = relative(row['path'])
        require(not any(p.casefold() in ('.local', '.git', '__pycache__') for p in path.split('/')),
                'Credentials/Git/cache must not be materialized or read by scope tool')
        if row['action'] == 'copy':
            require(row['role'] != 'evidence', 'Evidence is read-only, never a copied input')
            require(path.split('/')[0].casefold() not in ('.work', 'out', 'reference'),
                    'History/output files must be read references, not copied into inputs')
            target = relative(row['destination'])
            top = target.split('/')[0].casefold()
            require(top in ('src', 'scripts', 'metadata', 'target', 'compile-only', 'patches', '.tools'),
                    'Historical/output/temp tree copy forbidden')
            if top == 'patches' or path.split('/')[0].casefold() == 'patches':
                host = (row['role'] == 'host' and path == target
                        and path.startswith('patches/logging-hosts/')
                        and (path == 'patches/logging-hosts/manifest.json'
                             or (path.startswith(('patches/logging-hosts/smali_classes2/',
                                                   'patches/logging-hosts/smali_classes3/'))
                                 and path.endswith('.smali'))))
                abi = (row['role'] == 'abi' and path == target
                       and path.startswith('patches/') and path.endswith('.java')
                       and ('compile-only' in path.split('/') or
                            path.split('/')[1].endswith('-compile-only')))
                require(host or abi, 'Only exact logging host templates or compile-only ABI may copy from patches')
        else:
            require(row['destination'] is None, 'Non-copy row cannot have destination')
        # Every phase must be deterministic and conflict-free before any hashing/copy planning.
        for p in row['phases']:
            identity = (p, str(roots[row['root']] / path).casefold())
            require(identity not in seen, 'Duplicate/conflicting source declaration: ' + path)
            seen[identity] = row
            if row['action'] == 'copy':
                key = (p, 'destination', row['destination'].casefold())
                require(key not in seen, 'Destination conflict: ' + row['destination'])
                seen[key] = row
                pieces = row['destination'].casefold().split('/')
                for parent in range(1, len(pieces)):
                    require('/'.join(pieces[:parent]) not in targets.get(p, set()), 'Destination file/directory collision')
                require(row['destination'].casefold() not in parents.get(p, set()),
                        'Destination file/directory collision')
                targets.setdefault(p, set()).add(row['destination'].casefold())
                parents.setdefault(p, set()).update('/'.join(pieces[:n]) for n in range(1, len(pieces)))
        if phase in row['phases']:
            selected.append(row)
    require(selected, 'Empty phase scope')
    for row in selected:
        path = checked(roots[row['root']], row['path'])
        require(path.is_file(), 'Missing exact input: ' + str(path))
        if verify:
            require(digest(path) == row['sha256'], 'Input digest changed: ' + str(path))
        item = {'source': str(path), 'sha256': row['sha256'], 'role': row['role']}
        if row['action'] == 'copy':
            item['destination'] = row['destination']
            copies.append(item)
            total += path.stat().st_size
        elif row['action'] == 'omit':
            excluded.append(item)
        else:
            references.append(item)
    for binding in spec['externalServices']:
        require(set(binding) == {'name', 'provider', 'policy'}
                and binding['policy'] == 'original-entry-only-no-copy-no-read', 'External service policy changed')
    return {'status': 'passed-read-only-preflight', 'scopeId': spec['scopeId'], 'phase': phase,
            'copyFiles': copies, 'readReferences': references, 'omittedInputs': excluded,
            'copyBytes': total, 'destination': str(destination) if destination else None,
            'externalServices': spec['externalServices'], 'digestVerified': verify,
            'boundary': spec['boundary'], 'materialized': False, 'releaseApproved': False}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path, required=True)
    parser.add_argument('--phase', choices=PHASES, required=True)
    parser.add_argument('--destination', type=Path)
    args = parser.parse_args()
    try:
        spec = json.loads(args.manifest.read_text(encoding='utf-8-sig'))
        result = resolve(spec, args.phase, args.destination)
        print(json.dumps(result, ensure_ascii=False, indent=2))
    except (OSError, KeyError, ValueError) as error:
        parser.exit(2, 'Stopped: ' + str(error) + '\n')
