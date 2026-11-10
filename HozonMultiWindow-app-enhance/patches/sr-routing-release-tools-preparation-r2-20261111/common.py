"""Pinned, read-only contracts shared by the V219 tool candidates."""
import hashlib
import json
import re
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
RUN = HERE / 'execution'
PREP = ROOT / 'patches/sr-routing-mainline-preparation-20261110'
REVIEW = ROOT / 'patches/sr-routing-mainline-preparation-independent-review-20261110'
INTEGRATION = ROOT / 'patches/sr-routing-observation-integration-manifest-20261110'
REVISION = 'V2.0.19'
METADATA = {'metadata/aep.json', 'metadata/release-plan.json'}


def require(ok, message):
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


def path_at(base, value):
    require(isinstance(value, str) and value and ':' not in value and '\\' not in value,
            'Expected a relative POSIX path: ' + str(value))
    require(all(p not in ('', '.', '..') for p in value.split('/')), 'Unsafe path: ' + value)
    path = base / value
    require(path.resolve().is_relative_to(base.resolve()), 'Path escaped root: ' + value)
    for part in (path, *path.parents):
        require(not part.is_symlink() and not getattr(part, 'is_junction', lambda: False)(),
                'Linked path: ' + str(part))
        if part == base:
            break
    return path


def located(value):
    return path_at(ROOT, value)


def save_new(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def snapshot(path, destination):
    raw = path.read_bytes()
    destination.parent.mkdir(parents=True, exist_ok=True)
    with destination.open('xb') as stream:
        stream.write(raw)
    require(sha(path) == sha(destination), 'Snapshot drift: ' + str(path))


PINS = load(HERE / 'PINS.json')
for _name, _value in PINS['libraryPins'].items():
    require(sha(located(_name)) == _value, 'Pinned library changed: ' + _name)
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
from release_contract import (file_map, method_delta, outside_methods, check_changes,
                              check_feature_generation, check_historical_hosts, verify_versions)
from snapshot_log_methods import parse_methods


def environment():
    require(not sys.flags.optimize, 'Do not disable assertions with -O')
    require(Path.cwd().resolve() == ROOT.resolve(), 'Run from the actual application root')
    tools = load(ROOT / 'metadata/local-tools.json')
    require(Path(sys.executable).resolve() == Path(tools['python']).resolve(), 'Use the fixed Python')


def check_candidate(expected):
    require(re.fullmatch('[0-9a-f]{64}', expected or '') is not None, 'Pass the reviewed candidate digest')
    manifest = HERE / 'SHA256.json'
    require(sha(manifest) == expected, 'Candidate manifest differs from reviewed digest')
    rows = load(manifest)['files']
    actual = {p.relative_to(HERE).as_posix() for p in HERE.rglob('*') if p.is_file()
              and p.relative_to(HERE).parts[0] != 'execution'
              and p.relative_to(HERE).as_posix() not in {'SHA256.json', 'SEAL.json'}}
    require(actual == set(rows), 'Candidate file set changed')
    for name, row in rows.items():
        raw = path_at(HERE, name).read_bytes()
        require(len(raw) == row['bytes'] and digest(raw) == row['sha256'], 'Candidate changed: ' + name)


def check_sources():
    for name, value in PINS['combinedSupportPins'].items():
        require(sha(located(name)) == value, 'Pinned verifier support changed: ' + name)
    for name, value in PINS['readPins'].items():
        require(sha(located(name)) == value, 'Pinned evidence changed: ' + name)
    for name, expected in PINS['sourceSeals'].items():
        manifest = located(name)
        require(sha(manifest) == expected, 'Source seal changed: ' + name)
        for value, row in load(manifest)['files'].items():
            raw = path_at(manifest.parent, value).read_bytes()
            require(len(raw) == row['bytes'] and digest(raw) == row['sha256'],
                    'Source payload drift: ' + str(manifest.parent / value))
    review = load(REVIEW / 'REVIEW.json')
    require(review['status'] == 'pass_preparation_only' and not review['findings'], 'Preparation not accepted')
    require(all(review['axes'][axis]['findingCount'] == 0 for axis in ('Standards', 'Spec', 'Tools')),
            'Preparation has findings')
    require(review['counts']['unchangedMethods'] == 114 and review['counts']['newGenerated'] == 8,
            'Unexpected preparation scope')
    require(not review['productionApplied'] if 'productionApplied' in review else
            not review['acceptance']['productionApplied'], 'Wrong preparation identity')
    pins = load(REVIEW / 'PREPARATION-PINS.json')['files']
    require({p.relative_to(PREP).as_posix() for p in PREP.rglob('*') if p.is_file()} == set(pins),
            'Prepared file set changed')
    for name, row in pins.items():
        raw = path_at(PREP, name).read_bytes()
        require(len(raw) == row['bytes'] and digest(raw) == row['sha256'], 'Prepared bytes changed: ' + name)
    require(sha(PREP / 'PREPARATION.json') == review['preparationReceiptSha256'], 'Wrong preparation receipt')
    require(load(PREP / 'PREPARATION.json')['sourceManifestSha256'] ==
            PINS['sourceSeals'][relative(INTEGRATION / 'SHA256.json')], 'Wrong integration preparation')


def descriptor(raw):
    owners = re.findall(rb'(?m)^\.class[ \t]+[^\r\n]*?(L[^;\s]+;)[ \t]*\r?$', raw)
    require(len(owners) == 1, 'Expected one actual .class declaration')
    return owners[0].decode('utf-8')


def expected_generation():
    plan = load(HERE / 'baseline/release-plan.json')
    old = load(located(plan['featureGeneration']['report']))
    spec = load(INTEGRATION / 'INTEGRATION.json')
    generated = {x['path']: x['sha256'] for x in old['generated']}
    owners = {x['path']: x['class'] for x in old['generated']}
    sources = {x['path']: x['sha256'] for x in old['sources']}
    require(len(generated) == 136 and len(sources) == 35, 'Wrong V218 generation baseline')
    for row in spec['generatedJavaClosure']['entries']:
        target = row['productionPath']
        generated[target], owners[target] = row['candidateSha256'], row['descriptor']
    for row in load(PREP / 'PREPARATION.json')['rows']:
        if row['target'].endswith('.java'):
            sources[row['target']] = row['afterSha256']
    require(len(generated) == len(set(owners.values())) == 144 and len(sources) == 36,
            'Unexpected complete generation set')
    return {'sources': len(sources), 'classes': len(generated), 'sourceSha256': sources,
            'generatedSha256': generated, 'descriptors': owners}


def check_descriptors(after=False):
    all_owners = {}
    count = 0
    for folder in sorted((ROOT / 'target/decoded').glob('smali*')):
        if not folder.is_dir():
            continue
        for path in sorted(folder.rglob('*.smali')):
            name = relative(path)
            owner = descriptor(located(name).read_bytes())
            require(owner not in all_owners, 'Cross-DEX duplicate .class: ' + owner)
            all_owners[owner] = name
            count += 1
    expected = expected_generation()
    patch = load(INTEGRATION / 'INTEGRATION.json')['generatedJavaClosure']['entries']
    new = {x['descriptor'] for x in patch if x['beforeSha256'] is None}
    for path, owner in expected['descriptors'].items():
        require(all_owners.get(owner) == (None if owner in new and not after else path),
                'Generated descriptor path/absence differs: ' + owner)
    families = ('Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics',
                'Lcom/hozonauto/sr/util/SrRoutingDiagnostics',
                'Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics')
    actual_family = {o for o in all_owners if any(o == f + ';' or o.startswith(f + '$') for f in families)}
    wanted = {x['descriptor'] for x in patch} - (set() if after else new)
    require(actual_family == wanted, 'Unexpected or stale SR family descriptor')
    for row in load(PREP / 'PREPARATION.json')['rows']:
        if row['methods'] is not None:
            owner = descriptor((PREP / 'proposed' / row['target']).read_bytes())
            require(all_owners.get(owner) == row['target'], 'Host descriptor not unique at target')
    cfg = load(ROOT / 'metadata/feature-generation.json')
    for row in cfg['preservedHostClasses']:
        require(all_owners.get(row['class']) == row['path'] and sha(located(row['path'])) == row['sha256'],
                'Protected OEM host changed: ' + row['path'])
        require(row['class'] not in expected['descriptors'].values(), 'Generated family classified as OEM')
    return {'sourceSmaliFiles': count, 'allSourceDescriptorsUnique': True,
            'generatedDescriptorsPresent': 144 if after else 136, 'newDescriptorsAbsent': 0 if after else 8,
            'protectedOemHosts': len(cfg['preservedHostClasses']), 'binaryDexChecked': False}


def proposals():
    rows = load(PREP / 'PREPARATION.json')['rows']
    spec = load(INTEGRATION / 'INTEGRATION.json')
    require(len(rows) == 8 and {x['target'] for x in rows} == {x['productionPath'] for x in spec['productionFiles']},
            'Direct scope differs')
    selected = spec['hostScope']['selectedMethods'] + spec['hostScope']['addedHelpers']
    preserved = 0
    for row in rows:
        target = located(row['target'])
        raw = (PREP / 'proposed' / row['target']).read_bytes()
        require(digest(raw) == row['afterSha256'], 'Wrong prepared postimage')
        require((sha(target) if target.exists() else None) == row['beforeSha256'], 'Live preimage changed: ' + row['target'])
        if row['methods'] is not None:
            before = target.read_bytes()
            require(before == (PREP / 'before' / row['target']).read_bytes(), 'Prepared preimage drift')
            signatures = {x['method'] for x in selected if x['productionPath'] == row['target']}
            require(method_delta(before, raw) == row['methods'] and
                    {x['signature'] for x in row['methods']} == signatures, 'Method scope differs')
            old_owner, old = parse_methods(before)
            new_owner, new = parse_methods(raw)
            require(old_owner == new_owner and set(new) == set(old) | signatures, 'Host method set differs')
            rebuilt = before.decode('utf-8')
            for signature in sorted(signatures):
                if signature in old:
                    original = old[signature]['text']
                    require(rebuilt.count(original) == 1, 'Ambiguous host method replacement')
                    rebuilt = rebuilt.replace(original, new[signature]['text'], 1)
                else:
                    rebuilt += '\n' + new[signature]['text']
            require(rebuilt.encode('utf-8') == raw, 'Outside-method bytes or merge order differ')
            for name in old.keys() - signatures:
                require(old[name]['text'] == new[name]['text'], 'Unselected host method changed')
                preserved += 1
            require(outside_methods(before) == outside_methods(raw), 'Host fields/annotations changed')
    require(preserved == 114, 'Expected exactly 114 preserved host methods')
    return rows


def historical_preimages():
    plan = load(HERE / 'baseline/release-plan.json')
    require(plan['previousRecord'] == PINS['previousRecord'], 'Historical reference rebound')
    previous = load(located(plan['previousRecord']['path']))
    require(previous['id'] == plan['previousRecord']['buildId'], 'Historical build identity changed')
    old = file_map(previous)
    snapshots = {'target/decoded/' + x['path']: x['beforeFile'] for x in plan['allowedChanges'] if x.get('beforeFile')}
    for target, origin in snapshots.items():
        require(sha(located(origin)) == old[target.removeprefix('target/decoded/')], 'Historical preimage changed')
    new = {}
    for row in load(PREP / 'PREPARATION.json')['rows']:
        if row['methods'] is not None and row['target'] not in snapshots:
            require(sha(located(row['target'])) == old[row['target'].removeprefix('target/decoded/')],
                    'Cannot create historical preimage from changed production')
            new[row['target']] = relative(RUN / 'historical-preimages' / row['target'])
    return snapshots, new


def metadata_projection():
    plan = load(HERE / 'baseline/release-plan.json')
    meta = load(HERE / 'baseline/aep.json')
    require(plan['reviewed'] is True and plan['enhancementRevision'] == 'V2.0.18', 'Wrong starting revision')
    old = '【增强修订】V2.0.18（SR位置诊断）'
    title = '【增强修订】V2.0.19（SR路由与父链诊断）'
    require(meta['description'].count(old) == 1, 'Wrong description preimage')
    meta['description'] = meta['description'].replace(old, title, 1)
    lines = meta['description'].splitlines(keepends=True)
    addition = ('【本轮新增】增加有界SR路由请求关联与远父层观察，帮助定位页面切换、异步调度和父容器状态。'
                '配套离线导出保留真实页码和缺失字段；本包只增强诊断，SR无渲染根因与画面恢复尚未证明。\n')
    meta['description'] = ''.join(lines[:2]) + addition + ''.join(lines[2:])
    plan['enhancementRevision'], plan['reviewed'] = REVISION, False
    require(plan['previousRecord'] == PINS['previousRecord'], 'Never advance the historical record')
    verify_versions(plan, meta)
    return plan, meta


def preflight():
    environment()
    check_sources()
    current = inventory()
    require(current == load(HERE / 'baseline/INPUTS.json'), 'Production differs from pinned V218 baseline')
    require(current == load(located(PINS['baselineFreeze']['path']))['inputs'], 'Verification baseline changed')
    rows = proposals()
    for row in load(INTEGRATION / 'INTEGRATION.json')['generatedJavaClosure']['entries']:
        path = located(row['productionPath'])
        require((sha(path) if path.exists() else None) == row['beforeSha256'], 'Generated preimage changed')
        source = Path(row['candidateArtifact'])
        require(source.resolve().is_relative_to(ROOT.resolve()), 'Candidate escaped project')
        raw = located(relative(source)).read_bytes()
        require(digest(raw) == row['candidateSha256'] and len(raw) == row['candidateBytes']
                and descriptor(raw) == row['descriptor'], 'Candidate closure hash/descriptor differs')
    for row in load(INTEGRATION / 'INTEGRATION.json')['unchangedDependencies']:
        require(sha(located(row['productionPath'])) == row['sha256'], 'Unchanged dependency drift')
    scope = check_descriptors()
    _, new = historical_preimages()
    metadata_projection()
    require(inventory() == current, 'Production changed while preparing')
    return {'status': 'pass_read_only_preflight', 'directTargets': len(rows), 'unselectedMethodsPreserved': 114,
            'expectedFeatureClasses': expected_generation()['classes'], 'expectedFeatureSources': 36,
            'newHistoricalPreimages': sorted(new), 'descriptorScan': scope,
            'previousRecord': PINS['previousRecord'], 'productionApplied': False,
            'generationPerformed': False, 'compilationPerformed': False, 'runtimeVerified': False,
            'srRecoveryProven': False, 'releaseApproved': False}


def reception(candidate_digest):
    check_candidate(candidate_digest)
    check_sources()
    row = load(RUN / 'RECEPTION.json')
    require(row['candidateToolManifestSha256'] == candidate_digest and row['candidateAccepted'] is True
            and row['status'] == 'reviewed-sources-applied-generation-pending' and row['revision'] == REVISION,
            'Wrong applied candidate reception')
    require(row['targets'] == load(PREP / 'PREPARATION.json')['rows'], 'Applied preparation scope changed')
    require(row['previousRecord'] == PINS['previousRecord'] and row['expectedGeneration'] == expected_generation(),
            'Historical record or complete generation expectations changed')
    plan, meta = metadata_projection()
    require(row['approvedDescription'] == meta['description'] and not row['releaseApproved']
            and not row['srRecoveryProven'] and not row['runtimeVerified'], 'Reception scope upgraded')
    require(load(RUN / 'INPUTS-BEFORE.json') == load(HERE / 'baseline/INPUTS.json'), 'Application baseline changed')
    for target in row['targets']:
        require(sha(located(target['target'])) == target['afterSha256'], 'Applied direct target drift')
    return row


def check_generation(path, received):
    generation = load(path)
    expected = received['expectedGeneration']
    require(generation['schema'] == 'feature-generation-report-v1' and generation['status'] == 'passed'
            and generation['installed'] is True and generation['inputsUnchanged'] is True
            and generation['stubInDex'] is False, 'Complete generation failed or not installed')
    require(len(generation['sources']) == expected['sources'] and
            len(generation['generated']) == len(generation['dexClasses']) == expected['classes'],
            'Incomplete or duplicate generation closure')
    sources = {x['path']: x['sha256'] for x in generation['sources']}
    generated = {x['path']: x['sha256'] for x in generation['generated']}
    owners = {x['path']: x['class'] for x in generation['generated']}
    require(len(sources) == expected['sources'] and sources == expected['sourceSha256'], 'Java source set differs')
    require(len(generated) == expected['classes'] and generated == expected['generatedSha256']
            and owners == expected['descriptors'], 'Generated bytes/descriptors differ from reviewed full closure')
    require(set(generation['dexClasses']) == set(owners.values()), 'Actual generated DEX class set differs')
    require(generation['commands'] and all(x['exitCode'] == 0 for x in generation['commands']), 'Generation command failed')
    require(not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors'],
            'Generation closure/static errors')
    for target, value in {**sources, **generated}.items():
        require(sha(located(target)) == value, 'Actual generated/source bytes drift')
    for item in generation['generated']:
        require(sha(located(item['generatedPath'])) == item['sha256'], 'Generated work copy changed')
    require(generation['configuration']['path'] == 'metadata/feature-generation.json'
            and generation['configuration']['sha256'] == PINS['readPins']['metadata/feature-generation.json'],
            'Generation OEM-protection configuration changed')
    return generation


def merge_evidence(destination, rows):
    """Combine fixed evidence without replacing a prior assertion for the same path."""
    require(isinstance(rows, dict), 'Evidence must be a path/digest mapping')
    for name, value in rows.items():
        located(name)
        require(isinstance(value, str) and re.fullmatch('[0-9a-f]{64}', value) is not None,
                'Invalid evidence digest: ' + name)
        require(name not in destination or destination[name] == value, 'Conflicting evidence digest: ' + name)
        destination[name] = value


def bind_evidence(rows):
    for name, value in rows.items():
        require(sha(located(name)) == value, 'Immutable evidence changed: ' + name)


def bound_report(reference):
    require(isinstance(reference, dict) and set(reference) == {'report', 'sha256'}, 'Wrong report reference schema')
    path = located(reference['report'])
    raw = path.read_bytes()
    require(digest(raw) == reference['sha256'], 'Fixed report changed: ' + reference['report'])
    return json.loads(raw)


def check_combined_reports(generation_reference, combined_reference, pointer_reference):
    """Use the exact finalize-bound chain, including the actual assembly output."""
    generation = bound_report(generation_reference)
    combined = bound_report(combined_reference)
    require(pointer_reference['report'] == relative(RUN / 'verification.json'), 'Wrong combined pointer path')
    pointer = bound_report(pointer_reference)
    require(pointer['status'] == 'passed' and pointer['report'] == combined_reference['report']
            and pointer['sha256'] == combined_reference['sha256'], 'Combined pointer binding changed')
    require(combined['status'] == 'passed' and combined['featureReport'] == generation_reference['report']
            and combined['featureReportSha256'] == generation_reference['sha256'], 'Combined generation binding failed')
    require(not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers'],
            'Combined platform/ABI checks failed')
    require(combined['commands'] and all(x['exitCode'] == 0 for x in combined['commands']), 'Combined command failed')
    require(isinstance(combined['inputs'], dict) and combined['inputs'], 'Combined actual inputs missing')
    bind_evidence(combined['inputs'])
    combined_dex = located(combined_reference['report']).parent / 'combined.dex'
    require(sha(combined_dex) == combined['assembledDexSha256'], 'Actual combined assembly output changed')
    require(generation['dex'] and all(sha(located(x['path'])) == x['sha256'] for x in generation['dex']),
            'Actual complete generation DEX changed')
    return generation, combined


def production_core_artifacts(receipt):
    """Return mandatory final-review/freeze evidence from the actual production schemas."""
    generation, combined = check_combined_reports(receipt['featureGeneration'], receipt['combinedVerification'],
                                                 receipt['combinedPointer'])
    core = {}
    merge_evidence(core, {
        relative(RUN / 'production-verification.json'): sha(RUN / 'production-verification.json'),
        relative(RUN / 'RECEPTION.json'): receipt['receptionSha256'],
        relative(HERE / 'SHA256.json'): receipt['candidateToolManifestSha256'],
    })
    for reference in (receipt['featureGeneration'], receipt['combinedVerification'], receipt['combinedPointer']):
        merge_evidence(core, {reference['report']: reference['sha256']})
    for item in generation['dex']:
        merge_evidence(core, {item['path']: item['sha256']})
    merge_evidence(core, {relative(located(receipt['combinedVerification']['report']).parent / 'combined.dex'):
                         combined['assembledDexSha256']})
    bind_evidence(core)
    return core
