from pathlib import Path
import hashlib,json,re
root=Path(__file__).resolve().parents[2]
here=Path(__file__).parent
names=['LyricHost','SmallLyricView','LyricDocument','ExternalLyrics','McLyricEngine']
anchors={
 'LyricHost':['boolean present(', 'void presentStatus(', 'LyricHealth.ROW_EMPTY', 'view.clear();', 'view.setFrame(', 'void dispose('],
 'SmallLyricView':['void setFrame(', 'void clear(', 'void setStatus(', 'onDraw(', 'int row = index + delta;', 'ExternalLyrics.frameDrawn(epoch);','onDetachedFromWindow('],
 'LyricDocument':['MAX_LINES =', 'Keep empty timed rows', 'window(', 'copy.get(index).isEmpty()', 'indexAt(', 'nextChangeDelay('],
 'ExternalLyrics':['void cancel()', 'document = LyricDocument.parse(', 'static void present(', 'validState(value.playback', 'request.presented = host.present(', 'static void frameDrawn('],
 'McLyricEngine':['ExternalLyrics.present(host);', 'boolean presented = host.present(']}
e=[]
frozen=json.loads((root/'patches/search-diagnostics-release-freeze-20261112/FREEZE.json').read_bytes())
for name in names:
 p=root/f'target/java/com/hozonauto/netahome/dockcard/media/{name}.java'
 data=p.read_bytes();h=hashlib.sha256(data).hexdigest();relative=p.relative_to(root).as_posix()
 assert frozen['inputs'][relative]==h
 lines=data.decode('utf-8').splitlines()
 found={needle:[{'line':i+1,'text':line.strip()} for i,line in enumerate(lines) if needle in line] for needle in anchors[name]}
 assert all(found.values()),name
 e.append({'path':relative,'sha256':h,'bytes':len(data),'anchors':found,'matchesFrozenV222':True})
report=root/'patches/car2-lyric-scroll-discontinuity-20261112/REPORT.md'
value={'status':'method-level-plan-with-current-frozen-source-evidence','sources':e,
 'originalVehicleReport':{'path':report.relative_to(root).as_posix(),'sha256':hashlib.sha256(report.read_bytes()).hexdigest()},
 'planSha256':hashlib.sha256((here/'PLAN.md').read_bytes()).hexdigest(),
 'productionChanged':False,'implementationCompleted':False,'vehicleUsed':False,'withdrawnCandidateResumed':False,
 'runtimeRootCauseClosed':False,'openEvidence':'Original request28/request58 documents and exact per-frame positions are unavailable.'}
with (here/'EVIDENCE.json').open('x',encoding='utf-8') as f:json.dump(value,f,ensure_ascii=False,indent=2)
print(json.dumps({'status':value['status'],'sources':len(e),'planSha256':value['planSha256'],'implementationCompleted':False},ensure_ascii=False))
