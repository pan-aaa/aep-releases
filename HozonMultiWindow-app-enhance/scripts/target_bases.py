"""Explicit base/purpose input contracts for the original prepare and managed slot.

This module never copies, generates, approves, opens a ledger, or hashes an APK.
"""
import hashlib
import json
import re
from pathlib import Path
from input_scope import checked, plain, relative, require

CURRENT = 'stock-31025-28f51757'
BASES = {CURRENT: '28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811',
         'stock-30814-2bed85df': '2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'}
ENTRY_TOOLS = frozenset(('scope_source.py', 'target_bases.py', 'isolation_workspace.py',
                        'input_scope.py', 'package_inputs.py', 'package_lifecycle.py',
                        'oem_comparison.py', 'logging_base_inputs.py'))
PROFILES = {'full': ('full', 'com.hozonauto.multiwindow'),
            'sr': ('sr-sample', 'com.hozonauto.multiwindow.sr-sample'),
            'music': ('music-enhancement', 'com.hozonauto.multiwindow.music-enhancement')}
CATALOG = 'metadata/base-catalog.json'
PURPOSES = ('profile', 'common-generation', 'feature-generation', 'package-assembly')


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def record(raw):
    def unique(pairs):
        result = {}
        for key, value in pairs:
            require(key not in result, 'Duplicate base contract key')
            result[key] = value
        return result
    return json.loads(raw, object_pairs_hook=unique)


def select_base(catalog_path, target_base=None, profile='full', *, for_prepare=True):
    require(profile in PROFILES, 'Unknown base profile')
    raw = plain(Path(catalog_path)).read_bytes()
    catalog = record(raw)
    require(catalog['schemaVersion'] == 1 and catalog['default'] == CURRENT,
            'Base catalog default/schema differs')
    key = target_base or CURRENT
    require(isinstance(key, str) and re.fullmatch(r'stock-[a-z0-9-]{1,48}', key), 'Unsafe targetBase')
    require(key in BASES and key in catalog['bases'], 'Unknown targetBase')
    base = catalog['bases'][key]
    require(base['id'] == key and base['stockApkSha256'] == BASES[key], 'Invalid base identity')
    require(base['profileEnhancementIds'][profile] == PROFILES[profile][1], 'Base enhancement identity differs')
    if for_prepare:
        require(base['prepareReady'][profile] is True,
                'targetBase not ready: ' + key + '/' + profile + '; ' + ', '.join(base['blockers'][profile]))
    return {'targetBase': key, 'profile': profile, 'profileId': PROFILES[profile][0],
            'enhancementId': PROFILES[profile][1], 'stockApkSha256': base['stockApkSha256'],
            'adapterRevision': base['adapterRevision'], 'catalogSha256': digest(raw), 'releaseApproved': False}


def prepare_selection(root, target_base, slot, purpose='profile', *, catalog_root=None, catalog_path=None, catalog_sha256=None):
    """Reject unready or unprovided contracts before a managed slot/control is created.

    Whole-profile prepareReady is never inferred from common-generation readiness.
    A purpose contract is pinned by the installed catalog, then by the original scope.
    """
    # Package semantics delegate below only after this same catalog/provider admission.
    package_only = purpose == 'package-assembly'
    root = plain(Path(root))
    require(purpose in PURPOSES, 'Unknown prepare purpose')
    require(target_base in BASES, 'Explicit supported targetBase required')
    require((target_base == CURRENT and purpose == 'profile')
            or (target_base == 'stock-30814-2bed85df' and purpose != 'profile'),
            'Base/purpose pair has no received adapter; whole old profile is not ready')
    require(target_base is not None, 'Explicit targetBase required for a purpose contract')
    external = any(value is not None for value in (catalog_root, catalog_path, catalog_sha256))
    feature_only = purpose == 'feature-generation'
    if feature_only:
        require(external and slot == 'music', 'Feature generation requires explicit external old-music inputs')
    catalog_source = root
    catalog_relative = CATALOG
    if external:
        require(all(value is not None for value in (catalog_root, catalog_path, catalog_sha256)),
                'External catalog requires exact root, path and SHA together')
        require(purpose in ('common-generation', 'feature-generation', 'package-assembly') and target_base == 'stock-30814-2bed85df',
                'External catalog is old generation only; no profile/build/resume/collect')
        catalog_source = plain(Path(catalog_root))
        require(catalog_source.is_absolute() and catalog_source.is_dir()
                and catalog_source.resolve() != root.resolve(), 'External catalog root must be a distinct existing absolute root')
        require(plain(Path(__file__)).resolve() == checked(root, 'scripts/target_bases.py').resolve(),
                'Selector must be the canonical maintained source, not an external snapshot')
        require(catalog_path == ('metadata/package-base-catalog.json' if package_only else ('metadata/feature-base-catalog.json' if feature_only else 'metadata/common-base-catalog.json'))
                and isinstance(catalog_sha256, str) and re.fullmatch('[0-9a-f]{64}', catalog_sha256),
                'External catalog path or expected SHA differs')
        catalog_relative = catalog_path
    catalog_file = checked(catalog_source, catalog_relative)
    catalog_raw = catalog_file.read_bytes()
    if external:require(digest(catalog_raw) == catalog_sha256, 'External catalog SHA differs')
    selection = select_base(catalog_file, target_base, slot, for_prepare=purpose == 'profile')
    require(selection['catalogSha256'] == digest(catalog_raw), 'Catalog changed while selecting inputs')
    catalog = record(catalog_raw)
    base = catalog['bases'][selection['targetBase']]
    if feature_only or package_only:
        require(selection['stockApkSha256']=='2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
                and base['prepareReady']['music'] is False,
                'Feature-only inputs must retain actual old stock and whole-profile not-ready status')
    bindings = base.get('managedEntryContracts', {}).get(purpose, {})
    require(slot in bindings and isinstance(bindings[slot], dict),
            'Pinned managed entry contract missing: ' + purpose + '/' + slot)
    binding = bindings[slot]
    require(set(binding) == {'path', 'sha256'}, 'Invalid managed entry binding')
    if external:
        require(relative(binding['path']).startswith('metadata/package-managed-inputs/' if package_only else ('metadata/feature-managed-inputs/' if feature_only else 'metadata/common-managed-inputs/')),
                'External entry contract must stay under its approved exact input directory')
    raw = checked(catalog_source, binding['path']).read_bytes()
    require(digest(raw) == binding['sha256'], 'Managed entry contract changed')
    contract = record(raw)
    require(set(contract) == {'schemaVersion', 'targetBase', 'stockApkSha256', 'profileId', 'enhancementId',
            'adapterRevision', 'purpose', 'ready', 'target', 'inputRoots', 'profileInputs', 'catalogs', 'snapshotInputs'},
            'Managed entry contract fields differ')
    require(contract['schemaVersion'] == 1 and contract['ready'] is True, 'Purpose inputs are not ready')
    for field in ('targetBase', 'stockApkSha256', 'profileId', 'enhancementId', 'adapterRevision'):
        require(contract[field] == selection[field], 'Purpose/base binding differs: ' + field)
    require(contract['purpose'] == purpose, 'Purpose contract differs')
    require(isinstance(contract['target'], str) and contract['target'], 'Explicit target declaration required')
    roots = contract['inputRoots']
    require(isinstance(roots, dict) and 'project' in roots and 'control' not in roots, 'Explicit finite input roots required')
    for name, rule in roots.items():
        require(re.fullmatch('[a-z][a-z0-9-]{0,31}', name) is not None,
                'Invalid base input root name')
        require(set(rule) == {'path', 'role', 'workProjectException'}, 'Invalid base input root rule')
        path = plain(Path(rule['path']))
        require(path.is_absolute() and path.is_dir(), 'Base input root unavailable')
        require(rule['role'] in ('maintenance-project', 'frozen-project'), 'Base copy root role differs')
        work = '.work' in {p.casefold() for p in path.parts}
        require(type(rule['workProjectException']) is bool and rule['workProjectException'] == work
                and (rule['role'] == 'frozen-project') == work, 'Explicit base root privilege differs')
    require(Path(roots['project']['path']).resolve() == root.resolve(), 'Project input root changed')
    declaration_root = 'project'
    if external:
        matches = [name for name, rule in roots.items()
                   if Path(rule['path']).resolve() == catalog_source.resolve()]
        require(len(matches) == 1 and matches[0] != 'project', 'External catalog root must have one exact contract root')
        declaration_root = matches[0]
        require(roots[declaration_root]['role'] == 'frozen-project'
                and roots[declaration_root]['workProjectException'] is True,
                'External common inputs require the explicit frozen work root')
    require(set(contract['profileInputs']) == {'descriptor', 'scopeSource', 'plan', 'config', 'aep', 'changes'},
            'Exact six profile inputs required')
    needed = {'sources', 'adapter', 'partition'} | ({'packageInputs'} if package_only else ({'featureInputs'} if feature_only else ({'commonInputs'} if purpose == 'common-generation' else set())))
    require(set(contract['catalogs']) == needed, 'Missing/extra source, adapter, partition or common input binding')
    selection.update(purpose=purpose, target=contract['target'], allowedPhases=(['assembly'] if package_only else ['generation'] if purpose in ('common-generation', 'feature-generation')
                     else ['generation', 'assembly', 'release', 'verification']), inputRoots=roots,
                     profileInputs=contract['profileInputs'], contracts=contract['catalogs'],
                     snapshotInputs=contract['snapshotInputs'],
                     entryContract={'root': declaration_root, **binding},
                     catalog={'root': declaration_root, 'path': catalog_relative, 'sha256': selection['catalogSha256']})
    if external:
        selection['externalCatalog'] = {'root': declaration_root, 'manualOnly': True}
    validate_entry_tools(selection, root)
    for item in [*selection['profileInputs'].values(), *selection['contracts'].values()]:
        input_bytes(selection, item)
    require(isinstance(selection['snapshotInputs'], list) and len(selection['snapshotInputs']) <= (160 if feature_only else 64),
            'Only a finite small snapshot list is supported')
    total = 0; destinations = set()
    for item in selection['snapshotInputs']:
        require(set(item) == {'source', 'destination', 'role'}, 'Invalid exact snapshot mapping')
        path = relative(item['destination'])
        require(path.startswith(('target/decoded/', 'compile-only/', 'scripts/', 'metadata/'))
                and path not in ('metadata/release-plan.json', 'metadata/feature-generation.json', 'metadata/aep.json'),
                'Snapshot cannot duplicate maintained Java or active profile configuration')
        require(path.casefold() not in destinations and item['role'] in ('host', 'abi', 'tool', 'configuration'),
                'Duplicate or invalid snapshot destination/role')
        destinations.add(path.casefold())
        data = input_bytes(selection, item['source']);total += len(data)
        require(len(data) <= 2 * 1024 * 1024 and total <= 8 * 1024 * 1024, 'Snapshot inputs exceed small-host/tool boundary')
    # The purpose is independent of release readiness, but must bind a truly reviewed
    # logging input contract, not merely flip a CLI flag while its existing ready=false remains.
    if purpose == 'common-generation':
        common = record(input_bytes(selection, selection['contracts']['commonInputs']))
        require(common.get('ready') is True and common.get('targetBase') == selection['targetBase']
                and common.get('stockApkSha256') == selection['stockApkSha256']
                and common.get('profile') == selection['profileId'], 'Actual common input contract not ready or mismatched')
    if feature_only:
        feature = record(input_bytes(selection, selection['contracts']['featureInputs']))
        require(set(feature)=={'schemaVersion','purpose','ready','targetBase','stockApkSha256','profile',
                              'changesSha256','commonOutputs','oemRecord','snapshotCount','snapshotBytes'}, 'Feature input readiness fields differ')
        require(feature['schemaVersion']==1 and feature['purpose']==purpose and feature['ready'] is True
                and feature['targetBase']==selection['targetBase'] and feature['stockApkSha256']==selection['stockApkSha256']
                and feature['profile']==selection['profileId'], 'Actual feature input contract is false or mismatched')
        require(feature['changesSha256']==selection['profileInputs']['changes']['sha256'], 'Feature changes differ from purpose contract')
        require(type(feature['snapshotCount']) is int and type(feature['snapshotBytes']) is int
                and feature['snapshotCount']==len(selection['snapshotInputs']) and feature['snapshotBytes']==total,
                'Feature exact snapshot count or actual total bytes differs')
        for name in ('commonOutputs','oemRecord'):input_bytes(selection,feature[name])
    if package_only:
        from package_inputs import validate_selection
        validate_selection(selection)
    if external:
        require(digest(catalog_file.read_bytes()) == catalog_sha256, 'External catalog changed during input validation')
    return selection


def validate_entry_tools(selection, root):
    """Derive identities from the original pinned copy/snapshot schema, never a new authority."""
    import sys
    template = record(input_bytes(selection, selection['profileInputs']['scopeSource']))
    require(set(template['rootSlots']) == set(selection['inputRoots']), 'Provider scope root set differs')
    parent = checked(Path(root), 'scripts/target_bases.py').parent.resolve()
    require(plain(Path(__file__)).resolve() == parent / 'target_bases.py', 'Selector origin differs')
    require(isinstance(selection['snapshotInputs'], list), 'Finite snapshot list required')
    tools = {}
    for name in sorted(ENTRY_TOOLS):
        destination = 'scripts/' + name
        copies = [row for row in template['files'] if row['action'] == 'copy'
                  and row['destination'] == destination]
        snapshots = [row for row in selection['snapshotInputs'] if row['destination'] == destination]
        require((copies and not snapshots) or (not copies and len(snapshots) == 1),
                'One exact copy or snapshot source per entry provider required: ' + name)
        if copies:
            binding = {key: copies[0][key] for key in ('root','path','sha256')}
            require(all(row['role'] == 'tool' and {key: row[key] for key in binding} == binding
                        for row in copies)
                    and {p for row in copies for p in row['phases']} == set(selection['allowedPhases']),
                    'Provider copy source/role/phase differs: ' + name)
        else:
            require(set(snapshots[0]) == {'source','destination','role'} and snapshots[0]['role'] == 'tool',
                    'Provider snapshot fields/role differ')
            binding = snapshots[0]['source']
        raw = input_bytes(selection, binding)
        source = checked(Path(selection['inputRoots'][binding['root']]['path']), binding['path'])
        require(source.resolve() == parent / name, 'Provider must be the exact maintained sibling: ' + name)
        module = sys.modules.get(Path(name).stem)
        if module is not None:
            actual = plain(Path(module.__file__))
            require(actual.resolve() == source.resolve() and actual.read_bytes() == raw,
                    'Loaded entry provider origin/bytes differ: ' + name)
        tools[name] = dict(binding)
    selection['entryTools'] = tools

def input_bytes(selection, binding):
    require(set(binding) == {'root', 'path', 'sha256'} and binding['root'] in selection['inputRoots'],
            'Invalid exact base input binding')
    require(re.fullmatch('[0-9a-f]{64}', binding['sha256']) is not None, 'Invalid exact base input SHA')
    if binding['path'] in selection.get('_legacy121Inputs', {}):
        raw = selection['_legacy121Inputs'][binding['path']]
        require(binding['root'] == 'project' and digest(raw) == binding['sha256'],
                'In-memory maintained assembly declaration differs')
        return raw
    path = checked(Path(selection['inputRoots'][binding['root']]['path']), binding['path'])
    raw = path.read_bytes()
    require(digest(raw) == binding['sha256'], 'Base input drift: ' + binding['path'])
    return raw


def validate_profile(selection, descriptor, plan, config, meta, changes, template):
    """Keep profile, stock, identity, exact file providers, and phase selection inseparable."""
    if selection['purpose'] == 'package-assembly':
        from package_inputs import validate_profile as package_profile
        return package_profile(selection,descriptor,plan,config,meta,changes,template)
    key = selection['profileId']
    require(descriptor['profileId'] == key and plan.get('featureProfile') == config.get('featureProfile') == changes['profileId'] == key,
            'Selected base/profile differs')
    require(meta['compatibility']['stockApkSha256'] == selection['stockApkSha256']
            and meta['enhancementId'] == selection['enhancementId'] and plan['enhancementId'] == selection['enhancementId'],
            'Selected stock or enhancement differs')
    require(plan['target'] == selection['target'], 'Selected target differs')
    for data in (plan, config):
        require(data.get('targetBase') == selection['targetBase'] and data.get('stockApkSha256') == selection['stockApkSha256'],
                'Plan/config base declaration missing or mismatched')
    for field, role in [('basePartitionContract', 'partition'), ('baseAdapterContract', 'adapter')]:
        ref = selection['contracts'][role]
        require(config.get(field) == {'path': ref['path'], 'sha256': ref['sha256']},
                'Actual config differs from selected ' + role + ' contract')
    for field in ('scopeSource', 'plan', 'config', 'aep', 'changes'):
        require(descriptor[field] == selection['profileInputs'][field]['path'], 'Descriptor provider differs: ' + field)
    require(set(template['rootSlots']) == set(selection['inputRoots']), 'Scope input roots differ')
    if selection['purpose'] == 'common-generation':
        require(plan.get('reviewed') is False and plan.get('releaseReady') is False and plan.get('runtimeVerified') is False,
                'Common-only plan cannot be release ready')
        require(changes['changes'] == [], 'Common-only prepare cannot apply feature/profile changes')
        ref = selection['contracts']['commonInputs']
        require(config.get('baseLoggingContract') == {'path': ref['path'], 'sha256': ref['sha256']},
                'Actual common config points to different input contract')
    if selection['purpose'] == 'feature-generation':
        require(plan.get('reviewed') is False and plan.get('releaseReady') is False and plan.get('runtimeVerified') is False,
                'Feature-only plan cannot be release ready or runtime verified')
        require(isinstance(changes['changes'],list) and changes['changes']
                and all(row.get('action') in ('edit','add') for row in changes['changes']),
                'Feature generation requires exact nonempty edit/add changes only')
        feature = record(input_bytes(selection,selection['contracts']['featureInputs']))
        require(feature['changesSha256']==selection['profileInputs']['changes']['sha256'], 'Feature purpose changes drift')
        seen=set()
        from baseline_patch import apply
        for row in changes['changes']:
            path=relative(row['path']);key=path.casefold()
            require(key not in seen and path.startswith(('target/decoded/','src/')),
                    'Feature operation repeated or outside source/decoded')
            seen.add(key)
            require(isinstance(row.get('afterSha256'),str) and re.fullmatch('[0-9a-f]{64}',row['afterSha256']),
                    'Feature operation requires exact after SHA')
            copies=[item for item in template['files'] if item['action']=='copy' and item['destination'].casefold()==key]
            snaps=[item for item in selection['snapshotInputs'] if item['destination'].casefold()==key]
            if row['action']=='edit':
                bindings=[{name:item[name] for name in ('root','path','sha256')} for item in copies]
                bindings += [item['source'] for item in snaps]
                require(bindings and all(item==bindings[0] for item in bindings)
                        and row.get('beforeSha256')==bindings[0]['sha256'], 'Feature edit has no exact unambiguous preimage')
                raw=input_bytes(selection,bindings[0])
                require(digest(apply(raw,row['patch']))==row['afterSha256'], 'Feature exact patch output differs')
            else:
                require(not copies and not snaps and row.get('beforeSha256') is None, 'Feature addition already has a provider')
                source={'root':row['source'].get('root','project'),'path':row['source']['path'],'sha256':row['source']['sha256']}
                require(digest(input_bytes(selection,source))==row['afterSha256'], 'Feature addition source differs')
                require(any(item['root']==source['root'] and item['path']==source['path'] and item['sha256']==source['sha256']
                            and item['action']=='read' and item['phases']==['generation'] for item in template['files']),
                        'Feature addition source needs an exact generation read reference')
    # Catalog/entry/scope/descriptor form a declaration chain. Bind them as exact
    # read references in the derived manifest, rather than demanding impossible
    # self-referential SHA rows inside the scope template they describe.
    required = [item for field, item in selection['profileInputs'].items() if field not in ('descriptor', 'scopeSource')]
    required += list(selection['contracts'].values())
    if selection['purpose']=='feature-generation':
        feature=record(input_bytes(selection,selection['contracts']['featureInputs']))
        for name in ('commonOutputs','oemRecord'):
            item=feature[name]
            providers=[row for row in template['files'] if row['root']==item['root'] and row['path']==item['path']]
            require(len(providers)==1 and providers[0]=={**item,'role':'evidence','phases':['generation'],
                                                        'action':'read','destination':None},
                    'Feature evidence requires one exact generation read reference: '+name)
            require(not any(row['source']['root']==item['root'] and row['source']['path']==item['path']
                            for row in selection['snapshotInputs']), 'Feature evidence cannot be a snapshot: '+name)
    # Every executing/snapshotted adapter comes from one maintained provider set.
    for filename, binding in selection['entryTools'].items():
        required.append({**binding, 'destination': 'scripts/' + filename})
    # Do not infer a missing provider or broaden the scope to make a contract pass.
    for item in required:
        providers = [row for row in template['files'] if row['action'] == 'copy' and row['root'] == item['root']
                     and row['path'] == item['path'] and row['destination'] == item.get('destination', item['path']) and row['sha256'] == item['sha256']]
        phases = {phase for row in providers for phase in row['phases']}
        if item.get('destination', '').startswith('scripts/'):
            snapshots = [row for row in selection['snapshotInputs'] if row['source']=={key:item[key] for key in ('root','path','sha256')}
                         and row['destination']==item['destination'] and row['role']=='tool']
            require((phases==set(selection['allowedPhases']) and not snapshots)
                    or (not providers and len(snapshots)==1), 'External tool lacks one exact copy or bounded snapshot provider')
        else:
            require(phases == set(selection['allowedPhases']), 'Pinned base input has no exact phase provider: ' + item['path'])
    for row in template['files']:
        require(set(row['phases']) <= set(selection['allowedPhases']), 'Scope phase exceeds prepare purpose')
    for item in selection['snapshotInputs']:
        source = item['source']
        providers = [row for row in template['files'] if row['action'] == 'read' and row['root'] == source['root']
                     and row['path'] == source['path'] and row['sha256'] == source['sha256']]
        require({p for row in providers for p in row['phases']} == set(selection['allowedPhases']),
                'Snapshot source must remain an exact read-only scope input')
        require(not any(row['action'] == 'copy' and row['destination'].casefold() == item['destination'].casefold()
                        for row in template['files']), 'Snapshot collides with copied input')


def same_selection(actual, expected):
    require(actual == expected, 'Managed base/purpose/input contract changed; no slot switch or checkpoint refresh')


def declaration_references(selection):
    items = [selection['catalog'], selection['entryContract'], selection['profileInputs']['descriptor'],
             selection['profileInputs']['scopeSource']]
    return [{'root': item['root'], 'path': item['path'], 'sha256': item['sha256'], 'role': 'evidence',
             'phases': selection['allowedPhases'], 'action': 'read', 'destination': None} for item in items]
