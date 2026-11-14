"""Independent read-only r3 evidence audit; no candidate entry points are run."""
from pathlib import Path
from datetime import datetime
from concurrent.futures import ThreadPoolExecutor
import ast
import json
import re
import runpy
import sys
import zipfile

P = Path(__file__).resolve().parent
R = P.parents[1]
C = R / 'patches/cross-app-oem-package-diagnostics-r3-20261113'
OLD = R / 'patches/cross-app-oem-package-diagnostics-r2-20261113'
A = R / '.work/reverify-v223-recovery-20261113T080732486959-35532'
# Only our previously reviewed, read-only definitions are loaded; main is not run.
u = runpy.run_path(str(R / 'patches/cross-app-oem-package-diagnostics-r2-review-20261113/audit_fixed_r2.py'))
need, sha, digest, read, check_file, pure_functions, dex_owners, inventory = (
    u[n] for n in ['need', 'sha', 'digest', 'read', 'check_file', 'pure_functions', 'dex_owners', 'inventory'])
OWNER = 'Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;'
JAVA = OWNER[1:-1] + '.java'


def sources(root):
    return {p.relative_to(root).as_posix(): p for p in root.rglob('*.java')}


def main():
    need(Path.cwd().resolve() == R and not sys.flags.optimize and sys.dont_write_bytecode, 'Python/cwd')
    pins = read(P / 'ROOT-PINS.json')
    for name, pin in pins.items():
        check_file(C / name, pin)
    inventory(C, 1245, 21252893)
    check_file(OLD / 'SEAL.json', 'efdc0fb6b0d1250e7fd984790fd1464b780215025e172b075c0b0ca846eb161a')
    inventory(OLD, 1584, 30213899)
    r1 = R / 'patches/cross-app-oem-package-diagnostics-20261113'
    check_file(r1 / 'SEAL.json', '7f168909f9cc254c5988205145937bb34a845a7f36149a1535eaaf59438399d6')
    inventory(r1, 2272, 36359778)
    r2review = R / 'patches/cross-app-oem-package-diagnostics-r2-review-20261113'
    check_file(r2review / 'SEAL.json', 'ede8b4c370e5a0ae8f31eff86b4213d59f03ac0500de585b44c1110a04d24324')
    inventory(r2review, 12, 89325)
    inputs = read(C / 'INPUTS.json')
    for row in inputs:
        check_file(Path(row['path']), row['sha256'], row['bytes'])
        if 'snapshot' in row:
            check_file(C / row['snapshot'], row['sha256'], row['bytes'])
    before, old, candidate = (sources(root) for root in [C / 'before/java', OLD / 'candidate/java', C / 'candidate/java'])
    need(len(before) == 45 and len(old) == len(candidate) == 46 and set(old) == set(candidate), 'Java closure')
    for rel, path in old.items():
        need(path.read_bytes() == (C / 'r2-before/java' / rel).read_bytes(), 'R2 snapshot')
    for rel, path in before.items():
        need(path.read_bytes() == (R / 'target/java' / rel).read_bytes(), 'Production Java preimage')
    changed = sorted(rel for rel in old if old[rel].read_bytes() != candidate[rel].read_bytes())
    need(changed == [JAVA], 'Only diagnostic Java may change')
    patches = read(C / 'EXACT-R3-PATCHES.json')['patches']
    need(len(patches) == 2, 'Two r3 exact replacements')
    raw = old[JAVA].read_bytes()
    for row in patches:
        need(row['path'] == 'target/java/' + JAVA and digest(raw) == row['stepBeforeSha256'], 'Raw patch before')
        text = raw.decode('utf-8').replace('\r\n', '\n')
        need(text.count(row['before']) == row['expectedMatches'] == 1, 'Ambiguous r3 patch')
        raw = text.replace(row['before'], row['after'], 1).encode('utf-8')
        need(digest(raw) == row['stepAfterSha256'], 'Raw patch after')
    need(raw == candidate[JAVA].read_bytes(), 'Final r3 source')
    reverse = {rel: p.read_text(encoding='utf-8') for rel, p in candidate.items()}
    for row in reversed(patches):
        need(reverse[JAVA].count(row['after']) == 1, 'Ambiguous reverse r3')
        reverse[JAVA] = reverse[JAVA].replace(row['after'], row['before'], 1)
    need(all(reverse[rel] == path.read_text(encoding='utf-8') for rel, path in old.items()), 'Exact reverse to r2')
    combined = read(C / 'EXACT-PATCHES.json')
    need(len(combined['newFiles']) == 1, 'One diagnostic new source')
    check_file(Path(combined['newFiles'][0]['candidate']), combined['newFiles'][0]['sha256'])
    for phase in reversed(combined['orderedExistingSourcePhases']):
        for row in reversed(phase['patches']):
            rel = row['path'].removeprefix('target/java/')
            need(reverse[rel].count(row['after']) == row['expectedMatches'] == 1, 'Ambiguous V223 reverse')
            reverse[rel] = reverse[rel].replace(row['after'], row['before'], 1)
    need(all(reverse[rel] == path.read_text(encoding='utf-8') for rel, path in before.items()), 'All45 V223 projection')
    for row in read(C / 'SOURCE-PINS.json'):
        rel = row['path'].removeprefix('target/java/')
        check_file(candidate[rel], row['r3AfterSha256'])
        check_file(old[rel], row['r2BeforeSha256'])
        if row['v223BeforeSha256'] is not None:
            check_file(before[rel], row['v223BeforeSha256'])
    need((C / 'export_oem_package.py').read_bytes() == (OLD / 'export_oem_package.py').read_bytes(), 'Exporter unchanged')

    receipt = read(C / 'VALIDATION-RECEIPT.json')
    gp, vp = R / receipt['generation']['report'], Path(receipt['validation']['path'])
    check_file(gp, receipt['generation']['sha256'])
    check_file(vp, receipt['validation']['sha256'])
    g, v = read(gp), read(vp)
    need(g['status'] == v['status'] == 'passed' and g['inputsUnchanged'] and not g['installed']
         and not g['stubInDex'] and v['strictDebugOnlyReadbackEqual'], 'Final generation/validation')
    commands = [dict(stage=stage, **row) for stage, report in [('generation', g), ('validation', v)] for row in report['commands']]
    need(receipt['commands'] == commands and len(commands) == 18 and all(row['exitCode'] == 0 for row in commands), '18 exact command records')
    for label in ['generation-final', 'validation-final']:
        cmd = read(C / (label + '.command.json'))
        need(cmd['exitCode'] == 0 and cmd['stderr']['bytes'] == 0, 'One final invocation, exit0 and stderr0')
        for stream in ['stdout', 'stderr']:
            row = cmd[stream]
            check_file(C / row['path'], row['sha256'], row['bytes'])
    need(len(g['sources']) == 46, '46 generated source records')
    for row in g['sources']:
        check_file(R / row['path'], row['sha256'])
        rel = Path(row['path']).relative_to(C.relative_to(R) / 'candidate/java')
        need((gp.parent / 'src' / rel).read_bytes() == candidate[rel.as_posix()].read_bytes(), 'Compiled source binding')
    for row in g['tools'].values():
        check_file(Path(row['path']), row['sha256'])
    for path, pin in g['generatorScripts'].items():
        check_file(R / path, pin)
    check_file(R / g['configuration']['path'], g['configuration']['sha256'])
    check_file(R / g['driver']['path'], g['driver']['sha256'])
    selected = {row['class']: R / row['generatedPath'] for row in g['generated']}
    need(len(selected) == len(g['classInputs']) == len(g['dexClasses']) == 205, '205 class closure')
    need({p.relative_to(gp.parent).as_posix() for p in (gp.parent / 'classes').rglob('*.class')}
         == {row['path'] for row in g['classInputs']}, '.class exact set')
    for row in g['classInputs']:
        check_file(gp.parent / row['path'], row['sha256'])
    for row in g['generated']:
        check_file(R / row['generatedPath'], row['sha256'])
    generated_dex = g['dex'][0]
    check_file(R / generated_dex['path'], generated_dex['sha256'])
    check_file(vp.parent / 'candidate-host.dex', v['assembledDexSha256'])
    need(dex_owners(R / generated_dex['path']) == dex_owners(vp.parent / 'candidate-host.dex') == set(selected), 'Actual DEX owners')
    abi = read(vp.parent / 'SDK-V223-HOST-ABI.json')
    need(not abi['errors'] and not abi['unresolvedInheritedMembers'], 'ABI error/unresolved')
    hosts = read(vp.parent / 'V223-HOST-INPUTS.json')
    need(len(hosts) == v['actualV223HostDefinitions'] == 11303 and v['sdkDefinitions'] == 6270, 'Actual host/SDK counts')
    with ThreadPoolExecutor(max_workers=8) as pool:
        list(pool.map(lambda pair: check_file(Path(pair[0]), pair[1]), hosts.items()))
    ns = dict(re=re, sha256=digest)
    pure_functions(R / 'scripts/snapshot_log_methods.py', {'parse_methods'}, ns)
    pure_functions(R / 'scripts/release_contract.py', {'outside_methods'}, ns)
    pure_functions(R / '.tools/app-enhance/scripts/aep_runtime.py', {'uncomment', 'canonical_smali'}, ns)
    ns['_historical_normalized'] = lambda text, signature: (ns['canonical_smali'](text), None)
    verifier = R / 'scripts/verify_release.py'
    check_file(verifier, 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073')
    tree = ast.parse(verifier.read_bytes())
    nodes = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
             or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in n.targets)]
    need(len(nodes) == 4, 'Canonical pure readers')
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(verifier), 'exec'), ns)
    canonical = lambda raw: ns['canonical_class'](raw, ns['normalized'], ns['canonical_smali'])
    changes, methods, copies = dict(changed=[], new=[], unchanged=[]), [], []
    for owner, path in selected.items():
        rel = owner[1:-1] + '.smali'
        need(canonical(path.read_bytes()) == canonical((vp.parent / 'readback' / rel).read_bytes()), '205 strict readbacks')
        original = A / 'final-extracted/classes3' / rel
        if not original.exists():
            changes['new'].append(owner)
            continue
        if canonical(original.read_bytes()) == canonical(path.read_bytes()):
            changes['unchanged'].append(owner)
            continue
        changes['changed'].append(owner)
        left, right = (ns['parse_methods'](file.read_bytes())[1] for file in [original, path])
        for signature in sorted(left.keys() | right.keys()):
            old_method, new_method = left.get(signature), right.get(signature)
            if old_method is not None and new_method is not None and ns['normalized'](old_method['text'], signature) == ns['normalized'](new_method['text'], signature):
                continue
            for side, item in [('before', old_method), ('after', new_method)]:
                if item is None:
                    continue
                name = signature.split('(')[0].replace('<', '').replace('>', '') + '-' + digest(signature.encode())[:16] + '.smali'
                copied = C / 'methods' / side / owner[1:-1] / name
                need(copied.read_bytes() == item['text'].encode('utf-8') and sha(copied) == item['sha256'], 'Exact method bytes')
                copies.append(dict(path=copied.relative_to(C).as_posix(), sha256=sha(copied)))
            methods.append(dict(owner=owner, signature=signature, beforeSha256=old_method['sha256'] if old_method else None, afterSha256=new_method['sha256'] if new_method else None))
    key = lambda item: (item['owner'], item['signature'])
    need(sorted(methods, key=key) == sorted(read(C / 'METHOD-CHANGES.json'), key=key) and len(methods) == 10, '10 combined existing-class method changes')
    need({k: len(rows) for k, rows in changes.items()} == dict(changed=4, new=8, unchanged=193), '4/8/193 actual delta')
    fixed = read(C / 'CLASS-CHANGES.json')
    need(all(set(rows) == set(fixed[k]) for k, rows in changes.items()), 'Class delta identities')
    closure = read(C / 'FINDING-CLOSURE.json')
    declared_combined = [row for row in closure['methodCopies'] if row['path'].startswith('methods/')]
    need(sorted(copies, key=lambda row: row['path']) == sorted(declared_combined, key=lambda row: row['path']) and len(copies) == 17, 'Combined method copies')
    old_receipt = read(OLD / 'VALIDATION-RECEIPT.json')
    old_gp = R / old_receipt['generation']['report']
    check_file(old_gp, old_receipt['generation']['sha256'])
    old_selected = {row['class']: R / row['generatedPath'] for row in read(old_gp)['generated']}
    need(set(old_selected) == set(selected), 'R2/R3 same205 class set')
    r2_changed = sorted(owner for owner in selected if canonical(selected[owner].read_bytes()) != canonical(old_selected[owner].read_bytes()))
    need(r2_changed == [OWNER], 'Only diagnostic class differs from r2')
    left, right = (ns['parse_methods'](file.read_bytes())[1] for file in [old_selected[OWNER], selected[OWNER]])
    incremental = read(C / 'R2-R3-DIAGNOSTIC-METHODS.json')
    need(incremental['changedClass'] == OWNER and incremental['unchangedClasses'] == 204, 'Incremental class report')
    actual_incremental, incremental_copies = [], []
    for signature in sorted(left.keys() | right.keys()):
        a, b = left.get(signature), right.get(signature)
        if a is not None and b is not None and ns['normalized'](a['text'], signature) == ns['normalized'](b['text'], signature):
            continue
        need(b is not None, 'No removed diagnostic method')
        row = dict(signature=signature, new=a is None)
        for side, item in [('before', a), ('after', b)]:
            if item is None:
                continue
            name = signature.split('(')[0] + '-' + digest(signature.encode())[:16] + '.smali'
            copied = C / 'r2-r3-methods' / side / name
            need(copied.read_bytes() == item['text'].encode('utf-8') and sha(copied) == item['sha256'], 'Incremental method copy exact')
            row[side] = dict(path=copied.relative_to(C).as_posix(), sha256=sha(copied))
            incremental_copies.append(row[side])
        if a is None:
            need(' private static ' in b['declaration'] and not re.search(r'^\s*(?:new-instance|new-array|filled-new-array)', b['text'], re.M), 'Private static helper without allocation opcode')
        actual_incremental.append(row)
    need(actual_incremental == incremental['methods'] and len(actual_incremental) == 7, 'Six helpers and one existing method')
    need(sum(row['new'] for row in actual_incremental) == incremental['newPrivateStaticMethods'] == 6, 'Six new helpers')
    need([row['signature'] for row in actual_incremental if not row['new']] == incremental['changedOldMethods'] == ['membership(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)[I'], 'Only membership existing method changed')
    need(incremental['oldGenerationSha256'] == sha(old_gp) and incremental['newGenerationSha256'] == sha(gp), 'Incremental generation linkage')
    need(len(incremental_copies) == 8
         and sorted(copies + incremental_copies, key=lambda row: row['path']) == sorted(closure['methodCopies'], key=lambda row: row['path'])
         and len(closure['methodCopies']) == 25, 'Exact25 combined and incremental method-copy union')
    record = read(R / 'out/multiwindow-05.33.33-20261113-034027526.json')
    check_file(R / 'out' / record['apk'], record['sha256'], record['filesize'])
    with zipfile.ZipFile(R / 'out' / record['apk']) as archive:
        for item in record['runtime']['dex']:
            raw = archive.read(item['dex'])
            need(digest(raw) == item['sha256'] and (A / 'final-extracted' / item['dex']).read_bytes() == raw, 'Actual signed V223 DEX preimage')
    for row in read(C / 'evidence/api28-json/SOURCES.json'):
        check_file(C / row['path'], row['sha256'], row['bytes'])
        need((C / row['path']).read_bytes() == (r2review / 'support' / Path(row['path']).name).read_bytes(), 'Same official API28 raw source')
    reception = R / '.work/oem-package-diagnostics-r3-author-reception-20261113'
    received = read(reception / 'RECEIPT.json')
    need(received['exitCode'] == 0 and received['sealSha256'] == pins['SEAL.json']
         and received['earlierSchedulingFailure']['prematureCheckExitCode'] == 1
         and received['earlierSchedulingFailure']['sealCompletionExitCode'] == 0, 'Original reception scheduling failure and final success preserved')
    reception_hashes = {path.name: sha(path) for path in reception.iterdir() if path.is_file() and path.suffix in ['.json', '.stdout', '.stderr']}
    old_export = read(C / 'REAL-OLD-LOG-EXPORT.json')
    need(not old_export['rows'] and not old_export['rejected'] and not old_export['partial'] and old_export['unrelated'] == 1625, 'No real new tag positive sample')
    result = dict(status='fixed-r3-evidence-verified-semantic-review-separate', at=datetime.now().astimezone().isoformat(timespec='milliseconds'),
        pins=pins, recursivePayloads=1245, payloadBytes=21252893, preservedR2Payloads=1584, preservedR1Payloads=2272,
        preservedR2ReviewPayloads=12, inputRows=len(inputs), beforeJava=45, candidateJava=46, changedR2Java=changed, exactR3Replacements=2,
        all45V223SourceProjectionsRestored=True, exporterByteUnchanged=True, generatedClasses=205, strictClassReadbacks=205,
        changedExisting=4, newClasses=8, unchangedExisting=193, existingClassMethodChanges=10, combinedRawMethodCopies=17,
        changedClassesAgainstR2=r2_changed, unchangedClassesAgainstR2=204, incrementalMethods=actual_incremental,
        incrementalRawCopies=incremental_copies, newPrivateStaticAllocationFreeHelpers=6, changedOldDiagnosticMethods=1,
        finalRecordedCommands=18, allFinalRecordedExitCodes=0, generationAndValidationStderrBytes=0,
        actualV223HostDefinitions=11303, sdkDefinitions=6270, abiErrors=0, unresolvedInheritedMembers=0,
        generationReportSha256=sha(gp), validationReportSha256=sha(vp), generatedDexSha256=generated_dex['sha256'],
        assembledHostDexSha256=v['assembledDexSha256'], actualV223ApkSha256=record['sha256'],
        authorReceptionHashes=reception_hashes, authorPrematureCheckExitCode=1, authorFinalReceptionExitCode=0,
        oldLogUnrelated=1625, realNewTagPositiveSamples=0, candidateWritten=False, productionWritten=False, gitWritten=False,
        authorScriptsExecuted=False, javaExecuted=False, fullBuildExecuted=False, unitTestsRun=False, simulationsRun=False,
        deviceOperations=0, runtimeVerified=False, businessCrossAppSwitchFixed=False)
    with (P / 'EVIDENCE-AUDIT.json').open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(result, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps(result, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()
