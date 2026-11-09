"""Independent V215 audit. Writes only this review directory; never approves/builds/deploys."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import ast
import base64
import difflib
import hashlib
import io
import json
import os
import re
import subprocess
import sys
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.dont_write_bytecode = True
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
import release_contract as rc
from reverify_release import inventory
from snapshot_log_methods import parse_methods
from regenerate_logging import dex_types
from aep_runtime import canonical_smali
from smali_static_checks import definition, check


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def sha(path):
    return digest(Path(path).read_bytes())


def read(path):
    return json.loads(Path(path).read_bytes())


def write(name, value):
    (HERE / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def deep_delta(a, b, prefix=''):
    if type(a) != type(b):
        return [prefix]
    if isinstance(a, dict):
        return [p for key in sorted(a.keys() | b.keys()) for p in
                ([prefix + '/' + key] if key not in a or key not in b else deep_delta(a[key], b[key], prefix + '/' + key))]
    if isinstance(a, list) and len(a) == len(b):
        return [p for i, (x, y) in enumerate(zip(a, b)) for p in deep_delta(x, y, prefix + '/' + str(i))]
    return [] if a == b else [prefix]


def style(data):
    return dict(crlf=data.count(b'\r\n'), bareLf=data.count(b'\n') - data.count(b'\r\n'),
                bareCr=data.count(b'\r') - data.count(b'\r\n'))


def main():
    require(Path.cwd() == ROOT and not sys.flags.optimize, 'Wrong cwd/assertions')
    require(not (HERE / 'REVIEW.json').exists(), 'Preserve completed review')
    require(Path(sys.executable).resolve() == Path(read(ROOT / 'metadata/local-tools.json')['python']).resolve(), 'Wrong Python')
    patch = ROOT / 'patches/intro-preview-next-20261109'
    candidate = ROOT / 'patches/lyric-intro-preview-v2-20261109'
    pins = {
        'patches/intro-preview-next-20261109/production-verification.json': '4650a248da4f9d82d913de6ce53b543cbce44aa19197c915c99dc04143915bde',
        '.work/feature-generation-rpxi0xbm/report.json': '8e32cd25ff5b31a9bb7aab5f5fb23f5f42551dbc20b8416dc1d6144f6628d959',
        '.work/media-integration-check-tt_s35vr/report.json': 'b8332b500e2c6cd8c94e6e835c119682ca61e61ef5023e78887b8cc5ad019f9e',
        'patches/lyric-intro-preview-v2-20261109/review/REVIEW.json': 'd11008234ab6fdc53d80a075663483ff73d6acf68d9498df6797e2c56feb9328',
        'metadata/release-plan.json': '20f9220e50e6d5ec0b1ece075f4335d52508b9473ba756e3258f004baea97bc3',
        'patches/lyrics-next-20261109/FREEZE.json': 'ccf242a1823468337b5b1195dcf614aa3f14a783c1e4f0b5d34655d060c4bb25',
        '.work/feature-generation-apek1gt1/report.json': '53296ef18e104eaf5d0b82b27da91f8c18be0068c6b38e8c567f1029382b3ae7',
        'patches/media-next-20261108/verify_combined.py': '31cf21bf29e708bab9207813a77570ccabe6b8b53a32e406ddb15d6b41ee65aa',
        'patches/lifecycle-next-20261109/verify_combined.py': '34c39acfbed19ecf0f23dd98e7feb6fc2ca70b28c55cb52091fc18271a2eef98',
    }
    for path, expected in pins.items():
        require(sha(ROOT / path) == expected, 'Pinned input changed: ' + path)
    bound = dict(pins)

    def bind(path):
        path = Path(path)
        relative = path.relative_to(ROOT).as_posix()
        bound[relative] = sha(path)

    current = inventory()
    production = read(patch / 'production-verification.json')
    before = read(patch / 'INPUTS-BEFORE.json')
    freeze = read(ROOT / 'patches/lyrics-next-20261109/FREEZE.json')
    require(current == production['inputs'] and len(current) == 14581, 'Current production inventory differs')
    require(before == freeze['inputs'] and current.keys() == before.keys(), 'Not exact frozen V214 baseline')
    delta = {p: dict(beforeSha256=before[p], afterSha256=current[p]) for p in current if current[p] != before[p]}
    names = {'ExternalLyrics', 'LyricHost', 'SmallLyricView'}
    java_paths = {'target/java/com/hozonauto/netahome/dockcard/media/' + n + '.java' for n in names}
    smali_paths = {'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/' + n + '.smali'
                   for n in names | {'LyricHost$Rebind'}}
    require(set(delta) == java_paths | smali_paths | {'metadata/aep.json', 'metadata/release-plan.json'}, 'Unexpected9-file scope')
    require(delta == production['changedProductionFiles'] and production['preservedInputs'] == 14572, 'Production delta receipt differs')
    require(production['status'] == 'passed' and production['revision'] == 'V2.0.15', 'Wrong production revision')
    require(all(production[k] is False for k in ['runtimeVerified', 'fullBuildStarted', 'reviewedReleaseApproved', 'unitTestsRun']), 'Receipt boundary differs')
    for path in patch.iterdir():
        if path.is_file():
            bind(path)
    source_review = read(candidate / 'review/REVIEW.json')
    require(source_review['status'] == 'passed' and source_review['standards']['findingCount'] == source_review['spec']['findingCount'] == 0, 'Open source findings')
    require(production['sourceReview'] == dict(path=(candidate / 'review/REVIEW.json').relative_to(ROOT).as_posix(), sha256=sha(candidate / 'review/REVIEW.json')), 'Unbound source review')
    seal = read(candidate / 'OUTPUT-SHA256.json')
    require(len(seal['files']) == 57, 'Candidate seal size differs')
    for relative, expected in seal['files'].items():
        require(sha(candidate / relative) == expected, 'Candidate seal changed: ' + relative)
        bind(candidate / relative)
    bind(candidate / 'OUTPUT-SHA256.json')
    review_seal = read(candidate / 'review/SHA256.json')
    for row in review_seal['files']:
        path = candidate / 'review' / row['path']
        require(sha(path) == row['sha256'] and path.stat().st_size == row['size'], 'Candidate review seal changed')
        bind(path)
    bind(candidate / 'review/SHA256.json')
    source_equality = []
    for path in sorted(java_paths):
        suffix = Path(path).relative_to('target/java')
        old = patch / 'before' / path
        reviewed = candidate / 'java' / suffix
        actual = ROOT / path
        require(sha(old) == before[path], 'Wrong Java preimage')
        require(actual.read_bytes().replace(b'\r\n', b'\n') == reviewed.read_bytes().replace(b'\r\n', b'\n'), 'Not sealed reviewed source')
        a, b = style(old.read_bytes()), style(actual.read_bytes())
        require((a['crlf'] > 0) == (b['crlf'] > 0) and (a['bareLf'] > 0) == (b['bareLf'] > 0) and b['bareCr'] == 0, 'Newline drift')
        source_equality.append(dict(path=path, candidate=reviewed.relative_to(ROOT).as_posix(), normalizedEqual=True, beforeNewlines=a, afterNewlines=b))
        bind(old)
    write('SOURCE-EQUALITY.json', source_equality)

    _, plan, previous = rc.load_plan(ready=False)
    require(not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.15', 'Approval changed')
    rc.verify_versions(plan, read(ROOT / 'metadata/aep.json'))
    cumulative = rc.check_changes(plan, previous)
    protected, overlays = rc.check_historical_hosts(plan)
    f = rc.check_feature_generation(plan)
    require(len(cumulative) == 122 and len(f['generated']) == len(f['classInputs']) == len(f['dexClasses']) == 94, 'Contract/class count differs')
    require(len(f['sources']) == 28 and len(f['compileOnlyStubs']) == 4 and len(f['hostContracts']) == 4 and len(f['preservedHostClasses']) == 58, 'Generation scope differs')
    require(f['installed'] and production['featureGeneration'] == plan['featureGeneration'], 'Generation binding differs')
    work = ROOT / f['work']
    for row in f['classInputs']:
        require(sha(work / row['path']) == row['sha256'], 'Compiled class changed')
        bind(work / row['path'])
    for row in f['sources']:
        copy = work / 'src' / row['path'][len('target/java/'):]
        require(sha(copy) == row['sha256'], 'Compiled source copy differs')
        bind(copy)
    for row in f['dex']:
        require(sha(ROOT / row['path']) == row['sha256'] and dex_types(ROOT / row['path'])[0] == set(f['dexClasses']) == set(row['classes']), 'Generated DEX differs')
        bind(ROOT / row['path'])
    for group in ['sources', 'compileOnlyStubs', 'hostContracts', 'generated', 'preservedHostClasses']:
        for row in f[group]:
            bind(ROOT / row['path'])
            if 'generatedPath' in row:
                bind(ROOT / row['generatedPath'])
    for path in f['generatorScripts']:
        bind(ROOT / path)
    bind(ROOT / f['configuration']['path'])
    bind(ROOT / f['driver']['path'])
    for path in protected:
        bind(Path(path))

    support = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
    sys.path.insert(0, str(support))
    from platform_abi import contract
    (HERE / 'platform_abi.snapshot.py').write_bytes((support / 'platform_abi.py').read_bytes())
    definitions = {}
    for directory in (ROOT / 'target/decoded').glob('smali*'):
        for path in directory.rglob('*.smali'):
            item = definition(path.read_bytes())
            require(item['owner'] not in definitions, 'Duplicate class')
            definitions[item['owner']] = item
    with zipfile.ZipFile(f['tools']['android']['path']) as sdk:
        for name in sdk.namelist():
            if name.endswith('.class'):
                item = contract(sdk.read(name))
                definitions.setdefault(item['owner'], item)
    inherited = []

    def resolve(owner, member, seen):
        if not owner or owner in seen or owner not in definitions:
            return None
        seen.add(owner)
        item = definitions[owner]
        if member in item['methods']:
            require(' public ' in item['methods'][member]['declaration'], 'Inherited method visibility')
            return owner
        found = resolve(item['super'], member, seen)
        if found:
            return found
        for interface in item['interfaces']:
            found = resolve(interface, member, seen)
            if found:
                return found
        return None

    for row in f['staticChecks']['unresolvedInheritedMembers']:
        owner = resolve(row['target'], row['member'], set())
        require(owner is not None, 'Unresolved generation-only advisory')
        inherited.append(dict(row, resolvedOwner=owner))
    require(len(inherited) == 73, 'Generation advisory count differs')
    write('SDK-INHERITED-RESOLUTION.json', dict(generationOnlyAdvisories=73, unresolvedAfterIndependentResolution=0, members=inherited, sdkSha256=f['tools']['android']['sha256']))
    cpath = ROOT / production['combinedVerification']['report']
    c = read(cpath)
    require(sha(cpath) == production['combinedVerification']['sha256'], 'Combined report binding differs')
    require(c['status'] == 'passed' and c['checkedClasses'] == len(c['inputs']) == 104, 'Combined scope differs')
    require(c['featureReport'] == plan['featureGeneration']['report'] and c['featureReportSha256'] == plan['featureGeneration']['sha256'], 'Combined generation differs')
    require(not c['staticChecks']['errors'] and not c['staticChecks']['unresolvedInheritedMembers'], 'Combined reported failure')
    require(not c['runtimeVerified'] and not c['unitTestsRun'] and not c['productionWrites'], 'Combined boundary differs')
    require(len(f['commands']) == 9 and len(c['commands']) == 2 and all(r['exitCode'] == 0 for r in f['commands'] + c['commands']), 'Command receipt differs')
    require(read(patch / 'verification.json') == dict(status='passed', report=production['combinedVerification']['report'], sha256=sha(cpath)), 'Exclusive pointer differs')
    owner_set = set()
    for path, expected in c['inputs'].items():
        require(sha(ROOT / path) == expected, 'Combined production input differs')
        owner = parse_methods((ROOT / path).read_bytes())[0]
        owner_set.add(owner)
        copy = cpath.parent / 'smali' / (owner[1:-1] + '.smali')
        require(sha(copy) == expected, 'Assembly copy differs')
        bind(copy)
    assembled = cpath.parent / 'combined.dex'
    require(sha(assembled) == c['assembledDexSha256'] == 'd381974292b9eb55567aee99e4368aad7651df82340f57ba44b16af4a873b08e', 'Assembled DEX differs')
    require(dex_types(assembled)[0] == owner_set, 'Combined DEX class set differs')
    bind(assembled)
    full_static = check(definitions, {owner: None for owner in owner_set})
    write('INDEPENDENT-COMPLETE-HOST-STATIC.json', full_static)
    require(not full_static['errors'] and not full_static['unresolvedInheritedMembers'], 'Independent full host/SDK check failed')
    # The recorded combined check selects touched host methods, not every method
    # in those host classes. Reconstruct that exact scope separately, while the
    # complete-host check above remains an additional independent check.
    selected = {row['class']: None for row in f['generated']}
    logging = read(ROOT / 'metadata/logging-generation-dependencies.json')
    for row in logging['generated_smali']:
        selected[definition((ROOT / row['path']).read_bytes())['owner']] = None
    integration_path = ROOT / 'patches/media-next-20261108/NETEASE-INTEGRATION.json'
    bind(integration_path)
    for host in read(integration_path)['hostMethods']:
        owner = definition((ROOT / 'target/decoded' / host['path']).read_bytes())['owner']
        selected.setdefault(owner, set()).update(row['method'] for row in host['methods'])
    lifecycle = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/broadcast-ui/receiver-lifecycle-20261109'
    lifecycle_check = read(lifecycle / 'CHECK.json')
    (HERE / 'lifecycle-check.snapshot.json').write_bytes((lifecycle / 'CHECK.json').read_bytes())
    for host in lifecycle_check['hosts']:
        owner = definition((ROOT / 'target/decoded' / host['path']).read_bytes())['owner']
        require(sha(ROOT / 'target/decoded' / host['path']) == host['candidateSha256'], 'Lifecycle host differs')
        selected.setdefault(owner, set()).update(host['changedMethods'])
    sound = 'Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;'
    selected.setdefault(sound, set()).update({'showIconView(ZZZ)V', 'showCurIcon(I)V', 'getNextSourceName(I)Ljava/lang/String;', 'setHasNetEaseSource(Z)V', 'initSoundIconView()V', 'initSoundIconPics()V', 'soundItemSelect(I)V'})
    require(set(selected) == owner_set, 'Reconstructed combined selection differs')
    static = check(definitions, selected)
    write('INDEPENDENT-SDK-HOST-STATIC.json', static)
    require(not static['errors'] and not static['unresolvedInheritedMembers'], 'Independent selected host/SDK check failed')
    require(static['counts'] == c['staticChecks']['counts'], 'Independent exact scope counts differ')

    normalizer = rc.load_normalizer(read(ROOT / 'metadata/build-baseline.json'), canonical_smali)
    node = next(n for n in ast.parse((ROOT / 'scripts/verify_release.py').read_bytes()).body if isinstance(n, ast.FunctionDef) and n.name == 'canonical_class')
    namespace = dict(re=re, parse_methods=parse_methods, outside_methods=rc.outside_methods)
    exec(compile(ast.Module(body=[node], type_ignores=[]), 'independent-v215-canonical', 'exec'), namespace)
    canonical = namespace['canonical_class']
    old_generation = read(ROOT / '.work/feature-generation-apek1gt1/report.json')
    old_rows = {r['class']: r for r in old_generation['generated']}
    comparisons, semantic, diffs = [], [], []
    for row in f['generated']:
        path = row['path']
        old = ROOT / old_rows[row['class']]['generatedPath']
        require(sha(old) == before[path] == old_rows[row['class']]['sha256'], 'V214 smali preimage differs')
        bind(old)
        a = canonical(old.read_bytes(), normalizer, canonical_smali)
        b = canonical((ROOT / path).read_bytes(), normalizer, canonical_smali)
        require(a[0] == b[0] == row['class'], 'Owner changed')
        methods = sorted(k for k in a[2].keys() | b[2].keys() if a[2].get(k) != b[2].get(k))
        fields = sorted(k for k in a[1][1].keys() | b[1][1].keys() if a[1][1].get(k) != b[1][1].get(k))
        require(a[1][0] == b[1][0], 'Class declaration/annotation changed')
        require(not fields or (Path(path).stem == 'SmallLyricView' and fields == ['statusPreview:Ljava/lang/String;'] and 'statusPreview:Ljava/lang/String;' not in a[1][1]), 'Unauthorized field change')
        result = dict(path=path, owner=row['class'], rawChanged=path in delta, changedFields=fields, changedMethods=methods)
        comparisons.append(result)
        if methods or fields:
            require(Path(path).stem in names, 'Unauthorized semantic family')
            semantic.append(result)
            for signature in methods:
                diffs.extend(difflib.unified_diff(a[2].get(signature, '').splitlines(True), b[2].get(signature, '').splitlines(True), fromfile=row['class'] + ' BEFORE ' + signature, tofile=row['class'] + ' AFTER ' + signature))
                diffs.append('\n')
    require(len(semantic) == 3 and len(comparisons) - len(semantic) == 91, 'Unexpected semantic class count')
    write('SMALI-COMPARISON.json', dict(baselineRevision='V2.0.14', classes=comparisons, semanticChanges=semantic, semanticChanged=3, semanticallyUnchanged=91))
    (HERE / 'NORMALIZED-METHOD-DELTA.diff').write_text(''.join(diffs), encoding='utf-8')

    readback = HERE / 'combined-readback'
    readback.mkdir(exist_ok=False)
    command = [f['tools']['java']['path'], '-cp', os.pathsep.join([f['tools']['apktool']['path'], str(work / 'driver')]), 'RuntimeDex', str(assembled), str(readback)]
    env = os.environ.copy()
    for key in ['JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH']:
        env.pop(key, None)
    result = subprocess.run(command, cwd=ROOT, env=env, capture_output=True, timeout=120, creationflags=subprocess.CREATE_NO_WINDOW)
    (HERE / 'readback.stdout.txt').write_bytes(result.stdout)
    (HERE / 'readback.stderr.txt').write_bytes(result.stderr)
    require(result.returncode == 0, 'Independent DEX readback failed')
    for path in c['inputs']:
        owner = parse_methods((ROOT / path).read_bytes())[0]
        actual = readback / (owner[1:-1] + '.smali')
        require(canonical((ROOT / path).read_bytes(), normalizer, canonical_smali) == canonical(actual.read_bytes(), normalizer, canonical_smali), 'Combined DEX/source semantic mismatch')
    require(len(list(readback.rglob('*.smali'))) == 104, 'Readback count differs')
    write('DEX-READBACK.json', dict(status='passed', classes=104, fieldsAndMethodsCanonicalEqual=True, argv=command, exitCode=0, dexSha256=sha(assembled)))

    requests = [freeze['sourceCommit'] + ':HozonMultiWindow-app-enhance/metadata/aep.json']
    result = subprocess.run(['git', 'cat-file', '--batch'], input=('\n'.join(requests) + '\n').encode(), cwd=ROOT, capture_output=True, check=True)
    stream = io.BytesIO(result.stdout)
    header = stream.readline().decode().split()
    require(len(header) == 3 and header[1] == 'blob', 'V214 metadata blob absent')
    old_meta_bytes = stream.read(int(header[2]))
    require(digest(old_meta_bytes) == before['metadata/aep.json'], 'V214 metadata preimage differs')
    old_meta, meta = json.loads(old_meta_bytes), read(ROOT / 'metadata/aep.json')
    require(dict(meta, description=old_meta['description']) == old_meta, 'Metadata identity/compatibility changed')
    require(meta['enhancementId'] == meta['package'] == 'com.hozonauto.multiwindow' and meta['activationMode'] == 'vin', 'Stable identity differs')
    old_plan = read(patch / 'release-plan-before.json')
    require(digest((patch / 'release-plan-before.json').read_bytes()) == before['metadata/release-plan.json'], 'V214 plan bytes differ')
    for key in ['previousRecord', 'target', 'activationMode', 'productVersion', 'loggingGeneration', 'allowedArchiveChanges']:
        require(plan[key] == old_plan[key], 'Release continuity differs: ' + key)
    require([r['path'] for r in plan['allowedChanges']] == [r['path'] for r in old_plan['allowedChanges']], 'Cumulative allowlist scope/order differs')
    write('METADATA-DELTA.json', dict(aepChangedFields=deep_delta(old_meta, meta), releasePlanChangedFields=deep_delta(old_plan, plan), reviewed=False, revision='V2.0.15'))
    pre = read(ROOT / 'metadata/build-baseline.json')['preflight']
    require(sha(ROOT / '.local/app-enhance-signing.keystore') == pre['keystoreSha256'] == '92b0c32d5056158aac7350dfbf3cc47c06948f83435411e358290f8a8dcc51c7', 'Keystore continuity differs')
    require(pre['certificateSha256'] == '30bf79743710d8e97bd6837b789cfa0cd8fe8048e37a3ef9fde6ed0275ccdb0f', 'Certificate differs')
    require(sha(ROOT / '.local/aep/author-profile.json') == '2cba9f5fb32ab6a9e59af805ff99bcff74472033f5dc507ed67af6cc9974383b', 'Author profile differs')
    pem = (ROOT / '.local/aep/author-public.pem').read_text(encoding='ascii')
    fingerprint = digest(base64.b64decode(''.join(s for s in pem.splitlines() if not s.startswith('---'))))
    require(fingerprint == '8c553b9f000d535826d398c326dc26ca2b9488ae90a0d0d28d01ce608381efe2', 'Author key differs')
    native = []
    with zipfile.ZipFile(ROOT / 'input/original.apk') as archive:
        for name in archive.namelist():
            if name.startswith('lib/') and name.endswith('.so'):
                expected = digest(archive.read(name))
                require(sha(ROOT / 'target/decoded' / name) == expected, 'Original native SO differs')
                native.append(dict(path=name, sha256=expected))
    require(len(native) == 9, 'Native count differs')
    write('IDENTITY-CONTINUITY.json', dict(package=meta['package'], enhancementId=meta['enhancementId'], target=plan['target'], productVersion=plan['productVersion'], activationMode='vin', authorPublicKeyFingerprint=fingerprint, certificateSha256=pre['certificateSha256'], authorProfileSha256=sha(ROOT / '.local/aep/author-profile.json'), keystoreHashMatchesBaseline=True, nativeOriginals=native, manifestAndRuntimeUnchangedSinceV214=True, runtimeActivationVerified=False))

    operation = dict(reviewProductionWrites=False, reviewApprovalWrites=False, fullBuildRun=False, generationRun=False, combinedWrapperRun=False, unitTestsRun=False,
        previousDeviceCommands=['adb version', 'adb devices', 'adb get-state'], previousDeviceMutation=False,
        previousUnexecutedScript='.work/car1-v214-install-20261109T153356676/deploy_car1.py',
        previousScriptExecuted=False, previousScriptOutsideOriginalReviewWriteBoundary=True,
        clarification='The initial deployment preparation was outside this delegated review scope. Mainline confirms in its current message that two stop-deployment messages were sent; the preparation branch stopped. The script was never executed. Only three read-only ADB commands ran; no push/import/install/restart or device writes occurred.',
        mainlineCorrectionEvidence=dict(source='Mainline message received in this review turn', toolOutputIds=['fco_01a1bf3a-927b-7002-8bd6-c8120d409778', 'fco_01a1bf3b-dfb3-7c03-af2c-c48e97b63929']),
        candidateVerification='Separate source-bar candidate compiled in old review/integration/source-bar-20261109; not production or V215 scope.')
    incident_script = ROOT / operation['previousUnexecutedScript']
    if incident_script.is_file():
        operation['previousScriptSha256'] = sha(incident_script)
        bind(incident_script)
    write('OPERATIONS.json', operation)
    require(inventory() == current, 'Production changed during review')
    for path, expected in bound.items():
        require(sha(ROOT / path) == expected, 'Evidence drift: ' + path)
    for row in f['tools'].values():
        require(sha(row['path']) == row['sha256'], 'Toolchain drift')
    write('EVIDENCE-CHECKS.json', dict(status='passed', at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'), productionInputCount=14581, changedProductionInputs=9, preserved=14572, semanticChangedClasses=3, semanticallyUnchangedClasses=91,
        cumulativeAllowedPaths=len(cumulative), historicalOverlays=overlays, generationSources=28, generatedClasses=94, generationCommands=9, combinedCommands=2,
        generationAdvisoriesIndependentlyResolved=73, independentCombinedCounts=static['counts'], independentCombinedErrors=0, independentCombinedUnresolved=0,
        combinedDexReadbackClasses=104, completeFieldsCanonicalized=True, approved=False, productionChanged=False, boundInputs=bound,
        inputSetSha256=digest(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()), tools=f['tools']))
    print(json.dumps(dict(status='passed-evidence-checks', changedInputs=9, preserved=14572, semanticChanged=3, semanticUnchanged=91, inheritedResolved=73, classes=104, errors=0, unresolved=0, boundInputs=len(bound))))


if __name__ == '__main__':
    main()
