"""Independent V224 production audit. Never runs candidate entry points or Java."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import ast
import difflib
import hashlib
import importlib
import json
import re
import runpy
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/oem-package-diagnostics-mainline-20261113'
C = R / 'patches/cross-app-oem-package-diagnostics-r3-20261113'
V = R / 'patches/cross-app-oem-package-diagnostics-r3-review-20261113'
B = R / 'patches/v224-release-preparation-20261113'
M = B / 'materialized'
F = R / 'patches/v224-release-freeze-20261113'
OLD = R / 'patches/final-media-fusion-production-independent-review-20261113'
u = runpy.run_path(str(V / 'audit_fixed_r3.py'))  # Our read-only definitions, never main.
need, sha, digest, read, check_file, pure_functions, dex_owners = (
    u[n] for n in ['need', 'sha', 'digest', 'read', 'check_file', 'pure_functions', 'dex_owners'])


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def inventory():
    decoded = R / 'target/decoded'
    paths = [f for f in decoded.rglob('*') if f.is_file()
             and not any(s in {'build', 'dist', '__pycache__'} for s in f.relative_to(decoded).parts)]
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        paths.extend((R / folder).rglob(pattern))
    need(len(paths) == len(set(paths)), 'Duplicate paths')
    with ThreadPoolExecutor(max_workers=8) as pool:
        return dict(sorted(pool.map(lambda f: (f.relative_to(R).as_posix(), sha(f)), paths)))


def manifest(root, count, total, excluded):
    seal = read(root / 'SEAL.json')
    check_file(root / 'MANIFEST.json', seal['manifestSha256'])
    rows = read(root / 'MANIFEST.json')
    if isinstance(rows, dict):
        rows = [dict(path=name, **row) for name, row in rows['files'].items()]
    need(len(rows) == len({row['path'] for row in rows}) == seal['files'] == count, 'Manifest count')
    need(sum(row['bytes'] for row in rows) == seal['bytes'] == total, 'Manifest byte count')
    actual = set()
    for f in root.rglob('*'):
        need(not f.is_symlink() and not f.is_junction(), 'Linked evidence')
        if f.is_file() and f.relative_to(root).as_posix() not in excluded:
            actual.add(f.relative_to(root).as_posix())
    need(actual == {row['path'] for row in rows}, 'Manifest exact set')
    for row in rows:
        file = root / row['path']
        need(file.resolve().is_relative_to(root.resolve()), 'Evidence escape')
        check_file(file, row['sha256'], row['bytes'])


def ast_diff(a, b, path='Module', changes=None):
    changes = [] if changes is None else changes
    need(type(a) is type(b), 'AST node type changed at ' + path)
    if isinstance(a, ast.Constant):
        if a.value != b.value:
            changes.append(dict(path=path + '.value', before=a.value, after=b.value))
        need(a.kind == b.kind, 'AST constant kind')
    elif isinstance(a, ast.AST):
        need(a._fields == b._fields, 'AST fields')
        for field in a._fields:
            ast_diff(getattr(a, field), getattr(b, field), path + '.' + field, changes)
    elif isinstance(a, list):
        need(len(a) == len(b), 'AST list length')
        for index, (x, y) in enumerate(zip(a, b)):
            ast_diff(x, y, path + '[' + str(index) + ']', changes)
    else:
        need(a == b, 'Nonliteral AST change at ' + path)
    return changes


def freeze_review(pins):
    manifest(F, 26, 244591, {'MANIFEST.json', 'SEAL.json'})
    origins = read(F / 'ORIGINS.json')['files']
    for name, row in origins.items():
        check_file(R / name, row['sha256'], row['bytes'])
        need((F / 'sources' / name).read_bytes() == (R / name).read_bytes(), 'Origin bytes')
    proof = read(F / 'AST-ADAPTATION.json')
    old = R / proof['source']
    check_file(old, proof['sourceSha256'])
    check_file(F / 'freeze_inputs.py', proof['candidateSha256'])
    changes = ast_diff(ast.parse(old.read_bytes()), ast.parse((F / 'freeze_inputs.py').read_bytes()))
    need(changes == proof['constantChanges'] and len(changes) == 25, 'Exact25 literal adaptations')
    names = [n.name for n in ast.parse(old.read_bytes()).body if isinstance(n, ast.FunctionDef)]
    need(names == proof['functionNamesUnchanged'] and len(names) == 25, '25 function structures')
    for name, item in proof['preparationHelpers'].items():
        check_file(R / item['source'], item['sourceSha256'])
        check_file(F / name, item['candidateSha256'])
        check_file(F / (name + '.diff'), item['diffSha256'])
        # These two preparation helpers intentionally add V224-specific checks and
        # therefore are not constant-only AST adaptations. Their exact source,
        # candidate, and pinned unified diff are checked above; syntax is the
        # remaining independent structural gate.
        ast.parse((R / item['source']).read_bytes())
        ast.parse((F / name).read_bytes())
    check_file(F / 'freeze_inputs.py.diff', proof['sourceDiffSha256'])
    # Manual full-function review is recorded in FREEZE-DRIVER-REVIEW.json at closeout.
    return dict(candidateDriverSha256=sha(F / 'freeze_inputs.py'), candidateManifestSha256=sha(F / 'MANIFEST.json'),
        candidateSealSha256=sha(F / 'SEAL.json'), originDriverSha256=sha(old),
        literalChanges=changes, unchangedFunctionNames=names, payloads=26, payloadBytes=244591,
        inventoryStaticEquivalenceReviewed=True, inventoryRuntimeEquivalenceExecuted=False,
        approveExecuted=False, freezeExecuted=False, candidateCodeExecuted=False)


def metadata(current, generation, gp, rc):
    prepared = read(B / 'INPUTS.json')
    for name, row in prepared['inputs'].items():
        check_file(B / 'before' / name, row['sha256'], row['bytes'])
        if name not in {'metadata/release-plan.json', 'metadata/aep.json'}:
            check_file(R / name, row['sha256'], row['bytes'])
    for name, pin in read(M / 'MANIFEST.json')['files'].items():
        check_file(M / name, pin)
    application = read(I / 'METADATA-APPLICATION.json')
    changes = read(M / 'METADATA-CHANGES.json')
    need(changes['productionWritten'] is False and changes['reviewed'] is False, 'Metadata candidate boundary')
    need(application['files'] == changes['files'] and len(changes['files']) == 2, 'Two exact metadata changes')
    before_inputs = read(M / 'PRODUCTION-INPUTS-BEFORE.json')
    need(set(before_inputs) == set(current)
         and {name for name in current if before_inputs[name] != current[name]} == {'metadata/release-plan.json', 'metadata/aep.json'}, 'Only metadata inventory delta')
    for row in changes['files']:
        name = row['path']
        need(before_inputs[name] == row['beforeSha256'] and current[name] == row['afterSha256'], 'Metadata raw pins')
        check_file(B / 'before' / name, row['beforeSha256'])
        check_file(I / 'metadata-before' / name, row['beforeSha256'])
        need((R / name).read_bytes() == (M / name).read_bytes(), 'Exact metadata payload')
        expected_diff = ''.join(difflib.unified_diff((B / 'before' / name).read_bytes().decode().splitlines(True),
            (R / name).read_bytes().decode().splitlines(True), fromfile='production/' + name, tofile='candidate/' + name))
        need((M / 'diffs' / (Path(name).name + '.diff')).read_bytes() == expected_diff.encode(), 'Metadata exact diff')
    for key, file in [('inputsBeforeSha256', M / 'PRODUCTION-INPUTS-BEFORE.json'),
                      ('inputsAfterSha256', I / 'FINAL-RELEASE-INPUTS.json'),
                      ('productionSnapshotSha256', I / 'FINAL-PRODUCTION-SNAPSHOT.json'),
                      ('candidateManifestSha256', M / 'MANIFEST.json'), ('candidateResultSha256', M / 'RESULT.json')]:
        check_file(file, application[key])
    plan, old = read(R / 'metadata/release-plan.json'), read(B / 'before/metadata/release-plan.json')
    need(set(plan) == set(old), 'Release plan field set')
    top = {key for key in plan if plan[key] != old[key]}
    need(top == {'enhancementRevision', 'allowedChanges', 'featureGeneration'}, 'Metadata scope')
    need(plan['reviewed'] is old['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.24'
         and old['enhancementRevision'] == 'V2.0.23', 'Revision and pending approval')
    need(plan['featureGeneration'] == dict(report=gp.relative_to(R).as_posix(), sha256=sha(gp)), 'New production generation binding')
    need(plan['previousRecord'] == old['previousRecord'] == prepared['previousRecord'], 'Cumulative baseline identity')
    previous = rc.load_plan(ready=False)[2]
    allowed = {row['path']: row for row in plan['allowedChanges']}
    prior = {row['path']: row for row in old['allowedChanges']}
    need(len(allowed) == len(plan['allowedChanges']) == 246 and len(prior) == 238 and set(prior) <= set(allowed), '238 to246 cumulative')
    decoded = {name.removeprefix('target/decoded/'): pin for name, pin in current.items() if name.startswith('target/decoded/')}
    rc.check_changes(plan, previous, current=decoded)
    rows, existing, new, non_smali = 0, 0, 0, []
    baseline = rc.file_map(previous)
    need(not baseline.keys() - decoded.keys(), 'No cumulative removals')
    for name, row in allowed.items():
        need(row['beforeSha256'] == baseline.get(name) and row['afterSha256'] == decoded[name], 'Cumulative exact before/after')
        if not name.endswith('.smali'):
            need(row == prior[name], 'Resource overlay unchanged')
            non_smali.append(name)
        elif row['beforeSha256'] is None:
            need(set(row) == {'path', 'beforeSha256', 'afterSha256'}, 'New class row')
            new += 1
        else:
            a, b = (R / row['beforeFile']).read_bytes(), (R / 'target/decoded' / name).read_bytes()
            need(rc.method_delta(a, b) == row['methods'], 'Actual method overlay')
            need(digest(rc.outside_methods(a).encode()) == row['outsideMethodsBeforeSha256']
                 and digest(rc.outside_methods(b).encode()) == row['outsideMethodsAfterSha256'], 'Outside method bytes')
            if name in prior:
                need(row['beforeFile'] == prior[name]['beforeFile'], 'Trusted preimage changed')
            rows += len(row['methods'])
            existing += 1
    materialized = read(M / 'RESULT.json')
    need(set(materialized['newWhitelistPaths']) == set(allowed) - set(prior)
         and set(materialized['changedExistingWhitelistRows']) == {name for name in prior if prior[name] != allowed[name]}, 'Whitelist adaptation list')
    need(len(materialized['newWhitelistPaths']) == 8 and len(materialized['changedExistingWhitelistRows']) == 16, '8 new/16 raw regenerated rows')
    meta, old_meta = read(R / 'metadata/aep.json'), read(B / 'before/metadata/aep.json')
    need(set(meta) == set(old_meta) and {key for key in meta if meta[key] != old_meta[key]} == {'description'}, 'Only AEP description changes')
    tail = old_meta['description'].split('\n', 2)[2]
    need(digest(tail.encode()) == prepared['legacyDescriptionTailSha256'], 'Original legacy description tail')
    need(meta['description'] == (B / 'AEP-PREFIX.txt').read_text(encoding='utf-8') + tail, 'Exact new prefix plus legacy tail')
    rc.verify_versions(plan, meta)
    need(plan['allowedArchiveChanges'] == old['allowedArchiveChanges'], 'Archive allowlist unchanged')
    adjacent = prepared['comparisonBaseline']
    need(adjacent == materialized['comparisonBaseline'] and adjacent['revision'] == 'V2.0.23', 'Adjacent comparison is V223')
    for key, field in [('record', 'recordSha256'), ('receipt', 'receiptSha256')]:
        check_file(R / adjacent[key], adjacent[field])
    for item in adjacent['artifacts']:
        check_file(Path(item['path']), item['sha256'], item['size'])
    binding = read(I / 'V224-METADATA-BINDING.json')
    need((M / 'ROOT-BINDING.json').read_bytes() == (I / 'V224-METADATA-BINDING.json').read_bytes(), 'Exact materialized binding')
    for key in ['generation', 'validation', 'sourceSnapshot', 'actualHostInputs', 'abi', 'readbackMismatches']:
        row = binding[key]
        check_file(R / row['path'], row['sha256'])
    for row in binding['evidence']:
        check_file(R / row['path'], row['sha256'])
    save('METADATA-STATE.json', dict(status='passed-independent-static-cumulative-contract',
        releasePlanSha256=current['metadata/release-plan.json'], reviewedFlagAtAudit=False,
        rootMetadataEvidence=read(P / 'ROOT-PINS.json')['metadataEvidence'],
        changes=read(P / 'ROOT-PINS.json')['reviewedMetadataChanges'], topLevelPlanChanges=sorted(top),
        aepOnlyDescriptionChanged=True, legacyV223TailPreserved=True, legacyV222TailPreserved=True,
        cumulativeBaseline=plan['previousRecord'], adjacentComparisonBaseline=adjacent,
        cumulativeWhitelist=len(allowed), existingSmaliOverlays=existing, newSmaliClasses=new,
        methodOverlayRowsIndependentlyRecomputed=rows, nonSmaliChanges=sorted(non_smali),
        archiveAllowlistUnchanged=True, metadataWrittenByReviewer=False, finalArtifactComparisonComplete=False))
    protected, _ = rc.check_historical_hosts(plan)
    return rows, existing, new, len(protected)


def main():
    need(Path.cwd().resolve() == R and not sys.flags.optimize and sys.dont_write_bytecode, 'Cwd/Python flags')
    pins = read(P / 'ROOT-PINS.json')
    check_file(P / 'ROOT-PINS.json', '8ac57e097b61ed5bb0c5692e01c3a2fea11019cb4452e9c5b366df3e47325953')
    for name, pin in {**pins['files'], **read(P / 'EXTRA-PINS.json')}.items():
        check_file(R / name, pin)
    current = inventory()
    need(current == read(P / 'PRODUCTION-SNAPSHOT.json')['inputs'] == read(I / 'FINAL-RELEASE-INPUTS.json') and len(current) == 14724, 'Exact full production inventory')
    for name, row in read(I / 'FINAL-PRODUCTION-SNAPSHOT.json').items():
        check_file(R / name, row['sha256'], row['bytes'])
    need(len(read(I / 'FINAL-PRODUCTION-SNAPSHOT.json')) == 258, '258 business snapshot')
    for name, pin in read(I / 'INTEGRATION-VERIFICATION.json')['files'].items():
        check_file(I / name, pin)
    manifest(C, 1245, 21252893, {'MANIFEST.json', 'SEAL.json'})
    manifest(V, 13, 47380, {'MANIFEST.json', 'SEAL.json'})
    need(read(V / 'RESULT.json')['integratable'] and not read(V / 'RESULT.json')['findings'], 'Accepted r3 review')
    # Reconstruct exact raw application bytes, including original CRLF/LF phases.
    applied = read(I / 'APPLICATION.json')
    application_rows = {row['path']: row for row in applied['files']}
    need(len(application_rows) == 6, 'Six integration writes')
    raw_states = {}
    for row in read(C / 'SOURCE-PINS.json'):
        if row['v223BeforeSha256'] is not None:
            check_file(I / 'before' / row['path'], row['v223BeforeSha256'])
            raw_states[row['path']] = (I / 'before' / row['path']).read_bytes()
    for phase_index, phase in enumerate(read(C / 'EXACT-PATCHES.json')['orderedExistingSourcePhases']):
        for row in phase['patches']:
            raw = raw_states[row['path']]
            if 'stepBeforeSha256' in row:
                need(digest(raw) == row['stepBeforeSha256'], 'Application step raw before')
            text = raw.decode().replace('\r\n', '\n')
            need(text.count(row['before']) == row['expectedMatches'] == 1, 'Exact application match')
            text = text.replace(row['before'], row['after'], 1)
            raw_states[row['path']] = (text.replace('\n', '\r\n') if phase_index == 0 else text).encode()
            if 'stepAfterSha256' in row:
                need(digest(raw_states[row['path']]) == row['stepAfterSha256'], 'Application step raw after')
    for row in read(C / 'EXACT-PATCHES.json')['newFiles']:
        raw_states[row['path']] = Path(row['candidate']).read_bytes()
    raw_states['scripts/export_oem_package.py'] = (C / 'export_oem_package.py').read_bytes()
    for name, raw in raw_states.items():
        need((R / name).read_bytes() == raw and application_rows[name]['afterSha256'] == digest(raw), 'Exact applied payload')
    revoked = read(I / 'before/metadata/release-plan.json')
    need(revoked['reviewed'] is True, 'Prior review was revoked first')
    revoked['reviewed'] = False
    need(digest((json.dumps(revoked, ensure_ascii=False, indent=2) + '\n').encode()) == application_rows['metadata/release-plan.json']['afterSha256'], 'Only approval revocation')
    gp = R / read(I / 'GENERATION.json')['report']
    check_file(gp, pins['generationSha256'])
    generation = read(gp)
    need(generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged'] and not generation['stubInDex'], 'Production installed generation')
    cg = read(R / read(C / 'VALIDATION-RECEIPT.json')['generation']['report'])
    cp = {row['class']: R / row['generatedPath'] for row in cg['generated']}
    selected = {row['class']: R / row['generatedPath'] for row in generation['generated']}
    need(set(selected) == set(cp) and len(selected) == 205 and len(generation['sources']) == 46, '46/205 complete candidate binding')
    for row in generation['sources']:
        name = row['path'].removeprefix('target/java/')
        need((R / row['path']).read_bytes() == (C / 'candidate/java' / name).read_bytes() == (gp.parent / 'src' / name).read_bytes(), 'Production source and compiled source identical')
    for row in generation['generated']:
        check_file(R / row['generatedPath'], row['sha256'])
        need((R / row['path']).read_bytes() == (R / row['generatedPath']).read_bytes() == cp[row['class']].read_bytes(), 'All205 installed and candidate smali raw equal')
    prior = read(P / 'PRIOR-PRODUCTION-DELTA.json')
    actual_delta = set(prior['changed']) | set(prior['added'])
    allowed_delta = set(raw_states) | {row['path'] for row in generation['generated']} | {'metadata/release-plan.json', 'metadata/aep.json', 'scripts/build_release.py'}
    need(not prior['removed'] and not actual_delta - allowed_delta and len(prior['changed']) == 22 and len(prior['added']) == 10, 'Only reviewed full production delta')
    check_file(R / 'scripts/build_release.py', '915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49')
    # Pinned original production read-only release gates; never author apply/approve/freeze.
    sys.path.insert(0, str(R / 'scripts'))
    rc = importlib.import_module('release_contract')
    check_file(R / 'scripts/release_contract.py', '88a7d4d9e9067305612d53057fed87dc5e1f7dc4560e8e7498fd55f6a7576653')
    checked_generation = rc.check_feature_generation(read(R / 'metadata/release-plan.json'))
    need(checked_generation == generation, 'Original generation gate')
    rows, existing, new, protected = metadata(current, generation, gp, rc)
    v = read(I / 'validation-candidate/REPORT.json')
    need(v['status'] == 'passed' and v['actualTargetDefinitions'] == 11310 and v['sdkDefinitions'] == 6270
         and v['selectedClasses'] == 205 and v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation'], 'Actual production validation')
    need(v['sourceGenerationSha256'] == sha(gp) and len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands']), '5 production validator commands')
    need(len(generation['commands']) == 9 and all(row['exitCode'] == 0 for row in generation['commands']), '9 production generation commands')
    hosts = read(I / 'validation-candidate/ACTUAL-HOST-INPUTS.json')
    need(len(hosts) == 11310, '11310 actual target input definitions')
    with ThreadPoolExecutor(max_workers=8) as pool:
        list(pool.map(lambda pair: check_file(R / pair[0], pair[1]), hosts.items()))
    abi = read(I / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
    need(abi['errors'] == abi['unresolvedInheritedMembers'] == [] and read(I / 'validation-candidate/READBACK-MISMATCHES.json') == [], 'Actual ABI/readback')
    ns = dict(re=re, sha256=digest)
    pure_functions(R / 'scripts/snapshot_log_methods.py', {'parse_methods'}, ns)
    pure_functions(R / 'scripts/release_contract.py', {'outside_methods'}, ns)
    pure_functions(R / '.tools/app-enhance/scripts/aep_runtime.py', {'uncomment', 'canonical_smali'}, ns)
    ns['_historical_normalized'] = lambda text, signature: (ns['canonical_smali'](text), None)
    verifier = R / 'scripts/verify_release.py'
    check_file(verifier, 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073')
    nodes = [n for n in ast.parse(verifier.read_bytes()).body if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
             or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in n.targets)]
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(verifier), 'exec'), ns)
    for owner, file in selected.items():
        back = I / 'validation-candidate/readback' / (owner[1:-1] + '.smali')
        canonical = lambda data: ns['canonical_class'](data, ns['normalized'], ns['canonical_smali'])
        need(canonical(file.read_bytes()) == canonical(back.read_bytes()), 'Independent strict205 readback')
    dex = I / 'validation-candidate/candidate-host.dex'
    check_file(dex, pins['assembledDexSha256'])
    need(dex_owners(dex) == set(selected), 'Actual selected DEX owner closure')
    freeze = freeze_review(pins)
    save('FREEZE-DRIVER-STRUCTURE.json', freeze)
    need((I / 'REAL-OLD-LOG-EXPORT.json').read_bytes() == (C / 'REAL-OLD-LOG-EXPORT.json').read_bytes(), 'Real old exporter result byte identical')
    old_log = read(I / 'REAL-OLD-LOG-EXPORT.json')
    need(not old_log['rows'] and not old_log['rejected'] and old_log['unrelated'] == 1625 and not old_log['partial'], 'No fabricated diagnostic sample')
    for file in [I / name for name in ['apply_reviewed.py', 'apply_metadata.py', 'finalize_business.py', 'prepare_final_review.py', 'validate_production.py', 'receive_final_review.py']]:
        ast.parse(file.read_bytes())
    after = inventory()
    need(after == current and all(sha(R / name) == pin for name, pin in pins['files'].items()), 'Full production and pins unchanged during independent audit')
    save('AUDIT.json', dict(status='passed', productionInputs=len(current), rootSnapshotFiles=258, sourcePayloads=5,
        javaSources=46, generatedClasses=205, actualHostDefinitions=11310, sdkDefinitions=6270,
        standardsOpenFindings=0, specOpenFindings=0, unexpectedProductionDeltas=0,
        productionChangesFromPriorReview=22, productionAdditionsFromPriorReview=10, productionRemovalsFromPriorReview=0,
        cumulativeWhitelist=246, existingSmaliOverlays=existing, newSmaliClasses=new,
        methodOverlayRowsIndependentlyRecomputed=rows, protectedHistoricalEvidence=protected,
        productionCandidateRawEqualClasses=205, strictClassReadbacks=205,
        generationCommandsExitZero=9, validationCommandsExitZero=5, assembledDexSha256=sha(dex),
        freezeDriverLiteralChanges=25, freezeDriverUnchangedFunctions=25,
        freezePayloads=26, freezePayloadBytes=244591,
        productionUnchangedDuringAudit=True, metadataWritten=False, productionWritten=False,
        gitUsed=False, deviceUsed=False, networkUsed=False, compilerOrAssemblerRun=False,
        unitTestsRun=False, applicationExecuted=False, authorEntryPointsExecuted=False,
        fullApkBuiltByReviewer=False, runtimeVerified=False, crossAppOemFixed=False,
        completeRuntimeReflectionAbiProved=False))
    print(json.dumps(dict(status='passed', productionInputs=len(current), classes=205, hostDefinitions=11310,
        cumulativeWhitelist=246, methodOverlayRows=rows, existingSmaliOverlays=existing, newClasses=new,
        freezeDriverLiteralChanges=25, productionUnchanged=True)), flush=True)


if __name__ == '__main__':
    main()
