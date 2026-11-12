"""Independent static receipt audit. Writes only this review directory; executes no candidate code."""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import os
import re
import struct
import zlib

OUT = Path(__file__).resolve().parent
ROOT = OUT.parent.parent
CORE = ROOT / 'patches/car1-neta-update-coldstart-followup-20261112'
INC = ROOT / 'patches/car1-package-update-exporter-r2-20261113'
PROJECT = CORE / 'candidate/project'
BASE = CORE / 'baseline'
SOURCE = 'target/java/com/hozonauto/netahome/dockcard/media/sources/'
CORE_SEAL = '0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a'
INC_SEAL = '56f777b03398ce16b6afd53b1d2230b9fd4b2357c6b5a5720b3c0f4b14deed79'

def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            h.update(block)
    return h.hexdigest()

def digest(data):
    return hashlib.sha256(data).hexdigest()

def read(path):
    return Path(path).read_text(encoding='utf-8-sig')

def load(path):
    return json.loads(read(path))

def write(name, value):
    (OUT / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

def check_file(path, row):
    assert Path(path).is_file(), str(path)
    assert sha(path) == row['sha256'], ('hash', str(path))
    if 'bytes' in row:
        assert Path(path).stat().st_size == row['bytes'], ('size', str(path))

def seal_check(root, fixed, expected_count, expected_bytes, extra):
    assert sha(root / 'SEAL.json') == fixed
    rows = load(root / 'SEAL.json')
    assert len(rows) == expected_count and sum(r['bytes'] for r in rows) == expected_bytes
    assert len({r['path'] for r in rows}) == len(rows)
    for row in rows:
        check_file(root / row['path'], row)
    actual = {p.relative_to(root).as_posix() for p in root.rglob('*') if p.is_file()}
    assert actual == {r['path'] for r in rows} | set(extra)
    return {'sealSha256': fixed, 'payloads': len(rows), 'bytes': expected_bytes,
            'everyPayloadVerified': True, 'unlistedEnvelopes': sorted(extra)}

def section(text, signature):
    # Remove comments and string/character contents without changing positions before brace scanning.
    mask = re.sub(r'//[^\n]*|/\*[\s\S]*?\*/|"(?:\\.|[^"\\])*"|\x27(?:\\.|[^\x27\\])*\x27',
                  lambda m: ''.join('\n' if c == '\n' else ' ' for c in m.group()), text)
    start = text.index(signature)
    opening = mask.index('{', start)
    depth = 1
    end = opening + 1
    while depth:
        if mask[end] == '{': depth += 1
        if mask[end] == '}': depth -= 1
        end += 1
    return text[start:end]

def dex_classes(path):
    data = path.read_bytes()
    u32 = lambda offset: struct.unpack_from('<I', data, offset)[0]
    assert data[:4] == b'dex\n' and u32(32) == len(data) and u32(36) == 112
    assert u32(40) == 0x12345678
    assert data[12:32] == hashlib.sha1(data[32:]).digest()
    assert u32(8) == zlib.adler32(data[12:]) & 0xffffffff
    strings = []
    for index in range(u32(56)):
        offset = u32(u32(60) + index * 4)
        while data[offset] & 0x80: offset += 1
        offset += 1
        strings.append(data[offset:data.index(b'\0', offset)].decode('utf-8', errors='replace'))
    types = [strings[u32(u32(68) + i * 4)] for i in range(u32(64))]
    classes = [types[u32(u32(100) + i * 32)] for i in range(u32(96))]
    assert len(classes) == len(set(classes))
    return classes

def main():
    integrity = {
        'core': seal_check(CORE, CORE_SEAL, 2322, 67321542,
                           ['SEAL.json', 'SEAL-VERIFY.json', 'inputs/r2/SEAL.json', 'inputs/r2/SEAL-VERIFY.json']),
        'increment': seal_check(INC, INC_SEAL, 18, 111835, ['SEAL.json', 'SEAL-VERIFY.json'])}
    refs = []
    for row in load(CORE / 'INPUTS.json'):
        check_file(CORE / row['snapshot'], row)
        original = Path(row['source'])
        refs.append({**row, 'snapshotVerified': True, 'originalExists': original.is_file(),
                     'originalMatches': original.is_file() and sha(original) == row['sha256']})
    assert len(refs) == 69
    differences = [r for r in refs if not r['originalMatches']]
    assert all(r['snapshot'] in ('inputs/provenance/docs/app-enhance-work-log.md', 'inputs/current/OfflineMusicDiagnostics.java') for r in differences), differences
    car2_snapshot_path = ROOT / 'patches/car2-gap-production-independent-review-20261113/PRODUCTION-SNAPSHOT.json'
    assert sha(car2_snapshot_path) == 'ca44e05db60fa3688401242343520a9a5a6bffd126fff30a18673255f1cbbc42'
    car2_inputs = load(car2_snapshot_path)['inputs']
    diagnostics_path = 'target/java/com/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics.java'
    assert sha(ROOT / diagnostics_path) == car2_inputs[diagnostics_path]
    for name, fixed in [('SEAL.json', '2333f1bccc19f973d3344e753a780d5bbbdeb16266ef87bb2011fe497040a8c7'),
                        ('SEAL-VERIFY.json', 'ee5c04431b41acbbff91af1938b53787040b9383ad29b726543c8e74a056ed3e')]:
        linked = next(r for r in refs if r['snapshot'] == 'inputs/r2/' + name)
        assert linked['sha256'] == fixed and linked['originalMatches']
    raw_refs = load(CORE / 'RAW-MEDIA-REFERENCES.json')
    for row in raw_refs:
        assert row['snapshot'] is None and row['storage'] == 'external-read-only-reference'
        check_file(Path(row['source']), row)
    changes = load(CORE / 'CHANGES.json')
    assert len(changes) == 5 and changes == load(CORE / 'INTEGRATION.json')['changes']
    for row in changes:
        assert sha(BASE / row['path']) == row['beforeSha256'] == sha(ROOT / row['path'])
        assert sha(PROJECT / row['path']) == row['afterSha256']
    base_java = {p.relative_to(BASE).as_posix(): sha(p) for p in (BASE / 'target/java').rglob('*.java')}
    next_java = {p.relative_to(PROJECT).as_posix(): sha(p) for p in (PROJECT / 'target/java').rglob('*.java')}
    assert len(base_java) == 46 and base_java.keys() == next_java.keys()
    assert {p for p in base_java if base_java[p] != next_java[p]} == {r['path'] for r in changes}
    patch = ''.join(''.join(difflib.unified_diff(read(BASE / r['path']).splitlines(True),
                    read(PROJECT / r['path']).splitlines(True), fromfile='a/' + r['path'], tofile='b/' + r['path']))
                    for r in changes)
    assert patch == read(CORE / 'CURRENT-TO-CANDIDATE.patch')
    report = load(CORE / 'validation/feature-generation-report.json')
    baseline = load(BASE / 'feature-generation-report.json')
    assert sha(CORE / 'validation/feature-generation-report.json') == '60414df9330a803f557f1da97732b00cfd0d679e21cda53d8dce19a6a093889b'
    assert sha(BASE / 'feature-generation-report.json') == '9c0205b9367b1dcb6245fe587f7b01307993b0bcb038ddc4a2a92b2b24b5c30b'
    before_generated = {r['path']: r for r in baseline['generated']}
    after_generated = {r['path']: r for r in report['generated']}
    assert len(before_generated) == 194 and before_generated.keys() == after_generated.keys()
    assert sum(before_generated[p]['sha256'] != after_generated[p]['sha256'] for p in before_generated) == 16
    # Reverse the exact isolated path adapter in memory to authenticate the frozen generator preimage.
    generator = read(PROJECT / 'scripts/regenerate_features.py')
    new = '''        # Isolated Windows path adapter: retain original argv in the receipt, shorten only
        # paths inside this frozen project to avoid CreateProcess's 32767-char limit.
        executed = [os.path.relpath(arg, work) if os.path.isabs(arg) and Path(arg).is_relative_to(ROOT)
                    else arg for arg in command]
        result = subprocess.run(executed, cwd=work, env=env, capture_output=True)'''
    old = '        result = subprocess.run(command, cwd=work, env=env, capture_output=True)'
    assert generator.count(new) == 1
    original_generator = generator.replace(new, old).replace('"argv": command, "executedArgv": executed, "exitCode": result.returncode',
                                                             '"argv": command, "exitCode": result.returncode')
    frozen = load(BASE / 'INPUTS.json')
    assert len(frozen) == 362
    frozen_audit = []
    for row in frozen:
        name = row['path']
        if name.startswith('target/java/'):
            path, mapping = BASE / name, 'baseline-java'
        elif name in before_generated:
            path, mapping = PROJECT / before_generated[name]['generatedPath'], 'baseline-generation'
            assert row['sha256'] == before_generated[name]['sha256']
        elif name == 'scripts/regenerate_features.py':
            variants = [original_generator.encode(), original_generator.replace('\n', '\r\n').encode()]
            assert any(digest(data) == row['sha256'] and len(data) == row['bytes'] for data in variants)
            frozen_audit.append({**row, 'mapping': 'exact-in-memory-adapter-reversal', 'verified': True})
            continue
        else:
            path, mapping = PROJECT / name, 'frozen-isolated-copy'
        check_file(path, row)
        frozen_audit.append({**row, 'mapping': mapping, 'verified': True})
    generation = []
    for title, r in [('baseline', baseline), ('candidate', report)]:
        work = PROJECT / r['work']
        assert r['status'] == 'passed' and r['inputsUnchanged'] and not r['stubInDex']
        assert r['installed'] is (title == 'candidate')
        assert len(r['sources']) == 44 and len(r['compileOnlyStubs']) == len(r['hostContracts']) == 8
        assert len(r['commands']) == 9 and all(c['exitCode'] == 0 for c in r['commands'])
        for item in r['tools'].values(): check_file(Path(item['path']), item)
        for name, fixed in r['generatorScripts'].items(): assert sha(PROJECT / name) == fixed
        check_file(PROJECT / r['configuration']['path'], r['configuration'])
        check_file(PROJECT / r['driver']['path'], r['driver'])
        for item in r['sources']: check_file((BASE if title == 'baseline' else PROJECT) / item['path'], item)
        for item in r['compileOnlyStubs'] + r['hostContracts'] + r['preservedHostClasses']: check_file(PROJECT / item['path'], item)
        for item in r['generated']:
            check_file(PROJECT / item['generatedPath'], item)
            if title == 'candidate': check_file(PROJECT / item['path'], item)
        assert len(r['classInputs']) == 194
        assert {p.relative_to(work).as_posix() for p in (work / 'classes').rglob('*.class')} == {x['path'] for x in r['classInputs']}
        for item in r['classInputs']:
            check_file(work / item['path'], item)
            assert (work / item['path']).read_bytes()[:8] == b'\xca\xfe\xba\xbe\x00\x00\x00\x34'
        command_map = {c['label']: c for c in r['commands']}
        for c in r['commands']:
            expected = [os.path.relpath(arg, work) if os.path.isabs(arg) and Path(arg).is_relative_to(PROJECT) else arg for arg in c['argv']]
            assert c['executedArgv'] == expected
        actual_sources = {Path(arg).relative_to(work / 'src').as_posix() for arg in command_map['compile-features']['argv'] if arg.endswith('.java')}
        assert actual_sources == {x['path'].removeprefix('target/java/') for x in r['sources']}
        for item in r['sources']: check_file(work / 'src' / item['path'].removeprefix('target/java/'), item)
        actual_stubs = {Path(arg).relative_to(work / 'stub-src').as_posix() for arg in command_map['compile-stubs']['argv'] if arg.endswith('.java')}
        assert actual_stubs == {Path(x['path']).name for x in r['compileOnlyStubs']}
        for item in r['compileOnlyStubs']: check_file(work / 'stub-src' / Path(item['path']).name, item)
        actual_classes = {Path(arg).relative_to(work).as_posix() for arg in command_map['d8']['argv'] if arg.endswith('.class')}
        assert actual_classes == {x['path'] for x in r['classInputs']}
        dex_set = set()
        for item in r['dex']:
            check_file(PROJECT / item['path'], item)
            actual = set(dex_classes(PROJECT / item['path']))
            assert actual == set(item['classes'])
            dex_set.update(actual)
        assert dex_set == {x['class'] for x in r['generated']}
        assert not dex_set.intersection(x['class'] for x in r['hostContracts'])
        assert not r['staticChecks']['errors']
        generation.append({'kind': title, 'work': r['work'], 'installedIntoIsolatedCopy': r['installed'], 'sources': len(r['sources']), 'classes': len(dex_set),
                           'compileOnlyContracts': 8, 'preservedHosts': len(r['preservedHostClasses']),
                           'actualCommandInputSetsVerified': True, 'exactExecutedArgvVerified': True,
                           'classFileJava8HeadersVerified': True, 'dexHeaderChecksumAndClassSetVerified': True,
                           'commands': [{k: c[k] for k in ('label', 'exitCode')} for c in r['commands']],
                           'unresolvedInheritedMembers': len(r['staticChecks']['unresolvedInheritedMembers']),
                           'sdkFullHostAbiAndStrictSpecialtyNotPerformedByAuthor': True})
    attempts = load(CORE / 'validation/generation-attempts.json')
    assert len(attempts) == 4
    for row in attempts:
        check_file(CORE / row['report'], row)
        assert load(CORE / row['report'])['status'] == row['status']
    assert [r['status'] for r in attempts] == ['failed', 'passed', 'failed', 'passed']
    strict = []
    for row in changes:
        old_calls = re.findall(r'StrictAppSelectionOwner\.\w+\([^;]*;', read(BASE / row['path']))
        new_calls = re.findall(r'StrictAppSelectionOwner\.\w+\([^;]*;', read(PROJECT / row['path']))
        assert old_calls == new_calls
        strict.append({'path': row['path'], 'orderedCalls': old_calls, 'count': len(old_calls), 'equal': True})
    unchanged_sections = []
    for file, signature in [('SelectedObservationOwner.java', 'private Scan read('),
                            ('SelectedObservationOwner.java', 'private boolean current('),
                            ('SelectedObservationOwner.java', 'void selected('),
                            ('SelectedObservationOwner.java', 'boolean valid(Proof '),
                            ('SelectedObservationOwner.java', 'private void offer('),
                            ('SourceRuntime.java', 'private static final class PackageReceiver '),
                            ('SourceRuntime.java', 'static boolean cardLeaseCurrent(')]:
        path = SOURCE + file
        a, b = section(read(BASE / path), signature), section(read(PROJECT / path), signature)
        assert a == b, ('unchanged-section', file, signature)
        unchanged_sections.append({'path': path, 'signature': signature, 'sha256OfNormalizedSection': digest(b.encode()), 'unchanged': True})
    for path in [SOURCE + 'StrictAppSelectionOwner.java', 'target/java/com/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics.java',
                 SOURCE + 'SourceAvailability.java', SOURCE + 'SourceCatalog.java', SOURCE + 'SelectionGuard.java']:
        assert sha(BASE / path) == sha(PROJECT / path)
    owner = read(PROJECT / (SOURCE + 'SelectedObservationOwner.java'))
    recheck = section(owner, 'private boolean recheckPackage(')
    assert owner.count('packageRecheck=true') == 1
    assert 'packageRecheck=true' in section(owner, 'void packagesChanged(')
    assert not re.search(r'\banchor\s*\(', recheck)
    assert not re.search(r'expected(?:Uid|Installed)\s*=(?!=)', recheck)
    assert recheck.index('invalidate(4,false)') < recheck.index('expectedUpdated=updated')
    assert section(owner, 'void cardDelegated(').index('if (packageRecheck)') < section(owner, 'void cardDelegated(').index('delegated=true')
    # Actual line anchors support the human Standards/Spec review; no simulated execution.
    anchors = []
    anchor_specs = {
        SOURCE + 'SelectedObservationOwner.java': ['packageRecheck=true', '!current() || delegated', 'uid!=expectedUid', 'SourceAvailability.knownSigner',
            'installed!=expectedInstalled || updated<expectedUpdated', 'packageCandidateUpdated!=updated', 'now-packageCandidateAt<150L',
            'invalidate(4,false); explicitPublic=false;', 'expectedUpdated=updated', 'if (packageRecheck)', 'finally { running=false; request(2000L); }',
            'proof.installed==expectedInstalled', 'seed.installed==expectedInstalled', 'info.firstInstallTime!=expectedInstalled', 'proof.card,true',
            'raw.size()>64', 'if (playback==null)', 'if (tokens!=1)', 'global && playing==0', 'members.contains(entry.key)'],
        SOURCE + 'BrowserSession.java': ['expectedInstalled = packageInstalled()', 'previousInstalled', 'expectedInstalled!=proof.installed',
            'expectedInstalled<0 || packageInstalled()!=expectedInstalled', 'expectedInstalled < 0 || packageInstalled() != expectedInstalled'],
        SOURCE + 'PlaybackSourceFollower.java': ['selected.installed!=proof.installed', 'pkg.firstInstallTime == installed', '!proof.issuer.seedPermitted(proof)'],
        SOURCE + 'SourceRuntime.java': ['previousInstalled = browser.expectedInstalled()', 'proof.uid,proof.updated,proof.installed',
            'proof.issuer.valid(proof,proof.controller)', 'cardLeaseCurrent(proof.card,true)', 'ACTION_PACKAGE_REPLACED', 'addDataScheme("package")'],
        SOURCE + 'FollowDiagnostics.java': ['IDENTITY_COUNTS=new long[7]', 'new ArrayBlockingQueue<Runnable>(16)', 'now-IDENTITY_LAST[kind]<5000L',
            'n==Long.MAX_VALUE?n:n+1', 'RoadTestLog.ssLog(tag,row)', 'append("music_identity"'],
        SOURCE + 'SourceAvailability.java': ['hasMultipleSigners()', 'signatures.length != 1', 'entry.signerSha256.equals']}
    for path, needles in anchor_specs.items():
        lines = read(PROJECT / path).splitlines()
        for needle in needles:
            matches = [{'line': i+1, 'text': line.strip()} for i, line in enumerate(lines) if needle in line]
            assert matches, (path, needle)
            anchors.append({'path': path, 'needle': needle, 'matches': matches})
    dependency = load(INC / 'DEPENDENCY.json')
    assert dependency['originalSealSha256'] == CORE_SEAL and dependency['javaUnchanged']
    assert sha(CORE / 'export_music_identity.py') == dependency['originalExporterSha256'] == sha(INC / 'before/export_music_identity.py')
    assert sha(INC / 'export_music_identity.py') == dependency['candidateExporterSha256']
    assert sha(INC / 'f10_contract.py') == dependency['candidateHelperSha256']
    for row in load(INC / 'INPUTS.json'):
        check_file(INC / row['snapshot'], row)
        check_file(Path(row['source']), row)
    exporter_patch = ''.join(difflib.unified_diff(read(INC / 'before/export_music_identity.py').splitlines(True),
                                                read(INC / 'export_music_identity.py').splitlines(True),
                                                fromfile='a/export_music_identity.py', tofile='b/export_music_identity.py'))
    exporter_patch += ''.join(difflib.unified_diff([], read(INC / 'f10_contract.py').splitlines(True),
                                                 fromfile='/dev/null', tofile='b/f10_contract.py'))
    assert exporter_patch == read(INC / 'EXPORTER-R2.patch')
    contract = read(INC / 'f10_contract.py')
    tree = ast.parse(contract)
    ast.parse(read(INC / 'export_music_identity.py'))
    assignments = {node.targets[0].id: ast.literal_eval(node.value) for node in tree.body
                   if isinstance(node, ast.Assign) and isinstance(node.targets[0], ast.Name)
                   and node.targets[0].id in ('LIMITS', 'FAILURE_STAGES')}
    assert assignments['LIMITS'] == {'path_arguments':32,'path_chars':4096,'files':16,'total_bytes':40000000,
        'physical_lines':200000,'line_bytes':4096,'rows':4096,'rejected_details':256,'input_issues':32,
        'output_bytes':4000000,'output_reserve':65536}
    writer_path = ROOT / 'target/java/com/hozonauto/multiwindow/roadtest/RoadTestLog.java'
    writer = read(writer_path)
    stages = set(re.findall(r'\bstage\s*=\s*"([a-z_]+)"', writer)) | set(re.findall(r'logFailure\("([a-z_]+)"', writer)) | {'none'}
    assert stages == set(assignments['FAILURE_STAGES']), stages
    exporter_anchors = []
    for name, needles in {
        'f10_contract.py': ['itertools.islice', 'path.resolve' if 'path.resolve' in contract else 'Path(text).resolve(strict=True)',
            "stat.S_ISREG(os.fstat", "stats['files_read']>=LIMITS['files']", "stream.readline(min(LIMITS['line_bytes']+1,remaining))",
            "stats['physical_lines']>=LIMITS['physical_lines']", "while data and not data.endswith", "len(result['rows'])>=LIMITS['rows']",
            "len(result['rejected'])<LIMITS['rejected_details']", "len(result['input_issues'])<LIMITS['input_issues']",
            "LIMITS['output_bytes']-LIMITS['output_reserve']", "sha256_of_read_bytes", 'ENVELOPES[tag].fullmatch', 'datetime.strptime',
            "'writer_truncated'", "'recovery_noncanonical_integer'", "len(encoded)<=LIMITS['output_bytes']", 'output_budget_exhausted'],
        'export_music_identity.py': ['field_set_or_duplicate', 'noncanonical_integer', 'integer_range', 'success_identity_mismatch',
            "music-identity-export-v2", "return 2 if result['stats']['rejected_rows'] or result['input_partial'] else 0"]}.items():
        lines = read(INC / name).splitlines()
        for needle in needles:
            matches = [{'line':i+1,'text':line.strip()} for i,line in enumerate(lines) if needle in line]
            assert matches, (name, needle)
            exporter_anchors.append({'path': name, 'needle': needle, 'matches': matches})
    real = load(INC / 'validation/RESULT.json')
    output_path = INC / 'validation/real-export.stdout.json'
    output = load(output_path)
    assert real['exitCode'] == 0 and real['outputBytes'] == output_path.stat().st_size == 1129
    assert real['realIdentityRows'] == real['realIdentityRejected'] == real['realF10RecoveryRowsAvailable'] == 0
    assert real['existingF10EnvelopeRows'] == 483 and real['existingF10EnvelopeRejected'] == 0
    assert not output['input_partial'] and output['rows'] == output['rejected'] == output['input_issues'] == []
    assert output['stats']['input_bytes'] == 915529 and output['stats']['physical_lines'] == 2168
    assert not (INC / 'validation/real-export.stderr.txt').read_bytes()
    for row, observed in zip(real['inputReferences'], output['inputs']):
        check_file(Path(row['path']), row)
        assert row['bytes'] == observed['bytes_read'] and row['sha256'] == observed['sha256_of_read_bytes'] and observed['read_complete']
    assert real['command'][4] == str(INC / 'export_music_identity.py')
    assert real['command'][5:] == [r['path'] for r in real['inputReferences']]
    assert sum(1 for _ in Path(real['inputReferences'][0]['path']).open('rb')) == 483
    assert all(b'music_follow' in line for line in Path(real['inputReferences'][0]['path']).read_bytes().splitlines())
    metadata = load(ROOT / 'metadata/release-plan.json')
    assert metadata['reviewed'] is False
    # Final read-only boundary pins; previously accepted Car2 is not re-reviewed here.
    assert sha(ROOT / 'patches/car2-gap-production-independent-review-20261113/SEAL.json') == '00672acb800052d967c19faaca29117a4f2d8a8d8556c9e0545bd4b95e4504e7'
    write('INTEGRITY.json', integrity)
    write('PROVENANCE.json', {'refs': refs, 'mutableOriginalDifferences': differences,
                            'nestedEnvelopesExplicitlyBoundByOuterInputs': True, 'rawExternalReferences': raw_refs,
                            'frozen362': frozen_audit})
    write('SOURCE-DELTA.json', {'changes': changes, 'javaFiles': 46, 'featureSources':44,
                               'patchTextExactAfterNewlineNormalization':True, 'currentFivePreimagesEqual':True,
                               'generatedClassCount':194, 'changedGeneratedClasses':16,
                               'isolatedGeneratorExactAdapterOnly': True, 'strictCalls':strict,
                               'unchangedSections':unchanged_sections, 'semanticAnchors':anchors})
    write('GENERATION-EVIDENCE.json', {'reports':generation,'attempts':attempts,
                                     'noCompilationReexecution':True, 'fullSdkHostAbiAndApi28StrictSpecialtyDeferredToRoot':True})
    write('EXPORTER-EVIDENCE.json', {'dependency':dependency,'limits':assignments['LIMITS'],
                                   'writerSha256':sha(writer_path),'writerFailureStagesExact':sorted(stages),
                                   'patchTextExactAfterNewlineNormalization':True,'anchors':exporter_anchors,
                                   'authorRealLogReceipt':real,'realOutputSha256':sha(output_path),
                                   'realInputAndOutputBytesVerified':True,'noExporterReexecution':True,
                                   'identityAndRecoveryPositiveEvidenceAvailable':False})
    write('AUDIT.json', {'status':'passed','coreSealSha256':CORE_SEAL,'incrementSealSha256':INC_SEAL,
                        'corePayloads':2322,'incrementPayloads':18,'provenanceRefs':69,'frozenInputs':362,
                        'baselineAndCandidateFeatureSources':44,'baselineAndCandidateClasses':194,
                        'changedJava':5,'changedGeneratedClasses':16,'generationAttemptsPreserved':4,
                        'standardsOpenFindings':0,'specOpenFindings':0,'E1':'closed-by-r2','E2':'closed-by-r2',
                        'productionMetadataReviewed':False,'noGitDeviceNetworkApplicationUnitTestsOrCompilation':True,
                        'scope':'candidate minimal integration only; no production or whole-release acceptance'})
    print(json.dumps(load(OUT / 'AUDIT.json'), ensure_ascii=False))

if __name__ == '__main__':
    try:
        main()
    except Exception as error:
        old_failures = load(OUT / 'AUDIT-FAILURE.json') if (OUT / 'AUDIT-FAILURE.json').exists() else []
        if isinstance(old_failures, dict): old_failures = [old_failures]
        old_failures.append({'type':type(error).__name__,'message':str(error)})
        write('AUDIT-FAILURE.json', old_failures)
        raise
