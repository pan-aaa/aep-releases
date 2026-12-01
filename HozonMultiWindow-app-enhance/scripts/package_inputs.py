"""Exact old-music OEM assembly policy; no scan, copy, approval or build."""
import hashlib, json, re, sys
from pathlib import Path
from input_scope import checked, plain, relative, require

OLD='stock-30814-2bed85df'
STOCK='2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
ID='com.hozonauto.multiwindow.music-enhancement'
P=Path('E:/muwindown/HozonMultiWindow-app-enhance')
V=Path('E:/muwindown/.work/version-portability')
FEATURE_ROOT=Path('E:/muwindown/.work/oldmusic/output/music-enhancement-workspace')
FEATURE_REPORT=FEATURE_ROOT/'.work/feature-generation-9v5zrqy9/report.json'
FEATURE_REPORT_SHA='c2ff4852812317d3fb2c3b643efceef5615ece815adc4da8caf77498b1aefefd'
GENERATED=Path('E:/muwindown/.work/oldmusic/control/feature-installed-targets.json')
GENERATED_SHA='ccf1826e637bb7435aa54ae1749932dcca4c1dc1e1dae2654d5a917240d8d730'
STOCK_APK=Path('E:/muwindown/HozonMultiWindow-app-121/com.hozonauto.multiwindow-3.08.14.1910.9231940.P-30814.apk.1')
OEM=V/'common/stock-30814-2bed85df-oem.json'
OEM_SHA='c1d1a4cf0d3e5d89003caf926fbc2c956bdaef6780c67a14ef1822a25c4c8cc3'
RECEPTION=Path('E:/muwindown/.work/旧版公共/control/OEM-MAINLINE-RECEPTION.json')
RECEPTION_SHA='55fafe56bee69a456eefb20700a3acad26bebe7c8b87738d1c5543d6c181e9bd'
VALIDATOR_SHA='c96b2be5f4ff073fe186f193d11d41658d4816d29694ebf0c42c6e7393e61bf4'
TOOL_NAMES={'scope_source.py','target_bases.py','isolation_workspace.py','input_scope.py','package_inputs.py','package_lifecycle.py','oem_comparison.py','logging_base_inputs.py'}

def _legacy121_module(root):
    """The ninth version tool is explicit; the canonical eight remain unchanged."""
    import importlib.util
    root = plain(Path(root))
    caller = plain(Path(__file__))
    expected = checked(root, 'scripts/package_inputs_legacy121.py')
    canonical = checked(root, 'scripts/package_inputs.py')
    if caller.resolve() != canonical.resolve():
        workspace = caller.parent.parent
        require(caller == checked(workspace, 'scripts/package_inputs.py')
                and caller.read_bytes() == canonical.read_bytes(),
                'Maintained package input caller origin/bytes differ')
        receipt = parse(checked(workspace, '.isolation-receipt.json').read_bytes())
        require(receipt.get('materialized') is True and receipt.get('scopeId') in
                ('full', 'sr-sample', 'music-enhancement')
                and plain(Path(receipt['destination'])).resolve() == workspace.resolve(),
                'Version tool requires its actual materialized copy declaration')
        for name in ('package_inputs.py', 'package_inputs_legacy121.py'):
            copy_path = checked(workspace, 'scripts/' + name)
            copies = [row for row in receipt['copyFiles']
                      if row['destination'] == 'scripts/' + name]
            require(len(copies) == 1 and copies[0]['role'] == 'tool'
                    and copies[0]['sha256'] == sha(copy_path.read_bytes())
                    == sha(checked(root, 'scripts/' + name).read_bytes()),
                    'Version tool is not its exact declared canonical snapshot')
        expected = checked(workspace, 'scripts/package_inputs_legacy121.py')
    scope = parse(checked(root, 'metadata/isolation/production.scope-source.json').read_bytes())
    matches = [row for row in scope['files'] if row['root'] == 'project'
               and row['path'] == 'scripts/package_inputs_legacy121.py']
    require(len(matches) == 1 and matches[0]['role'] == 'tool' and matches[0]['action'] == 'copy'
            and matches[0]['destination'] == matches[0]['path'], 'Version tool copy binding missing')
    raw = expected.read_bytes()
    require(sha(raw) == matches[0]['sha256'], 'Maintained version tool bytes differ')
    cached = globals().get('_legacy121_loaded')
    if cached is not None and cached[0] == matches[0]['sha256']:
        require(plain(Path(cached[1].__file__)).resolve() == expected.resolve(), 'Cached version module origin differs')
        return cached[1]
    module_spec = importlib.util.spec_from_loader('_package_inputs_legacy121', loader=None)
    module = importlib.util.module_from_spec(module_spec)
    module.__file__ = str(expected)
    exec(compile(raw, str(expected), 'exec'), module.__dict__)
    require(plain(Path(module.__file__)).resolve() == expected.resolve(), 'Version module origin differs')
    globals()['_legacy121_loaded'] = (matches[0]['sha256'], module)
    return module


def load_legacy121_profile(root, slot, selection):
    return _legacy121_module(root).load_profile(root, slot, selection)


def legacy121_source_request(root, profile, target):
    return _legacy121_module(root).source_request(root, profile, target)


def legacy121_source_reader(root, profile):
    """Bind the verified helper once for a caller's explicit batch of leaves."""
    module = _legacy121_module(root)
    return lambda target: module.source_request(root, profile, target)


def prepare_legacy121_selection(root, slot, selection):
    return _legacy121_module(root).assembly_selection(root, slot, selection)


def legacy121_declaration_references(selection):
    return _legacy121_module(P).declaration_references(selection)


def sha(raw):return hashlib.sha256(raw).hexdigest()

def parse(raw):
    def unique(items):
        out={}
        for k,v in items:require(k not in out,'Duplicate package input key');out[k]=v
        return out
    return json.loads(raw,object_pairs_hook=unique)

def read_binding(roots,item):
    require(isinstance(item,dict) and set(item)=={'root','path','sha256'} and item['root'] in roots,'Exact package input binding required')
    require(isinstance(item['sha256'],str) and re.fullmatch('[0-9a-f]{64}',item['sha256']),'Invalid package input digest')
    raw=checked(Path(roots[item['root']]),item['path']).read_bytes()
    require(sha(raw)==item['sha256'],'Package input changed: '+item['path'])
    return raw

def source_role(path):return 'host' if path.startswith(('smali/','smali_classes')) and path.endswith('.smali') else 'resource'

def evidence_rows(spec,item):
    rows=[row for row in spec['files'] if row['root']==item['root'] and row['path']==item['path']]
    require(rows==[{**item,'role':'evidence','phases':['assembly'],'action':'read','destination':None}],
            'Package evidence requires exactly one assembly read')

def load_stock(spec,contract):
    if 'maintenanceSelection' in contract:
        return _legacy121_module(P).load_stock(spec, contract, P)
    require(isinstance(contract,dict) and set(contract)=={'schemaVersion','purpose','targetBase','stockApkSha256','profileId','enhancementId',
            'root','inventory','reception','validator','changes','tools','featureReport','generatedTargets','stockOriginal'},'Exact stock decoded policy fields differ')
    require(contract['schemaVersion']==1 and contract['purpose']=='package-assembly' and contract['targetBase']==OLD
            and contract['stockApkSha256']==STOCK and contract['profileId']=='music-enhancement' and contract['enhancementId']==ID,
            'Only exact old music OEM assembly supported')
    require(spec['scopeId']=='music-enhancement' and contract['root'] in spec['roots'],'Stock root/scope differs')
    stock_root=plain(Path(spec['roots'][contract['root']]))
    require(stock_root.is_absolute() and stock_root.resolve()==(V/'decoded').resolve() and stock_root.is_dir(),'Exact original decoded root required')
    roots={P.resolve(),V.resolve(),(V/'decoded').resolve(),RECEPTION.parent.resolve(),FEATURE_ROOT.resolve(),GENERATED.parent.resolve(),STOCK_APK.parent.resolve()}
    require(all(plain(Path(path)).resolve() in roots for path in spec['roots'].values()
                if Path(path).resolve()!=Path(spec['roots'].get('control','')).resolve()),'Unknown package input root')
    original=contract['stockOriginal'];require(set(original)=={'root','path','sha256'} and original['sha256']==STOCK,'Exact stock original reference required')
    require(checked(Path(spec['roots'][original['root']]),original['path']).resolve()==STOCK_APK.resolve(),
            'Original APK must be the fixed old stock; author/signature reference root stays separate')
    evidence_rows(spec,original)  # Original resolver, not this policy, hashes the APK.
    refs=[('inventory',OEM,OEM_SHA),('reception',RECEPTION,RECEPTION_SHA),('validator',V/'oem_comparison.py',VALIDATOR_SHA)]
    loaded={}
    for key,path,expected in refs:
        item=contract[key]
        require(item['sha256']==expected and checked(Path(spec['roots'][item['root']]),item['path']).resolve()==path.resolve(),
                'Stock evidence source differs: '+key)
        evidence_rows(spec,item);loaded[key]=read_binding(spec['roots'],item)
    receipt=parse(loaded['reception'])
    require(receipt.get('status')=='accepted-original-complete-first-oem-comparison-record','Original OEM producer reception missing')
    import oem_comparison
    validator_path = plain(Path(oem_comparison.__file__))
    require(validator_path.resolve() == plain(Path(__file__).with_name('oem_comparison.py')).resolve()
            and sha(validator_path.read_bytes()) == VALIDATOR_SHA,
            'Maintained typed OEM validator origin/SHA differs')
    files=oem_comparison.validate_oem_record(parse(loaded['inventory']),{})
    require(len({relative(k).casefold() for k in files})==len(files),'OEM paths collide on Windows')
    require(isinstance(contract['tools'],dict) and set(contract['tools'])==TOOL_NAMES,'Exact original-entry tool set required')
    # This source set is explicit, canonical, and consistent at selection/materialization.
    for name, item in contract['tools'].items():
        raw = read_binding(spec['roots'], item)
        source = checked(Path(spec['roots'][item['root']]), item['path'])
        actual = plain(Path(__file__).with_name(name))
        require(source.resolve() == actual.resolve() and actual.read_bytes() == raw,
                'Exact maintained provider source/bytes differ: ' + name)
        module = sys.modules.get(Path(name).stem)
        if module is not None:
            require(plain(Path(module.__file__)).resolve() == actual.resolve()
                    and Path(module.__file__).read_bytes() == raw,
                    'Loaded module origin/bytes differ: ' + name)
    return files

def change_map(spec,contract,files):
    if 'maintenanceSelection' in contract:
        return _legacy121_module(P).change_map(spec, contract, files, P)
    data=parse(read_binding(spec['roots'],contract['changes']))
    require(data.get('profileId')=='music-enhancement' and isinstance(data.get('changes'),list) and data['changes'],
            'Exact nonempty old music enhancement operations required')
    out={}
    for row in data['changes']:
        path=relative(row['path']);require(path.startswith(('target/decoded/','src/')),'Package operation outside source/decoded')
        require(path.casefold() not in out and row['action'] in ('edit','add'),'Duplicate/remove package operation refused')
        require(re.fullmatch('[0-9a-f]{64}',row.get('afterSha256','')),'Package operation after digest missing')
        if path.startswith('target/decoded/'):
            old=files.get(path[len('target/decoded/'):])
            require(row.get('beforeSha256')==old and (row['action']=='add')==(old is None),'Package operation OEM preimage differs')
        out[path.casefold()]=row
    for name,path,digest in [('featureReport',FEATURE_REPORT,FEATURE_REPORT_SHA),('generatedTargets',GENERATED,GENERATED_SHA)]:
        ref=contract[name]
        require(ref['sha256']==digest and checked(Path(spec['roots'][ref['root']]),ref['path']).resolve()==path.resolve(),
                'Only actual fixed first feature evidence supported: '+name)
        evidence_rows(spec,ref)
    report=parse(read_binding(spec['roots'],contract['featureReport']))
    generated=parse(read_binding(spec['roots'],contract['generatedTargets']))
    require(report.get('schema')=='feature-generation-report-v1' and report.get('status')=='passed','Actual feature report not passed')
    require(isinstance(generated,dict) and len(generated)==246,'Exact first feature generated family required')
    for path,digest in generated.items():
        key=relative(path).casefold();require(path.startswith('target/decoded/') and re.fullmatch('[0-9a-f]{64}',digest),'Invalid generated target map')
        require(key in out and out[key]['afterSha256']==digest,'Package must include every exact installed generated output')
    return out

def validate_stock_rows(spec,contract,files,changes,prepared):
    """Pure map checks; the original resolver/materializer alone hashes OEM payloads."""
    root=contract['root'];rows=[row for row in spec['files'] if row['root']==root]
    require(len(rows)==len(files),'Complete stock inventory provider count differs')
    seen=set();allowed=set();targets={}
    for row in spec['files']:
        if row['action']=='copy':
            key=row['destination'].casefold();require(key not in targets,'Duplicate assembled destination');targets[key]=row
    for row in rows:
        path=relative(row['path']);key=path.casefold();require(path in files and key not in seen,'Extra/missing/repeated stock path')
        seen.add(key);dest='target/decoded/'+path;op=changes.get(dest.casefold())
        require(row['sha256']==files[path] and row['role']==source_role(path) and row['phases']==['assembly'],'Stock hash/role/phase differs')
        if prepared and op:
            require(row['action']=='read' and row['destination'] is None,'Changed stock input must remain a read reference')
            after=targets.get(dest.casefold())
            require(after is not None and after['sha256']==op['afterSha256'],'Exact changed stock target missing')
        else:
            require(row['action']=='copy' and row['destination']==dest,'Stock copy must keep exact decoded suffix')
            allowed.add(path)
    require(seen=={p.casefold() for p in files},'Stock inventory coverage incomplete')
    if prepared:
        for key,row in targets.items():
            if key.startswith('target/decoded/') and row['root']!=root:
                op=changes.get(key);require(op is not None and row['sha256']==op['afterSha256'],'Unapproved decoded override/addition')
        for key,op in changes.items():
            require(key in targets and targets[key]['sha256']==op['afterSha256'],'Approved enhancement output absent')
    return allowed

def trusted_stock(spec,policy):
    c=policy['exactStockDecoded'];files=load_stock(spec,c)
    require(all(row['phases']==['assembly'] for row in spec['files']),'Package purpose is assembly-only')
    rule=policy['roots'].get(c['root'])
    require(rule is not None and rule['role']=='frozen-project' and rule['workProjectException'] is True,'Stock root privilege differs')
    changes=change_map(spec,c,files)
    allowed=validate_stock_rows(spec,c,files,changes,True)
    for name,item in c['tools'].items():
        rows=[row for row in spec['files'] if row['root']==item['root'] and row['path']==item['path']]
        require(rows==[{**item,'role':'tool','phases':['assembly'],'action':'read','destination':None}],
                'Entry tool needs one exact assembly read')
        copies=[row for row in spec['files'] if row['action']=='copy' and row['destination']=='scripts/'+name]
        require(len(copies)==1 and copies[0]['sha256']==item['sha256'] and copies[0]['role']=='tool','Exact future entry tool provider missing')
    return {c['root']:allowed}

def prepare_selection(root, target_base, slot, *, catalog_root, catalog_path, catalog_sha256):
    """The maintained selector is the only base/purpose/catalog admission entry."""
    from target_bases import prepare_selection as select
    return select(root, target_base, slot, 'package-assembly', catalog_root=catalog_root,
                  catalog_path=catalog_path, catalog_sha256=catalog_sha256)


def validate_selection(selection):
    """Received first-music adapter only; never infer a newer SR/full receipt."""
    import target_bases as b
    require(selection['targetBase'] == OLD and selection['profile'] == 'music'
            and selection['profileId'] == 'music-enhancement' and selection['enhancementId'] == ID,
            'Package semantic adapter not received for this base/profile')
    external = Path(selection['inputRoots'][selection['catalog']['root']]['path'])
    require(external.resolve() == V.resolve(), 'Exact original first-music package catalog root required')
    package = b.record(b.input_bytes(selection, selection['contracts']['packageInputs']))
    require(set(package) == {'schemaVersion','purpose','ready','targetBase','stockApkSha256','profile',
            'changesSha256','stockDecoded','featureReport','generatedTargets','buildBaseline','stockOriginal'},
            'Package purpose fields differ')
    require(type(package['schemaVersion']) is int and package['schemaVersion'] == 1
            and package['purpose'] == 'package-assembly' and package['ready'] is True
            and package['targetBase'] == OLD and package['stockApkSha256'] == STOCK
            and package['profile'] == 'music-enhancement'
            and package['changesSha256'] == selection['profileInputs']['changes']['sha256'],
            'Package exact purpose differs')
    require(package['stockDecoded']['changes'] == selection['profileInputs']['changes'],
            'Package changes policy differs')
    require(package['stockDecoded']['tools'] == selection['entryTools'],
            'Stock policy and selector must use the same eight source providers')
    require(all(package['stockDecoded'][key] == package[key]
                for key in ('featureReport','generatedTargets','stockOriginal')),
            'Package evidence bindings differ')
    for key in ('featureReport','generatedTargets','buildBaseline'):
        b.input_bytes(selection, package[key])
    selection['stockDecoded'] = package['stockDecoded']
    require(len(selection['snapshotInputs']) == 8, 'One exact snapshot per entry tool required')
    require({item['destination'] for item in selection['snapshotInputs']}
            == {'scripts/' + name for name in TOOL_NAMES}, 'Package tool destinations differ')
    for name, binding in selection['entryTools'].items():
        matches = [item for item in selection['snapshotInputs'] if item['destination'] == 'scripts/' + name]
        require(matches == [{'source': binding, 'destination': 'scripts/' + name, 'role': 'tool'}],
                'Package snapshot must use its exact admitted provider')

def validate_profile(selection,descriptor,plan,config,meta,changes,template):
    if 'maintenanceSelection' in selection:
        return _legacy121_module(P).validate_profile(selection,descriptor,plan,config,meta,changes,template)
    import target_bases as b
    # Reuse all original profile identity/config/provider checks, without turning
    # this purpose into a ready whole profile or invoking managed lifecycle.
    b.validate_profile({**selection,'purpose':'profile'},descriptor,plan,config,meta,changes,template)
    require(plan.get('reviewed') is False and plan.get('releaseReady') is False and plan.get('runtimeVerified') is False,'Package draft cannot authorize release/runtime')
    spec={**template,'roots':{name:rule['path'] for name,rule in selection['inputRoots'].items()},'scopeId':'music-enhancement'};spec.pop('rootSlots')
    files=load_stock(spec,selection['stockDecoded']);ops=change_map(spec,selection['stockDecoded'],files)
    validate_stock_rows(spec,selection['stockDecoded'],files,ops,False)
    from baseline_patch import apply
    for row in changes['changes']:
        path=relative(row['path']);providers=[r for r in template['files'] if r['action']=='copy' and r['destination']==path]
        if row['action']=='edit':
            require(len(providers)==1 and providers[0]['sha256']==row['beforeSha256'],'Package edit exact preimage missing')
            require(sha(apply(read_binding(spec['roots'],{key:providers[0][key] for key in ('root','path','sha256')}),row['patch']))==row['afterSha256'],'Package exact patch differs')
        else:
            require(not providers and row.get('beforeSha256') is None,'Package addition already exists')
            source={'root':row['source'].get('root','project'),'path':row['source']['path'],'sha256':row['source']['sha256']}
            require(sha(read_binding(spec['roots'],source))==row['afterSha256'],'Package addition source differs')
            require(any(r=={**source,'role':r['role'],'phases':['assembly'],'action':'read','destination':None} for r in template['files']),'Package addition exact assembly read absent')
    package=b.record(b.input_bytes(selection,selection['contracts']['packageInputs']))
    for key in ('featureReport','generatedTargets'):evidence_rows(spec,package[key])
    baseline=b.record(b.input_bytes(selection,package['buildBaseline']))
    require(baseline['preflight']['compatibility']==meta['compatibility'] and meta['compatibility']['stockApkSha256']==STOCK,
            'Actual old build baseline and metadata compatibility must agree')
    item=package['buildBaseline']
    providers=[r for r in template['files'] if r['action']=='copy' and r['destination']=='metadata/build-baseline.json']
    require(len(providers)==1 and all(providers[0][k]==item[k] for k in ('root','path','sha256'))
            and providers[0]['role']=='configuration' and providers[0]['phases']==['assembly'],
            'One exact old build-baseline provider required')
