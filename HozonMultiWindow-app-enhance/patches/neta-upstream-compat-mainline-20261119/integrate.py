"""Exact source application and generated-artifact integration, never an APK or device runner."""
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
A = R / 'patches/neta-upstream-compat-20261119/author-r3'
AUDIT = R / 'patches/neta-upstream-contract-audit-20261119/root'
BASE = AUDIT / 'PRODUCTION-BASELINE.json'
PREVIOUS = R / 'patches/neta-session-lyrics-mainline-20261119'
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


def inventory():
    result = {'target/decoded/' + path: value for path, value in current_inputs().items()}
    for directory, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        for path in (R / directory).rglob(pattern):
            result[path.relative_to(R).as_posix()] = sha(path)
    return dict(sorted(result.items()))


def preserve():
    for path, row in read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles'].items():
        assert sha(R / path) == row['sha256'] and (R / path).stat().st_size == row['bytes'], path


def check_pins(rows):
    for row in rows:
        path = Path(row['path'])
        path = path if path.is_absolute() else R / path
        assert sha(path) == row['sha256'] and ('bytes' not in row or path.stat().st_size == row['bytes']), str(path)


def apply():
    baseline = read(BASE)
    assert baseline['head'] == '596b4ec1a9f8df217f050b14a39d6e97d23219b5'
    assert baseline['inputCount'] == 14737 and inventory() == baseline['inputs']
    assert subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=R).decode().strip() == baseline['head']
    assert not subprocess.check_output(['git', 'diff', '--cached', '--name-only'], cwd=R)
    reviews = []
    for axis in ['standards', 'spec']:
        folder = R / 'patches/neta-upstream-compat-20261119' / (axis + '-r3')
        # Each reviewer independently seals source and real generated-artifact reception.
        for name in ['SOURCE-RESULT.json', 'GENERATED-RESULT.json']:
            path = folder / name
            result = read(path)
            assert result['findings'] == [] and all(result['counts'][level] == 0 for level in ['P1', 'P2', 'P3'])
            assert result['accepted'] is True if 'accepted' in result else result['verdict'].startswith('ACCEPT')
            pin_path = folder / result['inputPins']
            check_pins(read(pin_path)['inputs'])
            reviews.extend([pin(path), pin(pin_path)])
    seal = read(A / 'SOURCE-SEAL.json')
    assert sha(A / 'SOURCE-SEAL.json') == '3f085b21777358d228f23c3a8844a02d4021f47e2716aac5f9f7c60ceadc9026'
    assert len(seal['changedFiles']) == 2
    for row in seal['sourceClosure']:
        assert sha(R / row['path']) == row['sha256']
    verified = read(A / 'VERIFICATION.json')
    assert sha(A / 'VERIFICATION.json') == '740850a8c6ff10a754e96c97741dd6ae76900e2459e1dea7cc9678a3c7415a4a'
    assert verified['staticStatus'] == 'passed' and verified['authorStaticAccepted'] is True
    candidate_path = A / 'candidate-generation-wyhy_p7b/report.json'
    generation_pin = next(row for row in verified['artifacts'] if row['path'] == candidate_path.relative_to(R).as_posix())
    assert sha(candidate_path) == generation_pin['sha256'] == '753cdcbb1263c47a5d9aad5ede09ba83e7d33977e294346ec7f1872d0d155231'
    candidate = read(candidate_path)
    assert candidate['status'] == 'passed' and candidate['installed'] is False
    assert candidate['inputsUnchanged'] and not candidate['stubInDex']
    assert len(candidate['sources']) == 49 and len(candidate['generated']) == 211
    validation = read(A / 'validation/REPORT.json')
    assert validation['status'] == 'passed' and validation['sourceGenerationSha256'] == sha(candidate_path)
    assert validation['strictDebugOnlyReadbackEqual'] and validation['actualTargetUnchangedDuringValidation']
    assert len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands'])
    abi = read(A / 'validation/SDK-ACTUAL-HOST-ABI.json')
    assert not abi['errors'] and not abi['unresolvedInheritedMembers']
    assert read(A / 'validation/READBACK-MISMATCHES.json') == []
    for row in candidate['generated']:
        assert sha(R / row['generatedPath']) == row['sha256']
    assert not (P / 'APPLICATION.json').exists()
    before = P / 'before'
    assert not before.exists()
    for relative in ['metadata/release-plan.json'] + [row['productionPath'] for row in seal['changedFiles']]:
        path = before / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes((R / relative).read_bytes())
    preserve()
    sources = {}
    for row in seal['changedFiles']:
        target = R / row['productionPath']
        assert sha(target) == row['baselineSha256'] and sha(R / row['candidatePath']) == row['candidateSha256']
        target.write_bytes((R / row['candidatePath']).read_bytes())
        sources[row['productionPath']] = sha(target)
    expected = dict(baseline['inputs']); expected.update(sources)
    assert inventory() == expected
    save(P / 'APPLICATION.json', dict(status='reviewed_upstream_compat_sources_applied', sources=sources,
        reviews=reviews, candidateManifest=pin(A / 'SOURCE-SEAL.json'), candidateVerification=pin(A / 'VERIFICATION.json'),
        candidateGeneration=pin(candidate_path), baseline=pin(BASE), runtimeVerified=False))
    print(json.dumps(dict(status='applied', sources=len(sources))))


def generate():
    application = read(P / 'APPLICATION.json')
    check_pins(application['reviews'])
    expected = dict(read(BASE)['inputs']); expected.update(application['sources'])
    assert inventory() == expected and len(expected) == 14737
    preserve()
    adapter_source = PREVIOUS / 'regenerate_features_relative_r2.py'
    assert sha(adapter_source) == 'ab108a2081cbc4f39d3b4181d447b71e74d66f17fdf2df3a505db93e09e6c907'
    source = adapter_source.read_text('utf-8')
    assert source.count('totalGenerationAttempt=2') == 1
    source = source.replace('totalGenerationAttempt=2', 'totalGenerationAttempt=1')
    adapter = P / 'regenerate_features_relative.py'
    assert not adapter.exists() and not (P / 'PRODUCTION-GENERATION.json').exists()
    adapter.write_text(source, encoding='utf-8', newline='\n')
    env = os.environ.copy(); env['PYTHONDONTWRITEBYTECODE'] = '1'
    command = [sys.executable, '-X', 'utf8', '-B', str(adapter), '--install']
    result = subprocess.run(command, cwd=R, env=env, capture_output=True, creationflags=subprocess.CREATE_NO_WINDOW)
    for label, data in [('stdout', result.stdout), ('stderr', result.stderr)]:
        (P / ('production-generation.' + label + '.txt')).write_bytes(data)
    receipt = dict(command=command, exitCode=result.returncode, productionGeneratorExecutions=1,
        adapter=pin(adapter), adapterTemplate=pin(adapter_source), application=pin(P / 'APPLICATION.json'))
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
    assert production['status'] == candidate['status'] == 'passed'
    assert production['installed'] is True and candidate['installed'] is False
    for value in [production, candidate, previous]:
        assert value['inputsUnchanged'] and not value['stubInDex']
        assert all(row['exitCode'] == 0 for row in value['commands'])
        assert not value['closure']['unresolvedClasses'] and not value['staticChecks']['errors']
        for row in value['generated']:
            assert sha(R / row['generatedPath']) == row['sha256']
    candidate_sources = {'target/java/' + row['path'].split('/target/java/', 1)[1]: row['sha256'] for row in candidate['sources']}
    assert len(candidate_sources) == 49
    assert {row['path']: row['sha256'] for row in production['sources']} == candidate_sources
    assert all(sha(R / path) == digest for path, digest in candidate_sources.items())
    current = {row['class']: row for row in production['generated']}
    isolated = {row['class']: row for row in candidate['generated']}
    old = {row['class']: row for row in previous['generated']}
    assert len(current) == 211 and current.keys() == isolated.keys() == old.keys()
    assert all(row['sha256'] == isolated[owner]['sha256'] == sha(R / row['path']) for owner, row in current.items())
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
    changes = []
    families = ['Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics', 'Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics']
    for owner, row in sorted(current.items()):
        if row['sha256'] == old[owner]['sha256']:
            continue
        before, after = canonical(R / old[owner]['generatedPath']), canonical(R / row['generatedPath'])
        semantic = before != after
        assert not semantic or any(owner == family + ';' or owner.startswith(family + '$') for family in families), owner
        changes.append(dict(owner=owner, path=row['path'], beforeSha256=old[owner]['sha256'], afterSha256=row['sha256'],
            semanticChanged=semantic, methodsAdded=sorted(after[2].keys() - before[2].keys()),
            methodsRemoved=sorted(before[2].keys() - after[2].keys()),
            methodsChanged=sorted(key for key in before[2].keys() & after[2].keys() if before[2][key] != after[2][key]),
            fieldsChanged=before[1][1] != after[1][1], otherClassRowsChanged=before[1][0] != after[1][0]))
    result = dict(status='all_production_classes_match_reviewed_candidate', generation=pin(gp),
        candidateGeneration=application['candidateGeneration'], previousGeneration=pin(previous_path),
        sources=49, generatedClasses=211, rawChangedClasses=len(changes),
        semanticChangedClasses=sum(row['semanticChanged'] for row in changes), classes=changes,
        addedClasses=[], removedClasses=[], runtimeVerified=False)
    save(P / 'GENERATED-DELTAS.json', result)
    template = PREVIOUS / 'validate_production_r2.py'
    source = template.read_text('utf-8')
    assert source.count('PRODUCTION-GENERATION-R2-EXECUTION.json') == 1
    source = source.replace('PRODUCTION-GENERATION-R2-EXECUTION.json', 'PRODUCTION-GENERATION.json')
    (P / 'validate_production.py').write_text(source, encoding='utf-8', newline='\n')
    save(P / 'VALIDATION-TEMPLATE.json', dict(template=pin(template), adaptations=['generation execution receipt filename only'],
        driver=pin(P / 'validate_production.py')))
    print(json.dumps({key: result[key] for key in ['status', 'rawChangedClasses', 'semanticChangedClasses']}))


def finalize():
    from release_contract import load_plan, verify_versions, check_changes, check_feature_generation, check_historical_hosts
    execution = read(P / 'PRODUCTION-GENERATION.json'); gp = R / execution['report']
    assert sha(gp) == execution['sha256']
    deltas = read(P / 'GENERATED-DELTAS.json')
    validation = P / 'validation-candidate'; v = read(validation / 'REPORT.json')
    assert v['status'] == 'passed' and v['sourceGenerationSha256'] == sha(gp)
    assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
    assert v['selectedClasses'] == v['generatedClasses'] == 211
    assert v['actualTargetDefinitions'] == 11316 and v['sdkDefinitions'] == 6270
    assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
    assert read(validation / 'READBACK-MISMATCHES.json') == []
    abi = read(validation / 'SDK-ACTUAL-HOST-ABI.json')
    assert not abi['errors'] and not abi['unresolvedInheritedMembers']
    assert sha(validation / 'candidate-host.dex') == v['assembledDexSha256']
    required = {gp.resolve(), (P / 'GENERATED-DELTAS.json').resolve(), Path(__file__).resolve(), (P / 'validate_production.py').resolve()}
    required.update((validation / name).resolve() for name in ['REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'ACTUAL-HOST-INPUTS.json', 'READBACK-MISMATCHES.json'])
    reviews = []
    for axis in ['standards', 'spec']:
        path = R / 'patches/neta-upstream-compat-20261119' / (axis + '-r3') / 'PRODUCTION-RECEPTION.json'
        result = read(path)
        assert result['accepted'] is True and result['generationSha256'] == sha(gp) and result['findings'] == []
        assert all(result[level] == 0 for level in ['P1', 'P2', 'P3'])
        check_pins(result['inputPins'])
        assert required <= {(R / row['path']).resolve() for row in result['inputPins']}
        reviews.append(pin(path))
    preserve()
    plan_path = R / 'metadata/release-plan.json'
    before = (P / 'before/metadata/release-plan.json').read_bytes()
    assert plan_path.read_bytes() == before and b'\r\n' not in before
    plan = read(plan_path); old_plan = read(plan_path)
    assert plan['reviewed'] is False and len(plan['allowedChanges']) == 252
    record = read(R / plan['previousRecord']['path'])
    assert sha(R / plan['previousRecord']['path']) == plan['previousRecord']['sha256']
    original, current = file_map(record), current_inputs()
    actual = {key for key in original.keys() | current.keys() if original.get(key) != current.get(key)}
    allowed = {row['path']: row.copy() for row in plan['allowedChanges']}
    assert actual == allowed.keys() and len(actual) == 252
    changed = {row['path'].removeprefix('target/decoded/') for row in deltas['classes']}
    updated = set()
    for relative in actual:
        row = allowed[relative]
        if row['afterSha256'] == current[relative]:
            continue
        assert relative in changed
        row['afterSha256'] = current[relative]
        if row['beforeSha256'] is not None and relative.endswith('.smali'):
            old = (R / row['beforeFile']).read_bytes(); new = (R / 'target/decoded' / relative).read_bytes()
            assert hashlib.sha256(old).hexdigest() == row['beforeSha256']
            row['methods'] = method_delta(old, new)
            row['outsideMethodsBeforeSha256'] = hashlib.sha256(outside_methods(old).encode()).hexdigest()
            row['outsideMethodsAfterSha256'] = hashlib.sha256(outside_methods(new).encode()).hexdigest()
        updated.add(relative)
    assert updated == changed
    plan['allowedChanges'] = [allowed[row['path']] for row in plan['allowedChanges']]
    plan['featureGeneration'] = dict(report=execution['report'], sha256=sha(gp))
    assert {key for key in plan if plan[key] != old_plan[key]} == {'allowedChanges', 'featureGeneration'}
    encoded = (json.dumps(plan, ensure_ascii=False, indent=2) + '\n').encode('utf-8')
    baseline = read(BASE)['inputs']; inputs = inventory(); application = read(P / 'APPLICATION.json')
    expected = set(application['sources']) | {row['path'] for row in deltas['classes']}
    assert len(inputs) == len(baseline) == 14737
    assert {path for path in baseline.keys() | inputs.keys() if baseline.get(path) != inputs.get(path)} == expected
    verify_versions(plan, read(R / 'metadata/aep.json'))
    assert len(check_changes(plan, record, current)) == 252
    check_feature_generation(plan)
    protected, overlays = check_historical_hosts(plan)
    assert len(protected) == 14
    plan_path.write_bytes(encoded)
    _, checked, previous = load_plan(ready=False)
    assert checked == plan and previous == record
    inputs['metadata/release-plan.json'] = sha(plan_path)
    save(P / 'PRODUCTION-INPUTS-FINAL.json', dict(sorted(inputs.items())))
    receipt = dict(status='upstream_compat_static_integration_verified', sources=49, generatedClasses=211,
        generation=pin(gp), rawChangedClasses=deltas['rawChangedClasses'], semanticChangedClasses=deltas['semanticChangedClasses'],
        actualHostDefinitions=11316, sdkDefinitions=6270, strictReadbackEqual=True, generatedReviews=reviews,
        changedProductionInputs=sorted(expected | {'metadata/release-plan.json'}), productionInputs=14737,
        cumulativeAllowedChanges=252, historicalProtected=14, historicalHostOverlays=overlays, unrelatedFilesPreserved=3,
        reviewed=False, releaseApproved=False, fullApkBuilt=False, runtimeVerified=False, incidentRootCauseConfirmed=False,
        unitTestsRun=False, deviceOperations=0)
    save(P / 'INTEGRATION.json', receipt)
    print(json.dumps({key: receipt[key] for key in ['status', 'rawChangedClasses', 'productionInputs', 'runtimeVerified']}))


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert Path(sys.executable).resolve() == Path(read(R / 'metadata/local-tools.json')['python']).resolve()
assert len(sys.argv) == 2 and sys.argv[1] in ['apply', 'generate', 'inspect', 'finalize']
globals()[sys.argv[1]]()
