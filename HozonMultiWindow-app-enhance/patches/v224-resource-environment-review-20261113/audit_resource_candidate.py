"""Independent read-only byte/AST review; never imports or runs candidate code."""
from pathlib import Path
from datetime import datetime
import ast
import copy
import difflib
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
C = R / 'patches/v224-builder-readiness-20261113/resource-environment-candidate-r1'
PINS = {
    'SEAL.json': 'f62e9f7681025b0448b8c2dd94f261e2874d037fa7a0f823af4bb1905a6eb8a1',
    'MANIFEST.json': '4470defeff85fa3354a36281931ab9af6d7279a9985714fa40655ea6496f7d47',
    'CONTRACT.json': '08fc223c6523a4245d23b06aa99a4d02ebc783b6bd7412452b305198ef3201fd',
}


def need(value, message):
    if not value:
        raise ValueError(message)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def calls(tree, owner, method):
    return [n for n in ast.walk(tree) if isinstance(n, ast.Call)
            and isinstance(n.func, ast.Attribute) and isinstance(n.func.value, ast.Name)
            and n.func.value.id == owner and n.func.attr == method]


def has_env(call, name):
    return any(k.arg == 'env' and isinstance(k.value, ast.Name) and k.value.id == name
               for k in call.keywords)


def main():
    need(Path.cwd().resolve() == R and not sys.flags.optimize and sys.dont_write_bytecode,
         'Fixed cwd and nonoptimized Python -B required')
    for name, pin in PINS.items():
        need(sha(C / name) == pin, 'Fixed pin differs: ' + name)
    manifest, seal, contract = read(C / 'MANIFEST.json'), read(C / 'SEAL.json'), read(C / 'CONTRACT.json')
    rows = manifest['files']
    expected = {row['path'] for row in rows}
    need(len(rows) == len(expected) == seal['files'] == 12, 'Manifest count/duplicate')
    actual = set()
    for path in C.rglob('*'):
        need(not path.is_symlink() and not path.is_junction(), 'Linked candidate entry')
        if path.is_file():
            actual.add(path.relative_to(C).as_posix())
    need(actual == expected | {'MANIFEST.json', 'SEAL.json'}, 'Recursive file set differs')
    for row in rows:
        path = C / row['path']
        need(path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], 'Changed payload')
    need(seal['manifestSha256'] == PINS['MANIFEST.json']
         and seal['contractSha256'] == PINS['CONTRACT.json'], 'Seal linkage')
    need(sha(C.parent / 'MANIFEST.json') == contract['parentReadinessManifestSha256'], 'Parent pin')
    parent = read(C.parent / 'MANIFEST.json')
    for row in parent['files']:
        path = C.parent / row['path']
        need(path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], 'Parent observation drift')

    before = (C / 'before/scripts/build_release.py').read_bytes()
    after = (C / 'candidate/scripts/build_release.py').read_bytes()
    needle, suffix = b' -Dfile.encoding=UTF-8 -XX:-UsePerfData', b' -Xms32m -Xmx512m'
    need(before.count(needle) == 1 and after == before.replace(needle, needle + suffix, 1),
         'Unexpected bytes beyond exact suffix')
    need(sha(C / 'before/scripts/build_release.py') == contract['beforeSha256']
         and sha(C / 'candidate/scripts/build_release.py') == contract['candidateSha256'], 'Source pin')
    need((R / 'scripts/build_release.py').read_bytes() == before, 'Live entry is no longer preimage')
    old_tree, new_tree = ast.parse(before), ast.parse(after)
    compile(new_tree, str(C / 'candidate/scripts/build_release.py'), 'exec')
    reverted = copy.deepcopy(new_tree)
    changed = [n for n in ast.walk(reverted) if isinstance(n, ast.Constant)
               and isinstance(n.value, str) and n.value.endswith(suffix.decode())]
    need(len(changed) == 1, 'Not one modified string')
    changed[0].value = changed[0].value[:-len(suffix)]
    need(ast.dump(old_tree, include_attributes=False) == ast.dump(reverted, include_attributes=False),
         'AST differs beyond suffix')
    launches = sorted(calls(new_tree, 'subprocess', 'run'), key=lambda n: n.lineno)
    need([n.lineno for n in launches] == [88, 120, 129] and all(has_env(n, 'env') for n in launches),
         'Entry propagation differs')
    updates = calls(new_tree, 'env', 'update')
    options = [(key, value) for call in updates for arg in call.args if isinstance(arg, ast.Dict)
               for key, value in zip(arg.keys, arg.values)
               if isinstance(key, ast.Constant) and key.value == 'JAVA_TOOL_OPTIONS']
    need(len(options) == 1 and updates[0].lineno == 83, 'Effective environment assignment differs')
    captures = [n for n in ast.walk(new_tree) if isinstance(n, ast.DictComp)
                and isinstance(n.value, ast.Subscript) and isinstance(n.value.value, ast.Name)
                and n.value.value.id == 'env']
    need(len(captures) == 1 and captures[0].lineno == 116, 'Invocation capture differs')
    keys = next(n for n in new_tree.body if isinstance(n, ast.Assign)
                and any(isinstance(t, ast.Name) and t.id == 'keys' for t in n.targets))
    need(any(isinstance(n, ast.Constant) and n.value == 'JAVA_TOOL_OPTIONS' for n in ast.walk(keys)),
         'Invocation omits effective JVM options')
    need([line[2:] for line in difflib.ndiff(before.decode().splitlines(), after.decode().splitlines())
          if line.startswith('- ')] == [before.decode().splitlines()[82]], 'Not one changed physical line')

    dependencies = []
    for name, pin in contract['unchangedDependencies'].items():
        live, frozen = R / name, C / 'sources' / name
        need(live.read_bytes() == frozen.read_bytes() and sha(live) == pin['sha256']
             and live.stat().st_size == pin['bytes'], 'Dependency drift: ' + name)
        dependencies.append(dict(path=name, sha256=sha(live), bytes=live.stat().st_size))
    verifier = ast.parse((C / 'sources/scripts/verify_release.py').read_bytes())
    restores = [n for n in verifier.body if isinstance(n, ast.For)
                and ast.unparse(n.iter) == "inv['environment'].items()"
                and any(isinstance(c, ast.Assign) and any(ast.unparse(t) == 'os.environ[k]'
                        for t in c.targets) and isinstance(c.value, ast.Name) and c.value.id == 'v'
                        for c in n.body)]
    need(len(restores) == 1 and restores[0].lineno == 87, 'Verifier restore differs')
    dex_calls = sorted(n.lineno for n in ast.walk(verifier) if isinstance(n, ast.Call)
                       and isinstance(n.func, ast.Attribute) and n.func.attr == 'disassemble')
    need(dex_calls == [104, 201] and all(n > restores[0].lineno for n in dex_calls), 'DEX order differs')
    inherits = []
    for name, function in [('.tools/app-enhance/scripts/build_aep.py', 'run_logged'),
                           ('.tools/app-enhance/scripts/aep_runtime.py', 'run')]:
        tree = ast.parse((C / 'sources' / name).read_bytes())
        method = next(n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == function)
        runs = calls(method, 'subprocess', 'run')
        need(len(runs) == 1 and not any(k.arg == 'env' for k in runs[0].keywords), 'Inheritance override')
        inherits.append(dict(path=name, function=function, line=runs[0].lineno, envOverride=False))
    receipt = read(C / 'STATIC-EVIDENCE.json')
    need(receipt['exitCode'] == 0 and sha(C / 'static-check.stdout.bin') == receipt['stdoutSha256']
         and sha(C / 'static-check.stderr.bin') == receipt['stderrSha256'], 'Recorded static result differs')
    need(json.loads((C / 'static-check.stdout.bin').read_bytes()) == receipt['observed'], 'Recorded stdout differs')
    readiness = read(C.parent / 'READINESS.json')
    history = {}
    for name in ['.work/reverify-v223-recovery-20261113T080732486959-35532/RECOVERY-RESULT.json',
                 'patches/v223-protection-union-recovery-root-20261113/FINAL-RECEPTION.json',
                 'patches/v223-same-artifact-recovery-candidate-20261113/sources/hs_err_pid35396.log']:
        path = R / name
        need(sha(path) == readiness['readOnlySourcePins'][name]['sha256'], 'Historical resource evidence drift')
        history[name] = sha(path)
    recovery = read(R / next(iter(history)))
    need(recovery['exitCode'] == recovery['finalVerificationExitCode'] == 0
         and recovery['originalFinalVerificationExitCode'] == 1 and recovery['originalFailingJavaExitCode'] is None,
         'Recovery boundary differs')

    config = read(R / 'metadata/local-tools.json')
    signer = Path(config['sdk']) / 'build-tools' / config['buildTools'] / 'apksigner.bat'
    bat = signer.read_bytes()
    need(b'set defaultXmx=-Xmx1024M' in bat and b'%javaOpts%' in bat, 'Signer boundary changed')
    support = P / 'support'
    support.mkdir()
    (support / 'apksigner.bat').write_bytes(bat)
    auxiliary = []
    for name in ['.tools/app-enhance/scripts/sign_apk.py', '.tools/app-enhance/scripts/check_apk.py']:
        path = R / name
        tree = ast.parse(path.read_bytes())
        need(not any(k.arg == 'env' for n in ast.walk(tree) if isinstance(n, ast.Call)
                     and isinstance(n.func, ast.Attribute) and isinstance(n.func.value, ast.Name)
                     and n.func.value.id == 'subprocess' for k in n.keywords), 'Auxiliary env override')
        auxiliary.append(dict(path=name, sha256=sha(path), explicitEnvOverride=False))
    result = dict(status='passed-independent-static-review-evidence',
        at=datetime.now().astimezone().isoformat(timespec='milliseconds'), fixedPins=PINS,
        payloadFiles=12, payloadBytes=sum(row['bytes'] for row in rows), recursiveSetExact=True,
        liveEntrySha256=sha(R / 'scripts/build_release.py'), candidateSha256=contract['candidateSha256'],
        exactAddedBytes=len(suffix), changedLines=[83], inverseAstEqual=True,
        assertionsBefore=sum(isinstance(n, ast.Assert) for n in ast.walk(old_tree)),
        assertionsAfter=sum(isinstance(n, ast.Assert) for n in ast.walk(new_tree)),
        entryExplicitEnvLaunchLines=[n.lineno for n in launches], invocationCaptureLine=116,
        finalVerifierRestoreLine=87, finalAndHistoricalDexDisassemblyLines=dex_calls,
        inheritedHelpers=inherits, unchangedDependencies=dependencies, auxiliaryHelpers=auxiliary,
        signer=dict(path=str(signer), sha256=sha(signer), savedSnapshot='support/apksigner.bat',
                    defaultCommandLineMaxHeap='-Xmx1024M', inheritsJavaToolOptions=True,
                    universal512MiBClaimSupported=False),
        historicalResourceEvidence=history, recordedAuthorStaticExit=0,
        ownAuditInitialFailure='ndiff line marker was initially retained in reviewer comparison; corrected by removing only its two-character diff prefix',
        candidateSyntaxCompiled=True, candidateExecuted=False, authorScriptsExecuted=False,
        javaExecuted=False, fullBuildStarted=False, unitTestsRun=False, deviceOperations=0,
        productionWritten=False, gitWritten=False, oldSealWritten=False,
        fullBuildResourceSufficiencyVerified=False, totalProcessRssBoundVerified=False)
    with (P / 'EVIDENCE-AUDIT.json').open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(result, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps(result, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()
