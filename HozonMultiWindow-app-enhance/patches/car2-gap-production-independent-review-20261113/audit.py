"""Independent production integration audit. Writes only this review directory."""
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone, timedelta
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re
import struct
import sys
import zlib

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/car2-gap-mainline-root-20261112'
V = I / 'validation-candidate'
A = R / 'patches/car2-lyric-gap-implementation-20261112-r2'
C = R / 'patches/car2-lyric-gap-independent-review-20261112'
O = R / 'patches/strict-app-owner-production-review-20261112'
G = R / '.work/feature-generation-jp96nx70/report.json'
sys.dont_write_bytecode = True
assert not sys.flags.optimize
PINS = {
    'patches/car2-gap-mainline-root-20261112/INTEGRATION-VERIFICATION.json': '440b8881947552d86611c77802a7c5e66049d46b2fd22c89fed3b006e7c30033',
    'patches/car2-gap-mainline-root-20261112/PRODUCTION-SNAPSHOT.json': '5b80996178be650193090f9369b072e274c9f147b48d5432362d9f86a611fbde',
    'patches/car2-gap-mainline-root-20261112/validation-candidate/REPORT.json': '1e524e50cfdf73b15691131a2076b3e0fe76ca6816b1962cf3e2d5fa8c1bfea0',
    '.work/feature-generation-jp96nx70/report.json': '4277e91b8d70dc594d7dcea20b1f91dc45d3581d12aa5c16173d16560bbbeee4',
    'patches/car2-gap-mainline-root-20261112/generate.py': '7247954e1044792414d77da98e13ac16956c36fcb9c6c5089774b8565bdccf47',
    'patches/car2-gap-mainline-root-20261112/validate_production.py': 'fa2fb107886ccd7af6eb0ef2607e21f2fbcbb9b15f0b9f7de4b7cbd430aff447',
    'patches/car2-gap-mainline-root-20261112/verify_offline.py': 'cb444ff25459977a308c719acd8318c3c3bc8caa8e12a0d5a5716e62584db1b4',
    'patches/car2-gap-mainline-root-20261112/finalize_integration.py': '4e35a52927905e0b2f29a3ca3411766fcb8488636065fd460df48ed7ee38b725',
    'patches/strict-app-owner-mainline-20261112/validate_production.py': 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60',
    'patches/car2-lyric-gap-implementation-20261112-r2/SEAL.json': 'e319e18ba80182630e04179321e7c54165716408f324dcd1febda53952c5522b',
    'patches/car2-lyric-gap-implementation-20261112-r2/MANIFEST.json': 'a534e2d4d9654e049c4588551902a65c70200b796ba5d6bef0f8228461ff1f7a',
    'patches/car2-lyric-gap-independent-review-20261112/RESULT.json': 'b70e4179bcd3cc2c2dfb09e0589a01366e7a81233a2a8442a32076724bd96ec0',
    'patches/car2-lyric-gap-independent-review-20261112/REVIEW.md': 'e5d3d3961c599873f8e3d3a47058cf8aa55add45b0ba8a4ccb55c5161712ea45',
    'patches/car2-lyric-gap-independent-review-20261112/MANIFEST.json': '38eb1805871e0c5d7ada6835a3e2ad098cc165a0e3d57e38c61a38fd8649f755',
    'patches/car2-lyric-gap-independent-review-20261112/SEAL.json': '771a0191532e95e279472af87135805e839158542b04d540377dc291c48cec61',
    'patches/strict-app-owner-production-review-20261112/SEAL.json': '1bf931fc4ee17fc783becff51f4cfc469f10ac2cb9256e152ade58e479656664',
    'patches/strict-app-owner-production-review-20261112/MANIFEST.json': '8d5c8c085629242f38f2a46768c68b4ecbeee381013945dc109c03fb9735ac25',
    'scripts/verify_release.py': 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073',
}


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


def inventory():
    decoded = R / 'target/decoded'
    paths = [p for p in decoded.rglob('*') if p.is_file()
             and not any(part in {'build', 'dist', '__pycache__'} for part in p.relative_to(decoded).parts)]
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
    assert all(sha(R / rel) == pin for rel, pin in PINS.items())
    receipt = read(I / 'INTEGRATION-VERIFICATION.json')
    for rel, pin in receipt['files'].items():
        assert sha(I / rel) == pin, rel
    assert len(receipt['files']) == 12 and not receipt['releaseApproved'] and not receipt['runtimeVerified']
    PINS.update({(I / rel).relative_to(R).as_posix(): pin for rel, pin in receipt['files'].items()})
    owner_snapshot_path = O / 'PRODUCTION-SNAPSHOT.json'
    owner_snapshot_pin = read(O / 'SEAL.json')['productionSnapshotSha256']
    assert sha(owner_snapshot_path) == owner_snapshot_pin
    PINS[owner_snapshot_path.relative_to(R).as_posix()] = owner_snapshot_pin
    review_manifest = read(C / 'MANIFEST.json')['files']
    for rel, row in review_manifest.items():
        assert sha(C / rel) == row['sha256'] and (C / rel).stat().st_size == row['bytes'], rel
    assert len(review_manifest) == 19
    prior_review = read(C / 'RESULT.json')
    assert prior_review['mainMayIntegrate'] and prior_review['findings'] == []
    assert prior_review['closedFindings'] == ['F1/P2', 'F2/P2']
    assert read(C / 'F2-CLOSURE.json')['status'] == 'closed'
    assert receipt['files']['PREPARATION.json'] == prior_review['rootCorrectedPreparationSha256']
    save('PINS.json', PINS)

    gen, app, prep = read(G), read(I / 'APPLICATION.json'), read(I / 'PREPARATION.json')
    current = inventory()
    save('PRODUCTION-SNAPSHOT.json', dict(capturedAt=datetime.now(timezone(timedelta(hours=8))).isoformat(), inputs=current))
    old = read(owner_snapshot_path)['inputs']
    root_snapshot = read(I / 'PRODUCTION-SNAPSHOT.json')
    assert len(root_snapshot) == receipt['productionSnapshotFiles'] == 247
    assert all(current[rel] == row['sha256'] and (R / rel).stat().st_size == row['bytes'] for rel, row in root_snapshot.items())
    assert app['files'] == prep['files'] and len(app['files']) == 10
    accepted = read(A / 'MANIFEST.json')['files']
    payloads = []
    for row in app['files']:
        dest, source = R / row['path'], R / row['source']
        assert source == A / row['candidate']
        assert sha(dest) == sha(source) == row['afterSha256'] == accepted[row['candidate']]['sha256']
        before = I / 'before' / row['path']
        if row['beforeSha256'] is None:
            assert row['path'] not in old and not before.exists()
        else:
            assert sha(before) == row['beforeSha256'] == old[row['path']]
            delta = ''.join(difflib.unified_diff(before.read_text(encoding='utf-8').splitlines(True),
                source.read_text(encoding='utf-8').splitlines(True), fromfile=row['path'], tofile='accepted-r2/' + row['path'])).encode('utf-8')
            assert (I / row['rootActualDiff']).read_bytes() == delta
            assert sha(I / row['rootActualDiff']) == row['rootActualDiffSha256']
        payloads.append(row)
    save('PAYLOAD-EQUALITY.json', dict(files=payloads, actualProductionEqualsAcceptedCandidate=True,
        actualExistingPreimages=8, genuinelyNewPaths=2, originalCaptureAddedRowNotReplayed=True))
    changed = {rel: dict(before=old[rel], after=current[rel]) for rel in old.keys() & current.keys() if old[rel] != current[rel]}
    added = {rel: current[rel] for rel in current.keys() - old.keys()}
    removed = {rel: old[rel] for rel in old.keys() - current.keys()}
    allowed = {row['path'] for row in app['files']} | {row['path'] for row in gen['generated']}
    unexpected = sorted((changed.keys() | added.keys() | removed.keys()) - allowed)
    assert not removed and not unexpected
    assert current['metadata/release-plan.json'] == old['metadata/release-plan.json']
    assert read(R / 'metadata/release-plan.json')['reviewed'] is False
    save('OWNER-BASE-DELTA.json', dict(ownerInputs=len(old), currentInputs=len(current), changed=changed,
        added=added, removed=removed, unexpected=unexpected, metadataByteUnchanged=True,
        releaseReviewed=False, resourcesLibrariesManifestAndOtherScriptsUnchanged=True))
    print(json.dumps(dict(stage='production', inputs=len(current), changed=len(changed), added=len(added), unexpected=0)), flush=True)

    assert gen['status'] == 'passed' and gen['installed'] and gen['inputsUnchanged'] and not gen['stubInDex']
    assert len(gen['sources']) == 45 and len(gen['generated']) == len(gen['classInputs']) == 197
    assert len(gen['preservedHostClasses']) == 81 and len(gen['commands']) == 9
    assert all(row['exitCode'] == 0 for row in gen['commands'])
    for row in [gen['configuration'], *gen['sources'], *gen['compileOnlyStubs'], *gen['hostContracts'], *gen['preservedHostClasses'], gen['driver']]:
        assert sha(R / row['path']) == row['sha256'], row['path']
    for rel, pin in gen['generatorScripts'].items():
        assert sha(R / rel) == pin
    with ThreadPoolExecutor(max_workers=8) as pool:
        tools = dict(pool.map(lambda item: (item[0], sha(Path(item[1]['path']))), gen['tools'].items()))
    assert tools == {name: row['sha256'] for name, row in gen['tools'].items()}
    for row in gen['classInputs']:
        assert sha(G.parent / row['path']) == row['sha256']
    for row in gen['generated']:
        assert sha(R / row['path']) == sha(R / row['generatedPath']) == row['sha256']
        assert sha(V / 'smali' / (row['class'][1:-1] + '.smali')) == row['sha256']
    compiled = read(C / 'R2-COMPILE-AND-READBACK.json')['compiledSources']
    compiled_main = {}
    for rel, pin in compiled.items():
        target = 'target/' + rel.removeprefix('inputs/current-base/')
        assert target.startswith('target/java/')
        compiled_main[target] = pin
    assert compiled_main == {row['path']: row['sha256'] for row in gen['sources']}
    owners = {row['class'] for row in gen['generated']}
    previous = read(R / '.work/feature-generation-7ou7p3ud/report.json')
    old_owners = {row['class'] for row in previous['generated']}
    assert old_owners <= owners and len(owners - old_owners) == 3
    assert set(gen['dexClasses']) == owners
    for row in gen['dex']:
        assert sha(R / row['path']) == row['sha256']
        assert dex_owners(R / row['path']) == owners == set(row['classes'])
    save('GENERATION-EQUALITY.json', dict(javaSources=45, compiledClasses=197, generatedClasses=197,
        tools=tools, commands=gen['commands'], addedClasses=sorted(owners - old_owners),
        preservedHostClasses=81, actualSourcesEqualAuthorReviewed45=True,
        installedGeneratedAndAssemblyInputsEqual=True, independentCompilationRun=False))

    driver = read(I / 'VALIDATION-DRIVER.json')
    template = R / driver['template']
    assert sha(template) == driver['templateSha256']
    source = template.read_text(encoding='utf-8')
    before = "    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'"
    after = "    root_generation=json.loads((P/'GENERATION.json').read_bytes())\n    assert root_generation['status']=='passed' and root_generation['exitCode']==0\n    gp=R/root_generation['report']\n    assert sha(gp)==root_generation['sha256']"
    assert source.count(before) == 1
    adapted = source.replace(before, after)
    assert hashlib.sha256(adapted.encode('utf-8')).hexdigest() == driver['adaptedSha256']
    report, abi = read(V / 'REPORT.json'), read(V / 'SDK-ACTUAL-HOST-ABI.json')
    assert report['status'] == 'passed' and report['strictDebugOnlyReadbackEqual'] and report['actualTargetUnchangedDuringValidation']
    assert report['sourceGenerationSha256'] == sha(G) and report['sdkDefinitions'] == 6270
    assert report['selectedClasses'] == report['generatedClasses'] == 197 and report['hostClasses'] == 0
    assert len(report['commands']) == 5 and all(row['exitCode'] == 0 for row in report['commands'])
    assert abi['errors'] == abi['unresolvedInheritedMembers'] == [] and read(V / 'READBACK-MISMATCHES.json') == []
    host = read(V / 'ACTUAL-HOST-INPUTS.json')
    actual_host = {rel: pin for rel, pin in current.items() if rel.startswith('target/decoded/smali') and rel.endswith('.smali')}
    assert actual_host == host and len(host) == report['actualTargetDefinitions'] == 11302
    dex = V / 'candidate-host.dex'
    dex_pin = '43b8177bf79dc91b880718b4c93707e570a29cc78b79c78f8c9d716fb44392f6'
    assert sha(dex) == report['assembledDexSha256'] == receipt['assembledDexSha256'] == dex_pin
    assert dex_owners(dex) == owners
    sys.path[:0] = [str(R / 'scripts'), str(R / '.tools/app-enhance/scripts')]
    from snapshot_log_methods import parse_methods
    from release_contract import outside_methods
    from aep_runtime import canonical_smali
    canonical_path = R / 'scripts/verify_release.py'
    tree = ast.parse(canonical_path.read_bytes())
    nodes = [node for node in tree.body if isinstance(node, ast.FunctionDef) and node.name in ['canonical_class', 'normalized']
        or isinstance(node, ast.Assign) and any(isinstance(target, ast.Name) and target.id in ['_const4_literal', '_const16_literal'] for target in node.targets)]
    assert len(nodes) == 4
    namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
        _historical_normalized=lambda text, sig: (canonical_smali(text), None))
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(canonical_path), 'exec'), namespace)
    def canonical(data):
        return namespace['canonical_class'](data, namespace['normalized'], canonical_smali)
    readbacks = {re.search(rb'(?m)^\.class[^\r\n]* (L[^\r\n]+;)\s*$', path.read_bytes()).group(1).decode(): path
        for path in (V / 'readback').rglob('*.smali')}
    assert set(readbacks) == owners
    for row in gen['generated']:
        assert canonical((R / row['path']).read_bytes()) == canonical(readbacks[row['class']].read_bytes()), row['class']
    save('VALIDATOR-AND-READBACK.json', dict(templateOnlyGenerationBindingAdapted=True,
        actualHostDefinitions=11302, actualHostExactSetAndHashesEqual=True, sdkDefinitions=6270,
        abi=abi, commands=report['commands'], independentlyComparedCanonicalReadbacks=197,
        dexSha256=dex_pin, dexHeaderLengthSha1Adler32AndClassSetValid=True,
        compilerOrAssemblerRun=False, runtimeVerified=False))
    print('197 installed/generated/assembly/readback classes and all 11302 actual host hashes verified', flush=True)

    offline = read(I / 'OFFLINE-REPORT.json')
    assert offline['status'] == 'passed' and len(offline['commands']) == 4
    assert all(row['exitCode'] == 0 for row in offline['commands'])
    logs = read(A / 'evidence-final/REAL-LOG-INPUTS.json')
    assert offline['realInputs'] == logs and len(logs) == 8
    for row in logs:
        assert sha(Path(row['path'])) == row['sha256'] and Path(row['path']).stat().st_size == row['bytes']
    assert sum(row['bytes'] for row in logs) == 26963795
    outputs, summaries = {}, {}
    for row in offline['comparisons']:
        folder = row['dataset'] + '-' + row['kind']
        old_folder, actual = A / 'evidence-final' / folder, I / 'offline-production' / folder
        names = {path.name for path in old_folder.iterdir() if path.is_file()}
        assert names == {path.name for path in actual.iterdir() if path.is_file()} == set(row['byteIdenticalOutputs'])
        for name, pin in row['byteIdenticalOutputs'].items():
            assert sha(old_folder / name) == sha(actual / name) == pin
        outputs[folder] = row['byteIdenticalOutputs']
        if row['kind'] == 'candidate':
            summary = read(actual / 'lyric_frames_summary.json')
            assert summary['records'] == summary['invalid'] == summary['truncated'] == summary['skipped_files'] == 0
            assert summary['input_errors'] == []
            summaries[folder] = summary
    assert sum(map(len, outputs.values())) == 40
    save('OFFLINE-COMPATIBILITY.json', dict(realInputs=logs, realLogBytes=26963795,
        byteIdenticalOutputFiles=outputs, commands=offline['commands'], v8Summaries=summaries,
        independentExporterRerun=False, syntheticRows=0, positiveV8RuntimeVerified=False))

    evidence = read(C / 'CODE-EVIDENCE-R2.json')
    assert evidence['missing'] == [] and len(evidence['anchors']) == 64
    for rel, pin in evidence['sourceHashes'].items():
        assert sha(R / ('target/' + rel)) == pin
    anchors = []
    for row in evidence['anchors']:
        source_rel = row['path'].removeprefix('inputs/current-base/')
        rel = 'target/' + source_rel if source_rel.startswith('java/') else source_rel
        lines = (R / rel).read_text(encoding='utf-8').splitlines()
        hits = [dict(line=i + 1, text=line) for i, line in enumerate(lines) if row['needle'] in line]
        assert hits == row['hits'], row['needle']
        anchors.append(dict(row, actualProductionPath=rel))
    save('CODE-EVIDENCE.json', dict(anchors=anchors, F1='closed_actual_three_java_equal_accepted_r2',
        F2='closed_actual_capture_preimage_and_de22_preparation_used',
        diagnosticsBudgetAndRestReceiptSourceEqualReviewedCandidate=True,
        authorSealUnchanged=True, priorCandidateReviewUnchanged=True))

    assert inventory() == current, 'Production moved during independent audit'
    assert all(sha(R / rel) == pin for rel, pin in PINS.items())
    save('AUDIT-RESULT.json', dict(status='passed', finishedAt=datetime.now(timezone(timedelta(hours=8))).isoformat(),
        pinnedEvidenceFiles=len(PINS), productionInputs=len(current), productionSnapshotInputs=247,
        directPayloads=10, javaSources=45, generatedClasses=197, actualHostDefinitions=11302,
        productionUnchangedDuringReview=True, unexpectedProductionDeltas=0,
        F1='closed', F2='closed', standardsOpenFindings=0, specOpenFindings=0,
        releaseReviewed=False, releaseApproved=False, runtimeVerified=False,
        productionWritten=False, metadataWritten=False, gitUsed=False, authorCandidateWritten=False,
        oldReviewWritten=False, deviceUsed=False, networkUsed=False, unitTestsRun=False,
        applicationExecuted=False, fullBuildRun=False, compilerOrAssemblerRun=False))
    print('Car2 production audit passed; limited integration acceptance only', flush=True)


if __name__ == '__main__':
    try:
        main()
    except BaseException as error:
        save('AUDIT-FAILURE.json', dict(error=repr(error), productionWritten=False))
        raise
