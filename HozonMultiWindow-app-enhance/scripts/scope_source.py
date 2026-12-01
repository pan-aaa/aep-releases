"""Portable declarative scope source plus independently approved absolute root bindings."""
import copy
from pathlib import Path
from input_scope import relative, require


def expand(template, root_bindings, expected_scope):
    require(set(template) == {'schemaVersion', 'scopeId', 'rootSlots', 'files', 'externalServices', 'boundary'},
            'Invalid portable scope source')
    require(template['schemaVersion'] == 1 and template['scopeId'] == expected_scope, 'Portable scope identity differs')
    require(set(root_bindings) == set(template['rootSlots']), 'Missing or extra root binding')
    require(all(isinstance(path, str) and Path(path).is_absolute() for path in root_bindings.values()),
            'Caller must supply explicit absolute roots; no date/parents fallback')
    result = copy.deepcopy(template)
    result.pop('rootSlots')
    result['roots'] = dict(root_bindings)
    for row in result['files']:
        relative(row['path'])
        require(row['root'] in root_bindings, 'Unbound scope root')
    return result


def add_candidate_tools(template, tool_root, tool_hashes, source_paths=None):
    """Replace declared original entry sources, include the shared helpers as exact files."""
    result = copy.deepcopy(template)
    require('candidate' not in result['rootSlots'], 'Candidate root already declared')
    result['rootSlots'].append('candidate')
    by_path = {'scripts/' + name: h for name, h in tool_hashes.items()}
    source_paths = source_paths or {}
    present = set()
    for row in result['files']:
        if row['action'] == 'copy' and row['destination'] in by_path:
            row.update(root='candidate', path=source_paths.get(row['destination'],row['destination']),
                       sha256=by_path[row['destination']], role='tool')
            present.add(row['destination'])
        elif row['action'] == 'copy' and row['role'] == 'evidence':
            # Actual templates used by javac/host validation are input hosts, not read-only review evidence.
            require(row['path'].startswith('patches/logging-hosts/'), 'Unclassified copied evidence')
            row['role'] = 'host'
    for path, h in sorted(by_path.items()):
        if path not in present:
            result['files'].append({'root': 'candidate', 'path': source_paths.get(path,path), 'sha256': h, 'role': 'tool',
                                    'phases': ['generation', 'release', 'verification'],
                                    'action': 'copy', 'destination': path})
    return result


# CLI names are a finite mapping, never path fragments supplied by the user.
PROFILE_NAMES = {'full': ('full', 'full'), 'sr': ('sr-sample', 'sr'),
                 'music': ('music-enhancement', 'music'),
                 'sr-sample': ('sr-sample', 'sr'),
                 'music-enhancement': ('music-enhancement', 'music')}


def profile_name(value):
    require(isinstance(value, str) and value in PROFILE_NAMES, 'Unknown or empty profile: ' + repr(value))
    return PROFILE_NAMES[value]


def profile_selection(root, value, plan_path=None, config_path=None, transaction_path=None, *, legacy121_selection=None):
    """Validate explicit entry arguments; absent CLI preserves the original legacy route."""
    if value is None:
        return None
    from feature_profiles import strict_json
    from input_scope import checked
    key, slot = profile_name(value)
    if legacy121_selection is not None:
        require(all(path is None for path in (plan_path, config_path, transaction_path)),
                'Maintained version selection conflicts with legacy overrides')
        from package_inputs import load_legacy121_profile
        return load_legacy121_profile(root, slot, legacy121_selection)
    for label, path in (('plan', plan_path), ('config', config_path)):
        if path is not None:
            data = strict_json(checked(Path(root), path).read_bytes())
            require(data.get('featureProfile') == key,
                    'Explicit profile conflicts with ' + label + '; missing legacy profile is not explicit consent')
            if label == 'plan':
                report_path = data.get('featureGeneration', {}).get('report')
                if report_path is not None:
                    report = checked(Path(root), report_path)
                    if report.exists():
                        generated = strict_json(report.read_bytes())
                        require(generated.get('featureProfileSelection', {}).get('profileId') == key,
                                'Explicit profile conflicts with generation report or legacy report binding')
    if transaction_path is not None:
        data = strict_json(Path(transaction_path).read_bytes())
        require(data.get('profileId') == key, 'Explicit profile conflicts with transaction')
    return {'profileId': key, 'slot': slot,
            'descriptor': 'metadata/profiles/' + slot + '/profile.json',
            'activePlan': 'metadata/release-plan.json', 'activeConfig': 'metadata/feature-generation.json'}


def prepare_profile(root, value, control, destination, reference_root, project_role='maintenance-project', target_base=None, purpose='profile', *, catalog_root=None, catalog_path=None, catalog_sha256=None, legacy121_selection=None):
    """Prepare small draft data and exact patched hosts. Never assemble, generate or approve."""
    import hashlib, json
    from input_scope import checked, plain, PHASES
    from feature_profiles import strict_json
    from baseline_patch import apply
    from isolation_workspace import encoded, trusted
    root, control, destination, reference_root = map(lambda p: plain(Path(p)),
                                                    (root, control, destination, reference_root))
    key, slot = profile_name(value)
    selection = None
    external_catalog = any(value is not None for value in (catalog_root,catalog_path,catalog_sha256))
    if legacy121_selection is not None:
        require(target_base == 'stock-30814-2bed85df' and purpose == 'package-assembly'
                and not external_catalog, 'Maintained 1.2.1 is explicit assembly-only')
        from package_inputs import prepare_legacy121_selection
        from target_bases import input_bytes, record, validate_profile
        from package_inputs import legacy121_declaration_references as declaration_references
        selection = prepare_legacy121_selection(root, slot, legacy121_selection)
    elif target_base is not None or purpose != 'profile' or external_catalog:
        from target_bases import prepare_selection, input_bytes, record, validate_profile, declaration_references
        selection = prepare_selection(root, target_base, slot, purpose, catalog_root=catalog_root, catalog_path=catalog_path, catalog_sha256=catalog_sha256)
    require(all(p.is_absolute() for p in (root, control, destination, reference_root)), 'Absolute paths required')
    require(root.is_dir() and reference_root.is_dir() and control.parent.is_dir()
            and destination.parent.is_dir(), 'Existing input/control/output parents required')
    require(not control.exists() and not destination.exists(), 'Control and destination must both be new')
    def overlap(a, b):
        return a.resolve().is_relative_to(b.resolve()) or b.resolve().is_relative_to(a.resolve())
    require(not overlap(control, destination), 'Control/output overlap refused')
    for source in (root, reference_root):
        require(not overlap(control, source) and not overlap(destination.parent, source),
                'Control/output must be outside maintenance/reference roots')
    # No arbitrary root-role inference. The actual maintenance root is the original-entry root;
    # reference_root is passed explicitly and is never a copied source.
    require(project_role in ('maintenance-project','frozen-project'), 'Explicit input project role required')
    work_project='.work' in {p.casefold() for p in root.parts}
    require(work_project == (project_role=='frozen-project'), 'Project path differs from explicit role')
    input_roots = {'project': {'path': str(root), 'role': project_role, 'workProjectException': work_project}}
    phases = list(PHASES)
    if selection is None:
        descriptor = strict_json(checked(root, 'metadata/profiles/' + slot + '/profile.json').read_bytes())
        def load_input(field): return strict_json(checked(root, descriptor[field]).read_bytes())
    else:
        input_roots = selection['inputRoots']; phases = selection['allowedPhases']
        descriptor = record(input_bytes(selection, selection['profileInputs']['descriptor']))
        def load_input(field): return record(input_bytes(selection, selection['profileInputs'][field]))
        for rule in input_roots.values():
            source = plain(Path(rule['path']))
            require(not overlap(control, source) and not overlap(destination.parent, source),
                    'Selected base input overlaps control/output')
    require(descriptor['profileId'] == key and descriptor['schemaVersion'] == 1, 'Descriptor profile differs')
    template = load_input('scopeSource')
    require((template['rootSlots'] == ['project'] if selection is None else set(template['rootSlots']) == set(input_roots))
            and template['scopeId'] == 'production', 'Finite base scope or input roots differ')
    plan, cfg, meta = (load_input(field) for field in ('plan', 'config', 'aep'))
    require(plan.get('featureProfile') == cfg.get('featureProfile') == key, 'Profile template conflict')
    require(plan['reviewed'] is False, 'Prepare never inherits a reviewed plan')
    if selection is None or selection['targetBase'] == 'stock-31025-28f51757':
        # The deployed A4 prior-record/apk contract remains mandatory for managed/current inputs.
        from release_contract import previous_apk_relative
        previous_binding = plan['previousRecord']
        previous_raw = checked(root, previous_binding['path']).read_bytes()
        require(hashlib.sha256(previous_raw).hexdigest() == previous_binding['sha256'],
                'Profile baseline record changed before prepare')
        previous = strict_json(previous_raw)
        require(previous['id'] == previous_binding['buildId'], 'Profile baseline build ID differs')
        previous_apk_relative(plan['previousApkPath'], previous['apk'])
    else:
        require(plan.get('previousRecord') is None, 'OEM bootstrap cannot pretend to be an enhanced prior release')
    changes = load_input('changes')
    require(changes['profileId'] == key, 'Change-source profile differs')
    if selection is not None:
        validate_profile(selection, descriptor, plan, cfg, meta, changes, template)
    # Validate all declarations and cross-phase identities before writing any draft.
    copies, reads = {}, []
    for item in template['files']:
        row = copy.deepcopy(item)
        require(row['root'] in input_roots, 'Unbound base root')
        relative(row['path'])
        if row['action'] != 'copy':
            reads.append(row); continue
        path = relative(row['destination'])
        old = copies.get(path.casefold())
        if old:
            require(all(old[k] == row[k] for k in ('root', 'path', 'sha256', 'role', 'destination')),
                    'Cross-phase destination/source/hash/role conflict')
            old['phases'] = sorted(set(old['phases']) | set(row['phases']), key=PHASES.index)
        else:
            copies[path.casefold()] = row
    keys=set(copies)
    for path in keys:
        require(not any('/'.join(path.split('/')[:i]) in keys for i in range(1,len(path.split('/')))),
                'Cross-phase file/directory collision')
    stock_original = ({row['path']:copy.deepcopy(row) for row in copies.values()
                       if row['root']==selection['stockDecoded']['root']}
                      if selection is not None and selection.get('purpose')=='package-assembly' else {})
    staged = {}; touched=[]; seen=set()
    def stage(path, raw, role):
        relative(path)
        require(path not in staged, 'Repeated overlay output')
        staged[path] = raw
        copies[path.casefold()] = {'root':'control', 'path':'metadata/prepared-overlay/' + path,
            'sha256':hashlib.sha256(raw).hexdigest(), 'role':role, 'action':'copy',
            'destination':path, 'phases':phases}
    if selection is not None:
        for item in selection['snapshotInputs']:
            stage(item['destination'],input_bytes(selection,item['source']),item['role'])
    for row in changes['changes']:
        path=relative(row['path']); require(path not in seen, 'Repeated profile operation'); seen.add(path)
        require(path.startswith(('target/decoded/', 'src/')), 'Profile operation outside source/decoded')
        kind=row['action']; existing=copies.get(path.casefold())
        if kind in ('edit','remove'):
            require(existing is not None and existing['sha256']==row['beforeSha256'], 'Profile scope preimage differs')
            raw=(staged[path] if existing['root']=='control' else
                 checked(Path(input_roots[existing['root']]['path']),existing['path']).read_bytes())
            require(hashlib.sha256(raw).hexdigest()==row['beforeSha256'], 'Actual profile preimage drift')
            if existing['root']=='control':
                require(selection is not None and path in {item['destination'] for item in selection['snapshotInputs']},
                        'Only an exact initial snapshot can be transformed once')
                del staged[path]  # Exact before SHA and unique operation already checked above.
            if kind=='edit': stage(path,apply(raw,row['patch']),existing['role'])
            else: del copies[path.casefold()]
        else:
            require(kind=='add' and existing is None, 'Invalid/existing profile addition')
            source_root = row['source'].get('root', 'project')
            require(source_root in input_roots, 'Addition source root is unbound')
            source=checked(Path(input_roots[source_root]['path']),row['source']['path']); raw=source.read_bytes()
            require(hashlib.sha256(raw).hexdigest()==row['source']['sha256']==row['afterSha256'], 'Addition payload drift')
            stage(path,raw,'source' if path.startswith('src/') else 'generated')
        touched.append({'path':path,'action':kind,'beforeSha256':row.get('beforeSha256'),
                        'afterSha256':row.get('afterSha256')})
    # Replaced OEM inputs remain exact read references; unchanged OEM inputs are
    # copied directly once by the original materializer, never small snapshots.
    for path, row in stock_original.items():
        if copies.get(row['destination'].casefold(),{}).get('root') != row['root']:
            row.update(action='read',destination=None)
            reads.append(row)
    stage('metadata/release-plan.json',encoded(plan),'configuration')
    stage('metadata/feature-generation.json',encoded(cfg),'configuration')
    stage('metadata/aep.json',encoded(meta),'configuration')
    if selection is not None:
        for row in declaration_references(selection):
            if row not in reads: reads.append(row)
    manifest={'schemaVersion':1,'scopeId':key,'roots':{**{name:rule['path'] for name,rule in input_roots.items()},'control':str(control)},
              'files':sorted(list(copies.values())+reads,key=lambda r:(r['root'],r['path'],str(r['phases']))),
              'externalServices':template['externalServices'],
              'boundary':'Draft only; caller must independently approve roots, exact scope, policy and every phase. Reference root: '+str(reference_root)}
    policy={'schemaVersion':1,'scopeId':key,'manifestSha256':hashlib.sha256(encoded(manifest)).hexdigest(),
            'outputRoot':str(destination.parent),'roots':{}}
    for name, source in [(name,Path(rule['path'])) for name,rule in input_roots.items()]+[('control',control)]:
        rows=[r for r in manifest['files'] if r['root']==name]
        policy['roots'][name]={'path':str(source),'role':input_roots[name]['role'] if name!='control' else 'frozen-project',
            'workProjectException':input_roots[name]['workProjectException'] if name!='control' else True,'copyPaths':sorted({r['path'] for r in rows if r['action']=='copy'}),
            'readPaths':sorted({r['path'] for r in rows if r['action']!='copy'})}
    if selection is not None and selection.get('purpose')=='package-assembly':
        policy['exactStockDecoded']=copy.deepcopy(selection['stockDecoded'])
    # Existing policy validation checks root privileges; it does not approve the derived policy.
    require(destination.name.startswith(key+'-'), 'Destination name must start with canonical profile plus dash')
    control.mkdir()
    try:
        # trusted requires every input root to exist. Only the new small control is
        # created here; no destination/materialization or independent approval occurs.
        trusted(manifest,policy,policy['manifestSha256'])
        for path,raw in staged.items():
            target=control/'metadata/prepared-overlay'/path; target.parent.mkdir(parents=True,exist_ok=True)
            with target.open('xb') as f:f.write(raw)
        values={'manifest.draft.json':manifest,'policy.draft.json':policy,
                'PREPARATION.json':{'status':'draft-not-approved','profileId':key,'destination':str(destination),
                    'referenceRoot':str(reference_root),'reviewed':False,'releaseApproved':False,
                    'identityPending':descriptor['identityPending'],'changes':touched,
                    'overlayFiles':len(staged),'copiedInputs':len(copies),'readInputs':len(reads),
                    'next':'Independent input review, original isolation_workspace materialize, then original generation/stage/build/verify gates'}}
        if selection is not None:
            values['PREPARATION.json'].update(targetBaseSelection={key:value for key,value in selection.items() if key != '_legacy121Inputs'},
                phasePlan={'allowedPhases': phases, 'releaseApproved': False,
                           'manifestSha256': policy['manifestSha256'], 'policySha256': hashlib.sha256(encoded(policy)).hexdigest(),
                           'requiresOriginalPlannerAndIndependentAuthority': True})
        for name,data in values.items():
            with (control/name).open('xb') as f:f.write(encoded(data))
    except BaseException as error:
        # Never delete a partially prepared external control; retain the exact reason.
        with (control/'PREPARE-FAILED.txt').open('x',encoding='utf-8') as f:f.write(repr(error))
        raise
    return values['PREPARATION.json']


if __name__ == '__main__':
    import argparse, json
    parser=argparse.ArgumentParser(description='Original scope preparation only; no build or approval')
    parser.add_argument('command',choices=['prepare','recover-staging','release-staging','retention-dry-run','load-profile'])
    parser.add_argument('--profile')
    parser.add_argument('--control',type=Path)
    parser.add_argument('--destination',type=Path)
    parser.add_argument('--reference-root',type=Path)
    parser.add_argument('--staging-build-id')
    parser.add_argument('--target-base')
    parser.add_argument('--prepare-purpose', choices=('profile','common-generation','feature-generation','package-assembly'), default='profile')
    parser.add_argument('--catalog-root', type=Path)
    parser.add_argument('--catalog-path')
    parser.add_argument('--catalog-sha256')
    parser.add_argument('--legacy121-selection-sha256')
    parser.add_argument('--cleanup-receipt',type=Path)
    parser.add_argument('--cleanup-receipt-sha256')
    args=parser.parse_args()
    root=Path(__file__).resolve().parent.parent
    if args.command == 'load-profile':
        if not args.profile or not args.legacy121_selection_sha256:
            parser.error('Maintained load-profile requires profile and exact selection SHA')
        if any((args.control, args.destination, args.reference_root, args.staging_build_id,
                args.target_base, args.catalog_root, args.catalog_path, args.catalog_sha256,
                args.cleanup_receipt, args.cleanup_receipt_sha256)):
            parser.error('Load-profile is declaration-only; no prepare/build overrides')
        result = profile_selection(root, args.profile, legacy121_selection={
            'path': 'metadata/profiles/shared/legacy121/current.json',
            'sha256': args.legacy121_selection_sha256})
        print(json.dumps(result, ensure_ascii=False, indent=2)); raise SystemExit(0)
    if args.legacy121_selection_sha256 and args.command != 'prepare':
        parser.error('Maintained version locator is manual assembly preparation only')
    explicit_base = (args.target_base is not None or args.prepare_purpose != 'profile'
                     or any(v is not None for v in (args.catalog_root,args.catalog_path,args.catalog_sha256)))
    if explicit_base and (args.command != 'prepare' or args.staging_build_id):
        parser.error('Explicit base/purpose is manual prepare only; managed lifecycle remains unchanged')
    if args.command=='retention-dry-run':
        if any((args.profile,args.staging_build_id,args.control,args.destination,args.reference_root,args.cleanup_receipt,args.cleanup_receipt_sha256)): parser.error("Retention dry run takes no source/build overrides")
        from package_lifecycle import retention_dry_run
        print(json.dumps(retention_dry_run(root),ensure_ascii=False,indent=2));raise SystemExit(0)
    if args.profile is None: parser.error("Explicit profile required")
    if args.staging_build_id:
        if args.control or args.destination: parser.error("Managed staging conflicts with manual control/destination")
        from package_lifecycle import prepare_staging,recover_staging,release_staging
        if args.command=='release-staging':
            if not args.cleanup_receipt or not args.cleanup_receipt_sha256: parser.error("Release needs independent cleanup receipt and SHA")
            result=release_staging(root,args.profile,args.staging_build_id,args.cleanup_receipt,args.cleanup_receipt_sha256)
        else:
            if not args.reference_root or args.cleanup_receipt or args.cleanup_receipt_sha256: parser.error("Explicit reference root required; cleanup arguments conflict")
            result=(prepare_staging(root,args.profile,args.staging_build_id,args.reference_root,prepare_profile) if args.command=='prepare' else recover_staging(root,args.profile,args.staging_build_id,args.reference_root))
    else:
        if args.command!='prepare' or not args.control or not args.destination or not args.reference_root or args.cleanup_receipt or args.cleanup_receipt_sha256: parser.error("Manual prepare requires exact control/destination/reference root")
        result=prepare_profile(root,args.profile,args.control,args.destination,args.reference_root,
                               target_base=args.target_base,purpose=args.prepare_purpose,
                               catalog_root=args.catalog_root,catalog_path=args.catalog_path,
                               catalog_sha256=args.catalog_sha256,
                               legacy121_selection=({'path':'metadata/profiles/shared/legacy121/current.json',
                                                     'sha256':args.legacy121_selection_sha256}
                                                    if args.legacy121_selection_sha256 else None))
    print(json.dumps(result,ensure_ascii=False,indent=2))
