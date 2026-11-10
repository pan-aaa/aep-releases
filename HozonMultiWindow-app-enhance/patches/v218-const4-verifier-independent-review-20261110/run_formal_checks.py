"""Independent read-only review checks; writes evidence exclusively in this directory."""
from pathlib import Path
import ast
import datetime
import difflib
import hashlib
import json
import re
import struct
import subprocess
import sys
import zipfile
import zlib

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
TARGET = ROOT / 'patches/v218-final-method-mismatch-independent-20261110'
PYTHON = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
SEAL = '229a153ca176c6416b69bbaab92d52c93f67d9ea84a98774af543465d02e9756'
RECEIPT_SHA = '17c465ebec413bf49e38dad718387f01b125dd8c45dfcb454b942a8a3d53aacb'


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def emit(name, raw):
    assert not (HERE / 'SEAL.json').exists()
    path = HERE / name
    assert path.resolve().is_relative_to(HERE)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as f:
        f.write(raw)


def save(name, value):
    emit(name, (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))


def call(name, args):
    command = [str(PYTHON), '-X', 'utf8', '-B', *args]
    start = datetime.datetime.now(datetime.timezone.utc).isoformat()
    proc = subprocess.run(command, cwd=ROOT, capture_output=True, check=False)
    emit('commands/' + name + '.stdout.txt', proc.stdout)
    emit('commands/' + name + '.stderr.txt', proc.stderr)
    record = dict(command=command, cwd=str(ROOT), startedAtUtc=start, exitCode=proc.returncode,
                  stdoutSha256=sha(proc.stdout), stderrSha256=sha(proc.stderr))
    save('commands/' + name + '.json', record)
    assert proc.returncode == 0 and not proc.stderr, (name, proc.returncode, proc.stderr.decode('utf-8', 'replace'))
    print(json.dumps(dict(check=name, exitCode=proc.returncode, stdout=proc.stdout.decode('utf-8').strip())), flush=True)
    return record


def main():
    assert sys.dont_write_bytecode and not sys.flags.optimize
    assert Path(sys.executable).resolve() == PYTHON.resolve()
    manifest_bytes = (TARGET / 'SHA256.json').read_bytes()
    assert sha(manifest_bytes) == SEAL
    manifest = json.loads(manifest_bytes)['files']
    assert len(manifest) == 441 and len({p['path'] for p in manifest}) == 441
    actual = {p.relative_to(TARGET).as_posix() for p in TARGET.rglob('*') if p.is_file()} - {'SHA256.json', 'SEAL.json'}
    assert actual == {p['path'] for p in manifest}
    for row in manifest:
        path = TARGET / row['path']
        assert path.resolve().is_relative_to(TARGET)
        raw = path.read_bytes()
        assert len(raw) == row['bytes'] and sha(raw) == row['sha256'], row['path']
    assert load(TARGET / 'SEAL.json')['manifestSha256'] == SEAL
    assert sha((TARGET / 'CANDIDATE-r2.json').read_bytes()) == RECEIPT_SHA
    candidate = load(TARGET / 'CANDIDATE-r2.json')
    required = {
        'scripts/verify_release.py': '8e06c046d8e4439c2e0b5c6b1b7634d1f40f3306e9e8ad0a0aeb7748010ba4de',
        'scripts/reverify_release.py': '1c8a75095ccb715518d1c02b046db266047f99940e4e8b5a78a8fb08290befdf',
    }
    assert {r['target']: r['afterSha256'] for r in candidate['targets']} == required
    copied = []
    for name in ['SHA256.json', 'SEAL.json', 'CANDIDATE-r2.json', 'REVIEW-CONTRACT.json', 'PROJECTED-INPUTS.json',
                 'INTEGRATION.md', 'CANDIDATE-VERIFICATION-r2.json', 'DEX-METHODS.json', 'DEX-TERMINAL.json',
                 'candidate-r2/scripts/verify_release.py', 'candidate-r2/scripts/reverify_release.py',
                 'diffs-r2/verify_release.py.diff', 'diffs-r2/reverify_release.py.diff']:
        raw = (TARGET / name).read_bytes()
        emit('formal-inputs/' + name, raw)
        copied.append(dict(source=str(TARGET / name), snapshot='formal-inputs/' + name, sha256=sha(raw), bytes=len(raw)))
    save('FORMAL-SOURCE-PINS.json', dict(candidateManifestSha256=SEAL, candidateReceiptSha256=RECEIPT_SHA,
                                       payloadFiles=441, candidateSourcePins=372, sources=copied))
    call('candidate-seal-audit-sources', [str(TARGET / 'seal.py'), 'audit', '--expected-seal', SEAL, '--sources'])
    # Reviewed --check uses pure text functions and the existing bounded DEX parser.
    # Its only conditional save is unreachable because the sealed terminal record exists.
    assert (TARGET / 'DEX-TERMINAL.json').is_file()
    call('candidate-real-material-check', [str(TARGET / 'verify_candidate.py'), 'r2', '--check'])
    pins = {r['path']: r for r in load(TARGET / 'SOURCE-PINS.json')['sources']}
    def fixed(relative):
        row = pins[relative]
        raw = (TARGET / row['snapshot']).read_bytes()
        assert len(raw) == row['bytes'] and sha(raw) == row['sha256']
        return raw
    # Load only reviewed pure functions; never import the release scripts.
    def pure_functions(relative, names, namespace):
        nodes = [n for n in ast.parse(fixed(relative).decode('utf-8')).body if isinstance(n, ast.FunctionDef) and n.name in names]
        assert {n.name for n in nodes} == set(names)
        exec(compile(ast.Module(body=nodes, type_ignores=[]), relative, 'exec'), namespace)
    ns = {'re': re}
    pure_functions('.tools/app-enhance/scripts/aep_runtime.py', ['uncomment', 'canonical_smali'], ns)
    baseline = json.loads(fixed('metadata/build-baseline.json'))
    historical = [n for n in ast.parse(baseline['normalizedSource']).body if isinstance(n, ast.FunctionDef) and n.name == 'normalized']
    assert len(historical) == 1
    exec(compile(ast.Module(body=historical, type_ignores=[]), 'historical-normalizedSource', 'exec'), ns)
    original = ns['normalized']
    verify = (TARGET / 'candidate-r2/scripts/verify_release.py').read_text(encoding='utf-8')
    start = verify.index('# Keep the historical baseline bytes unchanged.')
    end = verify.index("inv=json.loads((AUDIT/'invocation.json')", start)
    assert verify[:start-1] + verify[end:] == fixed('scripts/verify_release.py').decode('utf-8').replace('\r\n', '\n')
    exec(compile(ast.parse(verify[start:end]), 'sealed-const4-wrapper', 'exec'), ns)
    wrapper = ns['normalized']
    parser_ns = {'re': re, 'hashlib': hashlib}
    pure_functions('scripts/snapshot_log_methods.py', ['sha256', 'parse_methods'], parser_ns)
    parser = parser_ns['parse_methods']
    inv = json.loads(fixed('.work/release-20261110T204757016/invocation.json'))
    plan = json.loads(fixed(inv['releasePlan']))
    dependencies = json.loads(fixed('metadata/logging-generation-dependencies.json'))
    hosts = json.loads(fixed('patches/logging-hosts/manifest.json'))
    generation = json.loads(fixed(plan['featureGeneration']['report']))
    paths = [r['path'] for r in dependencies['generated_smali']]
    paths += ['target/decoded/' + r['path'] for r in hosts['files']]
    paths += ['target/decoded/smali_classes2/com/hozonauto/commonbase/base/BaseApplication.smali',
              'target/decoded/smali_classes2/com/hozonauto/multiwindow/App.smali']
    paths += [r['path'] for r in generation['generated']]
    paths += ['target/decoded/' + r['path'] for r in plan['allowedChanges'] if r['path'].endswith('.smali')]
    paths = list(dict.fromkeys(paths))
    result = load(TARGET / 'RESULT.json')
    assert paths == [r['source'] for r in result['classSurvey']] and len(paths) == 175
    counts = dict(classes=0, methodPairs=0, const4Rows=0, normalizedRows=0, unchangedNonConst4Rows=0,
                  changedLiteralSpellings=0, negativeConst4Rows=0, unchangedPaddingPairs=0)
    mismatches = []
    instruction = re.compile(r'^(const/4 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')
    for relative in paths:
        owner, methods = parser(fixed(relative))
        part = Path(relative).parts[2]
        partition = 'classes' + part.removeprefix('smali').removeprefix('_classes')
        final_rel = '.work/release-20261110T204757016/final-extracted/' + partition + '/' + owner[1:-1] + '.smali'
        final_owner, finals = parser(fixed(final_rel))
        assert final_owner == owner and methods.keys() <= finals.keys()
        counts['classes'] += 1
        for signature, method in methods.items():
            left0, right0 = original(method['text'], signature), original(finals[signature]['text'], signature)
            left, right = wrapper(method['text'], signature), wrapper(finals[signature]['text'], signature)
            assert left[0] == right[0], (owner, signature)
            assert left[1] == left0[1] and right[1] == right0[1]
            counts['methodPairs'] += 1
            counts['unchangedPaddingPairs'] += 1
            if left0[0] != right0[0]:
                mismatches.append(dict(owner=owner, signature=signature))
            for before, after in [(left0[0], left[0]), (right0[0], right[0])]:
                old, new = before.splitlines(), after.splitlines()
                assert len(old) == len(new)
                for a,b in zip(old,new):
                    counts['normalizedRows'] += 1
                    match = instruction.fullmatch(a)
                    if match:
                        token = match[2]
                        value = int(token, 16 if '0x' in token else 10)
                        assert -8 <= value <= 7
                        assert b == match[1] + str(value)
                        counts['const4Rows'] += 1
                        counts['negativeConst4Rows'] += value < 0
                        counts['changedLiteralSpellings'] += a != b
                    else:
                        assert a == b
                        counts['unchangedNonConst4Rows'] += 1
    assert counts['methodPairs'] == 1579 and counts['const4Rows'] == 3816 and counts['normalizedRows'] == 102496
    assert len(mismatches) == 3
    save('REAL-METHOD-REVIEW.json', dict(status='passed-real-material-comparison', counts=counts,
          mismatchesResolved=mismatches, scopeReconstructedFromOriginalVerifierInputs=True,
          syntheticInputsUsed=False, unitTestsRun=0, fullVerifierRun=False, noExtractions=True))
    print(json.dumps(dict(check='independent-real-method-review', **counts)), flush=True)
    # Review the actual original/new functions and module statements independently.
    before = (TARGET / 'sources/scripts/reverify_release.py').read_text(encoding='utf-8')
    after = (TARGET / 'candidate-r2/scripts/reverify_release.py').read_text(encoding='utf-8')
    old, new = ast.parse(before), ast.parse(after)
    new_functions = {n.name:n for n in new.body if isinstance(n,ast.FunctionDef)}
    assert 'validate_v218' in new_functions
    new.body.remove(new_functions['validate_v218'])
    validate = new_functions['validate']
    dispatches = [n for n in validate.body if isinstance(n,ast.If)
                  and 'verify-const4-v218-20261110/FREEZE.json' in ast.unparse(n.test)]
    assert len(dispatches) == 1
    validate.body.remove(dispatches[0])
    assert ast.dump(old,include_attributes=False) == ast.dump(new,include_attributes=False)
    text_old = before.replace('\r\n','\n')
    text_new = after.replace('\r\n','\n')
    dispatch = "    if freeze_path == ROOT / 'patches/verify-const4-v218-20261110/FREEZE.json':\n        return validate_v218(old_audit, freeze_path, plan_path, config, receipt)\n"
    assert text_new.count(dispatch) == 1
    reduced = text_new.replace(dispatch,'',1)
    begin = reduced.index('\n\ndef validate_v218(')
    finish = reduced.index('\ndef run(',begin)
    # The diff includes one additional blank line at the insertion boundary.
    reduced = reduced[:begin].rstrip('\n') + '\n\n' + reduced[finish:]
    assert reduced == text_old
    save('OLD-BRANCH-PRESERVATION.json', dict(status='passed', fullModuleAstEqualAfterOnlyV218AdditionRemoved=True,
          oldTextEqualAfterOnlyAdditionAndBoundaryBlankRemoved=True,
          preservedFunctions=[n.name for n in old.body if isinstance(n,ast.FunctionDef)],
          v212ContractUnchanged=True,v213ContractUnchanged=True,runFunctionUnchanged=True))
    contract = load(TARGET / 'REVIEW-CONTRACT.json')
    projected = load(TARGET / 'PROJECTED-INPUTS.json')
    frozen = json.loads(fixed('patches/v218-mainline-integration-20261110/FREEZE.json'))
    exact = contract['expectedExactFields']
    changed = {p for p in frozen['inputs'].keys() | projected.keys() if frozen['inputs'].get(p) != projected.get(p)}
    assert changed == set(required) and len(projected)==14634
    assert sha(json.dumps(projected,sort_keys=True,separators=(',',':')).encode()) == exact['inputSetSha256']
    assert exact['changes'] == {r['target']:dict(beforeSha256=r['beforeSha256'],afterSha256=r['afterSha256']) for r in candidate['targets']}
    for r in candidate['targets']:
        assert frozen['inputs'][r['target']] == r['beforeSha256']
        assert projected[r['target']] == r['afterSha256']
        assert sha((TARGET / r['candidate']).read_bytes()) == r['afterSha256']
        assert sha((TARGET / r['preimage']).read_bytes()) == r['beforeSha256']
    old_protected = inv['protectedHashes']
    assert set(required) <= {Path(p).relative_to(ROOT).as_posix() for p in old_protected}
    save('PROJECTED-INPUT-REVIEW.json',dict(status='passed',inventoryItems=len(projected),
          inputSetSha256=exact['inputSetSha256'],exactTwoFileDelta=sorted(changed),
          metadataAndApplicationInputsUnchanged=True,oldProtectedEntries=len(old_protected),
          bothVerifierPreimagesProtected=True,contractExpectedExactFields=exact,
          validateV218Executed=False,productionInventoryNotProjectedHere=True))
    print(json.dumps(dict(status='formal-tool-checks-completed',candidateApproved=False,fullVerifierRun=False)),flush=True)


if __name__=='__main__':
    main()
