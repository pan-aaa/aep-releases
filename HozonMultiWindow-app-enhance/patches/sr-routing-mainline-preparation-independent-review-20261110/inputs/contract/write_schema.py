"""Extract literal consumer maps without importing or executing the consumer."""
from pathlib import Path
import ast,json,shutil,sys
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent
P=B/'candidate/scripts/offline_sr_observation_export.py'
tree=ast.parse(P.read_text('utf-8'))
maps={}
for node in tree.body:
    if isinstance(node,ast.Assign) and len(node.targets)==1 and isinstance(node.targets[0],ast.Name):
        key=node.targets[0].id
        if key in ('HEADER','NODE','FIELDS','SOURCES','STAGES','CHAIN_END','CONSTANTS'):
            if isinstance(node.value,ast.Call) and isinstance(node.value.func,ast.Name) and node.value.func.id=='dict':
                maps[key]={kw.arg:ast.literal_eval(kw.value) for kw in node.value.keywords}
            else:maps[key]=ast.literal_eval(node.value)
assert len(maps['HEADER'])==32 and len(maps['NODE'])==34
schema=dict(schema='sr_observation_v1',tag='sr_observation',version=1,rawMissing=-(1<<63),missingExport=None,
    headerFields=maps['FIELDS'],constants=maps['CONSTANTS'],sources=maps['SOURCES'],stages=maps['STAGES'],chainEnd=maps['CHAIN_END'],
    metadata={i:k for i,k in enumerate(maps['HEADER'])},nodeFields={i:k for i,k in enumerate(maps['NODE'])},
    kind={'1':dict(name='route',length=32),'2':dict(name='ancestry',length='32 + nodes_started * 34',maximum=848)},
    fieldAcquisition=dict(maskSlot=32,bitRange='0..31 maps to nodeFields[0..31]',completeSlot=33,
        missingUnacquired='mask=0 for field and value=Long.MIN_VALUE',
        acquiredUnavailable='only parent_view_hash may be missing while acquired=1, when parent is null/non-View',
        floatEncoding='signed int Float.floatToRawIntBits, transported as long; values are not decimal floats'),
    visibleGeometry=dict(maskSlot=22,bits='0..8 correspond to metadata23..31',
        visibleRect='SurfaceView.getGlobalVisibleRect in Android global/root coordinates; geometric clipping only, never pixels',
        noVisibleResult='false preserves rectangle as missing; no zero rectangle fabricated',
        screenCoordinates='SurfaceView.getLocationOnScreen separately recorded; global/root rect must not silently be treated as screen coordinates',
        acquisition='mask distinguishes not obtained from an observed false/zero; shown/attached are independently read sequentially'),
    identity=dict(request='process + request, monotonic1..128 local ingress only',call='request + call1..16; a reused Runnable has a new call per execution',
        owner='System.identityHashCode hint, collisions/reuse possible; no stable View identity',
        className='String.hashCode hint only; no arbitrary class text',
        ownerMatch='exact reference comparison during this sequential capture; owner_index=-1 means not encountered; index may name a partial node',
        callbackEpoch='unknown; destroyed/stale callback generations are not inferred',vehiclePhysicalEvent='unknown',
        lineage='no automatic inheritance across EventBus or other uninstrumented asynchronous boundaries'),
    lifecycle=dict(callbackRequest='after original lambda construction, before unchanged dispatch call',
        exceptions='same original Throwable rethrown, no wrapping',
        inline='execute records may precede void dispatch return',
        repeats='same local request identifies the wrapped task, per-execution call differs; original.run once per invocation',
        detach='no cancellation or attach gate introduced; original queued callback still runs',
        admissionFailure='diagnostic rows may be absent; no absence implies rejection or return',
        layout='phase2 always request/call/source/root_source/request_link/depth=0, never last request'),
    payloadOperands=dict(source1='a=PDC boolean, b=missing',source2='a=show boolean,b=ignore boolean',source3='a=smallFault show boolean,b=missing',
        source4='a=show,b=ignore',source5='a=raw signed target page,b=force boolean',source6='a/b missing',source7='a/b missing',
        stage10='actual nonforce isMoveFromUser read',stage11='actual nonforce currentPage read, not reached when userMove short-circuits',
        stage12='actual currentPage/overridePage write site, a=target page',stage15='a=original diagnostic stage20/21/22/37 with b=actual boolean; stage24 has b=original EP32 page index0/1 after setOverridePage(index,true) returns, not a predicate or proof of field write/render; a101/102 denotes original return site and b is missing',
        stage8='a=numbered actual return site, see EXIT-SITES.json; combined paths remain combined'),
    stage15Operands=[{'originalStage': 20, 'meaning': 'has_fault', 'detailType': 'boolean', 'detailValues': [0, 1]}, {'originalStage': 21, 'meaning': 'is_ep40_or_ep41', 'detailType': 'boolean', 'detailValues': [0, 1]}, {'originalStage': 22, 'meaning': 'is_ep32', 'detailType': 'boolean', 'detailValues': [0, 1]}, {'originalStage': 24, 'meaning': 'ep32_set_override_page_return', 'detailType': 'page_index', 'detailValues': [0, 1]}, {'originalStage': 37, 'meaning': 'pdc_callback_argument', 'detailType': 'boolean', 'detailValues': [0, 1]}, {'originalStage': 101, 'meaning': 'missing_split_float_layout_return', 'detailType': 'missing', 'detailValues': []}, {'originalStage': 102, 'meaning': 'normal_or_combined_return', 'detailType': 'missing', 'detailValues': []}],
    budgets=dict(requests=128,callsPerRequest=16,routeEventsPerRequest=32,depth=8,capturesProcess=16,capturesPerOwnerPerPhase=2,
        weakOwnerSlots=16,viewSearchNodes=64,viewSearchDepth=8,ancestorNodes=24,nodeScalars=34,payloadLongs=848,payloadBytes=6784,
        cooperativeCaptureNanoseconds=2000000,hardTimeLimit=False,commitTextBytes=20480,offlineLineBytes=24576,
        observerAttemptCap=512,observerOutstanding=8,sharedQueue=64,sharedSRAttemptCap=4096,sharedInitialBurst=16,sharedRefillPerSecond=4,
        lossCounters='shared counters_at=write; request/event/scope/capture/capture_failed local_losses_at=commit; aggregate, not per missing row'),
    compatibility=dict(existingSchemasUnchanged=True,oldStrictReadersIgnoreNewTag=True,newReader='candidate/scripts/offline_sr_observation_export.py',
        sharedBudgetMayReduceOldDiagnosticAvailability=True,consumerPositiveRuntimeSampleValidated=False),
    evidence=dict(snapshot='sequential',sf='unknown',rt_events='unknown',rendered='unknown',srRecoveryProven=False,runtimeVerified=False))
(B/'SCHEMA.json').write_text(json.dumps(schema,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
shutil.copyfile(B/'inputs/scripts/_sr_position_io.py',B/'candidate/scripts/_sr_observation_io.py')
print(json.dumps(dict(metadata=32,nodeStride=34,maximumLongs=848,ioCopyByteIdentical=True)))
