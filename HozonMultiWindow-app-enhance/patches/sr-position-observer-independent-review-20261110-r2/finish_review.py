"""Finalize and audit exact r2 independent review; no source mutation."""
from pathlib import Path
import datetime
import json
import sys
from review_tools import (ROOT,SNAPSHOT as B,CANDIDATE,ORIGINAL,PREVIOUS_REVIEW,
                         PIN,OLD_PIN,REVIEW_PIN,FINDING_PIN,load,sha,save,check_manifest)

def inventory():
    return {p.relative_to(ROOT).as_posix():p for p in sorted(ROOT.rglob('*'))
            if p.is_file() and p.relative_to(ROOT).as_posix() not in ('SHA256.json','SEAL-RECEIPT.json')}

def verify_sources():
    r2=check_manifest(CANDIDATE,PIN)
    check_manifest(ORIGINAL,OLD_PIN,False)
    check_manifest(PREVIOUS_REVIEW,REVIEW_PIN)
    for relative,row in r2['files'].items():
        assert (B/relative).read_bytes()==(CANDIDATE/relative).read_bytes()
    records=load(ROOT/'SOURCE-PINS.json')['files']
    for row in records:
        raw=(B/row['path']).read_bytes()
        assert len(raw)==row['bytes'] and sha(raw)==row['sha256'] and raw==Path(row['source']).read_bytes()
    return len(records)

def prepare():
    delta=load(ROOT/'STATIC-DELTA-REVIEW.json')
    readback=load(ROOT/'INDEPENDENT-READBACK.json')
    assert delta['status']==readback['status']=='passed'
    author=json.loads((ROOT/'commands/fixed-author-audit/stdout.txt').read_text('utf-8'))
    assert author['baselineChecks']==174 and author['r2Checks']==542 and author['manifestSha256']==PIN
    commands=[]
    for path in sorted((ROOT/'commands').glob('*/COMMAND.json')):
        row=load(path)
        commands.append(dict(path=path.relative_to(ROOT).as_posix(),exit=row['exit'],
                             expectedExit=row['expectedExit'],expectedResult=row['expectedResult'],argv=row['argv']))
    assert len(commands)==7
    failures=[row for row in commands if not row['expectedResult']]
    assert len(failures)==2 and {row['path'] for row in failures}=={
          'commands/independent-delta/COMMAND.json','commands/independent-delta-r2/COMMAND.json'}
    previous=load(ROOT/'prior-review/FINDINGS.json')
    assert previous['findings'][0]['id']=='SRPOS-SPEC-001'
    trace=[]
    files={
       'candidate/target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java':[
          ('Card-stage-only signed assignments','        // Only Card stages',12),
          ('show/animation entry', '    public static void show',8),
          ('sample initialization','    private static void sample',21),
          ('terminal missing row','    private static void finish',31),
          ('existing preDraw entry','        public boolean onPreDraw()',15)],
       'candidate/scripts/offline_sr_position_export.py': [('only MIN maps null','                              scalars=[',3)],
       'candidate/target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali':[
          ('guarded Card helper','.method final sPosition(I)V',39)],
       'SCHEMA.json':[('explicit availability','  "cardOperandAvailability":',20)]
    }
    for relative,anchors in files.items():
        raw=(B/relative).read_bytes();lines=raw.decode('utf-8').splitlines();excerpts=[]
        for label,prefix,count in anchors:
            start=next(i for i,line in enumerate(lines) if line.startswith(prefix))
            excerpts.append(dict(label=label,lines=[dict(line=i+1,text=lines[i])
                            for i in range(start,min(len(lines),start+count))]))
        trace.append(dict(path=relative,bytes=len(raw),sha256=sha(raw),excerpts=excerpts))
    closure=dict(id='SRPOS-SPEC-001',originalFindingSha256=FINDING_PIN,
         status='closed-in-r2-static-source-and-encoded-contract-scope',
         candidateManifestSha256=PIN,evidence=trace,encodedMethod='ENCODED-SAMPLE.smali',
         sourceAndEncodedMethodDelta=delta['changedEncodedMethods'],
         reasoning=dict(CardStages='1..3 retain actual signed page/override and moving; finished only 0/1',
           otherStages='4..7 leave unobserved operands at MIN',terminal='stage8 new missing row; no Card operands copied',
           missing='MIN becomes null in unchanged exporter; no global -1 conversion',
           Throwable='host read failure exits before sample; later getter failure preserves only written prefix; terminal does not backfill',
           clocks='start precedes gates/getters; end only on normal sample completion; terminal sequential clock unchanged'),
         positiveRuntimeSamples=0,runtimeReproduction=False,srRecoveryProven=False)
    save('CLOSURE.json',closure)
    save('FINDINGS.json',dict(Standards=[],Spec=[],Tools=[],findings=[],
         closedOriginal=['SRPOS-SPEC-001'],closure='CLOSURE.json',
         originalFailurePreserved=True,originalFindingSha256=FINDING_PIN))
    source_count=verify_sources()
    save('REVIEW.json',dict(status='passed-with-explicit-static-runtime-boundaries',completed=True,
         candidate=str(CANDIDATE),candidateManifestSha256=PIN,candidatePayloadFiles=240,candidatePayloadBytes=3034515,
         axes=dict(Standards=dict(status='passed',findings=0),Spec=dict(status='passed',findings=0,closedOriginal=['SRPOS-SPEC-001']),
                   Tools=dict(status='passed-in-recorded-scope',findings=0,reviewerSetupFailures=2)),
         recommendation='eligible for mainline reception as passive observation candidate; future production integration and runtime validation remain mainline-owned',
         independentChecks=delta['checkCount'],authorAuditChecks=dict(baseline=174,r2=542),
         sourceFiles=source_count,changedSourceFiles=delta['changedCandidateFiles'],unchangedCandidateFiles=8,
         changedEncodedMethods=delta['changedEncodedMethods'],unchangedHostClasses=5,
         selectedCounts=delta['selectedCounts'],allClassesCounts=delta['allClassesCounts'],
         sdkResolvedInvokes=53,oemResolvedInvokes=5,independentStrictReadbacks=[13,18],
         authorBuildCommandsVerified=12,authorCLICommandsVerified=9,
         previousIndependentCLICommandsReused=9,cliReuseBasis='byte-identical exporter/IO and sealed prior review; same real-old-log SHA',
         actualIndependentCommands=commands,actualIndependentCommandCount=7,expectedIndependentResults=5,
         reviewerSetupFailures=['CR normalization omitted in label search','branch reference matched instead of standalone label definition'],
         reviewerFailuresPreserved=True,
         previousReview=dict(manifestSha256=REVIEW_PIN,reviewSha256='e30b385514fb68a4ba936e760b7fa18fe199971209fe750b123d1929acb88ae5',
                            findingSha256=FINDING_PIN,originalFailureUnchanged=True,unchangedMechanismReuseBoundByExactBytes=True),
         realPositiveSamples=0,targetCodeExecuted=False,unitTestsRun=False,deviceRun=False,networkUsed=False,gitUsed=False,
         compilationRun=False,fullPackageBuilt=False,candidateChanged=False,productionChanged=False,metadataChanged=False,
         runtimeVerified=False,hiddenApiRuntimeVerified=False,srRecoveryProven=False,
         missingCapabilities=['offset aggregate','holder callbacks','RT events/frame/transactions',
             'full transform ancestor chain','RenderNode animationMatrix','Surface/native layer generation identity','rendered pixels'],
         productionPreflight='received mainline report only; not a production approval or runtime acceptance',
         scope='sequential Standards/Spec exact r2 repair review; no agents/new chats; no OEM callback takeover'))
    print(json.dumps(dict(status='prepared',Standards=0,Spec=0,Tools=0,closedOriginal='SRPOS-SPEC-001',
                         sourceFiles=source_count,realPositiveSamples=0)))

def audit(source_check):
    manifest=load(ROOT/'SHA256.json');actual=inventory()
    assert actual.keys()==manifest['files'].keys()
    for name,row in manifest['files'].items():
        raw=actual[name].read_bytes()
        assert len(raw)==row['bytes'] and sha(raw)==row['sha256'],name
    receipt=load(ROOT/'SEAL-RECEIPT.json')
    assert receipt['manifestSha256']==sha((ROOT/'SHA256.json').read_bytes())
    assert receipt['reviewSha256']==sha((ROOT/'REVIEW.json').read_bytes())
    assert receipt['payloadFiles']==len(actual)
    assert receipt['payloadBytes']==sum(row['bytes'] for row in manifest['files'].values())
    sources=verify_sources() if source_check else 0
    print(json.dumps(dict(**receipt,integrity='passed',sourceFilesChecked=sources)))

mode=sys.argv[1]
if mode=='prepare':prepare()
elif mode=='seal':
    review=load(ROOT/'REVIEW.json')
    assert review['completed'] and review['axes']['Spec']['findings']==0
    assert not (ROOT/'SHA256.json').exists()
    save('SEAL-ACTION.json',dict(argv=sys.orig_argv,cwd=str(Path.cwd()),
         at=datetime.datetime.now(datetime.timezone.utc).isoformat(),operation='seal completed r2 review then audit sources'))
    files={name:dict(bytes=path.stat().st_size,sha256=sha(path.read_bytes())) for name,path in inventory().items()}
    save('SHA256.json',dict(version=1,scope='complete independent r2 review payload; exact root seal files excluded',files=files))
    save('SEAL-RECEIPT.json',dict(manifestSha256=sha((ROOT/'SHA256.json').read_bytes()),
         reviewSha256=sha((ROOT/'REVIEW.json').read_bytes()),closureSha256=sha((ROOT/'CLOSURE.json').read_bytes()),
         findingsSha256=sha((ROOT/'FINDINGS.json').read_bytes()),payloadFiles=len(files),
         payloadBytes=sum(row['bytes'] for row in files.values()),reviewStatus=review['status'],
         findings=0,closedOriginal='SRPOS-SPEC-001',runtimeVerified=False,srRecoveryProven=False))
    audit('--sources' in sys.argv[2:])
elif mode=='audit':audit('--sources' in sys.argv[2:])
else:raise SystemExit('unknown review action')
