"""Read-only V214 integration audit; all audit output stays beside this file."""
from pathlib import Path
from datetime import datetime
import ast
import base64
import hashlib
import io
import json
import re
import subprocess
import sys
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
BASE = '4515468f068df20adc292c4078b2b1b61c0e9f07'
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
sys.path.insert(0, str(ROOT / '.tools/app-enhance/scripts'))
import release_contract as rc
from snapshot_log_methods import parse_methods
from aep_runtime import canonical_smali
from regenerate_logging import dex_types


def require(ok, detail):
    if not ok:
        raise ValueError(detail)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def sha(path):
    return digest(Path(path).read_bytes())


def read(relative):
    return json.loads((ROOT / relative).read_bytes())


def write(name, value):
    (HERE / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def inventory():
    result = {}
    decoded = ROOT / 'target/decoded'
    for p in sorted(decoded.rglob('*')):
        rel = p.relative_to(decoded)
        if p.is_file() and not any(x in {'build', 'dist', '__pycache__'} for x in rel.parts):
            result['target/decoded/' + rel.as_posix()] = sha(p)
    for directory, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        for p in sorted((ROOT / directory).rglob(pattern)):
            result[p.relative_to(ROOT).as_posix()] = sha(p)
    return dict(sorted(result.items()))


def git_blobs(paths):
    requests = [BASE + ':HozonMultiWindow-app-enhance/' + path for path in paths]
    p = subprocess.run(['git', 'cat-file', '--batch'], input=('\n'.join(requests) + '\n').encode(),
                       cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=True)
    stream = io.BytesIO(p.stdout)
    result = {}
    for path in paths:
        header = stream.readline().decode().strip().split()
        require(len(header) == 3 and header[1] == 'blob', 'Missing baseline blob: ' + path)
        data = stream.read(int(header[2]))
        require(stream.read(1) == b'\n', 'Invalid batch framing')
        result[path] = data
    require(not stream.read(), 'Unexpected batch output')
    return result


def newline_style(data):
    return {'crlf': data.count(b'\r\n'), 'bareLf': data.count(b'\n') - data.count(b'\r\n'),
            'bareCr': data.count(b'\r') - data.count(b'\r\n')}


def lf(data):
    return data.replace(b'\r\n', b'\n')


def deep_delta(a, b, prefix=''):
    if type(a) != type(b):
        return [prefix]
    if isinstance(a, dict):
        return [p for key in sorted(a.keys() | b.keys()) for p in
                ([prefix + '/' + key] if key not in a or key not in b else deep_delta(a[key], b[key], prefix + '/' + key))]
    if isinstance(a, list) and len(a) == len(b):
        return [p for i, (x, y) in enumerate(zip(a, b)) for p in deep_delta(x, y, prefix + '/' + str(i))]
    return [] if a == b else [prefix]


def main():
    require(Path.cwd() == ROOT and not sys.flags.optimize, 'Wrong cwd or disabled assertions')
    config = read('metadata/local-tools.json')
    require(Path(sys.executable).resolve() == Path(config['python']).resolve(), 'Wrong Python')
    patch = 'patches/lyrics-next-20261109/'
    review = 'patches/car1-v213-observation-20261109/intro-candidate-review/'
    pins = {
        review + 'REVIEW.json': '2b7f526d84084619b81a601c8017e1953b001f171729b8804372562aaec6cce4',
        review + 'SHA256.json': '69edbdaed6a9690f48faf865d3fc675d69c5f877bfc2158ceeaa5ea0ef833277',
        '.work/feature-generation-apek1gt1/report.json': '53296ef18e104eaf5d0b82b27da91f8c18be0068c6b38e8c567f1029382b3ae7',
        '.work/media-integration-check-upsfyrqn/report.json': 'e12e02dd9f170ced1a268c02514e547c82537bdf0cd8460fc430f5c000c77606',
        'patches/verify-fields-v213-20261109/FREEZE.json': '26cee56849f720de7026889f1f1ad12d88e6330a878906cc99e38056ad662b26',
        'patches/media-next-20261108/verify_combined.py': '31cf21bf29e708bab9207813a77570ccabe6b8b53a32e406ddb15d6b41ee65aa',
        'patches/lifecycle-next-20261109/verify_combined.py': '34c39acfbed19ecf0f23dd98e7feb6fc2ca70b28c55cb52091fc18271a2eef98',
    }
    for path, expected in pins.items():
        require(sha(ROOT / path) == expected, 'Pinned input changed: ' + path)
    bound = dict(pins)
    for path in [patch + x for x in ['production-verification.json', 'INPUTS-BEFORE.json', 'verification.json',
                                    'GENERATION-SEMANTIC-DELTA.json', 'verify_combined.py', 'finalize.py',
                                    'historical-pointer-overwrite-incident.json', 'RECEPTION.json']]:
        bound[path] = sha(ROOT / path)
    checks = []
    production = read(patch + 'production-verification.json')
    before = read(patch + 'INPUTS-BEFORE.json')
    current = inventory()
    require(len(current) == 14581 and current == production['inputs'], 'Current inventory differs')
    require(before == read('patches/verify-fields-v213-20261109/FREEZE.json')['inputs'], 'Not exact V213 freeze')
    require(current.keys() == before.keys(), 'Added or deleted production input')
    delta = {p: {'beforeSha256': before[p], 'afterSha256': current[p]} for p in current if before[p] != current[p]}
    require(len(delta) == 17 and delta == production['changedProductionFiles'], 'Exact17 mismatch')
    require(production['preservedInputs'] == 14564 and production['revision'] == 'V2.0.14', 'Wrong production receipt')
    require(production['status'] == 'passed' and not production['runtimeVerified'] and
            not production['fullBuildStarted'] and not production['reviewedReleaseApproved'] and
            not production['unitTestsRun'], 'Wrong verification boundary')
    checks.append({'check': 'production inventory against V213 frozen inventory', 'inputs': len(current),
                   'changed': len(delta), 'unchanged': 14564, 'additions': 0, 'deletions': 0, 'passed': True})

    for directory, seal in [(review, 'SHA256.json'),
                            ('patches/lyric-intro-status-20261109/', 'OUTPUT-SHA256.json'),
                            ('patches/lyric-failure-reasons-20261109/', 'OUTPUT-SHA256.json')]:
        seal_data = read(directory + seal)
        for row in seal_data['files']:
            path = directory + row['path']
            require(sha(ROOT / path) == row['sha256'] and (ROOT / path).stat().st_size == row['size'], 'Seal changed: ' + path)
            bound[path] = row['sha256']
        bound[directory + seal] = sha(ROOT / directory / seal)
        checks.append({'check': 'sealed evidence ' + directory, 'files': len(seal_data['files']), 'passed': True})
    require(production['sourceReview'] == {'path': review + 'REVIEW.json', 'sha256': pins[review + 'REVIEW.json']}, 'Source review unbound')
    candidates = {}
    java_details = []
    names = ['LyricHost', 'HistoricalLyricsClient', 'HistoricalLyricProvider', 'ExternalLyrics']
    for name in names:
        family = 'lyric-intro-status-20261109' if name == 'LyricHost' else 'lyric-failure-reasons-20261109'
        suffix = 'com/hozonauto/netahome/dockcard/media/' + name + '.java'
        candidate = 'patches/' + family + '/java/' + suffix
        production_path = 'target/java/' + suffix
        sealed_path = review + 'inputs/' + family + '/' + suffix
        baseline_path = review + 'baseline/' + suffix
        require(lf((ROOT / candidate).read_bytes()) == lf((ROOT / sealed_path).read_bytes()) ==
                lf((ROOT / production_path).read_bytes()), 'Candidate/source mismatch: ' + name)
        old_bytes = (ROOT / baseline_path).read_bytes()
        require(digest(lf(old_bytes)) == digest(lf(git_blobs([production_path])[production_path])), 'Wrong source baseline')
        old_style, new_style = newline_style(old_bytes), newline_style((ROOT / production_path).read_bytes())
        # LyricHost's review baseline was a normalized LF copy; use original Git/current-input baseline for style.
        original_bytes = git_blobs([production_path])[production_path]
        require(digest(original_bytes) == before[production_path], 'Source baseline bytes differ from inventory')
        old_style = newline_style(original_bytes)
        require((old_style['crlf'] > 0) == (new_style['crlf'] > 0) and
                (old_style['bareLf'] > 0) == (new_style['bareLf'] > 0) and new_style['bareCr'] == 0, 'Source newline style drift')
        java_details.append({'name': name, 'path': production_path, 'candidate': candidate,
                             'productionSha256': current[production_path], 'candidateSha256': sha(ROOT / candidate),
                             'normalizedEqual': True, 'baselineNewlines': old_style, 'productionNewlines': new_style})
        candidates[name] = production_path
    expected_smali = {'ExternalLyrics$Request$1', 'ExternalLyrics$Request', 'ExternalLyrics',
                      'HistoricalLyricProvider$Cached', 'HistoricalLyricProvider$Run$2$1',
                      'HistoricalLyricProvider$Run$2', 'HistoricalLyricProvider$Run', 'HistoricalLyricProvider',
                      'HistoricalLyricsClient', 'LyricHost$Rebind', 'LyricHost'}
    expected17 = set(candidates.values()) | {'metadata/aep.json', 'metadata/release-plan.json'} | {
        'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/' + n + '.smali' for n in expected_smali}
    require(set(delta) == expected17, 'Changed path set exceeds authorized four-source families')
    write('SOURCE-EQUALITY.json', java_details)
    checks.append({'check': 'four production Java equal sealed candidates after newline normalization; original styles retained', 'passed': True})

    _, plan, previous = rc.load_plan(ready=False)
    require(plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.14', 'Approval state changed')
    rc.verify_versions(plan, read('metadata/aep.json'))
    cumulative = rc.check_changes(plan, previous)
    protected, overlays = rc.check_historical_hosts(plan)
    generated = rc.check_feature_generation(plan)
    require(len(cumulative) == 122, 'Cumulative contract changed')
    checks.append({'check': 'read-only release contract: versions, exact cumulative allowlist, historical hosts, feature generation',
                   'cumulativeChanges': len(cumulative), 'historicalOverlays': overlays, 'protectedHistoricalFiles': len(protected), 'passed': True})
    f = generated
    require(production['featureGeneration'] == plan['featureGeneration'], 'Generation binding differs')
    require(len(f['generated']) == len(f['classInputs']) == len(f['dexClasses']) == 94 and f['installed'], 'Wrong generation size')
    # The generation-only pass has no Android ancestor contracts. Resolve every
    # advisory against the pinned real SDK independently; combined pass below
    # still strictly requires zero unresolved members.
    support = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
    sys.path.insert(0, str(support))
    from platform_abi import contract
    from smali_static_checks import definition
    abi_reader = (support / 'platform_abi.py').read_bytes()
    (HERE / 'platform_abi.snapshot.py').write_bytes(abi_reader)
    sdk_classes = {}
    generated_definitions = {r['class']: definition((ROOT / r['path']).read_bytes()) for r in f['generated']}
    inherited = []
    with zipfile.ZipFile(f['tools']['android']['path']) as sdk:
        def resolve(owner, member, visited):
            if not owner or owner in visited:
                return None
            visited.add(owner)
            if owner in generated_definitions:
                item = generated_definitions[owner]
            else:
                if owner not in sdk_classes:
                    sdk_classes[owner] = contract(sdk.read(owner[1:-1] + '.class'))
                item = sdk_classes[owner]
            if member in item['methods']:
                require(' public ' in item['methods'][member]['declaration'], 'Inherited method is not public')
                return owner
            found = resolve(item['super'], member, visited)
            if found:
                return found
            for interface in item['interfaces']:
                found = resolve(interface, member, visited)
                if found:
                    return found
            return None
        for item in f['staticChecks']['unresolvedInheritedMembers']:
            owner = resolve(item['target'], item['member'], set())
            require(owner is not None, 'SDK inherited method unresolved: ' + item['member'])
            inherited.append(dict(item, resolvedOwner=owner))
    write('SDK-INHERITED-RESOLUTION.json', {'generationOnlyAdvisories': len(inherited), 'unresolvedAfterIndependentSdkResolution': 0,
                                         'sdkSha256': f['tools']['android']['sha256'], 'members': inherited,
                                         'platformAbiReaderSha256': digest(abi_reader)})
    work = ROOT / f['work']
    for row in f['classInputs']:
        require(sha(work / row['path']) == row['sha256'], 'Compiled class changed: ' + row['path'])
        bound[(work / row['path']).relative_to(ROOT).as_posix()] = row['sha256']
    for row in f['sources']:
        copy = work / 'src' / row['path'][len('target/java/'):]
        require(sha(copy) == row['sha256'], 'Generation source copy differs: ' + row['path'])
        bound[copy.relative_to(ROOT).as_posix()] = row['sha256']
    for row in f['dex']:
        require(sha(ROOT / row['path']) == row['sha256'], 'Generated DEX changed')
        owners, _ = dex_types(ROOT / row['path'])
        require(owners == set(row['classes']) == set(f['dexClasses']), 'Generated DEX class set differs')
        bound[row['path']] = row['sha256']
    for group in ['sources', 'compileOnlyStubs', 'hostContracts', 'generated', 'preservedHostClasses']:
        for row in f[group]:
            bound[row['path']] = row['sha256']
            if 'generatedPath' in row:
                bound[row['generatedPath']] = row['sha256']
    bound.update(f['generatorScripts'])
    bound[f['configuration']['path']] = f['configuration']['sha256']
    bound[f['driver']['path']] = f['driver']['sha256']
    tools = {k: {'path': v['path'], 'sha256': v['sha256']} for k, v in f['tools'].items()}
    checks.append({'check': '94 generated smali, class files, copied source files, DEX inventory and pinned toolchain',
                   'sources': len(f['sources']), 'compileOnlyStubs': len(f['compileOnlyStubs']),
                   'hostContracts': len(f['hostContracts']), 'preservedHosts': len(f['preservedHostClasses']),
                   'commands': len(f['commands']), 'tools': len(tools), 'passed': True})

    combined_record = production['combinedVerification']
    require(sha(ROOT / combined_record['report']) == combined_record['sha256'] == pins[combined_record['report']], 'Combined report changed')
    c = read(combined_record['report'])
    require(c['status'] == 'passed' and c['checkedClasses'] == len(c['inputs']) == 104 and
            c['featureReport'] == plan['featureGeneration']['report'] and c['featureReportSha256'] == plan['featureGeneration']['sha256'], 'Combined binding differs')
    require(not c['staticChecks']['errors'] and not c['staticChecks']['unresolvedInheritedMembers'], 'Combined ABI failure')
    require(all(row['exitCode'] == 0 for row in c['commands'] + f['commands']), 'Recorded command failure')
    require(not c['runtimeVerified'] and not c['unitTestsRun'] and not c['productionWrites'], 'Combined boundary differs')
    cwork = (ROOT / combined_record['report']).parent
    owner_set = set()
    for path, expected in c['inputs'].items():
        require(sha(ROOT / path) == expected, 'Combined input changed: ' + path)
        owner, _ = parse_methods((ROOT / path).read_bytes())
        owner_set.add(owner)
        copy = cwork / 'smali' / (owner[1:-1] + '.smali')
        require(sha(copy) == expected, 'Assembled input copy differs: ' + path)
        bound[path] = expected
        bound[copy.relative_to(ROOT).as_posix()] = expected
    assembled = cwork / 'combined.dex'
    require(sha(assembled) == c['assembledDexSha256'], 'Combined DEX digest differs')
    require(dex_types(assembled)[0] == owner_set, 'Combined DEX owner set differs')
    bound[assembled.relative_to(ROOT).as_posix()] = c['assembledDexSha256']
    pointer = read(patch + 'verification.json')
    require(pointer == {'status': 'passed', 'report': combined_record['report'], 'sha256': combined_record['sha256']}, 'Wrong exclusive pointer')
    checks.append({'check': 'combined report, exact104 watched inputs and assembly copies/DEX readback',
                   'counts': c['staticChecks']['counts'], 'checkedClasses': 104, 'commands': len(c['commands']), 'passed': True})

    normalizer = rc.load_normalizer(read('metadata/build-baseline.json'), canonical_smali)
    node = next(n for n in ast.parse((ROOT / 'scripts/verify_release.py').read_bytes()).body
                if isinstance(n, ast.FunctionDef) and n.name == 'canonical_class')
    namespace = {'re': re, 'parse_methods': parse_methods, 'outside_methods': rc.outside_methods}
    exec(compile(ast.Module(body=[node], type_ignores=[]), 'independent-canonical-class', 'exec'), namespace)
    canonical = namespace['canonical_class']
    all_paths = [row['path'] for row in f['generated']]
    old_smali = git_blobs(all_paths)
    semantic, all_comparisons, diffs = [], [], []
    import difflib
    for row in f['generated']:
        path = row['path']
        require(digest(old_smali[path]) == before[path], 'Smali baseline not frozen: ' + path)
        a = canonical(old_smali[path], normalizer, canonical_smali)
        b = canonical((ROOT / path).read_bytes(), normalizer, canonical_smali)
        require(a[0] == b[0] == row['class'], 'Smali owner drift')
        changed_methods = sorted(k for k in a[2].keys() | b[2].keys() if a[2].get(k) != b[2].get(k))
        outside_changed = a[1] != b[1]
        result = {'class': row['class'], 'path': path, 'rawChanged': path in delta,
                  'outsideMethodChange': outside_changed, 'changedMethods': changed_methods}
        all_comparisons.append(result)
        if outside_changed or changed_methods:
            semantic.append({'class': row['class'], 'outsideMethodChange': outside_changed, 'changedMethods': changed_methods})
            require(not outside_changed and Path(path).stem.split('$')[0] in names, 'Unauthorized semantic family/fields change')
            for signature in changed_methods:
                diffs.extend(difflib.unified_diff(a[2].get(signature, '').splitlines(True),
                                                 b[2].get(signature, '').splitlines(True),
                                                 fromfile=row['class'] + ' BEFORE ' + signature,
                                                 tofile=row['class'] + ' AFTER ' + signature))
                diffs.append('\n')
    declared = read(patch + 'GENERATION-SEMANTIC-DELTA.json')
    require(len(semantic) == 6 and declared['unchangedClasses'] == 88 and semantic == declared['semanticChanges'], 'Independent semantic delta differs')
    external_path = 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/ExternalLyrics.smali'
    client_path = 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/HistoricalLyricsClient.smali'
    external_before = canonical(old_smali[external_path], normalizer, canonical_smali)[2]
    external_after = canonical((ROOT / external_path).read_bytes(), normalizer, canonical_smali)[2]
    client_after = canonical((ROOT / client_path).read_bytes(), normalizer, canonical_smali)[2]
    reason_signature = 'failureReason(Ljava/lang/Exception;)I'
    require(external_before[reason_signature].splitlines()[1:] == client_after[reason_signature].splitlines()[1:],
            'Moved classifier bytecode body is not equivalent')
    require(external_before['access$800()Ljava/util/concurrent/ThreadPoolExecutor;'].splitlines()[1:] ==
            external_after['access$700()Ljava/util/concurrent/ThreadPoolExecutor;'].splitlines()[1:],
            'Renumbered executor accessor changed body')
    write('SMALI-COMPARISON.json', {'baseline': BASE, 'classes': all_comparisons, 'semanticallyUnchanged': 88,
                                   'semanticChanges': semantic, 'outsideMethodChanges': 0})
    (HERE / 'NORMALIZED-METHOD-DELTA.diff').write_text(''.join(diffs), encoding='utf-8')
    checks.append({'check': 'independent frozen Git preimage comparison, complete field blocks and normalized methods across94 classes',
                   'rawChanged': 11, 'semanticChanged': 6, 'semanticallyUnchanged': 88, 'outsideMethodChanges': 0, 'passed': True})

    old_meta = json.loads(git_blobs(['metadata/aep.json'])['metadata/aep.json'])
    new_meta = read('metadata/aep.json')
    require(dict(new_meta, description=old_meta['description']) == old_meta, 'Metadata identity or compatibility changed')
    require(new_meta['description'].count('【本轮歌词】') == 1 and
            new_meta['enhancementId'] == new_meta['package'] == 'com.hozonauto.multiwindow' and
            new_meta['activationMode'] == 'vin', 'Identity/revision description differs')
    before_plan = read(patch + 'release-plan-before.json')
    for key in ['previousRecord', 'target', 'activationMode', 'productVersion', 'loggingGeneration', 'allowedArchiveChanges']:
        require(plan[key] == before_plan[key], 'Release continuity changed: ' + key)
    require([r['path'] for r in plan['allowedChanges']] == [r['path'] for r in before_plan['allowedChanges']], 'Cumulative path order/scope changed')
    write('METADATA-DELTA.json', {'aepChangedFields': deep_delta(old_meta, new_meta),
                                'releasePlanChangedFields': deep_delta(before_plan, plan),
                                'reviewed': False, 'revision': 'V2.0.14'})
    pre = read('metadata/build-baseline.json')['preflight']
    require(sha(ROOT / '.local/app-enhance-signing.keystore') == pre['keystoreSha256'], 'Signing keystore continuity failed')
    require(pre['certificateSha256'] == '30bf79743710d8e97bd6837b789cfa0cd8fe8048e37a3ef9fde6ed0275ccdb0f', 'Certificate baseline changed')
    aep = read('out/multiwindow-05.33.33-20261109-114613430.aep.json')
    profile = read('.local/aep/author-profile.json')
    require(sha(ROOT / '.local/aep/author-profile.json') == aep['authorProfileSha256'], 'Author profile changed')
    # Public key DER fingerprint is independent of PEM wrapping.
    pem = (ROOT / '.local/aep/author-public.pem').read_text(encoding='ascii')
    der = base64.b64decode(''.join(s for s in pem.splitlines() if not s.startswith('---')))
    require(digest(der) == aep['authorKeyFingerprint'] == '8c553b9f000d535826d398c326dc26ca2b9488ae90a0d0d28d01ce608381efe2', 'Author public key changed')
    require(aep['enhancementId'] == new_meta['enhancementId'] and aep['activationMode'] == new_meta['activationMode'], 'Existing activation identity differs')
    native = []
    with zipfile.ZipFile(ROOT / 'input/original.apk') as z:
        for name in z.namelist():
            if name.startswith('lib/') and name.endswith('.so'):
                h = digest(z.read(name))
                require(sha(ROOT / 'target/decoded' / name) == h, 'Original SO changed: ' + name)
                native.append({'path': name, 'sha256': h})
    require(len(native) == 9, 'Unexpected native SO baseline')
    write('IDENTITY-CONTINUITY.json', {'enhancementId': new_meta['enhancementId'], 'package': new_meta['package'],
          'activationMode': 'vin', 'target': plan['target'], 'productVersion': plan['productVersion'],
          'authorPublicKeyFingerprint': digest(der), 'authorProfileSha256': aep['authorProfileSha256'],
          'certificateSha256': pre['certificateSha256'], 'keystoreHashMatchesBaseline': True,
          'nativeOriginals': native, 'runtimeAndManifestUnchangedSinceV213': True,
          'activationContinuity': 'Same author/ID/VIN scheme; no code issued or sent; runtime re-use not exercised.'})
    checks.append({'check': 'metadata/author/profile/keystore/certificate continuity and9 original SOs; runtime/Manifest covered by unchanged inventory', 'passed': True})

    incident = read(patch + 'historical-pointer-overwrite-incident.json')
    old_pointer = 'patches/music-ui-next-20261109/verification.json'
    old_freeze = read('patches/music-ui-next-20261109/FREEZE.json')
    head = subprocess.run(['git', 'show', 'HEAD:HozonMultiWindow-app-enhance/' + old_pointer],
                          cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=True).stdout
    require(sha(ROOT / old_pointer) == digest(head) == old_freeze['evidence'][old_pointer] ==
            incident['restoredSha256'] == 'ea27eb801c4053f13c5b61023a0e94cb8d74d2beda659883e9cf6b7a804397e6' and incident['restored'], 'Historical pointer not restored')
    bound[old_pointer] = sha(ROOT / old_pointer)
    bound['patches/music-ui-next-20261109/FREEZE.json'] = sha(ROOT / 'patches/music-ui-next-20261109/FREEZE.json')
    checks.append({'check': 'historical pointer byte equality to HEAD and original frozen evidence; exclusive new pointer', 'passed': True})

    require(inventory() == current, 'Production changed during audit')
    require(sha(support / 'platform_abi.py') == digest(abi_reader), 'SDK contract reader changed during audit')
    for path, expected in bound.items():
        require(sha(ROOT / path) == expected, 'Audit evidence changed: ' + path)
    for item in tools.values():
        require(sha(item['path']) == item['sha256'], 'Toolchain changed during audit')
    write('EVIDENCE-CHECKS.json', {'schemaVersion': 1, 'at': datetime.now().astimezone().isoformat(timespec='milliseconds'),
          'status': 'passed-evidence-checks', 'reviewBase': BASE, 'productionVerification': bound[patch + 'production-verification.json'],
          'checks': checks, 'changedProductionInputs': delta, 'inputSetSha256': digest(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()),
          'boundInputs': dict(sorted(bound.items())), 'tools': tools,
          'productionUnchangedDuringReview': True, 'deviceAccess': False, 'unitTestsRun': False,
          'buildsRun': False, 'generationRun': False, 'combinedWrapperRun': False, 'approvalChanged': False})
    print(json.dumps({'status': 'passed-evidence-checks', 'checks': len(checks), 'boundInputs': len(bound),
                     'changedProductionInputs': 17, 'preserved': 14564, 'semanticClasses': 6, 'unchangedClasses': 88}, ensure_ascii=False))


if __name__ == '__main__':
    main()
