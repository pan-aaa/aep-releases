"""Finalize exact D1 Java anchors against the frozen before image. No production writes."""
from pathlib import Path
P=Path(__file__).resolve().parent
J='target/java/com/hozonauto/netahome/dockcard/media/sources/'
script=(P/'edit_candidate.py').read_text(encoding='utf-8')
host=script[script.index('H=P/'): ]
changes={}
changes['FollowDiagnostics.java']=[(
    '            int key=event*128+reason;',
    '            SelectionGuard.Stamp diagnosticStamp=SelectionGuard.current();\n            RouteChainDiagnostics.route(flow,sequence,parent,event,reason,source,diagnosticStamp,currentExplicit,card,sessions,playing,SystemClock.elapsedRealtime());\n            int key=event*128+reason;'),(
    '    private static void append(final String tag,final String row) {',
    '''    /** D1 scalar capture submits bounded tasks; formatting and F10 writing run on the existing worker. */
    static void chainTask(final int kind,final long seq,final Runnable task) {
        try { QUEUE.execute(new Runnable(){@Override public void run(){
            try { task.run(); } catch(Throwable ignored) { DROPPED.incrementAndGet(); RouteChainDiagnostics.loss(kind,seq,2); }
        }}); } catch(Throwable rejected) { DROPPED.incrementAndGet(); RouteChainDiagnostics.loss(kind,seq,1); }
    }
    static void chainWrite(int kind,long seq,String tag,String row) {
        try { String complete=row+" queue_drop="+DROPPED.get();
            if(complete.length()>1024) { DROPPED.incrementAndGet(); RouteChainDiagnostics.loss(kind,seq,3); return; }
            RoadTestLog.ssLog(tag,complete);
        } catch(Throwable ignored) { DROPPED.incrementAndGet(); RouteChainDiagnostics.loss(kind,seq,4); }
    }
    private static void append(final String tag,final String row) {''') ]
changes['SourceRuntime.java']=[(
    '            routeNotice(latestOem,FollowDiagnostics.ROUTE_IN,0);',
    '            routeNotice(latestOem,FollowDiagnostics.ROUTE_IN,0);\n            try { RouteChainDiagnostics.notice(latestOem.traceSequence,sink); } catch(Throwable ignored) { }'),(
    '            boolean main=Looper.myLooper()==Looper.getMainLooper();\n            FollowDiagnostics.route',
    '            boolean main=Looper.myLooper()==Looper.getMainLooper();\n            RouteChainDiagnostics.context(sequence,parent,main && observation!=null?observation.desktopEpoch:-1,\n                    main && observation!=null?observation.diagnosticIntentOrigin():-1,-1);\n            FollowDiagnostics.route'),(
    '        } else if(event==FollowDiagnostics.ROUTE_COMMIT) { root=1; live=1; latest=1; catalog=1; joined=1; }',
    '        } else if(event==FollowDiagnostics.ROUTE_COMMIT) { root=1; live=1; latest=latestOem==notice?1:0; catalog=1; joined=1; }\n        try { RouteChainDiagnostics.context(notice.traceSequence,0,-1,-1,latestOem==notice?1:0);\n            RouteChainDiagnostics.member(notice.traceSequence,catalog,joined); } catch(Throwable ignored) { }'),(
    '        if (staleReason!=0) {',
    '        try { RouteChainDiagnostics.delivery(notice.traceSequence,staleReason==3?0:remaining>0 && fresh && notice.hadRoot?1:-1,-1); } catch(Throwable ignored) { }\n        routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,0);\n        if (staleReason!=0) {'),(
    '            routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,4);',
    '            try { RouteChainDiagnostics.delivery(notice.traceSequence,-1,0); } catch(Throwable ignored) { }\n            routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,4);'),(
    '            if (pendingOem != notice) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,5); return; }',
    '            try { RouteChainDiagnostics.delivery(notice.traceSequence,-1,1); } catch(Throwable ignored) { }\n            if (pendingOem != notice) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,5); return; }'),(
    '    static void observeOemWait(PlaybackSourceFollower caller) {\n        SelectionGuard.Stamp waiting',
    '    static void observeOemWait(PlaybackSourceFollower caller) {\n        try { RouteChainDiagnostics.tick(); } catch(Throwable ignored) { }\n        SelectionGuard.Stamp waiting'),(
    '        boolean joined=followJoined(entry);',
    '        boolean joined=followJoined(entry);\n        try { RouteChainDiagnostics.member(notice.traceSequence,1,joined?1:0); } catch(Throwable ignored) { }'),(
    '    public static boolean dispatchOemInfo(Object sink, Object value) {',
    '    /** Original host getter locals only; never reads the media object again. */\n    public static void observeOemPlaying(int source,boolean playing) {\n        try { OemMetadataSnapshot.observePlaying(source,playing); } catch(Throwable ignored) { }\n    }\n    public static boolean dispatchOemInfo(Object sink, Object value) {') ]
changes['OemMetadataSnapshot.java']=[(
    '    private static boolean invokeCallback(Object callback, Object value) {',
    '    static void observePlaying(int source,boolean playing) {\n        try { RouteChainDiagnostics.metadata(replaySequence,source,playing?1:0,-1,replayParent==0?0:1); }\n        catch(Throwable ignored) { }\n    }\n    private static boolean invokeCallback(Object callback, Object value) {'),(
    '        final Packet packet;\n        synchronized (LOCK) {',
    '        int diagnosticGate=-1;\n        try {\n        final Packet packet;\n        synchronized (LOCK) {'),(
    '            if (!SourceRuntime.allowOemMetadata(id)) { trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,4,id,SelectionGuard.current(),-1); return true; }',
    '            if (!SourceRuntime.allowOemMetadata(id)) { diagnosticGate=4; trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,4,id,SelectionGuard.current(),-1); return true; }'),(
    '            packet = new Packet(callback, value, id, SelectionGuard.current(), revision,sequence);',
    '            packet = new Packet(callback, value, id, SelectionGuard.current(), revision,sequence);\n            diagnosticGate=0;'),(
    '        deliverNative(packet);\n        return true;\n    }',
    '        deliverNative(packet);\n        return true;\n        } finally {\n            // Runs after original Packet timestamp/publication, and after leaving the revision monitor.\n            if(diagnosticGate>=0) try { RouteChainDiagnostics.metadata(sequence,id,-1,diagnosticGate,0); } catch(Throwable ignored) { }\n        }\n    }') ]
prefix='''"""Exact anchored D1 edits; originals remain pinned in before/."""
from pathlib import Path
P=Path(__file__).resolve().parent
J=P/"candidate/target/java/com/hozonauto/netahome/dockcard/media/sources"
def edit(name,changes):
    p=J/name;s=p.read_text(encoding="utf-8")
    for before,after in changes:
        assert s.count(before)==1,(name,before,s.count(before))
        s=s.replace(before,after)
    p.write_text(s,encoding="utf-8",newline="\\n")
'''
for name,items in changes.items():prefix+='edit('+repr(name)+','+repr(items)+')\n'
(P/'edit_candidate.py').write_text(prefix+host,encoding='utf-8',newline='\n')
for name in list(changes)+['PlaybackSourceFollower.java']:
    (P/'candidate'/J/name).write_bytes((P/'before'/J/name).read_bytes())
for name in ['MediaStatusManager$2.smali','MediaStatusManager$5.smali']:
    rel='target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/'+name
    (P/'candidate'/rel).write_bytes((P/'before'/rel).read_bytes())
exec(compile(prefix+host,str(P/'edit_candidate.py'),'exec'),{'__file__':str(P/'edit_candidate.py'),'__name__':'__main__'})
