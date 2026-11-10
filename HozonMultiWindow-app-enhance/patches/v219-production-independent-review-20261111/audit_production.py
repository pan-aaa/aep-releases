"""Independent read-only audit of actual V219 production. No candidate/producer imports or execution."""
import hashlib
import json
import re
import struct
import sys
import zlib
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
TOOL = ROOT / 'patches/sr-routing-release-tools-preparation-r3-20261111'
RUN = TOOL / 'execution'
ACCEPTED = ROOT / 'patches/sr-routing-release-tools-r3-independent-review-20261111'
PREP = ROOT / 'patches/sr-routing-mainline-preparation-20261110'
FIXED_TOOL = '719d0431c268c32579210371339fd9fc1adc0f98c2cf871000fbdea498f988ab'
FIXED_REVIEW = '4e6107736f7a4f7174640ad0f243e0103cd78bec93d4966f690b0e43d03e4256'
FIXED_P = 'a7a64c849405a6e6fa17deb2285121e53d70260e1f628f96f9705a02f3bb3c3a'
FIXED_G = '302346f23f14120b2e263f4387b3686d994ae2d105024814e9fca942f0d84510'
FIXED_C = '16d2ec7b9bf8a589cb2ac47d03a0222404e1dcf97691bd9c9627f7aa0d2ff484'
FIXED_POINTER = 'a62fce7cd60a6da305e0391fed5b9a413e44216bb5a647aeb869aa2155f21c25'
SNAPSHOTS = {}
EXTERNAL_PINS = {}


def need(ok, message):
    if not ok:
        raise ValueError(message)


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def sha(path):
    return digest(path.read_bytes())


def load(path):
    return json.loads(path.read_bytes())


def relative(path):
    return path.relative_to(ROOT).as_posix()


def located(name):
    need(isinstance(name, str) and name and ':' not in name and '\\' not in name
         and not set(name.split('/')) & {'', '.', '..'}, 'Unsafe relative path: ' + str(name))
    path = ROOT / name
    need(path.resolve().is_relative_to(ROOT.resolve()), 'Escaped root')
    for item in (path, *path.parents):
        need(not item.is_symlink() and not getattr(item, 'is_junction', lambda: False)(), 'Linked evidence path')
        if item == ROOT:
            break
    return path


def save(name, value):
    path = HERE / name
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def pin(path):
    name = relative(path)
    raw = located(name).read_bytes()
    if name in SNAPSHOTS:
        need(SNAPSHOTS[name]['sha256'] == digest(raw), 'Source drift: ' + name)
        return
    destination = HERE / 'inputs' / name
    destination.parent.mkdir(parents=True, exist_ok=True)
    with destination.open('xb') as stream:
        stream.write(raw)
    SNAPSHOTS[name] = {'snapshot': destination.relative_to(HERE).as_posix(), 'bytes': len(raw), 'sha256': digest(raw)}


def verify_seal(base, fixed, exact=False, exclude_execution=False):
    manifest = base / 'SHA256.json'
    need(sha(manifest) == fixed, 'Wrong external seal: ' + str(base))
    rows = load(manifest)['files']
    for name, row in rows.items():
        path = base / name
        need(path.resolve().is_relative_to(base.resolve()), 'Seal escaped source')
        raw = path.read_bytes()
        need(len(raw) == row['bytes'] and digest(raw) == row['sha256'], 'Sealed payload changed: ' + str(path))
    if exact:
        actual = {p.relative_to(base).as_posix() for p in base.rglob('*') if p.is_file()
                  and p.relative_to(base).as_posix() not in {'SHA256.json', 'SEAL.json'}
                  and not (exclude_execution and p.relative_to(base).parts[0] == 'execution')}
        need(actual == set(rows), 'Sealed source set differs')
    pin(manifest)
    return {'path': relative(manifest), 'sha256': fixed, 'payloadFiles': len(rows)}


def inventory():
    result = {}
    decoded = ROOT / 'target/decoded'
    for path in sorted(decoded.rglob('*')):
        name = path.relative_to(decoded)
        if path.is_file() and not set(name.parts) & {'build', 'dist', '__pycache__'}:
            result['target/decoded/' + name.as_posix()] = sha(path)
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        for path in sorted((ROOT / folder).rglob(pattern)):
            result[relative(path)] = sha(path)
    return dict(sorted(result.items()))


def owner(raw):
    rows = re.findall(rb'(?m)^\.class[ \t]+[^\r\n]*?(L[^;\s]+;)[ \t]*\r?$', raw)
    need(len(rows) == 1, 'Ambiguous actual .class')
    return rows[0].decode()


def methods(raw):
    rows = {}
    for text in re.findall(r'(?ms)^\.method\s.*?^\.end method[^\n]*(?:\n|$)', raw.decode('utf-8')):
        signature = text.splitlines()[0].split()[-1]
        need(signature not in rows, 'Duplicate method signature')
        rows[signature] = text
    return rows


def method_delta(left, right):
    old, new = methods(left), methods(right)
    return [{'signature': key, 'beforeSha256': digest(old[key].encode()) if key in old else None,
             'afterSha256': digest(new[key].encode()) if key in new else None}
            for key in sorted(old.keys() | new.keys()) if old.get(key) != new.get(key)]


def outside(raw):
    text = re.sub(r'(?ms)^\.method\s.*?^\.end method[^\n]*(?:\n|$)', '', raw.decode('utf-8'))
    return '\n'.join(line.strip() for line in text.splitlines() if line.strip() and not line.lstrip().startswith('#'))


def dex_owners(path):
    raw = path.read_bytes()
    need(raw[:4] == b'dex\n' and raw[7] == 0 and len(raw) >= 112, 'Not an ordinary DEX')
    u32 = lambda offset: struct.unpack_from('<I', raw, offset)[0]
    need(u32(32) == len(raw) and u32(36) == 112 and u32(40) == 0x12345678, 'Wrong DEX header')
    need(u32(8) == zlib.adler32(raw[12:]) & 0xffffffff and raw[12:32] == hashlib.sha1(raw[32:]).digest(), 'DEX integrity mismatch')
    strings = []
    for index in range(u32(56)):
        at = u32(u32(60) + index * 4)
        while raw[at] & 0x80:
            at += 1
        at += 1
        strings.append(raw[at:raw.index(b'\0', at)])
    types = [strings[u32(u32(68) + i * 4)] for i in range(u32(64))]
    names = [types[u32(u32(100) + i * 32)].decode('ascii') for i in range(u32(96))]
    need(len(names) == len(set(names)) and all(x.startswith('L') and x.endswith(';') for x in names), 'Duplicate/invalid binary class_defs')
    pin(path)
    return set(names), {'path': relative(path), 'sha256': digest(raw), 'bytes': len(raw),
                        'classes': sorted(names), 'headerChecksumAndSignatureValid': True,
                        'duplicateClassDefs': 0, 'mode': 'independent_binary_read_only_class_defs_parse'}


def bind(rows):
    for name, expected in rows.items():
        need(sha(located(name)) == expected, 'Fixed evidence changed: ' + name)


def main():
    need(not (HERE / 'SHA256.json').exists(), 'Preserve sealed production review')
    tool_seal = verify_seal(TOOL, FIXED_TOOL, exact=True, exclude_execution=True)
    accepted_seal = verify_seal(ACCEPTED, FIXED_REVIEW, exact=True)
    accepted = load(ACCEPTED / 'REVIEW.json')
    need(accepted['status'] == 'pass_tool_candidate_only' and not accepted['findings'], 'Tools not independently accepted')
    for name in ['REVIEW.json', 'REPORT.md', 'FINAL-PRODUCTION-REVIEW-CONTRACT.md', 'FINAL-PRODUCTION-REVIEW.schema.json',
                 'EXPECTED-GENERATION.json', 'EXPECTED-HOST-VERIFICATION-SCOPE.json', 'LOCAL-SCOPE-PROOF.json']:
        pin(ACCEPTED / name)
    for name in load(TOOL / 'SHA256.json')['files']:
        pin(TOOL / name)
    pins = load(TOOL / 'PINS.json')
    source_seals = [verify_seal(located(name).parent, value) for name, value in pins['sourceSeals'].items()]
    bind(pins['readPins']); bind(pins['libraryPins']); bind(pins['combinedSupportPins'])
    p_path = RUN / 'production-verification.json'
    need(sha(p_path) == FIXED_P, 'Wrong fixed actual production verification')
    production = load(p_path)
    need(production['status'] == 'passed' and production['revision'] == 'V2.0.19'
         and not any(production[x] for x in ['reviewedReleaseApproved', 'fullBuildStarted', 'runtimeVerified', 'srRecoveryProven']), 'Wrong actual production boundary')
    for forbidden in ['REVIEW-RECEIPT.json', 'FREEZE.json']:
        need(not (RUN / forbidden).exists(), 'Production approved/frozen before final review')
    g_ref, c_ref, pointer_ref = production['featureGeneration'], production['combinedVerification'], production['combinedPointer']
    need(g_ref == {'report': '.work/feature-generation-kkx1l7wj/report.json', 'sha256': FIXED_G}, 'Wrong actual generation')
    need(c_ref == {'report': '.work/media-integration-check-g5fgg_da/report.json', 'sha256': FIXED_C}, 'Wrong actual combination')
    need(pointer_ref == {'report': relative(RUN / 'verification.json'), 'sha256': FIXED_POINTER}, 'Wrong actual pointer')
    for reference in [g_ref, c_ref, pointer_ref]:
        need(sha(located(reference['report'])) == reference['sha256'], 'Actual fixed report changed')
        pin(located(reference['report']))
    generation, combined, pointer = [load(located(x['report'])) for x in [g_ref, c_ref, pointer_ref]]
    need(pointer == {'status': 'passed', 'report': c_ref['report'], 'sha256': FIXED_C}, 'Actual pointer differs')
    need(combined['status'] == 'passed' and combined['featureReport'] == g_ref['report']
         and combined['featureReportSha256'] == FIXED_G, 'Actual combined generation binding failed')
    need(combined['commands'] and all(x['exitCode'] == 0 for x in combined['commands'])
         and not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers'], 'Actual ABI/assembly failed')
    need(generation['schema'] == 'feature-generation-report-v1' and generation['status'] == 'passed'
         and generation['installed'] is True and generation['inputsUnchanged'] is True and generation['stubInDex'] is False,
         'Actual complete generation failed')
    need(generation['commands'] and all(x['exitCode'] == 0 for x in generation['commands'])
         and not generation['staticChecks']['errors'] and not generation['closure']['unresolvedClasses'], 'Actual generation checks failed')
    before = load(RUN / 'INPUTS-BEFORE.json')
    need(before == load(TOOL / 'baseline/INPUTS.json') == load(located(pins['baselineFreeze']['path']))['inputs']
         and len(before) == 14634, 'Wrong real application baseline')
    current = inventory()
    need(current == production['inputs'] and len(current) == 14645, 'Actual production inventory differs')
    need(not before.keys() - current.keys() and len(current.keys() - before.keys()) == 11, 'Unexpected deletion/new inputs')
    delta = {name for name in before.keys() | current.keys() if before.get(name) != current.get(name)}
    need(len(delta) == 22 and production['changedProductionFiles'] == {
        name: {'beforeSha256': before.get(name), 'afterSha256': current[name]} for name in sorted(delta)}, 'Production delta differs')
    reception = load(RUN / 'RECEPTION.json')
    need(sha(RUN / 'RECEPTION.json') == production['receptionSha256'] and reception['candidateToolManifestSha256'] == FIXED_TOOL,
         'Actual reception binding failed')
    need(reception['revision'] == 'V2.0.19' and reception['candidateAccepted'] is True
         and reception['status'] == 'reviewed-sources-applied-generation-pending'
         and not any(reception[x] for x in ['releaseApproved', 'fullBuildStarted', 'runtimeVerified', 'srRecoveryProven']), 'Wrong reception scope')
    prep_receipt = load(PREP / 'PREPARATION.json')
    need(reception['targets'] == prep_receipt['rows'] and len(reception['targets']) == 8, 'Applied direct scope differs')
    host_summary, selected, helpers, untouched = [], 0, 0, 0
    for row in reception['targets']:
        target = located(row['target'])
        raw = target.read_bytes()
        need(digest(raw) == row['afterSha256'] and raw == (PREP / 'proposed' / row['target']).read_bytes(), 'Actual direct target differs')
        pin(target); pin(PREP / 'proposed' / row['target'])
        snapshot = RUN / 'before-production' / row['target']
        need((sha(snapshot) if snapshot.exists() else None) == row['beforeSha256'], 'Actual direct preimage differs')
        if snapshot.exists():
            pin(snapshot)
        if row['methods'] is not None:
            left = snapshot.read_bytes()
            need(left == (PREP / 'before' / row['target']).read_bytes(), 'Prepared actual before bytes differ')
            old, new = methods(left), methods(raw)
            signatures = {x['signature'] for x in row['methods']}
            need(method_delta(left, raw) == row['methods'], 'Actual method delta differs')
            need(set(new) == set(old) | signatures and all(old[x] == new[x] for x in old.keys() - signatures), 'Unselected method drift')
            rebuilt = left.decode('utf-8')
            for name in sorted(signatures):
                if name in old:
                    need(rebuilt.count(old[name]) == 1, 'Ambiguous actual host method')
                    rebuilt = rebuilt.replace(old[name], new[name], 1)
                else:
                    rebuilt += '\n' + new[name]
            need(rebuilt.encode() == raw and outside(left) == outside(raw), 'Actual host skeleton drift')
            selected += len(signatures & old.keys()); helpers += len(signatures - old.keys()); untouched += len(old.keys() - signatures)
            host_summary.append({'path': row['target'], 'selected': len(signatures & old.keys()), 'helpers': len(signatures - old.keys()),
                                 'untouched': len(old.keys() - signatures), 'beforeSha256': digest(left), 'afterSha256': digest(raw)})
    need((len(host_summary), selected, helpers, untouched) == (4, 9, 12, 114), 'Actual host boundary differs')
    expected = load(ACCEPTED / 'EXPECTED-GENERATION.json')
    source_map = {x['path']: x['sha256'] for x in generation['sources']}
    generated_map = {x['path']: x['sha256'] for x in generation['generated']}
    descriptor_map = {x['path']: x['class'] for x in generation['generated']}
    need(len(generation['sources']) == len(source_map) == 36 and source_map == expected['sources'], 'Actual source closure differs')
    need(len(generation['generated']) == len(generated_map) == 144 and generated_map == expected['generated']
         and descriptor_map == expected['descriptors'], 'Actual full generated closure differs')
    need(reception['expectedGeneration'] == {'sources': 36, 'classes': 144, 'sourceSha256': source_map,
         'generatedSha256': generated_map, 'descriptors': descriptor_map}, 'Reception expectations differ')
    for name, expected_sha in {**source_map, **generated_map}.items():
        need(sha(located(name)) == expected_sha, 'Actual generated/source drift')
        pin(located(name))
    for row in generation['generated']:
        need(sha(located(row['generatedPath'])) == row['sha256'] and owner(located(row['generatedPath']).read_bytes()) == row['class'], 'Actual generated work copy differs')
        pin(located(row['generatedPath']))
    g_work = located(generation['work'])
    copied_java = {'target/java/' + p.relative_to(g_work / 'src').as_posix(): sha(p) for p in (g_work / 'src').rglob('*.java')}
    need(copied_java == source_map, 'Actual javac copied Java differs')
    for row in generation['classInputs']:
        need(sha(g_work / row['path']) == row['sha256'], 'Actual compiled class differs')
        pin(g_work / row['path'])
    class_names = {'L' + p.relative_to(g_work / 'classes').as_posix()[:-6] + ';' for p in (g_work / 'classes').rglob('*.class')}
    need(class_names == set(descriptor_map.values()) and len(class_names) == 144, 'Actual compiled class closure differs')
    for row in generation['sources'] + generation['compileOnlyStubs'] + generation['hostContracts']:
        need(sha(located(row['path'])) == row['sha256'], 'Real generation input changed')
        pin(located(row['path']))
    bind(generation['generatorScripts'])
    for name in generation['generatorScripts']:
        pin(located(name))
    need(generation['configuration'] == {'path': 'metadata/feature-generation.json',
         'sha256': pins['readPins']['metadata/feature-generation.json']}, 'Generation config changed')
    cfg = load(ROOT / 'metadata/feature-generation.json')
    need(cfg['preservedHostClasses'] == generation['preservedHostClasses'] and len(cfg['preservedHostClasses']) == 81, 'OEM config changed')
    need(sha(located(generation['driver']['path'])) == generation['driver']['sha256'], 'Actual DEX readback driver changed')
    pin(located(generation['driver']['path']))
    for row in generation['tools'].values():
        path = Path(row['path'])
        need(sha(path) == row['sha256'], 'Actual tool binary changed: ' + str(path))
        EXTERNAL_PINS[str(path)] = row['sha256']
    source_scan, by_owner = {}, {}
    for folder in sorted((ROOT / 'target/decoded').glob('smali*')):
        if not folder.is_dir():
            continue
        for path in sorted(folder.rglob('*.smali')):
            raw = path.read_bytes(); descriptor = owner(raw)
            need(descriptor not in by_owner, 'Actual cross-root duplicate descriptor')
            by_owner[descriptor] = relative(path)
            source_scan[relative(path)] = {'sha256': digest(raw), 'descriptor': descriptor}
    need(len(source_scan) == 11249 and all(by_owner[x] == path for path, x in descriptor_map.items()), 'Actual source descriptor closure differs')
    for row in cfg['preservedHostClasses']:
        need(by_owner[row['class']] == row['path'] and sha(located(row['path'])) == row['sha256']
             and row['class'] not in descriptor_map.values(), 'Actual protected OEM collision/drift')
        pin(located(row['path']))
    integration_path = ROOT / 'patches/sr-routing-observation-integration-manifest-20261110/INTEGRATION.json'
    integration = load(integration_path); pin(integration_path); pin(PREP / 'PREPARATION.json')
    family = integration['generatedJavaClosure']['entries']
    for row in family:
        need(generated_map[row['productionPath']] == row['candidateSha256'] and descriptor_map[row['productionPath']] == row['descriptor'], 'Actual 21-family candidate drift')
    for row in integration['unchangedDependencies']:
        need(sha(located(row['productionPath'])) == row['sha256'], 'Unchanged dependency drift')
        pin(located(row['productionPath']))
    actual_families = {x for x in by_owner if any(x == p + ';' or x.startswith(p + '$') for p in [
        'Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics', 'Lcom/hozonauto/sr/util/SrRoutingDiagnostics',
        'Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics'])}
    need(actual_families == {x['descriptor'] for x in family}, 'Actual extra family descriptors')
    actual_binary = set(); dex_records = []
    for row in generation['dex']:
        path = located(row['path'])
        need(sha(path) == row['sha256'], 'Generation binary DEX digest differs')
        defined, evidence = dex_owners(path)
        need(not defined & actual_binary and defined == set(row['classes']), 'Generation binary DEX duplicate/report drift')
        actual_binary |= defined; dex_records.append(evidence)
    need(actual_binary == set(generation['dexClasses']) == set(descriptor_map.values()), 'Real generated binary descriptor closure differs')
    stub_names = {'L' + p.relative_to(g_work / 'stub-classes').as_posix()[:-6] + ';' for p in (g_work / 'stub-classes').rglob('*.class')}
    need(not actual_binary & stub_names, 'Actual compile-only stub leaked into DEX')
    bind(combined['inputs'])
    need(combined['inputs'] and all(sha(located(x['path'])) == x['sha256'] for x in reception['hostVerificationScope']), 'Actual cumulative ABI inputs drift')
    expected_scope = load(ACCEPTED / 'EXPECTED-HOST-VERIFICATION-SCOPE.json')
    need(reception['hostVerificationScope'] == expected_scope and len(expected_scope) == 282, 'Actual cumulative ABI scope differs')
    need(reception['actualFrameworkSurface'] == load(located(pins['v218Reception']))['actualFrameworkSurface'], 'Actual framework evidence rebound')
    for name in combined['inputs']:
        pin(located(name))
    c_work = located(c_ref['report']).parent
    selected_owners = set(descriptor_map.values()) | {row['class'] for row in reception['hostVerificationScope']}
    for row in load(ROOT / 'metadata/logging-generation-dependencies.json')['generated_smali']:
        selected_owners.add(owner(located(row['path']).read_bytes()))
    for host in load(ROOT / 'patches/media-next-20261108/NETEASE-INTEGRATION.json')['hostMethods']:
        selected_owners.add(owner(located('target/decoded/' + host['path']).read_bytes()))
    copied_smali = {}
    for path in sorted((c_work / 'smali').rglob('*.smali')):
        raw = path.read_bytes(); name = owner(raw)
        need(name not in copied_smali and raw == located(by_owner[name]).read_bytes(), 'Actual combined assembly copy differs')
        copied_smali[name] = relative(path); pin(path)
    need(set(copied_smali) == selected_owners and len(selected_owners) == combined['checkedClasses'] == 295, 'Actual ABI assembly scope mismatch')
    c_dex = c_work / 'combined.dex'
    need(sha(c_dex) == combined['assembledDexSha256'], 'Actual combined DEX changed')
    combined_owners, evidence = dex_owners(c_dex); dex_records.append(evidence)
    need(combined_owners == selected_owners, 'Actual combined binary class_defs differ')
    command_records = []
    for label, work, report in [('generation', g_work, generation), ('combined', c_work, combined)]:
        for command in report['commands']:
            need(command['exitCode'] == 0, 'Recorded generation/assembly command failed')
            output = {}
            for channel in ['stdout', 'stderr']:
                path = work / 'logs' / (command['label'] + '.' + channel + '.txt')
                need(path.is_file(), 'Actual command log missing')
                pin(path); output[channel] = {'path': relative(path), 'bytes': path.stat().st_size, 'sha256': sha(path)}
            command_records.append({'stage': label, **command, **output})
    for name in ['generation-output.txt', 'combined-output.txt']:
        pin(RUN / name)
    generation_stdout = json.loads((RUN / 'generation-output.txt').read_text('utf-8-sig').splitlines()[-1])
    combined_stdout = json.loads((RUN / 'combined-output.txt').read_text('utf-8-sig').splitlines()[-1])
    need(generation_stdout == {'report': g_ref['report'], 'sha256': FIXED_G, 'status': 'passed', 'installed': True}
         and combined_stdout == pointer, 'Runner actual report output binding failed')
    history_path = located(production['previousRecord']['path'])
    need(production['previousRecord'] == pins['previousRecord'] and sha(history_path) == production['previousRecord']['sha256'], 'History rebound')
    history = load(history_path); pin(history_path)
    old_files = {name.replace('\\', '/'): value for name, value in history['inputFilesSha256'].items()}
    plan = load(ROOT / 'metadata/release-plan.json')
    baseline_plan = load(TOOL / 'baseline/release-plan.json')
    need(plan['enhancementRevision'] == 'V2.0.19' and plan['reviewed'] is False and plan['previousRecord'] == pins['previousRecord']
         and plan['featureGeneration'] == g_ref, 'Wrong actual unapproved release plan')
    listed = {row['path']: row for row in plan['allowedChanges']}
    need(len(listed) == len(plan['allowedChanges']), 'Duplicate cumulative allowlist')
    decoded = {name.removeprefix('target/decoded/'): value for name, value in current.items() if name.startswith('target/decoded/')}
    history_delta = {name for name in decoded.keys() | old_files.keys() if decoded.get(name) != old_files.get(name)}
    need(history_delta == set(listed), 'Actual cumulative historical allowlist mismatch')
    historical_before = {}
    for name, row in listed.items():
        need(row['beforeSha256'] == old_files.get(name) and row['afterSha256'] == decoded.get(name) and row['afterSha256'] is not None,
             'Actual cumulative before/after hash mismatch')
        if row['beforeSha256'] is not None and name.endswith('.smali'):
            before_path = located(row['beforeFile']); left, right = before_path.read_bytes(), located('target/decoded/' + name).read_bytes()
            need(digest(left) == row['beforeSha256'] and method_delta(left, right) == row['methods'], 'Actual historical method contract differs')
            need(digest(outside(left).encode()) == row['outsideMethodsBeforeSha256']
                 and digest(outside(right).encode()) == row['outsideMethodsAfterSha256'], 'Historical host skeleton contract differs')
            historical_before[name] = {'path': row['beforeFile'], 'sha256': digest(left)}; pin(before_path)
    for row in baseline_plan['allowedChanges']:
        need(listed[row['path']]['beforeSha256'] == row['beforeSha256']
             and listed[row['path']].get('beforeFile') == row.get('beforeFile'), 'Trusted beforeFile refreshed')
    for target, origin in reception['productionPreimages'].items():
        need(sha(located(origin)) == old_files[target.removeprefix('target/decoded/')], 'Reception historical preimage drift')
        pin(located(origin))
    need(len(reception['newHistoricalPreimages']) == 1 and all(sha(located(path)) == before[name]
         for name, path in reception['newHistoricalPreimages'].items()), 'New historical preimage not real baseline')
    projection = json.loads(json.dumps(baseline_plan))
    projection['enhancementRevision'], projection['reviewed'], projection['featureGeneration'] = 'V2.0.19', False, g_ref
    # Every cumulative allowlist row is independently validated above; metadata additions are constrained here.
    projection['allowedChanges'] = plan['allowedChanges']
    need(plan == projection, 'Unaccepted extra release plan metadata change')
    meta = load(ROOT / 'metadata/aep.json'); before_meta = load(TOOL / 'baseline/aep.json')
    description = before_meta['description'].replace('【增强修订】V2.0.18（SR位置诊断）', '【增强修订】V2.0.19（SR路由与父链诊断）', 1)
    lines = description.splitlines(keepends=True)
    addition = ('【本轮新增】增加有界SR路由请求关联与远父层观察，帮助定位页面切换、异步调度和父容器状态。'
                '配套离线导出保留真实页码和缺失字段；本包只增强诊断，SR无渲染根因与画面恢复尚未证明。\n')
    projected_meta = {**before_meta, 'description': ''.join(lines[:2]) + addition + ''.join(lines[2:])}
    need(meta == projected_meta and meta['description'] == reception['approvedDescription'], 'Actual identity/description drift')
    need(meta['offlineAepLabel']['productVersion'] == plan['productVersion'] == meta['description'].splitlines()[0], 'Product version drift')
    pin(ROOT / 'metadata/aep.json'); pin(ROOT / 'metadata/release-plan.json')
    allowed_delta = {row['target'] for row in reception['targets']} | set(generated_map) | {'metadata/aep.json', 'metadata/release-plan.json'}
    need(delta <= allowed_delta, 'Actual unrelated production mutation')
    need(delta == {row['target'] for row in reception['targets']} | {
        row['productionPath'] for row in family if row['beforeSha256'] != row['candidateSha256']} | {'metadata/aep.json', 'metadata/release-plan.json'},
         'Actual exact changed set differs from intended delta')
    for path in sorted(RUN.rglob('*')):
        if path.is_file():
            pin(path)
    core = {relative(p_path): FIXED_P, relative(RUN / 'RECEPTION.json'): production['receptionSha256'],
            relative(TOOL / 'SHA256.json'): FIXED_TOOL, g_ref['report']: FIXED_G, c_ref['report']: FIXED_C,
            pointer_ref['report']: FIXED_POINTER, relative(c_dex): combined['assembledDexSha256']}
    for row in generation['dex']:
        need(row['path'] not in core or core[row['path']] == row['sha256'], 'Core evidence conflict')
        core[row['path']] = row['sha256']
    bind(core)
    need(not set(core) & current.keys(), 'Mutable production in mandatory core artifacts')
    need(inventory() == current and sha(p_path) == FIXED_P, 'Production changed during independent audit')
    for name, row in SNAPSHOTS.items():
        need(sha(located(name)) == row['sha256'], 'Evidence drift before audit completion')
    save('SOURCE-PINS.json', SNAPSHOTS)
    save('EXTERNAL-TOOL-PINS.json', EXTERNAL_PINS)
    save('ACTUAL-INPUTS.json', current)
    save('BASELINE-INPUTS.json', before)
    save('EXACT-PRODUCTION-DELTA.json', production['changedProductionFiles'])
    save('HOST-METHOD-REVIEW.json', host_summary)
    save('SCANNED-SMALI-PINS.json', source_scan)
    save('BINARY-DEX-REVIEW.json', dex_records)
    save('CORE-ARTIFACTS.json', core)
    save('COMMAND-EVIDENCE.json', command_records)
    save('HISTORICAL-PREIMAGES.json', historical_before)
    result = {'status': 'completed_read_only_final_production_audit', 'findings': 0,
              'productionVerificationSha256': FIXED_P, 'generationReportSha256': FIXED_G, 'combinedReportSha256': FIXED_C,
              'candidateToolManifestSha256': FIXED_TOOL, 'toolReviewManifestSha256': FIXED_REVIEW,
              'sourceSealsVerified': len(source_seals), 'actualInputs': len(current), 'baselineInputs': len(before),
              'newInputs': len(current.keys() - before.keys()), 'changedInputs': len(delta), 'preservedInputs': len(current) - len(delta),
              'directTargets': len(reception['targets']), 'hostFiles': 4, 'selectedHostMethods': selected,
              'addedHelpers': helpers, 'unchangedHostMethods': untouched, 'javaSources': len(source_map),
              'generatedClasses': len(generated_map), 'actualBinaryGeneratedClasses': len(actual_binary),
              'actualBinaryCombinedClasses': len(combined_owners), 'sourceSmaliFiles': len(source_scan),
              'protectedOemHosts': len(cfg['preservedHostClasses']), 'cumulativeAbiScopeEntries': len(expected_scope),
              'historicalAllowlistEntries': len(listed), 'mandatoryCoreArtifacts': len(core),
              'sourceSnapshots': len(SNAPSHOTS), 'externalToolBinariesRehashed': len(EXTERNAL_PINS),
              'actualExistingCommandRecords': len(command_records), 'reviewedBeforeApproval': False,
              'candidateOrProducerExecutedByReviewer': False, 'generationRerun': False, 'assemblyRerun': False,
              'approvalExecuted': False, 'freezeExecuted': False, 'unitTestsRun': False,
              'finalAPKAccepted': False, 'aepAccepted': False, 'deviceOperations': False, 'gitExecuted': False,
              'runtimeVerified': False, 'srRootCauseProven': False, 'srRecoveryProven': False, 'realPositiveSamples': 0,
              'binaryScope': 'Actual central generated DEX and combined assembly DEX class_defs; not final signed APK multidex/ART acceptance'}
    save('AUDIT-RESULT.json', result)
    print(json.dumps(result, ensure_ascii=False))


if __name__ == '__main__':
    main()
