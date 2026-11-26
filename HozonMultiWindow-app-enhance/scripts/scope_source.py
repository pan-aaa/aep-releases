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


def profile_selection(root, value, plan_path=None, config_path=None, transaction_path=None):
    """Validate explicit entry arguments; absent CLI preserves the original legacy route."""
    if value is None:
        return None
    from feature_profiles import strict_json
    from input_scope import checked
    key, slot = profile_name(value)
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


def prepare_profile(root, value, control, destination, reference_root, project_role='maintenance-project'):
    """Prepare small draft data and exact patched hosts. Never assemble, generate or approve."""
    import hashlib, json
    from input_scope import checked, plain, PHASES
    from feature_profiles import strict_json
    from baseline_patch import apply
    from isolation_workspace import encoded, trusted
    root, control, destination, reference_root = map(lambda p: plain(Path(p)),
                                                    (root, control, destination, reference_root))
    key, slot = profile_name(value)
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
    descriptor = strict_json(checked(root, 'metadata/profiles/' + slot + '/profile.json').read_bytes())
    require(descriptor['profileId'] == key and descriptor['schemaVersion'] == 1, 'Descriptor profile differs')
    template = strict_json(checked(root, descriptor['scopeSource']).read_bytes())
    require(template['rootSlots'] == ['project'] and template['scopeId'] == 'production',
            'Only the maintained finite base scope is supported')
    plan = strict_json(checked(root, descriptor['plan']).read_bytes())
    cfg = strict_json(checked(root, descriptor['config']).read_bytes())
    meta = strict_json(checked(root, descriptor['aep']).read_bytes())
    require(plan.get('featureProfile') == cfg.get('featureProfile') == key, 'Profile template conflict')
    require(plan['reviewed'] is False, 'Prepare never inherits a reviewed plan')
    changes = strict_json(checked(root, descriptor['changes']).read_bytes())
    require(changes['profileId'] == key, 'Change-source profile differs')
    # Validate all declarations and cross-phase identities before writing any draft.
    copies, reads = {}, []
    for item in template['files']:
        row = copy.deepcopy(item)
        require(row['root'] == 'project', 'Unbound base root')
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
    staged = {}; touched=[]; seen=set()
    def stage(path, raw, role):
        relative(path)
        require(path not in staged, 'Repeated overlay output')
        staged[path] = raw
        copies[path.casefold()] = {'root':'control', 'path':'metadata/prepared-overlay/' + path,
            'sha256':hashlib.sha256(raw).hexdigest(), 'role':role, 'action':'copy',
            'destination':path, 'phases':list(PHASES)}
    for row in changes['changes']:
        path=relative(row['path']); require(path not in seen, 'Repeated profile operation'); seen.add(path)
        require(path.startswith(('target/decoded/', 'src/')), 'Profile operation outside source/decoded')
        kind=row['action']; existing=copies.get(path.casefold())
        if kind in ('edit','remove'):
            require(existing is not None and existing['sha256']==row['beforeSha256'], 'Profile scope preimage differs')
            raw=checked(root,path).read_bytes()
            require(hashlib.sha256(raw).hexdigest()==row['beforeSha256'], 'Actual profile preimage drift')
            if kind=='edit': stage(path,apply(raw,row['patch']),existing['role'])
            else: del copies[path.casefold()]
        else:
            require(kind=='add' and existing is None, 'Invalid/existing profile addition')
            source=checked(root,row['source']['path']); raw=source.read_bytes()
            require(hashlib.sha256(raw).hexdigest()==row['source']['sha256']==row['afterSha256'], 'Addition payload drift')
            stage(path,raw,'source' if path.startswith('src/') else 'generated')
        touched.append({'path':path,'action':kind,'beforeSha256':row.get('beforeSha256'),
                        'afterSha256':row.get('afterSha256')})
    stage('metadata/release-plan.json',encoded(plan),'configuration')
    stage('metadata/feature-generation.json',encoded(cfg),'configuration')
    stage('metadata/aep.json',encoded(meta),'configuration')
    manifest={'schemaVersion':1,'scopeId':key,'roots':{'project':str(root),'control':str(control)},
              'files':sorted(list(copies.values())+reads,key=lambda r:(r['root'],r['path'],str(r['phases']))),
              'externalServices':template['externalServices'],
              'boundary':'Draft only; caller must independently approve roots, exact scope, policy and every phase. Reference root: '+str(reference_root)}
    policy={'schemaVersion':1,'scopeId':key,'manifestSha256':hashlib.sha256(encoded(manifest)).hexdigest(),
            'outputRoot':str(destination.parent),'roots':{}}
    for name, source in (('project',root),('control',control)):
        rows=[r for r in manifest['files'] if r['root']==name]
        policy['roots'][name]={'path':str(source),'role':project_role if name=='project' else 'frozen-project',
            'workProjectException':work_project if name=='project' else True,'copyPaths':sorted({r['path'] for r in rows if r['action']=='copy'}),
            'readPaths':sorted({r['path'] for r in rows if r['action']!='copy'})}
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
    parser.add_argument('command',choices=['prepare','recover-staging','release-staging','retention-dry-run'])
    parser.add_argument('--profile')
    parser.add_argument('--control',type=Path)
    parser.add_argument('--destination',type=Path)
    parser.add_argument('--reference-root',type=Path)
    parser.add_argument('--staging-build-id')
    parser.add_argument('--cleanup-receipt',type=Path)
    parser.add_argument('--cleanup-receipt-sha256')
    args=parser.parse_args()
    root=Path(__file__).resolve().parent.parent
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
        result=prepare_profile(root,args.profile,args.control,args.destination,args.reference_root)
    print(json.dumps(result,ensure_ascii=False,indent=2))
