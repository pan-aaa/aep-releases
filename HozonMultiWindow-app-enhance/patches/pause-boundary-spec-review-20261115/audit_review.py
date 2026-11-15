"""Independent read-only Spec audit; writes only this review directory.

No application execution, unit tests, samples, builds, network or device calls.
"""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re

O = Path(__file__).resolve().parent
R = O.parent.parent
P = R / 'patches/v225-pause-closure-chat-20261115'
C = P / 'candidate/project'
M = 'target/java/com/hozonauto/netahome/dockcard/media/'
pins = {}

def read(path, role='static-evidence'):
    path = Path(path).resolve()
    data = path.read_bytes()
    pins[path.as_posix()] = dict(bytes=len(data), sha256=hashlib.sha256(data).hexdigest(), role=role)
    return data

def text(path):
    return read(path).decode('utf-8').replace('\r\n', '\n')

def obj(path):
    return json.loads(read(path))

def sha(path, role='static-evidence'):
    read(path, role)
    return pins[Path(path).resolve().as_posix()]['sha256']

def save(name, value):
    (O/name).write_text(json.dumps(value, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')

def body(source, marker):
    pos = source.index('{', source.index(marker))
    depth = 1
    for end in range(pos+1, len(source)):
        depth += (source[end] == '{') - (source[end] == '}')
        if depth == 0:
            return source[pos+1:end]
    raise ValueError(marker)

def condition(source, start):
    pos = source.index('(', start)
    depth = 1
    for end in range(pos+1, len(source)):
        depth += (source[end] == '(') - (source[end] == ')')
        if depth == 0:
            return source[pos+1:end]
    raise ValueError(start)

def compact(value):
    return re.sub(r'\s+', '', value)

seal_sha = sha(P/'FROZEN-SEAL.json', 'freeze-anchor')
manifest_sha = sha(P/'FROZEN-MANIFEST.json', 'freeze-anchor')
assert seal_sha == '91d91de35bf62dba0946b3ae8e31410744d0e3e661c8674159952a9dd0f557c7'
assert manifest_sha == '1c3a2ee448c3743b22a40bb32e24295f9673476463d80c8db6917f356d782336'
seal = obj(P/'FROZEN-SEAL.json')
manifest = obj(P/'FROZEN-MANIFEST.json')['files']
actual = {}
for path in P.rglob('*'):
    if path.is_file() and path.name not in ['FROZEN-MANIFEST.json','FROZEN-SEAL.json']:
        data = read(path, 'frozen-integrity')
        actual[path.relative_to(P).as_posix()] = dict(bytes=len(data),sha256=hashlib.sha256(data).hexdigest())
assert actual == manifest
assert len(actual) == 1918 and sum(v['bytes'] for v in actual.values()) == 54178638
baseline = obj(P/'CANDIDATE-BASELINE.json')
for name, pin in baseline.items():
    assert sha(R/name, 'production-baseline') == pin['sha256']
    assert (R/name).stat().st_size == pin['bytes']

for name in ['SCHEMA.md','PLAN.md','HANDOFF.md','RESULT.json','SOURCE-CONTRACT.json',
             'STATIC-TRACE.md','SOURCE-FACTS.json','INPUTS.json','ATTEMPTS.md','NEXT-EVIDENCE.md',
             'generate.py','validate.py','validate_exports.py','check_source_contract.py','verify_frozen.py']:
    read(P/name)
for name in ['PAUSE-DIAGNOSTIC-DESIGN-REVIEW.md','STATUS.md']:
    read(R/'patches/v225-static-closure-dispatch-20261115'/name, 'requirement-source')

changes = obj(P/'CHANGES.json')
assert len(changes) == 6
all_diffs = []
for item in changes:
    path = item['path']
    after = read(C/path)
    assert hashlib.sha256(after).hexdigest() == item['after']
    if item['before'] is None:
        assert not (R/path).exists() and not (P/'before'/path).exists()
        before = b''
    else:
        before = read(P/'before'/path)
        assert hashlib.sha256(before).hexdigest() == item['before']
        assert read(R/path, 'production-baseline') == before
    diff = ''.join(difflib.unified_diff(before.decode().replace('\r\n','\n').splitlines(True), after.decode().replace('\r\n','\n').splitlines(True),
                  fromfile='before/'+path if before else '/dev/null', tofile='candidate/'+path))
    diffname = 'DIFF-'+Path(path).name+'.txt'
    assert diff == text(P/diffname), diffname
    all_diffs.append(diff)
(O/'SOURCE-DIFFS.txt').write_text('\n'.join(all_diffs), encoding='utf-8')

h0,h1 = (text(root/(M+'HistoricalLyricProvider.java')) for root in [P/'before', C])
e0,e1 = (text(root/(M+'McLyricEngine.java')) for root in [P/'before', C])
w0,w1 = (text(root/(M+'OfflineMusicDiagnostics.java')) for root in [P/'before', C])
leaves = {}
for label, old, new, oldmarker, newmarker, start in [
    ('observe', h0,h1,'boolean observe()', 'int sampleRejection(', 'if (!live() || sample == null'),
    ('retirement', e0,e1,'static boolean retireHistoricalPause(', 'private static int pauseRetirementRejection(', 'if (sender == null || sender != session')]:
    oldexpr = condition(old, old.index(start))
    oldleaves = [compact(s) for s in oldexpr.split('||')]
    groups = re.findall(r'if \((.*?)\) return ([1-9][0-9]*);', body(new,newmarker), re.S)
    newleaves = [dict(cause=int(cause), expression=compact(leaf)) for group,cause in groups for leaf in group.split('||')]
    assert oldleaves == [v['expression'] for v in newleaves]
    leaves[label] = dict(orderedLeaves=len(oldleaves), groups=len(groups), leaves=newleaves)
assert leaves['observe']['orderedLeaves'] == 13 and leaves['retirement']['orderedLeaves'] == 31
assert body(h0,'boolean live()') == body(h1,'boolean live()')
assert h0.count('playback.read(track)') == h1.count('playback.read(track)') == 1
oldtail = body(e0,'static boolean retireHistoricalPause(')
newtail = body(e1,'static boolean retireHistoricalPause(')
tail = '                if (confirmedPauseSelection'
assert oldtail[oldtail.index(tail):] == newtail[newtail.index(tail):]
assert body(h0,'boolean send(') == body(h1,'boolean send(')
oldobserve = body(h0,'boolean observe()'); newobserve = body(h1,'boolean observe()')
tail = '                LyricDiagnostics.record(LyricDiagnostics.SAMPLE_REJECTED, diagnosticRequest); return false;\n            }\n            if (sample.sequence == lastObservation)'
assert oldobserve[oldobserve.index(tail):] == newobserve[newobserve.index(tail):]
assert 'sample == last && documentSent && sample.state == LyricProtocol.PAUSED\n                        && McLyricEngine.retireHistoricalPause(session, sample)' in h0
assert ('if (sample != last) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 1);\n'
        '                else if (!documentSent) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 2);\n'
        '                else if (sample.state != LyricProtocol.PAUSED) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 3);\n'
        '                else if (McLyricEngine.retireHistoricalPause(session, sample))') in h1
for marker in ['private static boolean sameTrace(', 'private static boolean isFailure(',
               'private static void observeFailure(', 'private static boolean retain(',
               'public static synchronized Trace track(', 'public static synchronized Trace request(']:
    assert body(w0,marker) == body(w1,marker), marker
marker='private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates,final OwnerState owner,final FrameState frame,final AlbumState album'
assert body(w0,marker+')') == body(w1,marker+',final PauseState pause)').replace('pause!=null?10:','').replace('+(pause==null?"":pause.fields())','')
assert 'try { pauseBoundary(track(captured),3,cause); }' in w1
assert 'phase*32+cause' in w1
assert 'COUNTS[captured.slot][stage][reason]=count' in w1

agg0,agg1=(text(root/'scripts/offline_music_export.py') for root in [P/'before', C])
restored=agg1.replace('from pause_boundary_export import export as export_pause_boundary, identifiable as pause_identifiable\n','').replace(' or pause_identifiable(line)','').replace(' export_pause_boundary(a.logs,a.out)\n','')
assert agg0 == restored
album=text(C/'scripts/album_tie_export.py'); pause=text(C/'scripts/pause_boundary_export.py')
for name in ['number']:
    a=ast.parse(album); p=ast.parse(pause)
    aa=next(n for n in a.body if isinstance(n,ast.FunctionDef) and n.name==name)
    pp=next(n for n in p.body if isinstance(n,ast.FunctionDef) and n.name==name)
    assert ast.dump(aa,include_attributes=False) == ast.dump(pp,include_attributes=False)
assert album[album.index('    given = list(itertools.islice'):album.index("    result = export_bounded")] == pause[pause.index('    given = list(itertools.islice'):pause.index("    result = export_bounded")]
assert "row['flow'] == 0" not in pause and "row['request'] == 0" not in pause
assert "if row['count'] == 0:" in pause
read(C/'scripts/f10_contract.py')

gpath=C/'.work/feature-generation-beot8xrt/report.json'
g=obj(gpath)
assert sha(gpath) == '8bec57d239ccd94b1dafac6a61839e713e332f5bf7a6dc4a09e6d9260ab692fc'
assert g['status']=='passed' and g['installed'] and g['inputsUnchanged'] and g['stubInDex'] is False
assert len(g['sources'])==48 and len(g['generated'])==209
assert len(g['commands'])==9 and all(x['exitCode']==0 for x in g['commands'])
for row in g['sources']:
    assert sha(C/row['path'])==row['sha256']
    copied=C/g['work']/'src'/Path(row['path']).relative_to('target/java')
    assert sha(copied)==row['sha256']
for name,digest in g['generatorScripts'].items():
    assert sha(C/name)==sha(R/name,'production-baseline')==digest
assert sha(C/g['configuration']['path'])==g['configuration']['sha256']
argv=obj(P/'GENERATION-ARGUMENTS.json')
assert len(argv['commands'])==9 and argv['generatorSha256']==sha(C/'scripts/regenerate_features.py')
argv_changes=[]
cwd=(C/g['work']).resolve()
for rec, command in zip(argv['commands'],g['commands']):
    assert rec['original']==command['argv'] and rec['exitCode']==command['exitCode']==0
    assert len(rec['original'])==len(rec['effective'])
    changed=[]
    for index,(a,b) in enumerate(zip(rec['original'],rec['effective'])):
        if a!=b:
            assert index>0 and rec['originalChars']>30000
            assert Path(a).is_absolute() and Path(a).is_relative_to(cwd)
            assert not Path(b).is_absolute() and (cwd/b).resolve()==Path(a).resolve()
            changed.append(index)
    assert rec['effectiveChars']<32767
    argv_changes.append(dict(label=command['label'],changedArgumentIndexes=changed,originalChars=rec['originalChars'],effectiveChars=rec['effectiveChars']))

tpath=R/'patches/strict-app-owner-mainline-20261112/validate_production.py'
template=text(tpath)
driver=obj(P/'VALIDATION-DRIVER.json')
assert sha(tpath)==driver['templateSha256']
replacement=[
('P=Path(__file__).resolve().parent;R=P.parent.parent;C=R', "P=Path(__file__).resolve().parent;R=Path('E:/muwindown/HozonMultiWindow-app-enhance');C=P/'candidate/project'"),
("    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'", '    gp=C/'+repr(gpath.relative_to(C).as_posix())+'\n    assert sha(gp)=='+repr(sha(gpath))),
("assert all(sha(R/row['path'])==row['sha256'] for row in generation['sources'])", "assert all(sha(C/row['path'])==row['sha256'] for row in generation['sources'])"),
("assert sha(R/generation['configuration']['path'])==generation['configuration']['sha256']", "assert sha(C/generation['configuration']['path'])==generation['configuration']['sha256']"),
("selected={row['class']:R/row['generatedPath'] for row in generation['generated']}", "selected={row['class']:C/row['generatedPath'] for row in generation['generated']}")]
adapted=template
for old,new in replacement:
    assert adapted.count(old)==1
    adapted=adapted.replace(old,new)
assert hashlib.sha256(adapted.encode()).hexdigest()==driver['adaptedSha256']
assert sum(isinstance(n,ast.Assert) for n in ast.walk(ast.parse(template))) == sum(isinstance(n,ast.Assert) for n in ast.walk(ast.parse(adapted)))
v=obj(P/'validation-candidate/REPORT.json')
assert sha(P/'validation-candidate/REPORT.json')=='dc13d7b510ec76bf0714857c1d4ce2c95a70040918df203c90d21d2731ec92c6'
assert v['status']=='passed' and v['actualTargetDefinitions']==11312 and v['sdkDefinitions']==6270
assert v['selectedClasses']==209 and v['strictDebugOnlyReadbackEqual'] and v['parameterWordChecks']
assert len(v['commands'])==5 and all(c['exitCode']==0 for c in v['commands'])
abi=obj(P/'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert obj(P/'validation-candidate/READBACK-MISMATCHES.json')==[]
assert sha(P/'validation-candidate/candidate-host.dex')==v['assembledDexSha256']
hostpins=obj(P/'validation-candidate/ACTUAL-HOST-INPUTS.json')
assert len(hostpins)==11312
for path,digest in hostpins.items():
    assert sha(R/path,'abi-host-input-integrity')==digest
assembler=text(R/'patches/selected-observation-lifecycle-candidate-20261112-r2/support/CandidateAssembler.java')
runtime=text(C/'.tools/app-enhance/scripts/RuntimeDex.java')
assert 'new Opcodes(28, -1)' in assembler and 'SmaliMod.assembleSmaliFile(file.toFile(), builder, 28)' in assembler
assert 'new Opcodes(28, -1)' in runtime

# Load only the explicitly inspected pure canonical/parser functions, never driver entry points.
ns=dict(re=re,hashlib=hashlib)
for path,names in [
    (C/'scripts/snapshot_log_methods.py', ['sha256','parse_methods']),
    (C/'scripts/release_contract.py', ['outside_methods']),
    (R/'patches/selected-observation-lifecycle-candidate-20261112-r2/support/aep_runtime.py',['uncomment','canonical_smali'])]:
    tree=ast.parse(read(path))
    nodes=[n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name in names]
    assert len(nodes)==len(names)
    exec(compile(ast.Module(body=nodes,type_ignores=[]),str(path),'exec'),ns)
ns['_historical_normalized']=lambda value,signature:(ns['canonical_smali'](value),None)
vp=C/'scripts/verify_release.py'
tree=ast.parse(read(vp))
nodes=[n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name in ['canonical_class','normalized'] or isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id in ['_const4_literal','_const16_literal'] for t in n.targets)]
assert len(nodes)==4 and sha(vp)==v['canonicalSourceSha256']
exec(compile(ast.Module(body=nodes,type_ignores=[]),str(vp),'exec'),ns)
def canon(data):
    return ns['canonical_class'](data,ns['normalized'],ns['canonical_smali'])
deltas=obj(P/'GENERATED-DELTAS.json')
by_path={row['path']:row for row in deltas['classes']}
raw=[];canonical=[];methoddiffs=[]
for row in g['generated']:
    new=read(C/row['generatedPath'])
    assert hashlib.sha256(new).hexdigest()==row['sha256']
    assert read(C/row['path'])==new
    rel=Path(row['class'][1:-1]+'.smali')
    assert read(P/'validation-candidate/smali'/rel)==new
    rb=read(P/'validation-candidate/readback'/rel)
    assert canon(new)==canon(rb), row['class']
    old=read(R/row['path'],'generated-production-integrity') if (R/row['path']).exists() else None
    if old==new:
        assert row['path'] not in by_path
        continue
    raw.append(row['path']); rec=by_path[row['path']]
    assert rec['after']==hashlib.sha256(new).hexdigest()
    assert rec['before']==(hashlib.sha256(old).hexdigest() if old else None)
    assert read(P/'generated-after'/row['path'])==new
    if old is not None:
        assert read(P/'generated-before'/row['path'])==old
    newcan=canon(new); oldcan=canon(old) if old else None
    equal=oldcan==newcan
    assert equal==rec['strictCanonicalEqual']
    if not equal:
        oldmethods=oldcan[2] if oldcan else {}
        newmethods=newcan[2]
        changed=[key for key in sorted(oldmethods.keys()|newmethods.keys()) if oldmethods.get(key)!=newmethods.get(key)]
        canonical.append(dict(path=row['path'],changedMethods=changed,outsideMethodsChanged=oldcan is None or oldcan[1]!=newcan[1]))
        for key in changed:
            methoddiffs.extend(difflib.unified_diff(oldmethods.get(key,'').splitlines(True),newmethods.get(key,'').splitlines(True),fromfile=row['path']+' BEFORE '+key,tofile=row['path']+' AFTER '+key))
assert len(raw)==19 and len(canonical)==6 and set(raw)==set(by_path)
(O/'CANONICAL-DIFFS.txt').write_text('\n'.join(methoddiffs),encoding='utf-8')
save('CANONICAL-DELTAS.json',canonical)

ex=obj(P/'EXPORT-COMPATIBILITY.json')
assert ex['status']=='passed' and len(ex['compatibility'])==38 and ex['newV10RuntimeSamples']==0
assert len(ex['commands'])==4 and all(c['exitCode']==0 for c in ex['commands'])
for rec in ex['inputs']:
    assert sha(R/rec['path'],'retained-real-log-integrity')==rec['sha256']
    assert (R/rec['path']).stat().st_size==rec['bytes']
ew=R/'.work/v225-pause-closure-chat-20261115/export-validation'
for rec in ex['compatibility']:
    before=read(ew/(str(rec['input'])+'-before')/rec['output'],'real-export-compatibility')
    after=read(ew/(str(rec['input'])+'-after')/rec['output'],'real-export-compatibility')
    assert before==after and hashlib.sha256(after).hexdigest()==rec['sha256']
for rec in ex['pause']:
    path=ew/(str(rec['input'])+'-after')/'pause_boundary.json'
    pauseout=obj(path)
    assert sha(path)==rec['sha256'] and pauseout['rows']==[] and pauseout['stats']['rejected_rows']==0

evidence=dict(status='passed',scope='independent-static-spec-audit',
    frozenSealSha256=seal_sha,frozenManifestSha256=manifest_sha,frozenFiles=len(actual),frozenBytes=sum(v['bytes'] for v in actual.values()),
    productionBaselineEntries=len(baseline),productionDeltas=changes,originalConditions=leaves,
    phase2OriginalPrerequisites=['sample == last','documentSent','sample.state == LyricProtocol.PAUSED'],
    old39FilterAndSuccessFailureTailIdentical=True,originalSendAndLiveIdentical=True,oldWriterBodyWhenPauseNullIdentical=True,
    aggregateOnlyThreeSpecifiedEdits=True,exportDirectoryExpansionIdenticalToAlbum=True,
    sourceFiles=48,generatedClasses=209,rawGeneratedDeltas=19,canonicalGeneratedDeltas=6,strictReadbackClassesRecomputed=209,
    generationCommands=argv_changes,validatorExactFiveReplacementHash=driver['adaptedSha256'],
    validatorAssertCount=sum(isinstance(n,ast.Assert) for n in ast.walk(ast.parse(adapted))),
    actualHostDefinitionPinsRechecked=len(hostpins),sdkDefinitionsFromPinnedABIReceipt=6270,
    oldRealExportsByteCompared=38,newV10RealRows=0,
    applicationExecution=False,unitTestsRun=False,syntheticSamples=False,buildsRun=False,networkCalls=False,deviceOperations=0,
    productionWrites=False,gitWrites=False,runtimeVerified=False,businessRootCauseConfirmed=False)
save('STATIC-EVIDENCE.json',evidence)
save('REVIEW-INPUTS.json',dict(schema='pause-boundary-spec-review-inputs-v1',
    note='role distinguishes integrity-only dependency hashing from semantic review; no full repository semantic review',
    fixedHead='bd8b81a8cb022682099614eaf35b9a4fbb418585',frozenSealSha256=seal_sha,frozenManifestSha256=manifest_sha,
    fileCount=len(pins),totalBytes=sum(v['bytes'] for v in pins.values()),files=dict(sorted(pins.items()))))
print(json.dumps(dict(status='passed',reviewInputFiles=len(pins),frozenFiles=len(actual),sourceDeltas=len(changes),
                     sources=48,classes=209,rawDeltas=19,canonicalDeltas=6,oldRealExports=38,v10RealRows=0),ensure_ascii=False))
