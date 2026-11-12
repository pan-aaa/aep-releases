"""Candidate: compare actual signed V218/V219 only after approved, completed new same-artifact verification."""
import argparse
import ast
import hashlib
import json
import re
import struct
import sys
import zipfile
from datetime import datetime
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
CONSUMED = {}
DEX = re.compile(r'classes\d*\.dex')
SIGNATURES = {'META-INF/APP-ENHA.RSA', 'META-INF/APP-ENHA.SF', 'META-INF/MANIFEST.MF'}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            value.update(block)
    return value.hexdigest()


def plain(path):
    require(path.is_absolute() and path.resolve() == path, 'Redirected/nonabsolute path: ' + str(path))
    for part in (path, *path.parents):
        require(not part.is_symlink() and not getattr(part, 'is_junction', lambda: False)(),
                'Linked path: ' + str(part))
    return path


def located(relative):
    require(isinstance(relative, str) and relative and '\\' not in relative and ':' not in relative,
            'Expected root-relative forward-slash path')
    path = Path(relative)
    require(not path.is_absolute() and '..' not in path.parts, 'Path escaped project')
    return plain(ROOT / path)


def root_relative(value):
    path = Path(value)
    return plain(path if path.is_absolute() else located(value)).relative_to(ROOT).as_posix()


def watch(path, expected=None):
    plain(path)
    require(path.is_file(), 'Missing actual input: ' + str(path))
    row = dict(sha256=sha(path), sizeBytes=path.stat().st_size)
    require(expected is None or row == expected, 'Changed bound input: ' + str(path))
    relative = path.relative_to(ROOT).as_posix()
    require(relative not in CONSUMED or CONSUMED[relative] == row, 'Input drift while reading: ' + relative)
    CONSUMED[relative] = row
    return row


def bound_bytes(path, expected=None):
    plain(path)
    require(path.is_file(), 'Missing actual input: ' + str(path))
    raw = path.read_bytes()
    row = dict(sha256=digest(raw), sizeBytes=len(raw))
    require(expected is None or row == expected, 'Changed bound bytes: ' + str(path))
    relative = path.relative_to(ROOT).as_posix()
    require(relative not in CONSUMED or CONSUMED[relative] == row, 'Read drift: ' + relative)
    CONSUMED[relative] = row
    return raw


def read(path, expected=None):
    return json.loads(bound_bytes(path, expected))


def sealed(path, manifest):
    relative = path.relative_to(ROOT).as_posix()
    require(relative in manifest, 'Missing sealed evidence: ' + relative)
    return read(path, manifest[relative])


def tree_rows(base, expected, verify_bytes=True):
    plain(base)
    actual = {p.relative_to(ROOT).as_posix(): p for p in base.rglob('*') if p.is_file()}
    require(actual.keys() == expected.keys() and bool(actual), 'Complete audit file set differs: ' + str(base))
    prefix = base.relative_to(ROOT).as_posix() + '/'
    if verify_bytes:
        for relative, path in actual.items():
            watch(path, expected[relative])
    mapping = {p[len(prefix):]: row['sha256'] for p,row in expected.items()}
    return dict(sha256=digest(json.dumps(mapping, sort_keys=True, separators=(',', ':')).encode()), files=len(mapping))


def extract_definitions(path, functions, assignments, namespace):
    # Compile only the selected definitions/regex assignments, never a module entry.
    module = ast.parse(path.read_bytes())
    selected = []
    found_functions, found_assignments = set(), set()
    for node in module.body:
        if isinstance(node, ast.FunctionDef) and node.name in functions:
            require(node.name not in found_functions, 'Duplicate helper function')
            found_functions.add(node.name)
            selected.append(node)
        elif isinstance(node, ast.Assign):
            names = {t.id for t in node.targets if isinstance(t, ast.Name)}
            if names & assignments:
                require(len(names) == 1 and not names & found_assignments, 'Ambiguous helper assignment')
                found_assignments.update(names)
                selected.append(node)
    require(found_functions == functions and found_assignments == assignments, 'Missing exact helper definitions')
    exec(compile(ast.Module(body=selected, type_ignores=[]), str(path) + ':definitions-only', 'exec'), namespace)


def helpers(contract):
    support = HERE / 'support'
    for source, row in contract['sources'].items():
        path = HERE / row['snapshot']
        watch(path, {k:row[k] for k in ('sha256', 'sizeBytes')})
    namespace = dict(re=re, struct=struct, hashlib=hashlib, require=require)
    extract_definitions(support / 'aep_runtime.py', {'uncomment', 'canonical_smali'}, set(), namespace)
    extract_definitions(support / 'snapshot_log_methods.py', {'sha256', 'parse_methods'}, set(), namespace)
    extract_definitions(support / 'release_contract.py', {'outside_methods'}, set(), namespace)
    extract_definitions(support / 'regenerate_logging.py', {'dex_types'}, set(), namespace)
    baseline = read(support / 'build-baseline.json')
    require(sha(support / 'build-baseline.json') == contract['baselineSha256'], 'Changed historical baseline')
    nodes = [n for n in ast.parse(baseline['normalizedSource']).body
             if isinstance(n, ast.FunctionDef) and n.name == 'normalized']
    require(len(nodes) == 1, 'Missing historical normalizer')
    exec(compile(ast.Module(body=nodes, type_ignores=[]), 'historical-normalizer:definition-only', 'exec'), namespace)
    namespace['_historical_normalized'] = namespace.pop('normalized')
    extract_definitions(support / 'verify_release.py', {'canonical_class', 'normalized'},
                        {'_const4_literal', '_const16_literal'}, namespace)
    return namespace


def artifacts(rows):
    result = {}
    for row in rows:
        relative = root_relative(row['path'])
        require(relative.startswith('out/') and relative not in result, 'Duplicate/foreign artifact')
        result[relative] = dict(sha256=row['sha256'], sizeBytes=row['size'])
    require(len(result) == 4, 'Expected exact four artifacts')
    return result


def sealed_source(relative, expected_sha, manifest, canonical, normalized, canonical_smali):
    # Select immutable snapshots by BOTH exact input suffix and frozen digest, never live target paths.
    matches = sorted(p for p,row in manifest.items() if p.startswith('patches/')
                     and p.endswith('/' + relative) and row['sha256'] == expected_sha)
    require(bool(matches), 'No exact sealed source snapshot: ' + relative)
    path = located(matches[0])
    raw = bound_bytes(path, manifest[matches[0]])
    return canonical(raw, normalized, canonical_smali), matches[0]


def verify_candidate_manifest(expected):
    manifest_path = HERE / 'SHA256.json'
    require(re.fullmatch(r'[0-9a-f]{64}', expected) is not None and sha(manifest_path) == expected, 'Tool candidate fixed seal differs')
    manifest = read(manifest_path)
    require(manifest['scope'] == 'signed-comparison-tool-candidate' and manifest['comparisonRun'] is False
            and manifest['releaseAccepted'] is False, 'Wrong tool candidate scope')
    payload = {p.relative_to(ROOT).as_posix():p for p in HERE.rglob('*')
               if p.is_file() and p.relative_to(HERE).as_posix() not in {'SHA256.json','SEAL.json'}}
    require(payload.keys() == manifest['files'].keys(), 'Tool candidate file set differs')
    for relative,path in payload.items():
        watch(path, manifest['files'][relative])
    return dict(path=manifest_path.relative_to(ROOT).as_posix(), sha256=expected)


def run(args):
    require(Path.cwd().resolve() == ROOT and not sys.flags.optimize and sys.dont_write_bytecode,
            'Use project cwd and fixed Python -X utf8 -B, without -O')
    contract = read(HERE / 'CONTRACT.json')
    require(Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(), 'Wrong Python')
    require(sha(HERE / 'compare_signed.py') == contract['comparisonScriptSha256'], 'Comparison script changed')
    candidate_reference = verify_candidate_manifest(args.candidate_manifest_sha256)
    audit, freeze_path = located(args.new_audit), located(args.verification_freeze)
    require(audit.parent == ROOT / '.work' and audit.name.startswith('reverify-')
            and args.new_audit not in {contract['originalAudit'], contract['oldAudit']}, 'Expected distinct new reverify audit')
    require(args.verification_freeze == contract['verificationFreezePath'], 'Wrong approved verification freeze path')
    require(sha(freeze_path) == args.expected_freeze_sha256, 'Approved verification freeze digest differs')
    freeze = read(freeze_path)
    require(freeze['schemaVersion'] == 1 and freeze['frozen'] is True and freeze['scope'] == 'verification-only'
            and freeze['revision'] == 'V2.0.19' and freeze['buildId'] == contract['buildId']
            and freeze['originalAudit'] == contract['originalAudit']
            and freeze['baseFreeze'] == contract['baseFreeze']
            and freeze['changes'] == contract['verifierChanges']
            and freeze['candidateManifest'] == contract['previousVerifierCandidateManifest'], 'Wrong repaired-freeze contract')
    receipt_path = located(args.execution_receipt)
    require(sha(receipt_path) == args.expected_execution_sha256, 'Completed execution receipt differs')
    receipt = read(receipt_path)
    require(receipt['schemaVersion'] == 1 and receipt['scope'] == 'completed-same-artifact-reverification'
            and receipt['status'] == 'passed' and receipt['revision'] == 'V2.0.19'
            and receipt['buildId'] == contract['buildId'] and receipt['successfulAudit'] == args.new_audit
            and receipt['verificationFreeze'] == dict(path=args.verification_freeze, sha256=args.expected_freeze_sha256)
            and receipt['originalAudit'] == contract['originalAudit'], 'Wrong completed execution facts')
    driver_expected = dict(exitCode=0, fullEntryExitCode=0, finalVerificationExitCode=0, postFreezeExitCode=0,
        fullBuildInvocations=0, sameArtifactContinuationInvocations=1, exactlyOneNewAudit=True,
        originalFailurePreserved=True, originalFourArtifactsUnchanged=True, allOutSizesMtimesUnchanged=True, newBuildStarted=False)
    require(all(receipt['driver'][k] == v and type(receipt['driver'][k]) is type(v)
                for k,v in driver_expected.items()), 'Incomplete/unsuccessful real continuation driver')
    review_reference = receipt['comparisonToolReview']
    review_path = located(review_reference['path'])
    require(sha(review_path) == review_reference['sha256'], 'Independent tool review differs')
    review = read(review_path)
    require(review['status'] == 'passed' and review['scope'] == 'signed-comparison-tool-candidate'
            and review['candidateManifest'] == candidate_reference
            and review['comparisonScriptSha256'] == contract['comparisonScriptSha256'], 'Comparison tool not independently approved')
    for axis in ('standards','spec','tools'):
        result = review[axis]
        require(result['status'] == 'passed' and result['findingCount'] == 0 and result['findings'] == [], 'Open tool-review findings')
    require(all(p.startswith(args.new_audit + '/') for p in receipt['auditFiles']), 'New audit evidence escaped')
    require(tree_rows(audit, receipt['auditFiles']) == receipt['auditTree'], 'New successful audit tree differs')
    inv, entry, final = [read(audit / name) for name in ('invocation.json','entry-result.json','final-verification.json')]
    expected_command = ['E:/WorkBuddy/resources/vendor/python/python.exe','-X','utf8','-B',str(ROOT / 'scripts/verify_release.py'),str(audit)]
    resumed = inv['resumedVerification']
    require(inv['buildId'] == entry['buildId'] == contract['buildId'] and entry['mode'] == 'verify-existing-artifact'
            and entry['exitCode'] == entry['finalVerificationExitCode'] == final['exitCode'] == 0
            and entry['postFreezeError'] is None and entry['newBuildStarted'] is False
            and entry['originalBuildExitCode'] == 0 and entry['originalEntryExitCode'] == 1
            and root_relative(entry['originalAudit']) == contract['originalAudit'], 'New complete entry did not succeed')
    require(resumed['sameArtifacts'] is True and resumed['newBuildStarted'] is False
            and root_relative(resumed['originalAudit']) == contract['originalAudit']
            and root_relative(resumed['freeze']) == args.verification_freeze
            and resumed['freezeSha256'] == args.expected_freeze_sha256 and resumed['changes'] == contract['verifierChanges']
            and Path(resumed['command'][0]).resolve() == Path(expected_command[0]).resolve()
            and resumed['command'][1:] == expected_command[1:], 'Wrong fresh complete-verifier invocation')
    require(len(final['finalFeatureClasses']) == 144 and len(final['fiveLoggerClasses']) == 5
            and final['independentStructureExitCode'] == 0 and final['identityAndCompatibilityUnchanged'] is True
            and not final['finalFeatureStaticChecks']['errors'], 'Incomplete complete-verifier results')
    base_path, old_manifest_path, failed_manifest_path = [located(contract[k]['path']) for k in ('baseFreeze','oldManifest','failureManifest')]
    for key,path in [('baseFreeze',base_path),('oldManifest',old_manifest_path),('failureManifest',failed_manifest_path)]:
        require(sha(path) == contract[key]['sha256'], 'Fixed historical evidence changed: ' + key)
    base, old_files, failed_files = read(base_path), read(old_manifest_path)['files'], read(failed_manifest_path)['files']
    changed_inputs = {p for p in base['inputs'].keys() | freeze['inputs'].keys() if base['inputs'].get(p) != freeze['inputs'].get(p)}
    require(changed_inputs == set(contract['verifierChanges']), 'Reverification altered application inputs')
    require(digest(json.dumps(freeze['inputs'], sort_keys=True, separators=(',', ':')).encode()) == freeze['inputSetSha256'], 'Freeze input digest differs')
    for relative,change in contract['verifierChanges'].items():
        require(change == dict(beforeSha256=base['inputs'][relative],afterSha256=freeze['inputs'][relative])
                and sha(located(relative)) == change['afterSha256'], 'Applied verifier differs from approved candidate')
        watch(located(relative))
    failed_prefix = contract['originalAudit'] + '/'
    failed_audit_files = {p:row for p,row in failed_files.items() if p.startswith(failed_prefix)}
    require(tree_rows(located(contract['originalAudit']), failed_audit_files) == contract['originalAuditTree']
            == receipt['originalAuditTree'] == freeze['originalAuditTree'], 'Original failed audit changed')
    require(not (located(contract['originalAudit']) / 'final-verification.json').exists(), 'Original failure overwritten')
    old_entry = sealed(located(contract['originalAudit']) / 'entry-result.json', failed_files)
    require(old_entry['exitCode'] == old_entry['finalVerificationExitCode'] == 1 and old_entry['buildExitCode'] == 0, 'Original failure status changed')
    expected_artifacts = artifacts(contract['originalArtifacts'])
    require(artifacts(freeze['artifacts']) == artifacts(receipt['artifacts']) == artifacts(final['artifacts']) == expected_artifacts,
            'Continuation changed four original artifacts')
    for relative,row in expected_artifacts.items():
        watch(located(relative), row)
    out_before = {p.name:dict(size=p.stat().st_size,mtimeNs=p.stat().st_mtime_ns) for p in (ROOT / 'out').iterdir() if p.is_file()}
    old_root = old_manifest_path.parent
    old_receipt = sealed(old_root / 'RELEASE-RECEIPT.json', old_files)
    require(old_receipt['status'] == 'passed' and old_receipt['revision'] == 'V2.0.18'
            and old_receipt['reverificationAudit'] == contract['oldAudit'] and old_receipt['buildId'] == contract['oldBuildId'], 'Wrong accepted V218')
    old_audit = located(contract['oldAudit'])
    old_final = sealed(old_audit / 'final-verification.json', old_files)
    require(old_final['exitCode'] == 0, 'V218 final verification failed')
    prior = sealed(old_root / 'V217-DELTA.json', old_files)
    require(len(prior['transitiveSealedClassProofs']) == contract['historicalTransitiveProofCount'] == 26, 'Historical 26-proof chain missing')
    sealed(old_root / 'V216-COVERAGE-PROOFS.json', old_files)
    old_freeze_path = located(old_receipt['verificationFreeze']['path'])
    require(sha(old_freeze_path) == old_receipt['verificationFreeze']['sha256'], 'V218 verification freeze changed')
    old_freeze = sealed(old_freeze_path, old_files)
    old_record_path = ROOT / 'out' / (contract['oldBuildId'] + '.json')
    new_record_path = ROOT / 'out' / (contract['buildId'] + '.json')
    old_record, new_record = sealed(old_record_path, old_files), read(new_record_path)
    old_apk, new_apk = ROOT / 'out' / old_record['apk'], ROOT / 'out' / new_record['apk']
    require(root_relative(final['finalApk']) == root_relative(new_apk), 'Success report points at other APK')
    watch(old_apk, old_files[old_apk.relative_to(ROOT).as_posix()])
    require(sha(old_apk) == old_record['sha256'] == old_final['sha256'] == '2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e', 'Wrong V218 actual signed APK')
    require(sha(new_apk) == new_record['sha256'] == final['sha256'] == expected_artifacts[root_relative(new_apk)]['sha256'], 'Wrong V219 actual signed APK')
    before_inputs, after_inputs = old_freeze['inputs'], base['inputs']
    require(not before_inputs.keys() - after_inputs.keys(), 'Deleted application inputs')
    deltas = {p:dict(beforeSha256=before_inputs.get(p),afterSha256=after_inputs.get(p))
              for p in sorted(before_inputs.keys() | after_inputs.keys()) if before_inputs.get(p) != after_inputs.get(p)}
    expected_changes, expected_additions, owner_inputs = set(), set(), {}
    for relative in deltas:
        if relative.startswith('target/decoded/') and relative.endswith('.smali'):
            owner = 'L' + '/'.join(relative.split('/')[3:])[:-6] + ';'
            require(owner not in owner_inputs, 'Duplicate input owner')
            owner_inputs[owner] = relative
            (expected_changes if relative in before_inputs else expected_additions).add(owner)
    helper = helpers(contract)
    canonical, normalizer, canonical_smali = [helper[k] for k in ('canonical_class','normalized','canonical_smali')]
    dex_types = helper['dex_types']
    source_authorizations = {}
    for owner,relative in owner_inputs.items():
        new_source,new_binding = sealed_source(relative, after_inputs[relative], failed_files, canonical, normalizer, canonical_smali)
        old_source,old_binding = (None,None) if owner in expected_additions else sealed_source(relative, before_inputs[relative], old_files, canonical, normalizer, canonical_smali)
        require(new_source[0] == owner and (old_source is None or old_source[0] == owner), 'Source owner path mismatch')
        source_authorizations[owner] = dict(old=old_source,new=new_source,oldBinding=old_binding,newBinding=new_binding,input=relative)
    changed_entries, preserved_entries, dex_bindings, changes, additions = [], [], [], [], []
    old_owners_all, new_owners_all = set(), set()
    compared = method_count = same_dex_classes = 0
    extraction_bindings = {}
    with zipfile.ZipFile(old_apk) as left, zipfile.ZipFile(new_apk) as right:
        require(left.testzip() is None and right.testzip() is None, 'Invalid signed ZIP payload')
        require(len(left.namelist()) == len(set(left.namelist())) and len(right.namelist()) == len(set(right.namelist())), 'Duplicate ZIP names')
        require(set(left.namelist()) == set(right.namelist()), 'ZIP entries added or removed')
        for name in sorted(left.namelist()):
            (preserved_entries if left.read(name) == right.read(name) else changed_entries).append(name)
        require(set(changed_entries) <= {'classes.dex','classes2.dex','classes3.dex'} | SIGNATURES, 'Unauthorized non-DEX payload change')
        native = {n for n in left.namelist() if n.startswith('lib/') and n.endswith('.so')}
        require(len(native) == 10 and native <= set(preserved_entries) and {'AndroidManifest.xml','resources.arsc'} <= set(preserved_entries), 'Native/Manifest/resources not preserved')
        dex_names = sorted(n for n in left.namelist() if DEX.fullmatch(n))
        require(set(dex_names) == {'classes.dex','classes2.dex','classes3.dex'}, 'Unexpected signed DEX set')
        for report,record in [(old_final,old_record),(final,new_record)]:
            require({r['dex'] for r in report['allDexExtracted']} == set(dex_names)
                    and {r['dex'] for r in record['runtime']['dex']} == set(dex_names), 'Reported DEX set differs')
        for dex in dex_names:
            indexes, owner_sets = [], []
            same_dex = left.read(dex) == right.read(dex)
            for side,base_audit,archive,report,record in [('old',old_audit,left,old_final,old_record),('new',audit,right,final,new_record)]:
                dex_path = base_audit / 'final-extracted' / dex
                relative = dex_path.relative_to(ROOT).as_posix()
                mapping = old_files if side == 'old' else receipt['auditFiles']
                require(relative in mapping, 'Missing sealed actual DEX extraction')
                raw = bound_bytes(dex_path, mapping[relative])
                require(raw == archive.read(dex), 'DEX extraction differs from actual signed APK')
                owners,_ = dex_types(dex_path)
                rows = [r for r in report['allDexExtracted'] if r['dex'] == dex]
                recorded = [r for r in record['runtime']['dex'] if r['dex'] == dex]
                require(len(rows) == len(recorded) == 1 and rows[0]['sha256'] == recorded[0]['sha256'] == digest(raw)
                        and rows[0]['classes'] == recorded[0]['classes'] == len(owners), 'Actual DEX report/count binding differs')
                index = {}
                for path in sorted((base_audit / 'final-extracted' / dex[:-4]).rglob('*.smali')):
                    relative = path.relative_to(ROOT).as_posix()
                    require(relative in mapping, 'Missing directly sealed smali; no transitive fallback allowed')
                    raw_smali = bound_bytes(path, mapping[relative])
                    item = canonical(raw_smali, normalizer, canonical_smali)
                    require(item[0] not in index, 'Duplicate extracted owner')
                    index[item[0]] = item
                    extraction_bindings[relative] = mapping[relative]
                require(index.keys() == owners, 'Incomplete or extra actual extraction class set')
                aggregate = old_owners_all if side == 'old' else new_owners_all
                require(not aggregate & owners, 'Duplicate owner across DEX')
                aggregate.update(owners)
                indexes.append(index)
                owner_sets.append(owners)
            before,after = indexes
            require(not owner_sets[0] - owner_sets[1], 'Deleted or DEX-moved class')
            same_dex_classes += len(before) if same_dex else 0
            additions.extend(sorted(after.keys() - before.keys()))
            dex_bindings.append(dict(dex=dex,oldSha256=sha(old_audit/'final-extracted'/dex),
                newSha256=sha(audit/'final-extracted'/dex),oldClasses=len(before),newClasses=len(after),byteEqual=same_dex))
            for owner in sorted(before):
                compared += 1
                method_count += len(before[owner][2])
                if owner in source_authorizations:
                    auth = source_authorizations[owner]
                    require(before[owner] == auth['old'] and after[owner] == auth['new'], 'Signed class differs from exact authorized frozen sources')
                if before[owner] != after[owner]:
                    require(owner in expected_changes, 'Unauthorized changed existing signed class')
                    old_methods,new_methods = before[owner][2],after[owner][2]
                    changed_methods = sorted(k for k in old_methods.keys() | new_methods.keys() if old_methods.get(k) != new_methods.get(k))
                    changes.append(dict(owner=owner,dex=dex,changedMethods=changed_methods,
                        fieldsOrClassMetadataChanged=before[owner][1] != after[owner][1],
                        authorization={k:source_authorizations[owner][k] for k in ('input','oldBinding','newBinding')}))
            for owner in after.keys() - before.keys():
                require(owner in expected_additions and after[owner] == source_authorizations[owner]['new'], 'Unauthorized new signed class')
    require(set(additions) == expected_additions and {i['owner'] for i in changes} <= expected_changes, 'Actual signed owner delta not authorized')
    require(compared == len(old_owners_all) == contract['expectedOldClasses'] == 11242, 'Not all existing V218 classes directly compared')
    stable = {}
    for key in ('target','originalApkSha256'):
        require(old_record[key] == new_record[key], 'Stable package target/original changed')
        stable[key] = old_record[key]
    for key in ('authorKeyFingerprint','enhancementId','activationMode','authorProfileSha256','platformPublicKeySha256','platformConfigSha256','hostMinVersionCode'):
        require(old_record['aep'][key] == new_record['aep'][key], 'Stable enhancement identity changed: ' + key)
        stable[key] = new_record['aep'][key]
    require(old_record['runtime']['signature']['certificateSha256'] == new_record['runtime']['signature']['certificateSha256'], 'APK certificate changed')
    stable['certificateSha256'] = new_record['runtime']['signature']['certificateSha256']
    for key in ('compatibility','package','author','enhancementId','activationMode','hostMinVersionCode'):
        require(old_final['independentStructure']['metadata'][key] == final['independentStructure']['metadata'][key], 'AEP compatibility/identity changed: ' + key)
    for relative,row in list(CONSUMED.items()):
        require(watch(located(relative),row) == row, 'Post-comparison input drift')
    require({p.name:dict(size=p.stat().st_size,mtimeNs=p.stat().st_mtime_ns) for p in (ROOT/'out').iterdir() if p.is_file()} == out_before, 'Historical out file set/size/mtime changed')
    # All consumed bytes were just rehashed above; here recheck complete file sets without a third byte sweep.
    require(tree_rows(audit,receipt['auditFiles'],verify_bytes=False) == receipt['auditTree']
            and tree_rows(located(contract['originalAudit']),failed_audit_files,verify_bytes=False) == contract['originalAuditTree'], 'Post-comparison audit drift')
    output = located(args.output)
    require(output.parent == ROOT/'.work' and output.name.startswith('v219-v218-comparison-') and not output.exists(), 'Expected new exclusive comparison output')
    output.mkdir()
    report = dict(status='passed',at=datetime.now().astimezone().isoformat(timespec='milliseconds'),
        scope='Actual signed V218 to V219 after completed approved same-artifact reverification',
        oldManifest=contract['oldManifest'],failureManifest=contract['failureManifest'],candidateManifest=candidate_reference,
        successfulAudit=args.new_audit,verificationFreeze=receipt['verificationFreeze'],executionReceipt=dict(path=args.execution_receipt,sha256=args.expected_execution_sha256),
        originalFailurePreserved=True,fourArtifactsUnchanged=True,oldApk=root_relative(old_apk),oldSha256=sha(old_apk),newApk=root_relative(new_apk),newSha256=sha(new_apk),
        sourceInputChanges=deltas,archiveChangedEntries=changed_entries,archivePreservedEntryCount=len(preserved_entries),
        resourcesManifestAndNativePreserved=True,nativeLibraryCount=len(native),dexBindings=dex_bindings,
        existingClassCount=len(old_owners_all),newClassCount=len(new_owners_all),freshlyComparedExistingClasses=compared,
        existingClassesInByteIdenticalDex=same_dex_classes,freshlyComparedExistingMethods=method_count,changedClasses=changes,addedClasses=sorted(additions),
        directlySealedComparedExistingClasses=compared,historicalTransitiveProofCount=26,currentComparisonUsesTransitiveFallback=False,
        stableIdentityAndCompatibility=stable,consumedEvidence=CONSUMED,extractionBindings=extraction_bindings,
        compilerInvocations=0,decoderInvocations=0,fullBuildInvocations=0,releaseVerifierInvocations=0,
        runtimeVerified=False,deviceDeployed=False,releaseAccepted=False,
        boundary='Comparison evidence only. Mainline must seal/verify the final combined release receipt; no device/runtime or AEP full-envelope acceptance.')
    with (output/'V218-DELTA.json').open('x',encoding='utf-8') as stream:
        json.dump(report,stream,ensure_ascii=False,indent=2)
        stream.write('\n')
    print(json.dumps(dict(status='passed',output=str(output),existingClassCount=compared,
        changedExistingClasses=len(changes),addedClasses=len(additions),releaseAccepted=False),ensure_ascii=False,indent=2),flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ('new-audit','verification-freeze','expected-freeze-sha256','execution-receipt',
                 'expected-execution-sha256','candidate-manifest-sha256','output'):
        parser.add_argument('--'+name,required=True)
    run(parser.parse_args())


if __name__ == '__main__':
    main()
