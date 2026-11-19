"""Apply only reviewed C03 files and verify actual generated output; no APK or device actions."""
from pathlib import Path
import ast
import hashlib
import json
import os
import re
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
A = R / 'patches/oem-coldstart-compat-20261119/author-r3'
PREVIOUS = R / 'patches/neta-upstream-compat-mainline-20261119'
SOURCE_SEAL = '76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d'
sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]
from release_contract import current_inputs, file_map, method_delta, outside_methods
from snapshot_log_methods import parse_methods
from aep_runtime import canonical_smali


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def pin(path):
    return dict(path=path.relative_to(R).as_posix(), sha256=sha(path), bytes=path.stat().st_size)


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def check_pins(rows):
    for row in rows:
        path = Path(row['path'])
        path = path if path.is_absolute() else R / path
        assert sha(path) == row['sha256'], str(path)
        assert 'bytes' not in row or path.stat().st_size == row['bytes'], str(path)


def inventory():
    result = {'target/decoded/' + path: value for path, value in current_inputs().items()}
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        for path in (R / folder).rglob(pattern):
            result[path.relative_to(R).as_posix()] = sha(path)
    return dict(sorted(result.items()))


def preserve():
    for relative, row in read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles'].items():
        assert sha(R / relative) == row['sha256'] and (R / relative).stat().st_size == row['bytes']


def reviews(name, required):
    result_pins = []
    for axis in ['standards', 'spec']:
        folder = R / 'patches/oem-coldstart-compat-20261119' / axis / 'r3'
        path = folder / name
        result = read(path)
        assert result['accepted'] is True and result['findings'] == []
        counts = result.get('counts', result)
        assert all(counts[level] == 0 for level in ['P1', 'P2', 'P3'])
        pins_path = R / result['inputPinsFile']
        assert pins_path.parent.resolve() == folder.resolve()
        assert sha(pins_path) == result['inputPinsSha256']
        rows = read(pins_path)
        rows = rows['inputs'] if isinstance(rows, dict) else rows
        assert len(rows) == result['inputPinsCount']
        check_pins(rows)
        assert required <= {(R / row['path']).resolve() for row in rows}
        result_pins += [pin(path), pin(pins_path)]
    return result_pins


def apply():
    baseline = read(P / 'BASELINE.json')
    assert baseline['head'] == '2eb23e0aa1793c684a035aeeeb38e3f3a490fc73'
    assert subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=R).decode().strip() == baseline['head']
    assert not subprocess.check_output(['git', 'diff', '--cached', '--name-only'], cwd=R)
    before_inputs = read(P / 'PRODUCTION-INPUTS-BEFORE.json')
    check_pins([baseline['carriedInventory']])
    assert before_inputs == read(R / baseline['carriedInventory']['path'])
    assert len(before_inputs) == baseline['inputCount'] == 14737 and inventory() == before_inputs
    assert sha(A / 'SOURCE-SEAL.json') == SOURCE_SEAL
    seal = read(A / 'SOURCE-SEAL.json')
    assert len(seal['changedFiles']) == 5 and len(seal['sourceClosure']) == 50 and len(seal['hostClosure']) == 3
    check_pins(seal['sourceClosure'] + seal['hostClosure'])
    verification = read(A / 'VERIFICATION.json')
    assert verification['staticStatus'] == 'passed' and verification['authorStaticAccepted'] is True
    check_pins(verification['artifacts'])
    gp = R / verification['generation']['path']
    g = read(gp)
    assert sha(gp) == verification['generation']['sha256']
    assert g['status'] == 'passed' and g['installed'] is False and g['inputsUnchanged'] and not g['stubInDex']
    assert len(g['sources']) == 50 and all(row['exitCode'] == 0 for row in g['commands'])
    assert not g['closure']['unresolvedClasses'] and not g['staticChecks']['errors']
    for row in g['generated']:
        assert sha(R / row['generatedPath']) == row['sha256']
    v = read(A / 'validation/REPORT.json')
    assert v['status'] == 'passed' and v['sourceGenerationSha256'] == sha(gp)
    assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
    assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
    assert v['hostClasses'] == 3 and v['selectedClasses'] == len(g['generated']) + 3
    abi = read(A / 'validation/SDK-ACTUAL-HOST-ABI.json')
    assert not abi['errors'] and not abi['unresolvedInheritedMembers']
    assert read(A / 'validation/READBACK-MISMATCHES.json') == []
    cfg_path = A / 'CONFIGURATION-BINDING.json'
    cfg = read(cfg_path)
    assert cfg['sourceSealSha256'] == SOURCE_SEAL and cfg['changedValues'] == 4
    assert cfg['allOtherBytesRetained'] and cfg['replacementReversalByteEqual']
    check_pins([cfg['productionConfiguration'], cfg['candidateConfiguration']])
    old = (R / cfg['productionConfiguration']['path']).read_bytes()
    new = (R / cfg['candidateConfiguration']['path']).read_bytes()
    # MSM appears twice in the original config: replace the three unique hashes exactly four times.
    replacements = {(row['before'], row['after']) for row in cfg['changes']}
    assert len(replacements) == 3
    encoded = old
    count = 0
    for left, right in replacements:
        count += encoded.count(left.encode('ascii'))
        encoded = encoded.replace(left.encode('ascii'), right.encode('ascii'))
    assert count == 4 and encoded == new and len(old) == len(new)
    required = {(A / name).resolve() for name in ['SOURCE-SEAL.json', 'CONFIGURATION-BINDING.json',
        'candidate/metadata/feature-generation.json']}
    review_pins = reviews('SOURCE-RESULT.json', required)
    required.update({gp.resolve(), (A / 'VERIFICATION.json').resolve(), (A / 'validation/REPORT.json').resolve(),
        (A / 'validation/SDK-ACTUAL-HOST-ABI.json').resolve(), (A / 'validation/READBACK-MISMATCHES.json').resolve()})
    review_pins += reviews('GENERATED-RESULT.json', required)
    review_pins += reviews('TOOLS-RESULT.json', {(P / name).resolve() for name in
        ['integrate.py', 'prepare_validation.py', 'prepare_commit.py', 'verify_commit.py']})
    changed = list(seal['changedFiles']) + [dict(productionPath=cfg['productionConfiguration']['path'],
        baselineSha256=cfg['productionConfiguration']['sha256'], candidatePath=cfg['candidateConfiguration']['path'],
        candidateSha256=cfg['candidateConfiguration']['sha256'])]
    assert len({row['productionPath'] for row in changed}) == 6
    for row in changed:
        target = R / row['productionPath']
        assert (sha(target) if target.exists() else None) == row['baselineSha256']
        assert sha(R / row['candidatePath']) == row['candidateSha256']
    assert not (P / 'before').exists() and not (P / 'APPLICATION.json').exists()
    preserve()
    for relative in ['metadata/release-plan.json'] + [row['productionPath'] for row in changed if row['baselineSha256'] is not None]:
        path = P / 'before' / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes((R / relative).read_bytes())
    applied = {}
    for row in changed:
        target = R / row['productionPath']
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes((R / row['candidatePath']).read_bytes())
        applied[row['productionPath']] = sha(target)
    expected = dict(before_inputs)
    expected.update(applied)
    assert inventory() == expected
    save(P / 'APPLICATION.json', dict(status='reviewed_c03_sources_hosts_configuration_applied', applied=applied,
        reviews=review_pins, candidateManifest=pin(A / 'SOURCE-SEAL.json'), candidateVerification=pin(A / 'VERIFICATION.json'),
        candidateGeneration=pin(gp), baseline=pin(P / 'BASELINE.json'), runtimeVerified=False))
    print(json.dumps(dict(status='applied', files=len(applied))))


def generate():
    application = read(P / 'APPLICATION.json')
    check_pins(application['reviews'])
    expected = read(P / 'PRODUCTION-INPUTS-BEFORE.json')
    expected.update(application['applied'])
    assert inventory() == expected
    preserve()
    template = PREVIOUS / 'regenerate_features_relative.py'
    assert sha(template) == '28430e6a7e0d87bbde272f3057014aef8c1f8ffb84b663de995093b92bd2b24c'
    adapter = P / template.name
    assert not adapter.exists() and not (P / 'PRODUCTION-GENERATION.json').exists()
    adapter.write_bytes(template.read_bytes())
    command = [sys.executable, '-X', 'utf8', '-B', str(adapter), '--install']
    env = os.environ.copy()
    env['PYTHONDONTWRITEBYTECODE'] = '1'
    result = subprocess.run(command, cwd=R, env=env, capture_output=True, creationflags=subprocess.CREATE_NO_WINDOW)
    for label, data in [('stdout', result.stdout), ('stderr', result.stderr)]:
        (P / ('production-generation.' + label + '.txt')).write_bytes(data)
    receipt = dict(command=command, exitCode=result.returncode, productionGeneratorExecutions=1,
        adapter=pin(adapter), adapterTemplate=pin(template), application=pin(P / 'APPLICATION.json'))
    if result.returncode == 0:
        output = json.loads(result.stdout.decode('utf-8').splitlines()[-1])
        assert output['status'] == 'passed' and output['installed'] is True
        assert sha(R / output['report']) == output['sha256']
        receipt.update(report=output['report'], sha256=output['sha256'])
    save(P / 'PRODUCTION-GENERATION.json', receipt)
    assert result.returncode == 0, 'Inspect retained generator output'
    print(json.dumps(receipt))


def inspect():
    execution = read(P / 'PRODUCTION-GENERATION.json')
    gp = R / execution['report']
    assert execution['exitCode'] == 0 and sha(gp) == execution['sha256']
    production = read(gp)
    application = read(P / 'APPLICATION.json')
    candidate = read(R / application['candidateGeneration']['path'])
    previous_path = R / read(PREVIOUS / 'INTEGRATION.json')['generation']['path']
    previous = read(previous_path)
    assert production['installed'] is True and candidate['installed'] is False
    for value in [production, candidate, previous]:
        assert value['status'] == 'passed' and value['inputsUnchanged'] and not value['stubInDex']
        assert all(row['exitCode'] == 0 for row in value['commands'])
        assert not value['closure']['unresolvedClasses'] and not value['staticChecks']['errors']
        for row in value['generated']:
            assert sha(R / row['generatedPath']) == row['sha256']
    seal = read(A / 'SOURCE-SEAL.json')
    candidate_sources = {'target/java/' + row['path'].split('/target/java/', 1)[1]: row['sha256'] for row in candidate['sources']}
    assert len(candidate_sources) == 50
    assert {row['path']: row['sha256'] for row in production['sources']} == candidate_sources
    assert all(sha(R / path) == digest for path, digest in candidate_sources.items())
    current = {row['class']: row for row in production['generated']}
    isolated = {row['class']: row for row in candidate['generated']}
    old = {row['class']: row for row in previous['generated']}
    assert current.keys() == isolated.keys() and old.keys() <= current.keys()
    assert all(row['sha256'] == isolated[owner]['sha256'] == sha(R / row['path']) for owner, row in current.items())
    for row in seal['hostClosure']:
        relative = row['path'].split('/candidate/', 1)[1]
        assert sha(R / relative) == row['sha256']
    changes = []
    audited = read(A / 'GENERATED-INVENTORY.json')
    author_map = {row['class']: row for row in audited['inventory']}
    assert current.keys() == author_map.keys()
    canonical_source = R / 'scripts/verify_release.py'
    nodes = [node for node in ast.parse(canonical_source.read_bytes()).body
        if isinstance(node, ast.FunctionDef) and node.name in ['canonical_class', 'normalized']
        or isinstance(node, ast.Assign) and any(isinstance(target, ast.Name) and target.id in ['_const4_literal', '_const16_literal'] for target in node.targets)]
    assert len(nodes) == 4
    namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
        _historical_normalized=lambda text, signature: (canonical_smali(text), None))
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(canonical_source), 'exec'), namespace)

    def canonical(path):
        return namespace['canonical_class'](path.read_bytes(), namespace['normalized'], canonical_smali)

    families = ['Lcom/hozonauto/netahome/dockcard/media/sources/' + name for name in ['SourceRuntime', 'OemConnectionRecovery']]
    for owner, row in sorted(current.items()):
        prior = old.get(owner, {}).get('sha256')
        audit = author_map[owner]
        assert audit['baselineSha256'] == prior and audit['sha256'] == row['sha256']
        if row['sha256'] != prior:
            semantic = prior is None or canonical(R / old[owner]['generatedPath']) != canonical(R / row['generatedPath'])
            assert semantic == audit['strictCanonicalChanged']
            assert not semantic or any(owner == family + ';' or owner.startswith(family + '$') for family in families), owner
            changes.append(dict(owner=owner, path=row['path'], beforeSha256=prior, afterSha256=row['sha256'],
                newClass=prior is None, semanticChanged=semantic))
    assert len(changes) == audited['rawDeltaCount']
    assert sum(row['semanticChanged'] for row in changes) == audited['strictCanonicalDeltaCount']
    save(P / 'GENERATED-DELTAS.json', dict(status='all_production_classes_match_reviewed_candidate', generation=pin(gp),
        candidateGeneration=application['candidateGeneration'], previousGeneration=pin(previous_path), sources=50,
        generatedClasses=len(current), rawChangedClasses=len(changes), semanticChangedClasses=sum(row['semanticChanged'] for row in changes),
        classes=changes, addedClasses=sorted(current.keys() - old.keys()), removedClasses=[], runtimeVerified=False))
    print(json.dumps(dict(status='candidate_exact_match', sources=50, generatedClasses=len(current), rawChangedClasses=len(changes))))


def finalize():
    from release_contract import load_plan, verify_versions, check_changes, check_feature_generation, check_historical_hosts
    execution = read(P / 'PRODUCTION-GENERATION.json')
    gp = R / execution['report']
    assert sha(gp) == execution['sha256']
    g = read(gp)
    deltas = read(P / 'GENERATED-DELTAS.json')
    validation = P / 'validation'
    v = read(validation / 'REPORT.json')
    assert v['status'] == 'passed' and v['sourceGenerationSha256'] == sha(gp)
    assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
    assert v['generatedClasses'] == len(g['generated']) and v['hostClasses'] == 3
    assert v['selectedClasses'] == v['generatedClasses'] + 3
    assert v['sdkDefinitions'] == 6270
    assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
    assert read(validation / 'READBACK-MISMATCHES.json') == []
    abi = read(validation / 'SDK-ACTUAL-HOST-ABI.json')
    assert not abi['errors'] and not abi['unresolvedInheritedMembers']
    assert sha(validation / 'candidate-host.dex') == v['assembledDexSha256']
    required = {gp.resolve(), (P / 'GENERATED-DELTAS.json').resolve(), Path(__file__).resolve(), (P / 'validate_production.py').resolve()}
    required.update((validation / name).resolve() for name in ['REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'ACTUAL-HOST-INPUTS.json', 'READBACK-MISMATCHES.json'])
    review_pins = reviews('PRODUCTION-RECEPTION.json', required)
    preserve()
    plan_path = R / 'metadata/release-plan.json'
    before = (P / 'before/metadata/release-plan.json').read_bytes()
    assert plan_path.read_bytes() == before and b'\r\n' not in before
    plan = read(plan_path)
    old_plan = read(plan_path)
    assert plan['reviewed'] is False and len(plan['allowedChanges']) == 252
    record = read(R / plan['previousRecord']['path'])
    assert sha(R / plan['previousRecord']['path']) == plan['previousRecord']['sha256']
    original, current = file_map(record), current_inputs()
    actual = {key for key in original.keys() | current.keys() if original.get(key) != current.get(key)}
    allowed = {row['path']: row.copy() for row in plan['allowedChanges']}
    assert allowed.keys() <= actual
    changed = {row['path'].removeprefix('target/decoded/') for row in deltas['classes']}
    host_paths = {row['productionPath'].removeprefix('target/decoded/') for row in read(A / 'SOURCE-SEAL.json')['changedFiles'] if row['productionPath'].startswith('target/decoded/')}
    assert len(host_paths) == 3
    assert actual - allowed.keys() <= changed | host_paths
    updated = set()
    for relative in sorted(actual):
        row = allowed.get(relative)
        if row is not None and row['afterSha256'] == current[relative]:
            continue
        assert relative in changed | host_paths
        row = row.copy() if row is not None else dict(path=relative, beforeSha256=original.get(relative))
        row['afterSha256'] = current[relative]
        assert row['afterSha256'] is not None
        if row['beforeSha256'] is not None and relative.endswith('.smali'):
            if 'beforeFile' not in row:
                # A newly overlaid host must still equal its trusted previous-release input before this change.
                backup = P / 'before/target/decoded' / relative
                assert sha(backup) == original[relative] == row['beforeSha256']
                row['beforeFile'] = backup.relative_to(R).as_posix()
            old, new = (R / row['beforeFile']).read_bytes(), (R / 'target/decoded' / relative).read_bytes()
            assert hashlib.sha256(old).hexdigest() == row['beforeSha256']
            row['methods'] = method_delta(old, new)
            row['outsideMethodsBeforeSha256'] = hashlib.sha256(outside_methods(old).encode()).hexdigest()
            row['outsideMethodsAfterSha256'] = hashlib.sha256(outside_methods(new).encode()).hexdigest()
        allowed[relative] = row
        updated.add(relative)
    assert updated == changed | host_paths
    old_order = [row['path'] for row in old_plan['allowedChanges']]
    plan['allowedChanges'] = [allowed[key] for key in old_order + sorted(allowed.keys() - set(old_order))]
    plan['featureGeneration'] = dict(report=execution['report'], sha256=sha(gp))
    assert {key for key in plan if plan[key] != old_plan[key]} == {'allowedChanges', 'featureGeneration'}
    inputs = inventory()
    baseline = read(P / 'PRODUCTION-INPUTS-BEFORE.json')
    application = read(P / 'APPLICATION.json')
    expected = set(application['applied']) | {row['path'] for row in deltas['classes']}
    assert {path for path in baseline.keys() | inputs.keys() if baseline.get(path) != inputs.get(path)} == expected
    assert len(inputs) == len(baseline) + 1 + len(deltas['addedClasses'])
    verify_versions(plan, read(R / 'metadata/aep.json'))
    assert len(check_changes(plan, record, current)) == len(actual)
    check_feature_generation(plan)
    protected, overlays = check_historical_hosts(plan)
    assert len(protected) == 14
    plan_path.write_bytes((json.dumps(plan, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
    _, checked, previous = load_plan(ready=False)
    assert checked == plan and previous == record
    inputs['metadata/release-plan.json'] = sha(plan_path)
    save(P / 'PRODUCTION-INPUTS-FINAL.json', dict(sorted(inputs.items())))
    receipt = dict(status='oem_c03_static_integration_verified', sources=50, generatedClasses=len(g['generated']),
        generation=pin(gp), rawChangedClasses=deltas['rawChangedClasses'], semanticChangedClasses=deltas['semanticChangedClasses'],
        addedClasses=deltas['addedClasses'], actualHostDefinitions=v['actualTargetDefinitions'], sdkDefinitions=v['sdkDefinitions'],
        strictReadbackEqual=True, generatedReviews=review_pins, changedProductionInputs=sorted(expected | {'metadata/release-plan.json'}),
        productionInputs=len(inputs), cumulativeAllowedChanges=len(actual), historicalProtected=14, historicalHostOverlays=overlays,
        unrelatedFilesPreserved=3, reviewed=False, releaseApproved=False, fullApkBuilt=False, runtimeVerified=False,
        incidentRootCauseConfirmed=False, unitTestsRun=False, deviceOperations=0)
    save(P / 'INTEGRATION.json', receipt)
    print(json.dumps({key: receipt[key] for key in ['status', 'generatedClasses', 'productionInputs', 'cumulativeAllowedChanges', 'runtimeVerified']}))


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert Path(sys.executable).resolve() == Path(read(R / 'metadata/local-tools.json')['python']).resolve()
assert len(sys.argv) == 2 and sys.argv[1] in ['apply', 'generate', 'inspect', 'finalize']
globals()[sys.argv[1]]()
