"""Independent, read-only production evidence audit; writes only this review directory."""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone, timedelta
import ast
import hashlib
import json
import re
import struct
import sys
import zlib

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/strict-app-owner-mainline-20261112'
V = I / 'validation-candidate'
G = R / '.work/feature-generation-7ou7p3ud/report.json'
F = R / 'patches/search-diagnostics-release-freeze-20261112/FREEZE.json'
assert not sys.flags.optimize
sys.dont_write_bytecode = True

def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(block)
    return h.hexdigest()

def read(path):
    return json.loads(path.read_bytes())

def save(name, value):
    assert '/' not in name and '\\' not in name
    with (P / name).open('w', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

PINS = {
    'patches/strict-app-owner-mainline-20261112/PREPARATION.json': 'e926cfebde049ea4fd4e14100cf72166e242987967861f7c199593e4929e5af9',
    'patches/strict-app-owner-mainline-20261112/APPLICATION.json': 'd51aaaff1e8ab230bd1212d94e29a4807c728b1432f7d34ef0c1163b50c03795',
    'patches/strict-app-owner-mainline-20261112/validate_production.py': 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60',
    'patches/strict-app-owner-mainline-20261112/VALIDATOR-ORIGIN.json': 'fbef04e5e27f29498d99fc615f2a141765fb0fecb4698d034a490974712ef668',
    'patches/strict-app-owner-mainline-20261112/OFFLINE-REPORT.json': '7b4fc24e6cd30bbfc454bb188525b88b5331f7c2e31f8e48fbc1d1d3e7af3e03',
    'patches/strict-app-owner-mainline-20261112/validation-candidate/REPORT.json': '165ca98d8b24dd978e9ec44dded1c86453b4947ba12943467a4d4749a46ce985',
    'patches/strict-app-owner-mainline-20261112/validation-candidate/SDK-ACTUAL-HOST-ABI.json': 'ee3509e25b2ca6aceb24945508d092ff317df4b11f5b4051d6fb448760b3291a',
    'patches/strict-app-owner-mainline-20261112/validation-candidate/READBACK-MISMATCHES.json': 'a5338d955b09046ec0b16f3a9625b7955c763aae07dc722e474e6078745f932f',
    'patches/strict-app-owner-mainline-20261112/validation-candidate/ACTUAL-HOST-INPUTS.json': '2d9d27b7b4bb839bd9836de38bd40245dfb3b38b28917bbba57f6a996f0594d1',
    '.work/feature-generation-7ou7p3ud/report.json': '5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd',
    'patches/search-diagnostics-release-freeze-20261112/FREEZE.json': 'b7809ef7a9bfe4662951b8b9613969213cf5c8e194d6d8b74136f08efe8619d6',
    'patches/strict-app-owner-independent-review-r2-20261112/RESULT.json': 'a633506cfc8d7bff5aef0399ca0f898256e203beef1413a13eb9dd2fbbf5402b',
    'patches/strict-app-owner-independent-review-r3-20261112/RESULT.json': '57c820946e64e448140fa0a98f41a6fbbad9686ae3b73f382da2662faebe5f4c',
    'patches/strict-app-owner-independent-review-r3-20261112/MANIFEST.json': 'd70dddc3453e070a4e21835c2ea53fb208fd3aea5f19c0e50b6189176d1ae9ee',
    'patches/strict-app-owner-independent-review-r3-20261112/SEAL.json': '46254503e824148c7cfba243ff2d25c95d64d3df97328e958b475d3e8cf6d2c7',
    'patches/strict-app-owner-followup-r2-20261112/MANIFEST.json': 'ae0ac624172b82f69fbed8edfbf3a571f119b71359f31189f979fc4303599715',
    'patches/strict-app-owner-followup-r3-20261112/MANIFEST.json': '6276e42f2d39b614a083f17dc284101e2a25c87a21f4654ca6f624f8d5ac1f46',
    'scripts/verify_release.py': 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073',
}

def inventory():
    decoded = R / 'target/decoded'
    paths = [p for p in decoded.rglob('*') if p.is_file()
             and not any(x in {'build', 'dist', '__pycache__'} for x in p.relative_to(decoded).parts)]
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        paths.extend((R / folder).rglob(pattern))
    with ThreadPoolExecutor(max_workers=8) as pool:
        return dict(sorted(pool.map(lambda p: (p.relative_to(R).as_posix(), sha(p)), paths)))

def dex_owners(path):
    raw = path.read_bytes()
    assert raw[:4] == b'dex\n' and raw[7] == 0
    assert struct.unpack_from('<I', raw, 32)[0] == len(raw)
    assert struct.unpack_from('<I', raw, 8)[0] == zlib.adler32(raw[12:]) & 0xffffffff
    assert raw[12:32] == hashlib.sha1(raw[32:]).digest()
    ns, os = struct.unpack_from('<II', raw, 56)
    nt, ot = struct.unpack_from('<II', raw, 64)
    nc, oc = struct.unpack_from('<II', raw, 96)
    strings = []
    for i in range(ns):
        pos = struct.unpack_from('<I', raw, os + 4 * i)[0]
        while raw[pos] & 128:
            pos += 1
        pos += 1
        strings.append(raw[pos:raw.index(b'\x00', pos)].decode('utf-8', errors='replace'))
    types = [strings[struct.unpack_from('<I', raw, ot + 4 * i)[0]] for i in range(nt)]
    owners = [types[struct.unpack_from('<I', raw, oc + 32 * i)[0]] for i in range(nc)]
    assert len(owners) == len(set(owners))
    return set(owners)

def main():
    pin_results = {rel: sha(R / rel) for rel in PINS}
    assert pin_results == PINS, 'Fixed evidence changed'
    save('PINS.json', pin_results)
    app, prep, freeze, gen = read(I / 'APPLICATION.json'), read(I / 'PREPARATION.json'), read(F), read(G)
    assert app['files'] == prep['files'] and len(app['files']) == 12
    payload = []
    for row in app['files']:
        target, source = R / row['path'], R / row['source']
        assert sha(target) == sha(source) == row['afterSha256'], row['path']
        source_root = R / ('patches/strict-app-owner-followup-r3-20261112'
                          if 'followup-r3' in row['source'] else 'patches/strict-app-owner-followup-r2-20261112')
        accepted = read(source_root / 'MANIFEST.json')['files']
        if isinstance(accepted, list):
            accepted = {x['path']: x['sha256'] for x in accepted}
        assert accepted[source.relative_to(source_root).as_posix()] == row['afterSha256']
        before = I / 'before' / row['path']
        if row['beforeSha256'] is None:
            assert row['path'] not in freeze['inputs'] and not before.exists()
        else:
            assert sha(before) == row['beforeSha256'] == freeze['inputs'][row['path']]
        payload.append(dict(row, actualSha256=sha(target), diffSha256=sha(I / row['diff'])))
    save('PAYLOAD-EQUALITY.json', dict(files=payload, sourcesByteEqual=True, preimagesEqualV222=True))
    print('12 production payloads and accepted manifest entries verified', flush=True)

    current = inventory()
    save('PRODUCTION-SNAPSHOT.json', dict(capturedAt=datetime.now(timezone(timedelta(hours=8))).isoformat(), inputs=current))
    old = freeze['inputs']
    changed = {rel: dict(before=old[rel], after=current[rel]) for rel in old.keys() & current.keys() if old[rel] != current[rel]}
    added = {rel: current[rel] for rel in current.keys() - old.keys()}
    removed = {rel: old[rel] for rel in old.keys() - current.keys()}
    generated_paths = {x['path'] for x in gen['generated']}
    payload_paths = {x['path'] for x in app['files']}
    unexpected = sorted((changed.keys() | added.keys() | removed.keys()) - generated_paths - payload_paths - {'metadata/release-plan.json'})
    save('V222-DELTA.json', dict(frozenInputs=len(old), currentInputs=len(current), changed=changed, added=added, removed=removed, unexpected=unexpected))
    assert not unexpected and not removed, ('Unexpected production drift', unexpected, removed)
    before_plan = read(I / 'before/metadata/release-plan.json')
    plan = read(R / 'metadata/release-plan.json')
    assert before_plan['reviewed'] is True and plan['reviewed'] is False
    assert {k: v for k, v in before_plan.items() if k != 'reviewed'} == {k: v for k, v in plan.items() if k != 'reviewed'}
    assert sha(I / 'before/metadata/aep.json') == sha(R / 'metadata/aep.json') == old['metadata/aep.json']
    print(json.dumps(dict(inventory=len(current), changed=len(changed), added=len(added), unexpected=0)), flush=True)

    assert gen['status'] == 'passed' and gen['installed'] and gen['inputsUnchanged'] and not gen['stubInDex']
    assert len(gen['sources']) == 44 and len(gen['generated']) == len(gen['classInputs']) == 194
    assert len(gen['preservedHostClasses']) == 81 and all(x['exitCode'] == 0 for x in gen['commands'])
    for row in [gen['configuration'], *gen['sources'], *gen['compileOnlyStubs'], *gen['hostContracts'], *gen['preservedHostClasses'], gen['driver']]:
        assert sha(R / row['path']) == row['sha256'], row['path']
    for rel, digest in gen['generatorScripts'].items():
        assert sha(R / rel) == digest, rel
    with ThreadPoolExecutor(max_workers=8) as pool:
        tool_actual = dict(pool.map(lambda item: (item[0], sha(Path(item[1]['path']))), gen['tools'].items()))
    assert tool_actual == {k: v['sha256'] for k, v in gen['tools'].items()}
    for row in gen['classInputs']:
        assert sha(G.parent / row['path']) == row['sha256']
    for row in gen['generated']:
        assert sha(R / row['path']) == sha(R / row['generatedPath']) == row['sha256'], row['path']
        assert sha(V / 'smali' / (row['class'][1:-1] + '.smali')) == row['sha256']
    owners = {x['class'] for x in gen['generated']}
    previous = read(R / '.work/feature-generation-75bf27gz/report.json')
    previous_owners = {x['class'] for x in previous['generated']}
    assert previous_owners <= owners and len(owners - previous_owners) == 23
    assert set(gen['dexClasses']) == owners
    for row in gen['dex']:
        assert sha(R / row['path']) == row['sha256']
        assert dex_owners(R / row['path']) == owners == set(row['classes'])
    save('GENERATION-EQUALITY.json', dict(javaSources=44, generatedClasses=194, preservedHostClasses=81,
         compiledClasses=194, tools=tool_actual, generationCommands=gen['commands'], addedClasses=sorted(owners - previous_owners),
         generatedInstalledAndValidationAssemblyInputsByteEqual=True, actualCompiledInputsMatchPins=True,
         existing81HostClassesPreserved=True, independentCompilationRun=False))

    origin = read(I / 'VALIDATOR-ORIGIN.json')
    assert sha(R / origin['source']) == origin['sha256']
    adapted = (R / origin['source']).read_bytes()
    for before, after in origin['edits']:
        assert adapted.count(before.encode()) == 1
        adapted = adapted.replace(before.encode(), after.encode())
    assert adapted == (I / 'validate_production.py').read_bytes()
    report, abi = read(V / 'REPORT.json'), read(V / 'SDK-ACTUAL-HOST-ABI.json')
    assert report['status'] == 'passed' and report['strictDebugOnlyReadbackEqual'] and report['actualTargetUnchangedDuringValidation']
    assert report['selectedClasses'] == report['generatedClasses'] == 194 and report['hostClasses'] == 0
    assert len(report['commands']) == 5 and all(x['exitCode'] == 0 for x in report['commands'])
    assert not abi['errors'] and not abi['unresolvedInheritedMembers'] and read(V / 'READBACK-MISMATCHES.json') == []
    host = read(V / 'ACTUAL-HOST-INPUTS.json')
    actual_host = {k: v for k, v in current.items() if k.startswith('target/decoded/smali') and k.endswith('.smali')}
    assert actual_host == host and len(host) == report['actualTargetDefinitions'] == 11299
    dex = V / 'candidate-host.dex'
    assert sha(dex) == report['assembledDexSha256'] and dex_owners(dex) == owners
    sys.path[:0] = [str(R / 'scripts'), str(R / '.tools/app-enhance/scripts')]
    from snapshot_log_methods import parse_methods
    from release_contract import outside_methods
    from aep_runtime import canonical_smali
    tree = ast.parse((R / 'scripts/verify_release.py').read_bytes())
    nodes = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
             or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in n.targets)]
    assert len(nodes) == 4
    namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                     _historical_normalized=lambda text, sig: (canonical_smali(text), None))
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(R / 'scripts/verify_release.py'), 'exec'), namespace)
    def canonical(data):
        return namespace['canonical_class'](data, namespace['normalized'], canonical_smali)
    readback = {re.search(rb'(?m)^\.class[^\r\n]* (L[^\r\n]+;)\s*$', x.read_bytes()).group(1).decode(): x for x in (V / 'readback').rglob('*.smali')}
    assert set(readback) == owners
    for row in gen['generated']:
        assert canonical((R / row['path']).read_bytes()) == canonical(readback[row['class']].read_bytes()), row['class']
    save('VALIDATOR-AND-READBACK.json', dict(exactTwoReplacementAdaptation=True, generationReportSha256=sha(G),
         installedActualHostHashesMatchAll11299=True, abi=abi, commands=report['commands'],
         independentlyCompared194CanonicalReadbacks=True, dexSha256=sha(dex), dexHeaderChecksumsValid=True,
         dexClassSetEqual=True, compilerOrAssemblerReexecuted=False, runtimeVerified=False))
    print('194 installed/generated/assembly-input/readback classes and 11299 actual host hashes verified', flush=True)

    offline = read(I / 'OFFLINE-REPORT.json')
    assert offline['status'] == 'passed' and all(x['exitCode'] == 0 for x in offline['commands'])
    inputs = {rel: dict(sha256=sha(R / rel), bytes=(R / rel).stat().st_size) for rel in offline['inputs']}
    assert {k: v['sha256'] for k, v in inputs.items()} == offline['inputs']
    assert sum(x['bytes'] for x in inputs.values()) == 10124673
    r2 = R / 'patches/strict-app-owner-independent-review-r2-20261112'
    old_outputs = {}
    for name, digest in offline['previousReleaseOutputsByteEqual'].items():
        assert sha(I / 'offline-production/events' / name) == sha(r2 / 'candidate-export' / name) == digest
        old_outputs[name] = digest
    assert len(old_outputs) == 14
    event_files = list((I / 'offline-production/events').iterdir())
    independent_event_files = list((r2 / 'candidate-export').iterdir())
    assert {x.name for x in event_files} == {x.name for x in independent_event_files}
    assert all(sha(x) == sha(r2 / 'candidate-export' / x.name) for x in event_files)
    health = {x.name: sha(x) for x in (I / 'offline-production/health').iterdir() if x.is_file()}
    assert health == {x.name: sha(x) for x in (r2 / 'health-export').iterdir() if x.is_file()}
    summary = read(I / 'offline-production/events/strict_owner_summary.json')
    assert summary['records'] == summary['invalid'] == summary['truncated'] == 0 and not summary['input_errors']
    save('OFFLINE-COMPATIBILITY.json', dict(realInputs=inputs, legacy14OutputsByteEqualIndependentR2=old_outputs,
         all16EventOutputsEqualIndependentR2=True, healthOutputsEqualIndependentR2=health, v7RealRows=0,
         independentExporterRerun=False, authorInstalledExporterCommands=offline['commands'],
         newV7RuntimeExportVerified=False, syntheticRows=0))

    service = 'Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;'
    capture = 'Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->capture('
    getter = 'Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->strictAppQqOwner('
    external_service = []
    all_capture, all_getter, all_open, service_use = [], [], [], []
    for rel in actual_host:
        lines = (R / rel).read_text(encoding='utf-8').splitlines()
        for i, line in enumerate(lines, 1):
            item = dict(path=rel, line=i, text=line.strip())
            if capture in line:
                all_capture.append(item)
            if getter in line:
                all_getter.append(item)
            if service + '->open(' in line:
                all_open.append(item)
            if service in line and re.match(r'\s*(?:invoke-|new-instance|sget|sput)', line):
                service_use.append(item)
                if '/QqServiceBinding' not in rel:
                    external_service.append(item)
    save('QQ-CALLSITES.json', dict(actualSmaliScanned=11299, externalServiceActiveUses=external_service,
         captureCallsites=all_capture, ownerGetterCallsites=all_getter, serviceOpenCallsites=all_open,
         internalServiceActiveUses=service_use, note='Full lawful binding code is present but no external active use, open/capture call or Owner getter caller exists. Contract nested types and inlined string constants alone do not activate the binding.'))
    assert not external_service and not all_capture and not all_getter and not all_open
    assert inventory() == current, 'Production changed while independent audit ran'
    assert all(sha(R / rel) == digest for rel, digest in PINS.items()), 'Fixed evidence changed during audit'
    save('AUDIT-RESULT.json', dict(status='passed', finishedAt=datetime.now(timezone(timedelta(hours=8))).isoformat(),
         pinnedEvidenceFiles=len(PINS), productionInputs=len(current), directlyIntegratedPayloads=12,
         unexpectedProductionDeltas=0, productionUnchangedDuringReview=True, generatedClasses=194,
         actualHostDefinitions=11299, legacyOutputsByteEqual=14, newV7RealRows=0,
         productionWritten=False, metadataWritten=False, authorCandidateWritten=False,
         oldReviewWritten=False, unitTestsRun=False, applicationExecuted=False,
         deviceUsed=False, networkUsed=False, gitUsed=False, fullBuildRun=False,
         compilerOrAssemblerRun=False, releaseApproved=False))
    print('Independent production audit passed; review scope is Owner integration only', flush=True)

if __name__ == '__main__':
    try:
        main()
    except BaseException as error:
        save('AUDIT-FAILURE.json', dict(error=repr(error), productionWritten=False))
        raise
