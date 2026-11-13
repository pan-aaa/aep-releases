"""Read-only byte/AST evidence for the proposed Java resource environment suffix."""
import ast
import copy
import hashlib
import json
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
P = Path(__file__).resolve().parent
SUFFIX = ' -Xms32m -Xmx512m'
OLD = b' -Dfile.encoding=UTF-8 -XX:-UsePerfData'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def require(value, message):
    if not value:
        raise ValueError(message)


def main():
    contract = json.loads((P / 'CONTRACT.json').read_bytes())
    require(sha(P.parent / 'MANIFEST.json') == contract['parentReadinessManifestSha256'],
            'Previously recorded readiness manifest changed')
    before = (P / 'before/scripts/build_release.py').read_bytes()
    after = (P / 'candidate/scripts/build_release.py').read_bytes()
    require(before.count(OLD) == 1 and after == before.replace(OLD, OLD + SUFFIX.encode()),
            'Only the exact resource suffix may change')
    require(sha(P / 'before/scripts/build_release.py') == contract['beforeSha256']
            and sha(P / 'candidate/scripts/build_release.py') == contract['candidateSha256'],
            'Source/candidate pin differs')
    require((ROOT / 'scripts/build_release.py').read_bytes() == before,
            'Live entry is no longer the exact preimage; re-review before applying')
    original = ast.parse(before)
    candidate = ast.parse(after)
    compile(candidate, str(P / 'candidate/scripts/build_release.py'), 'exec')
    reverted = copy.deepcopy(candidate)
    constants = [n for n in ast.walk(reverted) if isinstance(n, ast.Constant)
                 and isinstance(n.value, str) and n.value.endswith(SUFFIX)]
    require(len(constants) == 1, 'Heap suffix must occur in exactly one string constant')
    constants[0].value = constants[0].value[:-len(SUFFIX)]
    require(ast.dump(original, include_attributes=False) == ast.dump(reverted, include_attributes=False),
            'AST changed beyond the one Java environment string')
    updates = [n for n in ast.walk(candidate) if isinstance(n, ast.Call)
               and isinstance(n.func, ast.Attribute) and isinstance(n.func.value, ast.Name)
               and n.func.value.id == 'env' and n.func.attr == 'update' and n.args
               and isinstance(n.args[0], ast.Dict)]
    options = []
    for call in updates:
        options.extend((call, value) for key, value in zip(call.args[0].keys, call.args[0].values)
                       if isinstance(key, ast.Constant) and key.value == 'JAVA_TOOL_OPTIONS')
    require(len(options) == 1 and any(n is not None and isinstance(n, ast.Constant)
            and isinstance(n.value, str) and n.value.endswith(SUFFIX)
            for n in ast.walk(options[0][1])), 'Suffix is not on JAVA_TOOL_OPTIONS')
    launches = [n for n in ast.walk(candidate) if isinstance(n, ast.Call)
                and isinstance(n.func, ast.Attribute) and isinstance(n.func.value, ast.Name)
                and n.func.value.id == 'subprocess' and n.func.attr == 'run']
    require(len(launches) == 3 and all(any(k.arg == 'env' and isinstance(k.value, ast.Name)
                and k.value.id == 'env' for k in n.keywords) for n in launches),
            'Tool versions/build/final-verifier must receive the same explicit env')
    environment_capture = [n for n in ast.walk(candidate) if isinstance(n, ast.Dict)
        and any(isinstance(k, ast.Constant) and k.value == 'environment' for k in n.keys)]
    require(len(environment_capture) == 1, 'Invocation environment capture changed')
    pair = next(v for k,v in zip(environment_capture[0].keys, environment_capture[0].values)
                if isinstance(k, ast.Constant) and k.value == 'environment')
    require(isinstance(pair, ast.DictComp) and isinstance(pair.value, ast.Subscript)
            and isinstance(pair.value.value, ast.Name) and pair.value.value.id == 'env',
            'Invocation must retain the effective env values')
    evidence = []
    for name, pin in contract['unchangedDependencies'].items():
        live, frozen = ROOT / name, P / 'sources' / name
        require(live.read_bytes() == frozen.read_bytes() and sha(live) == pin['sha256'],
                'Unchanged dependency drifted: ' + name)
        evidence.append(dict(path=name, sha256=pin['sha256'], bytes=live.stat().st_size))
    verify = ast.parse((P / 'sources/scripts/verify_release.py').read_bytes())
    env_restore = [n for n in verify.body if isinstance(n, ast.For)
        and ast.unparse(n.iter) == "inv['environment'].items()"
        and any(isinstance(c, ast.Assign) and any(ast.unparse(t) == 'os.environ[k]' for t in c.targets)
                and isinstance(c.value, ast.Name) and c.value.id == 'v' for c in n.body)]
    require(len(env_restore) == 1, 'Final verifier effective-environment restoration changed')
    dex_disassembly = [n for n in ast.walk(verify) if isinstance(n, ast.Call)
        and isinstance(n.func, ast.Attribute) and n.func.attr == 'disassemble']
    require(dex_disassembly and all(n.lineno > env_restore[0].lineno for n in dex_disassembly),
            'Verifier must restore env before signed DEX disassembly')
    inherited = []
    for name, function in [('.tools/app-enhance/scripts/build_aep.py', 'run_logged'),
                           ('.tools/app-enhance/scripts/aep_runtime.py', 'run')]:
        tree = ast.parse((P / 'sources' / name).read_bytes())
        method = next(n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == function)
        calls = [n for n in ast.walk(method) if isinstance(n, ast.Call)
            and isinstance(n.func, ast.Attribute) and isinstance(n.func.value, ast.Name)
            and n.func.value.id == 'subprocess' and n.func.attr == 'run']
        require(len(calls) == 1 and not any(k.arg == 'env' for k in calls[0].keywords),
                'Build/helper subprocess must inherit effective process environment')
        inherited.append(dict(path=name, function=function, subprocessLine=calls[0].lineno,
                              envKeywordAbsent=True, inheritProcessEnvironment=True))
    require(not (P / 'candidate/scripts/build_release.py').is_symlink(), 'Linked candidate')
    # No original or candidate module is imported/executed. These counts are static comparisons.
    require(sum(isinstance(n, ast.Assert) for n in ast.walk(original))
            == sum(isinstance(n, ast.Assert) for n in ast.walk(candidate)), 'Assertion count changed')
    if (P / 'SEAL.json').exists():
        seal = json.loads((P / 'SEAL.json').read_bytes())
        manifest = json.loads((P / 'MANIFEST.json').read_bytes())
        require(sha(P / 'MANIFEST.json') == seal['manifestSha256'], 'Manifest pin differs')
        actual = {p.relative_to(P).as_posix() for p in P.rglob('*') if p.is_file()}
        require(actual == {i['path'] for i in manifest['files']} | {'MANIFEST.json', 'SEAL.json'},
                'Unexpected recursive candidate file membership')
        for item in manifest['files']:
            path = P / item['path']
            require(path.stat().st_size == item['bytes'] and sha(path) == item['sha256'],
                    'Sealed candidate payload changed: ' + item['path'])
    print(json.dumps(dict(status='passed-static-resource-environment-candidate-only',
        beforeSha256=sha(P / 'before/scripts/build_release.py'), candidateSha256=sha(P / 'candidate/scripts/build_release.py'),
        changedLines=1, exactByteSuffixOnly=True, astIdenticalAfterOneStringReversal=True,
        assertionsUnchanged=True, buildAndVerificationCommandsUnchanged=True,
        explicitEnvLaunchLines=sorted(n.lineno for n in launches),
        invocationEnvironmentCaptureLine=environment_capture[0].lineno,
        verifierEnvironmentRestoreLine=env_restore[0].lineno,
        inheritedEnvironmentEvidence=inherited, unchangedDependencies=evidence,
        candidateSyntaxCompiled=True, candidateExecuted=False, subprocessesStarted=0,
        fullBuildStarted=False, unitTestsRun=False, productionWritten=False,
        runtimeVerified=False, independentReviewPending=True), ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()
