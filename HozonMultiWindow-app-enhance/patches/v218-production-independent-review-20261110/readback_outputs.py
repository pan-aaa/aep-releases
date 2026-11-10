"""Strict readback of fixed production DEX outputs using existing verified driver."""
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json
import os
import subprocess
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
G = ROOT / '.work/feature-generation-bwgs2wk8'
COMBINED = ROOT / '.work/media-integration-check-zujv4m46'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: json.loads(p.read_bytes())
assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
assert read(HERE / 'AUDIT-R2-RUN.json')['exitCode'] == 0
g = read(G / 'report.json')
java = Path(g['tools']['java']['path'])
apktool = Path(g['tools']['apktool']['path'])
driver = G / 'driver/RuntimeDex.class'
assert sha(java) == g['tools']['java']['sha256']
assert sha(apktool) == g['tools']['apktool']['sha256']
assert sha(ROOT / g['driver']['path']) == '24f62540de6dd3e46938dfa20ed7bc2fb6c13c1efc21f3e0972c9df93c315c48'
assert sha(driver) == 'c07195ff130d73a43718ba3725ebe1e7a1d10a7f0929bc973fc6ebee6e93a4d5'
work = HERE / 'readback'
work.mkdir()
for name in ('home', 'tmp', 'commands'):
    (work / name).mkdir()
env = os.environ.copy()
for name in ('JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH'):
    env.pop(name, None)
env['JAVA_TOOL_OPTIONS'] = '-Djava.io.tmpdir=' + str(work/'tmp') + ' -Duser.home=' + str(work/'home') + ' -XX:-UsePerfData'
rows = []
for label, dex, count in [('generated', G/'dex/classes.dex', 136), ('combined', COMBINED/'combined.dex', 287)]:
    expected = g['dex'][0]['sha256'] if label == 'generated' else read(COMBINED/'report.json')['assembledDexSha256']
    assert sha(dex) == expected
    out = work / label
    argv = [str(java), '-cp', str(apktool) + os.pathsep + str(driver.parent), 'RuntimeDex', str(dex), str(out)]
    at = datetime.now(timezone.utc).isoformat()
    result = subprocess.run(argv, cwd=work, env=env, capture_output=True)
    for stream, raw in [('stdout', result.stdout), ('stderr', result.stderr)]:
        with (work/'commands'/(label+'.'+stream+'.txt')).open('xb') as target:
            target.write(raw)
    row = dict(label=label, argv=argv, cwd=str(work), startedAtUtc=at,
               endedAtUtc=datetime.now(timezone.utc).isoformat(), exitCode=result.returncode,
               stdoutSha256=hashlib.sha256(result.stdout).hexdigest(), stderrSha256=hashlib.sha256(result.stderr).hexdigest(),
               dexSha256=expected, compiledDriverSha256=sha(driver), compilationRun=False)
    with (work/'commands'/(label+'.json')).open('x', encoding='utf-8') as target:
        json.dump(row, target, indent=2)
    assert result.returncode == 0, row
    files = {p.relative_to(out).as_posix():sha(p) for p in out.rglob('*.smali')}
    assert len(files) == count
    if label == 'generated':
        author = {p.relative_to(G/'smali/classes').as_posix():sha(p) for p in (G/'smali/classes').rglob('*.smali')}
        assert files == author
    row['classes'] = count
    row['files'] = files
    rows.append(row)
sys.path.insert(0, str(ROOT / 'scripts'))
from snapshot_log_methods import parse_methods
source_combined = {p.relative_to(COMBINED/'smali').as_posix():p for p in (COMBINED/'smali').rglob('*.smali')}
assert source_combined.keys() == rows[1]['files'].keys()
# Compare feature classes inside assembled DEX with strict readback of generated DEX.
for relative in rows[0]['files']:
    assert rows[1]['files'][relative] == rows[0]['files'][relative], relative
scope = read(ROOT/'patches/v218-mainline-integration-20261110/RECEPTION.json')['hostVerificationScope']
assert all((work/'combined'/(row['class'][1:-1]+'.smali')).is_file() for row in scope)
new_hosts = read(ROOT/'patches/sr-position-observer-candidate-20261110-r2/INTEGRATION.json')['hosts']
for row in new_hosts:
    owner = parse_methods((ROOT/'target/decoded'/row['path']).read_bytes())[0]
    path = work/'combined'/(owner[1:-1]+'.smali')
    methods = parse_methods(path.read_bytes())[1]
    assert set(row['methods']) <= methods.keys()
out = dict(status='passed', commands=rows, generatedClasses=136, combinedClasses=287,
           generatedReadbackMatchesAuthorOutput=True, allGeneratedClassesMatchInsideCombined=True,
           touchedHostMethodsPresent=15, exactHostSourceApplicationBoundBy='PRODUCTION-CHECK.json',
           compiledDriverReused=True, originalStrictReaderUnchanged=True,
           compilationRun=False, targetCodeExecuted=False, runtimeVerified=False,
           productionWrites=False, realSrPositionPositiveSamples=0, srRecoveryProven=False,
           boundary='DEX decoding and coverage only; no complete ART or receiver-type/dataflow proof.')
with (HERE/'READBACK-CHECK.json').open('x', encoding='utf-8') as target:
    json.dump(out, target, indent=2)
print(json.dumps(dict(status='passed', generated=136, combined=287, compilerInvocations=0, targetCodeExecuted=False)))
