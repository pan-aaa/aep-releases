"""Read-only independent candidate review. Execute only after external final seal pins arrive."""
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone, timedelta
from pathlib import Path
import argparse
import difflib
import hashlib
import json
import re
import struct
import sys
import zipfile
import zlib

P = Path(__file__).resolve().parent
R = P.parents[1]
O = R / 'patches/car2-lyric-gap-implementation-20261112'
C = R / 'patches/car2-lyric-gap-implementation-20261112-r2'
MEDIA = Path('java/com/hozonauto/netahome/dockcard/media')
sys.dont_write_bytecode = True
assert not sys.flags.optimize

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

def check_manifest(folder, seal_pin, manifest_pin):
    assert sha(folder / 'SEAL.json') == seal_pin
    assert sha(folder / 'MANIFEST.json') == manifest_pin
    seal, manifest = read(folder / 'SEAL.json'), read(folder / 'MANIFEST.json')
    assert seal['manifestSha256'] == manifest_pin
    files = manifest['files']
    if isinstance(files, list):
        files = {x['path']: x for x in files}
    values = list(files.items())
    def verify(item):
        rel, row = item
        file = folder / rel
        assert file.is_file() and file.stat().st_size == row['bytes'] and sha(file) == row['sha256'], str(file)
        return row['bytes']
    with ThreadPoolExecutor(max_workers=8) as pool:
        byte_count = sum(pool.map(verify, values))
    actual = {x.relative_to(folder).as_posix() for x in folder.rglob('*') if x.is_file()}
    excluded = {'MANIFEST.json', 'SEAL.json', 'POST-SEAL-VERIFICATION.json', 'SEAL-VERIFICATION.json'}
    assert actual - excluded == set(files), ('Unexpected candidate files', sorted((actual - excluded) ^ set(files)))
    assert len(files) == seal['files']
    for field, name in [('resultSha256', 'RESULT.json'), ('reportSha256', 'REPORT.md')]:
        if field in seal:
            assert sha(folder / name) == seal[field]
    if (folder / 'SEAL-VERIFICATION.json').exists():
        post = read(folder / 'SEAL-VERIFICATION.json')
        assert post['status'] == 'passed' and post['manifestSha256'] == manifest_pin
        assert post['sealSha256'] == seal_pin and post['files'] == len(files) and post['payloadBytes'] == byte_count
    return dict(sealSha256=seal_pin, manifestSha256=manifest_pin, files=len(files), bytes=byte_count,
                exactPayloadSet=True), files

def method(text, name):
    matches = list(re.finditer(r'(?m)^[ \t]*(?:@Override )?(?:(?:public|private|protected|static|synchronized|final) )*[\w<>\[\].]+ ' + re.escape(name) + r'\([^;{}]*\)\s*(?:throws [^{]+)?\{', text))
    assert len(matches) == 1, (name, len(matches))
    match = matches[0]
    masked = re.sub(r'"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|//[^\n]*|/\*.*?\*/', lambda m: ' ' * len(m[0]), text, flags=re.S)
    depth, end = 1, match.end()
    while depth:
        depth += (masked[end] == '{') - (masked[end] == '}')
        end += 1
    return text[match.start():end]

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

def main(args):
    old_integrity, old_manifest = check_manifest(O, '6ceb8c1b6cee11b756696ea0d53f23e48cff396dcb750a6882e779b90726c632',
                                                '2d4fff002e7babb2f1aa19acbe9ac70e1b91a34149de7232cfc59c19fc408986')
    new_integrity, new_manifest = check_manifest(C, args.seal_sha, args.manifest_sha)
    save('R2-INTEGRITY.json', dict(oldCandidate=old_integrity, newCandidate=new_integrity,
                                 oldCandidateAccepted=False, finalPinsExternallySupplied=True))
    print(json.dumps(dict(oldPayloads=old_integrity['files'], newPayloads=new_integrity['files'], manifests='verified')), flush=True)

    revision = read(C / 'REVISION-INPUTS.json')
    assert revision['priorSealSha256'] == old_integrity['sealSha256']
    assert revision['priorManifestSha256'] == old_integrity['manifestSha256']
    for row in revision['inputs']:
        assert sha(C / row['snapshot']) == row['sha256']
        assert (C / row['snapshot']).stat().st_size == row['bytes']
        assert sha(Path(row['source'])) == row['sha256'], row['source']
    base = read(C / 'CURRENT-BASE-RECEIPT.json')
    assert base['generationSha256'] == '5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'
    base_drift = []
    for row in base['inputs']:
        assert sha(C / row['snapshot']) == row['sha256']
        if sha(Path(row['source'])) != row['sha256']:
            base_drift.append(row['source'])
    save('R2-BASE-CHECK.json', dict(baseInputs=len(base['inputs']), originalSourcesDrift=base_drift,
                                 generationSha256=base['generationSha256'], baseSources=base['sources'], baseClasses=base['classes']))
    assert not base_drift, 'Current mainline moved since candidate baseline'

    changed, unchanged = [], []
    for folder in ['java', 'scripts']:
        old_files = {x.relative_to(O).as_posix() for x in (O / folder).rglob('*') if x.is_file()}
        new_files = {x.relative_to(C).as_posix() for x in (C / folder).rglob('*') if x.is_file()}
        assert old_files == new_files
        for rel in sorted(new_files):
            a, b = sha(O / rel), sha(C / rel)
            (changed if a != b else unchanged).append(dict(path=rel, beforeSha256=a, afterSha256=b))
    assert {x['path'] for x in changed} == {str(MEDIA / (n + '.java')).replace('\\', '/') for n in ['McLyricEngine', 'LyricHost', 'SmallLyricView']}
    engine, old_engine = (C / MEDIA / 'McLyricEngine.java').read_text(encoding='utf-8'), (O / MEDIA / 'McLyricEngine.java').read_text(encoding='utf-8')
    available, old_available = method(engine, 'pauseDocumentAvailable'), method(old_engine, 'pauseDocumentAvailable')
    assert engine.replace(available, old_available, 1) == old_engine
    predicate = 'session!=null && !session.closed && session.track==track && session.ingress==trackIngress'
    assert predicate in available and 'host!=null && host.retainsRestDocument(providerDocument,session,track,documentPositionNow())' in available
    for name, helper in [('LyricHost', 'retainsRestDocument'), ('SmallLyricView', 'retainsRest')]:
        current, previous = (C / MEDIA / (name + '.java')).read_text(encoding='utf-8'), (O / MEDIA / (name + '.java')).read_text(encoding='utf-8')
        added = method(current, helper)
        assert any(current.replace(added + suffix, '', 1) == previous for suffix in ['\n', '\n\n']), name
    preserved = ['retireHistoricalPause', 'pausedDocumentAt', 'retainedPause', 'render', 'submit', 'connect', 'disconnect', 'setPosition', 'clearTrack', 'displayDocument', 'documentPositionNow']
    for name in preserved:
        assert method(engine, name) == method(old_engine, name)
    f1 = read(C / 'F1-AFTER.json')
    assert f1['status'] == 'passed-static' and f1['restCurrentLyricConfirmationStillFalse'] and f1['noAddedRetentionLatch']
    assert f1['sourceHashes'] == {name: sha(C / MEDIA / (name + '.java')) for name in ['McLyricEngine', 'LyricHost', 'SmallLyricView']}
    save('R2-SOURCE-DELTA.json', dict(changed=changed, unchanged=unchanged, preservedEngineMethods=preserved,
         addedOnlyOneEnginePredicateAndTwoReadOnlyMethods=True, restCurrentLyricConfirmationStillFalse=True,
         applicationPathExecuted=False))

    result = read(C / 'RESULT.json')
    verification = C / result['verification']
    evidence = C / result['evidence']
    report, ev = read(verification), read(evidence)
    W, E = verification.parent, evidence.parent
    assert report['status'] == ev['status'] == 'passed'
    assert report['javaSources'] == 45 and report['javaClasses'] == report['dexClasses'] == 197
    assert report['compileOnlyRealHostClasses'] == 8 and not report['stubInDex']
    assert report['strictExecutableReadbackEqual'] and report['productionInputsUnchangedDuringValidation']
    assert all(x['exitCode'] == 0 for x in report['commands'])
    for rel, digest in report['compiledSourceHashes'].items():
        assert sha(C / rel) == digest, rel
    candidate_java = {x.relative_to(C).as_posix() for x in (C / 'java').rglob('*.java')}
    assert candidate_java <= set(report['compiledSourceHashes'])
    compile_cmd = [x['argv'] for x in report['commands'] if x['label'] == 'compile-all-features']
    assert len(compile_cmd) == 1
    assert {str(Path(x).resolve()) for x in compile_cmd[0] if x.endswith('.java')} == {str((C / x).resolve()) for x in report['compiledSourceHashes']}
    with zipfile.ZipFile(W / 'features.jar') as archive:
        jar_files = {n: hashlib.sha256(archive.read(n)).hexdigest() for n in archive.namelist()}
    actual_classes = {x.relative_to(W / 'classes').as_posix(): sha(x) for x in (W / 'classes').rglob('*.class')}
    assert jar_files == actual_classes and len(actual_classes) == 197
    assert sha(W / 'features.jar') == report['compiledClassJarSha256']
    generated = read(W / 'GENERATED.json')
    owners = set(generated)
    assert len(owners) == 197
    assert owners == {'L' + name[:-6] + ';' for name in actual_classes}
    for owner, row in generated.items():
        assert sha(C / row['path']) == row['sha256']
        assert sha(W / 'assembly' / (owner[1:-1] + '.smali')) == row['sha256']
    tool_pins = read(C / 'TOOLS.json')
    with ThreadPoolExecutor(max_workers=8) as pool:
        actual_tools = dict(pool.map(lambda item: (item[0], sha(Path(item[1]['path']))), tool_pins.items()))
    assert actual_tools == {k: x['sha256'] for k, x in tool_pins.items()}
    sys.path.insert(0, str(C / 'support'))
    assert sha(C / 'support/smali_static_checks.py') == sha(R / 'scripts/smali_static_checks.py')
    from smali_static_checks import definition
    def executable(item):
        return {**item, 'methods': {signature: {k: v for k, v in method.items() if k not in ['start_line', 'end_line']} for signature, method in item['methods'].items()}}
    parsed_readback = {definition(x.read_bytes())['owner']: x for x in (W / 'readback').rglob('*.smali')}
    assert set(parsed_readback) == owners
    raw_equal = 0
    for owner, row in generated.items():
        before, after = (C / row['path']).read_bytes(), parsed_readback[owner].read_bytes()
        assert executable(definition(before)) == executable(definition(after)), owner
        raw_equal += before == after
    dex = W / 'candidate.dex'
    assert sha(dex) == report['assembledDexSha256'] == result['assembledDexSha256']
    assert dex_owners(dex) == owners
    host = read(W / 'ACTUAL-HOST-INPUTS.json')
    assert len(host) == report['actualHostDefinitionsRead'] == 11299
    assert report['sdkDefinitions'] == 6270
    with ThreadPoolExecutor(max_workers=8) as pool:
        current_host = dict(pool.map(lambda rel: (rel, sha(R / rel)), host))
    assert current_host == host
    actual_host_set = {x.relative_to(R).as_posix() for x in (R / 'target/decoded').glob('smali*/**/*.smali')}
    assert actual_host_set == set(host)
    abi = read(W / 'SDK-ACTUAL-HOST-ABI.json')
    assert not abi['errors'] and not abi['unresolvedInheritedMembers']
    save('R2-COMPILE-AND-READBACK.json', dict(verification=verification.relative_to(C).as_posix(),
         verificationSha256=sha(verification), compiledSources=report['compiledSourceHashes'],
         compiledSourcesActuallyInCommand=True, compiledJarAnd197ClassFilesEqual=True,
         generatedAssemblyAnd197ReadbacksEqual=True, rawReadbacksByteEqual=raw_equal,
         dexSha256=sha(dex), dexChecksumsAndOwnersEqual=True, actualHostHashesEqual=11299,
         sdkDefinitions=report['sdkDefinitions'], abi=abi, authorCommands=report['commands'], tools=actual_tools,
         independentCompilerOrAssemblerRun=False))
    print('197 compiled/generated/assembly/readback classes and actual host inputs verified', flush=True)

    preserved_methods = []
    for full in ev['unchangedMethodBodies']:
        file, name = full.split('.')
        before = (C / 'inputs/current-base' / MEDIA / (file + '.java')).read_text(encoding='utf-8')
        after = (C / MEDIA / (file + '.java')).read_text(encoding='utf-8')
        assert method(before, name) == method(after, name), full
        preserved_methods.append(full)
    for rel, digest in ev['sourceHashes'].items():
        assert sha(C / rel) == digest, rel
    logs = read(E / 'REAL-LOG-INPUTS.json')
    for row in logs:
        assert sha(Path(row['path'])) == row['sha256'] and Path(row['path']).stat().st_size == row['bytes']
    datasets = {}
    for label, value in ev['datasets'].items():
        equal = {}
        for name in value['baselineOutputsByteIdentical']:
            old, new = E / (label + '-baseline') / name, E / (label + '-candidate') / name
            assert old.read_bytes() == new.read_bytes()
            equal[name] = sha(new)
        assert len(equal) == 16
        summary = read(E / (label + '-candidate') / 'lyric_frames_summary.json')
        assert summary['records'] == summary['invalid'] == summary['truncated'] == 0
        assert not summary['input_errors'] and summary['skipped_files'] == 0
        old_ev = O / read(O / 'RESULT.json')['evidence']
        for name in equal:
            assert sha(old_ev.parent / (label + '-candidate') / name) == equal[name]
        datasets[label] = dict(realFiles=value['realFiles'], realBytes=value['realBytes'],
                               equalLegacy16=equal, newV8RealRows=0)
    save('R2-METHODS-AND-OFFLINE.json', dict(preservedMethods=preserved_methods, realLogInputs=logs,
         datasets=datasets, newV8RealRows=0, independentExporterRerun=False,
         syntheticRows=0, applicationExecuted=False, evidenceSha256=sha(evidence)))
    assert all(sha(Path(row['source'])) == row['sha256'] for row in base['inputs'])
    assert all(sha(R / rel) == digest for rel, digest in host.items())
    assert sha(C / 'SEAL.json') == args.seal_sha and sha(C / 'MANIFEST.json') == args.manifest_sha
    save('R2-AUDIT-RESULT.json', dict(status='passed', finishedAt=datetime.now(timezone(timedelta(hours=8))).isoformat(),
         authorSealSha256=args.seal_sha, authorManifestSha256=args.manifest_sha,
         oldPayloads=old_integrity['files'], newPayloads=new_integrity['files'],
         compilerOrAssemblerRun=False, exporterRerun=False, applicationExecuted=False,
         productionWritten=False, authorCandidateWritten=False, oldReviewWritten=False,
         gitUsed=False, deviceUsed=False, networkUsed=False, unitTestsRun=False, fullBuildRun=False,
         syntheticEvents=0, releaseApproved=False))
    print('Independent r2 evidence audit passed; source review conclusion remains separately recorded', flush=True)

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--seal-sha', required=True)
    parser.add_argument('--manifest-sha', required=True)
    args = parser.parse_args()
    try:
        main(args)
    except BaseException as error:
        save('R2-AUDIT-FAILURE.json', dict(error=repr(error), applicationExecuted=False, productionWritten=False))
        raise
