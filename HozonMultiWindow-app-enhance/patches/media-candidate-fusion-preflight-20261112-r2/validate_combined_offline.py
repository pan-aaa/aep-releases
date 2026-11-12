"""Replay retained real bytes only. No generated samples, unit tests, application or device."""
from pathlib import Path
import ast,hashlib,json,subprocess,sys
P=Path(__file__).resolve().parent;C=P.parent.parent;W=P/'offline-validation'
O=C/'patches/selected-observation-lifecycle-candidate-20261112-r2'
revision=1
while W.exists():revision+=1;W=P/('offline-validation-r'+str(revision))
W.mkdir()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
source=O/'real-input/music-current.stdout.txt'
assert sha(source)==json.loads((O/'INPUTS.json').read_bytes())['realInputSha256']
report=dict(status='running',commands=[],unitTestsRun=False,applicationSimulated=False,newV5RealRows=0)
try:
    for label,root in [('baseline',O/'before'),('candidate',C)]:
        cmd=[sys.executable,'-X','utf8','-B',str(root/'scripts/offline_music_export.py'),str(source),'--out',str(W/label)]
        result=subprocess.run(cmd,cwd=W,capture_output=True,timeout=60)
        for ext,data in [('stdout',result.stdout),('stderr',result.stderr)]:(W/(label+'.'+ext+'.txt')).write_bytes(data)
        report['commands'].append(dict(label=label,argv=cmd,exitCode=result.returncode));assert result.returncode==0,label
    expected={p.name for p in (W/'baseline').iterdir() if p.is_file()}
    report['legacyOutputsByteEqual']={}
    for name in sorted(expected):
        assert (W/'baseline'/name).read_bytes()==(W/'candidate'/name).read_bytes(),name
        report['legacyOutputsByteEqual'][name]=sha(W/'candidate'/name)
    summary=json.loads((W/'candidate/selected_observation_summary.json').read_bytes())
    assert summary['records']==0
    raw=source.read_text(encoding='utf-8');assert ' | music_diag | v=5 ' not in raw
    code=(C/'scripts/offline_music_export.py').read_text(encoding='utf-8');tree=ast.parse(code)
    assert 'STAGES[36:41]' in code and 'STAGES[36:]' not in code
    assert 'observation_identifiable(line)' in code and "'invalid_recovery_suffix'" in code
    assert 'key in row' in code and 'OBS_ENVELOPE.fullmatch(line)' in code and '9223372036854775807' in code
    functions={n.name:n for n in tree.body if isinstance(n,ast.FunctionDef)}
    assert {'observation_parse','observation_append','observation_write'}<=functions.keys()
    producer=(C/'target/java/com/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics.java').read_text(encoding='utf-8')
    fields='desktop_epoch card_epoch observation_epoch observed_track_epoch intent_origin'.split()
    assert all(field in code and field in producer for field in fields)
    assert 'flow,0,0' not in producer # continuity uses exact literal zeros in its Trace constructor
    assert 'trace.connection,0,0,desktop' in producer
    capture=(C/'scripts/capture_music_monitor.py').read_text(encoding='utf-8');ast.parse(capture)
    assert 'selected_observation_summary.json' in capture and 'selected_observation.csv' in capture
    health=(C/'scripts/export_lyric_health.py').read_text(encoding='utf-8');ast.parse(health)
    assert 'from offline_music_export import STAGES,REASONS' in health
    for p in (C/'scripts').glob('*.py'):ast.parse(p.read_text(encoding='utf-8'))
    report.update(status='passed',realInputSha256=sha(source),legacyOutputCount=len(expected),
        exporterSha256=sha(C/'scripts/offline_music_export.py'),producerSha256=sha(C/'target/java/com/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics.java'),
        captureSha256=sha(C/'scripts/capture_music_monitor.py'),healthExporterSha256=sha(C/'scripts/export_lyric_health.py'),
        schemaChecks='Static source/AST only; no fabricated positive or negative samples executed.',
        newV5RuntimeVerified=False,healthIndicesAppendOnly=True,
        boundary='Real retained logs only. Zero real v5 rows. SDK/static/replay evidence does not establish lifecycle recovery, lyric availability or visible pixels.')
finally:(W/'REPORT.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status=report['status'],legacyOutputsByteEqual=len(expected),newV5RealRows=0)))
