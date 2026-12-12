"""Maintained, assembly-only 1.2.1 selections; historical receipts stay immutable."""
import hashlib
from pathlib import Path
from input_scope import checked, plain, relative, require
from feature_profiles import strict_json

CURRENT = 'metadata/profiles/shared/legacy121/current.json'
STOCK = '2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
PROFILES = {
    'full': ('full', 'com.hozonauto.multiwindow', 350, 288),
    'sr': ('sr-sample', 'com.hozonauto.multiwindow.sr-sample', 91, 43),
    'music': ('music-enhancement', 'com.hozonauto.multiwindow.music-enhancement', 280, 248),
}
FACT_PINS = {
    'full': ('4f315e5bdc7cb0324f94baba1391a22388f4b40d3b63d2e409ac5f3fd6cdf42b',
             '80f374b0778f922d621abd23387a5983357e8059f8ac38ae1e06fd1b57b02c2c',
             '1a9ff896d1e115121c6031fe6341591a609478a12dbc4c9967e5a71eed4f2705'),
    'sr': ('2a10421af28a2f5ca15c2e7c0d8ef65ee30304e430ba3635400cbd6db26a72cb',
           '8c3ea568f47732fad9bc0e0345eddd4f00d40a54a9fb60968696681c2f79ad05',
           '7cdf1a090615838ff54ebe7a2816f0d6ca358ad0d2354d1bd4119d62f4270223'),
    'music': ('b3cf6c737449408849e50fd5bbca97ac1fc726fd1dcce03ae8ac02330a1cf183',
              '47a1de0b0ca1e007ce4d97aa47a107c682f3970168ba07aa51177b2fad6aba45',
              '86b04b53ce7b70601e4749fce7b452739e239bc243b32b4a24cf484ba4b61597'),
}


def read(root, binding):
    require(isinstance(binding, dict) and set(binding) == {'path', 'sha256'},
            'Exact maintained locator pair required')
    path = checked(root, binding['path'])
    raw = path.read_bytes()
    require(hashlib.sha256(raw).hexdigest() == binding['sha256'],
            'Maintained 1.2.1 input changed: ' + binding['path'])
    return raw


def triples(rows):
    result = {}
    for row in rows:
        path = relative(row['path'])
        require(path.casefold() not in result, 'Repeated 1.2.1 operation')
        require(row['action'] in ('add', 'edit'), 'Remove/unknown operation refused')
        result[path.casefold()] = (row['action'], row.get('beforeSha256'), row['afterSha256'])
    return result


def load_profile(root, slot, selection):
    root = plain(Path(root))
    require(slot in PROFILES and selection['path'] == CURRENT,
            'Only the explicit maintained 1.2.1 selection is supported')
    current = strict_json(read(root, selection))
    require(current.get('schemaVersion') == 1 and set(current['profiles']) == set(PROFILES),
            'Three delivered 1.2.1 profiles required')
    entry = current['profiles'][slot]
    profile, identity, op_count, gen_count = PROFILES[slot]
    require(entry['profileId'] == profile, 'Maintained profile identity differs')
    data = {}
    for field in ('changes', 'components', 'generatedTargets', 'config', 'plan', 'aep'):
        binding = entry[field]
        require(binding['path'].startswith('metadata/profiles/' + slot + '/legacy121/'),
                'Version-specific input escaped its maintained profile')
        data[field] = strict_json(read(root, binding))
    for field, pin in zip(('changes', 'components', 'generatedTargets'), FACT_PINS[slot]):
        require(entry[field]['sha256'] == pin, 'Delivered selection fact was replaced: ' + field)
    operations = data['changes']['changes']
    expected = triples(operations)
    generated = data['generatedTargets']
    require(data['changes']['profileId'] == profile and len(expected) == op_count
            and isinstance(generated, dict) and len(generated) == gen_count,
            'Delivered 1.2.1 operation/generated set differs')
    component = data['components']
    combined = []
    for name in ('decodedOperations', 'sourceOnlyOperations', 'generated'):
        combined.extend(component[name])
    component_triples = triples(combined)
    for row in component.get('packageEntryOperations', []):
        alias = triples([row])
        for key, value in alias.items():
            require(key not in component_triples or component_triples[key] == value,
                    'Package entry alias conflicts with its component')
            component_triples[key] = value
    require(component_triples == expected, 'Components and operation triples differ')
    for path, digest in generated.items():
        require(relative(path).startswith('target/decoded/')
                and expected[path.casefold()][2] == digest, 'Generated selection differs')
    if slot == 'full':
        composition = component['r121Composition']
        require(composition['originalFullCollectionPreserved'] is True,
                'Original Full collection must be retained')
        require(not any('SrWorkerTiming' in path for path in generated),
                'Full must keep its Timing exclusion')
    require(data['config']['featureProfile'] == data['plan']['featureProfile'] == profile,
            'Maintained config/plan profile differs')
    require(data['aep']['enhancementId'] == identity
            and data['aep']['compatibility']['stockApkSha256'] == STOCK,
            '1.2.1 stable identity/stock differs')
    providers = {}
    for row in entry.get('providers', []):
        path = relative(row['targetPath'])
        require(path.casefold() not in providers and path.casefold() in expected,
                'Unknown/repeated physical provider')
        binding = row['source']
        require(set(binding) == {'path', 'sha256'}
                and binding['sha256'] == expected[path.casefold()][2],
                'Physical provider does not match the selected operation')
        checked(root, binding['path'])  # No payload read or whole tree scan here.
        providers[path.casefold()] = row
    needed = {relative(row['path']).casefold() for row in operations if 'source' in row}
    needed.update(path.casefold() for path in generated)
    missing = needed - providers.keys()
    declared_missing = {relative(row['targetPath']).casefold()
                        for row in entry.get('unmigratedProviders', [])}
    require(set(providers) <= needed and missing == declared_missing,
            'Physical provider closure is incomplete or not explicitly declared')
    return {'schemaVersion': 1, 'purpose': 'package-assembly', 'targetBase': 'stock-30814-2bed85df',
            'profileId': profile, 'slot': slot, 'enhancementId': identity,
            'selection': selection, 'profileInputs': {key: entry[key] for key in data},
            'data': data, 'operations': operations, 'providers': providers,
            'unmigratedProviders': sorted(missing), 'wholeProfileReady': False,
            'releaseApproved': False, 'runtimeVerified': False}


def source_request(root, profile, target):
    key = relative(target).casefold()
    require(key in profile['providers'], 'Selected provider has not been migrated: ' + target)
    return read(plain(Path(root)), profile['providers'][key]['source'])


def relocate_binding(root, selection, original_path, sha256):
    """An explicit same-byte migration, never an implicit old-root fallback."""
    current = strict_json(read(plain(Path(root)), selection))
    matches = [row['source'] for row in current['locatorRows']
               if plain(Path(row['originalPath'])).resolve() == plain(Path(original_path)).resolve()]
    require(len(matches) == 1 and matches[0]['sha256'] == sha256,
            'No unique same-byte maintained locator')
    return matches[0]

# Prepared declarations are assembled in memory from the exact accepted data.
# They are not release permission and never overwrite the historical six inputs.
def stock_inventory():
    import oem_comparison
    if not hasattr(stock_inventory, '_files'):
        path = Path('E:/muwindown/.work/version-portability/common/stock-30814-2bed85df-oem.json')
        raw = plain(path).read_bytes()
        require(hashlib.sha256(raw).hexdigest() ==
                'c1d1a4cf0d3e5d89003caf926fbc2c956bdaef6780c67a14ef1822a25c4c8cc3',
                'Original received OEM inventory differs')
        stock_inventory._files = oem_comparison.validate_oem_record(strict_json(raw), {})
    return stock_inventory._files


def assembly_selection(root, slot, selection):
    import copy
    import target_bases
    root = plain(Path(root))
    profile = load_profile(root, slot, selection)
    require(not profile['unmigratedProviders'], 'Assembly has unmigrated selected providers')
    files = stock_inventory()
    stock_root = plain(Path('E:/muwindown/.work/version-portability/decoded'))
    require(stock_root.is_dir(), 'Original received OEM decoded provider is unavailable')
    scope = strict_json(checked(root, 'metadata/isolation/production.scope-source.json').read_bytes())
    rows = [{'root': 'stock', 'path': path, 'sha256': digest,
             'role': ('host' if path.endswith('.smali') else 'resource'),
             'phases': ['assembly'], 'action': 'copy', 'destination': 'target/decoded/' + path}
            for path, digest in files.items()]
    changes = copy.deepcopy(profile['data']['changes'])
    for op in changes['changes']:
        path = op['path']
        if path.startswith('target/decoded/'):
            before = files.get(path[len('target/decoded/'):])
            require(op.get('beforeSha256') == before
                    and (op['action'] == 'add') == (before is None), 'Original OEM preimage differs')
        if op['action'] == 'add':
            provider = profile['providers'][path.casefold()]['source']
            op['source'] = {'root': 'project', **provider}
        elif path.startswith('src/'):
            current = strict_json(read(root, selection))
            matches = [item['source'] for item in current['profiles'][slot].get('sourcePreimages', [])
                       if item['targetPath'] == path]
            require(len(matches) == 1 and matches[0]['sha256'] == op['beforeSha256'],
                    'Source edit requires its migrated exact original preimage: ' + path)
            rows.append({'root': 'project', **matches[0], 'role': 'source',
                         'phases': ['assembly'], 'action': 'copy', 'destination': path})
    read_refs = {}
    for provider in profile['providers'].values():
        item = provider['source']
        read_refs[(item['path'], item['sha256'])] = item
    for item in [selection, *profile['profileInputs'].values()]:
        read_refs[(item['path'], item['sha256'])] = item
    rows.extend({'root': 'project', **item, 'role': 'evidence', 'phases': ['assembly'],
                 'action': 'read', 'destination': None} for item in read_refs.values())
    tools = {}
    snapshots = []
    for name in sorted(target_bases.ENTRY_TOOLS | {'package_inputs_legacy121.py'}):
        path = 'scripts/' + name
        raw = checked(root, path).read_bytes()
        binding = {'root': 'project', 'path': path, 'sha256': hashlib.sha256(raw).hexdigest()}
        snapshots.append({'source': binding, 'destination': path, 'role': 'tool'})
        if name in target_bases.ENTRY_TOOLS:
            tools[name] = binding
        rows.append({**binding, 'role': 'tool', 'phases': ['assembly'],
                     'action': 'read', 'destination': None})
    descriptor = {'schemaVersion': 1, 'profileId': profile['profileId'], 'identityPending': False}
    template = {'schemaVersion': 1, 'scopeId': 'production', 'rootSlots': ['project', 'stock'],
                'files': rows, 'externalServices': scope['externalServices'], 'boundary': scope['boundary']}
    from isolation_workspace import encoded
    memory = {}
    inputs = {}
    for key, value in (('descriptor', descriptor), ('scopeSource', template),
                       ('changes', changes)):
        path = 'metadata/profiles/' + slot + '/legacy121/assembly-' + key + '.json'
        raw = encoded(value)
        binding = {'root': 'project', 'path': path, 'sha256': hashlib.sha256(raw).hexdigest()}
        memory[path] = raw
        inputs[key] = binding
    for key in ('config', 'plan', 'aep'):
        inputs[key] = {'root': 'project', **profile['profileInputs'][key]}
    contract = {'schemaVersion': 1, 'targetBase': 'stock-30814-2bed85df',
                'stockApkSha256': STOCK, 'profileId': profile['profileId'],
                'enhancementId': profile['enhancementId'], 'root': 'stock',
                'maintenanceSelection': selection, 'tools': tools,
                'versionHelper': next(
                    item['source'] for item in snapshots
                    if item['destination'] == 'scripts/package_inputs_legacy121.py')}
    result = {'purpose': 'package-assembly', 'targetBase': contract['targetBase'],
              'profileId': profile['profileId'], 'profile': slot,
              'enhancementId': profile['enhancementId'], 'allowedPhases': ['assembly'],
              'inputRoots': {'project': {'path': str(root), 'role': 'maintenance-project',
                                        'workProjectException': False},
                             'stock': {'path': str(stock_root), 'role': 'frozen-project',
                                       'workProjectException': True}},
              'profileInputs': inputs, 'snapshotInputs': snapshots, 'stockDecoded': contract,
              'entryTools': tools, '_legacy121Inputs': memory,
              'maintenanceSelection': selection}
    target_bases.validate_entry_tools(result, root)
    return result


def load_stock(spec, contract, root):
    import target_bases
    require(set(contract) == {'schemaVersion', 'targetBase', 'stockApkSha256', 'profileId',
            'enhancementId', 'root', 'maintenanceSelection', 'tools', 'versionHelper'}
            and contract['schemaVersion'] == 1
            and contract['targetBase'] == 'stock-30814-2bed85df'
            and contract['stockApkSha256'] == STOCK and contract['root'] == 'stock'
            and contract['profileId'] in {item[0] for item in PROFILES.values()}
            and spec['scopeId'] == contract['profileId']
            and set(contract['tools']) == set(target_bases.ENTRY_TOOLS),
            'Exact maintained stock policy/profile/eight tools differ')
    slot = next(key for key, item in PROFILES.items() if item[0] == contract['profileId'])
    require(contract['enhancementId'] == PROFILES[slot][1],
            'Maintained stock policy stable enhancement identity differs')
    load_profile(root, slot, contract['maintenanceSelection'])
    require(Path(spec['roots'][contract['root']]).resolve() ==
            Path('E:/muwindown/.work/version-portability/decoded').resolve(),
            'Received OEM provider root differs')
    for name, binding in {**contract['tools'],
                          'package_inputs_legacy121.py': contract['versionHelper']}.items():
        require(checked(Path(spec['roots'][binding['root']]), binding['path']).resolve() ==
                checked(Path(root), 'scripts/' + name).resolve(), 'Canonical provider origin differs')
        read(root, {key: binding[key] for key in ('path', 'sha256')})
    return stock_inventory()


def change_map(spec, contract, files, root):
    slot = next(key for key, value in PROFILES.items() if value[0] == contract['profileId'])
    profile = load_profile(root, slot, contract['maintenanceSelection'])
    operations = {}
    for row in profile['operations']:
        if row['path'].startswith('target/decoded/'):
            before = files.get(row['path'][len('target/decoded/'):])
            require(row.get('beforeSha256') == before, 'OEM operation preimage differs')
        operations[row['path'].casefold()] = row
    return operations


def validate_profile(selection, descriptor, plan, config, meta, changes, template):
    profile = load_profile(Path(selection['inputRoots']['project']['path']),
                           selection['profile'], selection['maintenanceSelection'])
    require(descriptor['profileId'] == profile['profileId']
            and triples(changes['changes']) == triples(profile['operations']),
            'Prepared maintained selection differs from delivered operations')
    require(plan.get('reviewed') is False and plan.get('runtimeVerified') is False,
            'Assembly inputs cannot authorize release/runtime')
    require(meta['enhancementId'] == profile['enhancementId']
            and meta['compatibility']['stockApkSha256'] == STOCK,
            'Assembly metadata identity/stock differs')
    from package_inputs import validate_stock_rows
    spec = {**template, 'roots': {key: value['path'] for key, value in selection['inputRoots'].items()}}
    spec.pop('rootSlots')
    files = stock_inventory()
    validate_stock_rows(spec, selection['stockDecoded'], files,
                        change_map(spec, selection['stockDecoded'], files,
                                   Path(selection['inputRoots']['project']['path'])), False)


def declaration_references(selection):
    root = Path(selection['inputRoots']['project']['path'])
    current = strict_json(read(root, selection['maintenanceSelection']))
    entry = current['profiles'][selection['profile']]
    refs = [selection['maintenanceSelection']] + [entry[key] for key in
            ('changes', 'components', 'generatedTargets', 'config', 'plan', 'aep')]
    return [{'root': 'project', **item, 'role': 'evidence', 'phases': ['assembly'],
             'action': 'read', 'destination': None} for item in refs]


