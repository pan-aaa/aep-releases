from pathlib import Path
OUT=Path(__file__).resolve().parent
SRC=OUT/'candidate/project/target/java/com/hozonauto/netahome/dockcard/media/sources'
def edit(name,edits):
    p=SRC/name;t=p.read_text('utf-8')
    for a,b in edits:
        assert t.count(a)==1,(name,a[:160],t.count(a))
        t=t.replace(a,b)
    p.write_text(t,'utf-8')
def main():
    edit('FollowDiagnostics.java',[
      ('private static final long[] IDENTITY_COUNTS=new long[7], IDENTITY_LAST=new long[7];', '''private static final long[] IDENTITY_COUNTS=new long[7], IDENTITY_LAST=new long[7];
    private static final long[] ROUTE_COUNTS=new long[14*128], ROUTE_LAST=new long[14*128];
    private static long routeSequence, routeWindow, routeSuppressed;
    private static int routeWindowRows;
    static final int ROUTE_IN=1, ROUTE_PENDING=2, ROUTE_DELIVERY=3, ROUTE_ARBITRATION=4,
            ROUTE_COMMIT=5, ROUTE_NOT_JOINED=6, ROUTE_PUBLIC=7, ROUTE_META_IN=8,
            ROUTE_META_DELIVERY=9, ROUTE_META_REPLAY=10, ROUTE_INFO_GATE=11,
            ROUTE_HOLDER_GATE=12, ROUTE_SNAPSHOT=13;'''),
      ('    private static void append(final String tag,final String row) {', '''    static synchronized long nextRouteSequence() {
        try { if(routeSequence<Long.MAX_VALUE) routeSequence++; return routeSequence; }
        catch(Throwable ignored) { return 0L; }
    }
    /** Scalars only, no source lookup, permission decision or callback under this logger lock. */
    static synchronized void route(int flow,long sequence,long parent,int event,int reason,int source,
            SelectionGuard.Stamp captured,long capturedExplicit,long currentExplicit,long card,long observed,
            int uid,int catalog,int external,int joined,int sessions,int playing,
            int root,int follower,int latest,int lease,int externalSelected) {
        try {
            if(flow<1 || flow>3 || event<1 || event>13 || reason<0 || reason>=128) return;
            int key=event*128+reason;
            long n=ROUTE_COUNTS[key],count=n==Long.MAX_VALUE?n:n+1; ROUTE_COUNTS[key]=count;
            long now=SystemClock.elapsedRealtime();
            if(ROUTE_LAST[key]!=0 && now-ROUTE_LAST[key]<5000L) {
                if(routeSuppressed<Long.MAX_VALUE) routeSuppressed++; return;
            }
            if(routeWindow==0 || now-routeWindow>=10000L) { routeWindow=now; routeWindowRows=0; }
            if(routeWindowRows>=24) { if(routeSuppressed<Long.MAX_VALUE) routeSuppressed++; return; }
            ROUTE_LAST[key]=now; routeWindowRows++;
            SelectionGuard.Stamp stamp=SelectionGuard.current();
            String row="v=1 pid="+android.os.Process.myPid()+" mono_ms="+now+" observed_ms="+observed
                    +" flow="+flow+" seq="+sequence+" parent="+parent+" event="+event+" reason="+reason
                    +" source="+source+" selected="+stamp.uiId+" selection="+stamp.selectionEpoch+" connection="+stamp.connectionEpoch
                    +" captured_selection="+(captured==null?-1:captured.selectionEpoch)
                    +" captured_connection="+(captured==null?-1:captured.connectionEpoch)
                    +" explicit="+currentExplicit+" captured_explicit="+capturedExplicit+" card="+card
                    +" uid="+uid+" catalog="+catalog+" external="+external+" joined="+joined
                    +" sessions="+sessions+" playing="+playing+" root="+root+" follower="+follower
                    +" latest="+latest+" lease="+lease+" external_selected="+externalSelected
                    +" main="+(android.os.Looper.myLooper()==android.os.Looper.getMainLooper()?1:0)
                    +" count="+count+" suppressed="+routeSuppressed+" dropped="+DROPPED.get();
            if(row.length()>1024) { if(routeSuppressed<Long.MAX_VALUE) routeSuppressed++; return; }
            append("music_route",row);
        } catch(Throwable ignored) { }
    }
    private static void append(final String tag,final String row) {''')
    ])
    edit('SourceRuntime.java',[
      ('    static final class OemNotice {', '''    static final class OemNotice {
        final long traceSequence=FollowDiagnostics.nextRouteSequence();
        final SelectionGuard.Stamp traceStamp=SelectionGuard.current();'''),
      ('''            latestOem = new OemNotice(controller, sink, id, directoryRoot.get());
            if (!SourceCatalog.isOem(id)) { pendingOem = null; FollowDiagnostics.record(FollowDiagnostics.NOT_JOINED, id, 0, 0, 0); return; }
            pendingOem = latestOem;
            MAIN.removeCallbacks(OEM_DELIVERY); MAIN.post(OEM_DELIVERY);''', '''            OemNotice previous=pendingOem;
            latestOem = new OemNotice(controller, sink, id, directoryRoot.get());
            routeNotice(latestOem,FollowDiagnostics.ROUTE_IN,0);
            if(previous!=null) routeNotice(previous,FollowDiagnostics.ROUTE_DELIVERY,6);
            if (!SourceCatalog.isOem(id)) { pendingOem = null; routeNotice(latestOem,FollowDiagnostics.ROUTE_IN,1); FollowDiagnostics.record(FollowDiagnostics.NOT_JOINED, id, 0, 0, 0); return; }
            pendingOem = latestOem;
            routeNotice(latestOem,FollowDiagnostics.ROUTE_PENDING,0);
            MAIN.removeCallbacks(OEM_DELIVERY); MAIN.post(OEM_DELIVERY);'''),
      ('''    public static boolean dispatchOemInfo(Object sink, Object value) {''','''    /** Diagnostic-only scalar bridge. It never invokes a routing predicate or changes a lease. */
    static void routeTrace(int flow,long sequence,long parent,int event,int reason,int source,
            SelectionGuard.Stamp captured,long capturedExplicit,long observed,int uid,int catalog,int external,int joined,
            int sessions,int playing,int root,int follower,int latest,int lease,int externalSelected) {
        try {
            boolean main=Looper.myLooper()==Looper.getMainLooper();
            FollowDiagnostics.route(flow,sequence,parent,event,reason,source,captured,capturedExplicit,
                    explicitSelectionEpoch,main?cardEpoch():-1,observed,uid,catalog,external,joined,
                    sessions,playing,root,follower,latest,lease,externalSelected);
        } catch(Throwable ignored) { }
    }
    private static void routeNotice(OemNotice notice,int event,int reason) {
        if(notice==null) return;
        routeTrace(1,notice.traceSequence,0,event,reason,notice.id,notice.traceStamp,notice.explicitEpoch,notice.at,
                -1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1);
    }
    static void routeOemDecision(OemNotice notice,int id,int reason,int sessions,int playing,boolean external,boolean allowed) {
        routeTrace(1,notice==null?0:notice.traceSequence,0,FollowDiagnostics.ROUTE_ARBITRATION,reason,id,
                notice==null?null:notice.traceStamp,notice==null?-1:notice.explicitEpoch,notice==null?-1:notice.at,
                -1,-1,-1,-1,sessions,playing,-1,1,-1,-1,external?1:0);
    }
    private static void routePublic(long sequence,SourceCatalog.Entry entry,SelectionGuard.Stamp captured,long at,int reason) {
        routeTrace(3,sequence,0,FollowDiagnostics.ROUTE_PUBLIC,reason,entry==null?0:entry.uiId,captured,-1,at,
                -1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1);
    }
    public static boolean dispatchOemInfo(Object sink, Object value) {'''),
      ('''        if (remaining <= 0 || !fresh || (notice.hadRoot && notice.root.get() != directoryRoot.get())) {
            synchronized (SourceRuntime.class) { if (pendingOem == notice) pendingOem = null; }
            FollowDiagnostics.record(FollowDiagnostics.STALE, notice.id, 0, 0, 0); return;
        }''', '''        int staleReason=remaining<=0?1:!fresh?2:(notice.hadRoot && notice.root.get()!=directoryRoot.get())?3:0;
        if (staleReason!=0) {
            synchronized (SourceRuntime.class) { if (pendingOem == notice) pendingOem = null; }
            routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,staleReason);
            FollowDiagnostics.record(FollowDiagnostics.STALE, notice.id, 0, 0, 0); return;
        }'''),
      ('FollowDiagnostics.record(FollowDiagnostics.OEM_PENDING, notice.id, 0, 0, 0);', 'routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,4);\n            FollowDiagnostics.record(FollowDiagnostics.OEM_PENDING, notice.id, 0, 0, 0);'),
      ('''            if (pendingOem != notice) return;
            pendingOem = null;''', '''            if (pendingOem != notice) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,5); return; }
            pendingOem = null;'''),
      ('''        if (entry == null || !followJoined(entry)) { FollowDiagnostics.record(FollowDiagnostics.NOT_JOINED, notice.id, 0, 0, 0); return; }
        if (latestOem(notice) && live.acceptsOem(notice.id, SelectionGuard.externalSelected()) && followOem(live, notice.id)) {
            FollowDiagnostics.record(FollowDiagnostics.OEM_BOUND, notice.id, 0, 0, 0);
            OemMetadataSnapshot.request(notice, SelectionGuard.current(), live, holder.get(), card.root, helper.get());
        }''', '''        if (entry == null) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,7); FollowDiagnostics.record(FollowDiagnostics.NOT_JOINED, notice.id, 0, 0, 0); return; }
        boolean joined=followJoined(entry);
        if (!joined) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,8); FollowDiagnostics.record(FollowDiagnostics.NOT_JOINED, notice.id, 0, 0, 0); return; }
        if (!latestOem(notice)) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,9); return; }
        if (!live.acceptsOem(notice.id, SelectionGuard.externalSelected(),notice)) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,10); return; }
        if (!followOem(live, notice.id)) { routeNotice(notice,FollowDiagnostics.ROUTE_COMMIT,1); return; }
        routeNotice(notice,FollowDiagnostics.ROUTE_COMMIT,0);
        FollowDiagnostics.record(FollowDiagnostics.OEM_BOUND, notice.id, 0, 0, 0);
        OemMetadataSnapshot.request(notice, SelectionGuard.current(), live, holder.get(), card.root, helper.get());'''),
      ('''        if (!followerActive(caller) || !followJoined(entry) || !caller.permits(actual)) return false;''', '''        long trace=FollowDiagnostics.nextRouteSequence(), traceAt=android.os.SystemClock.elapsedRealtime();
        SelectionGuard.Stamp traceStamp=SelectionGuard.current();
        if (!followerActive(caller)) { routePublic(trace,entry,traceStamp,traceAt,1); return false; }
        if (!followJoined(entry)) { routePublic(trace,entry,traceStamp,traceAt,2); return false; }
        if (!caller.permits(actual)) { routePublic(trace,entry,traceStamp,traceAt,3); return false; }'''),
      ('''if (followedToken != null && followedToken.equals(actual.getSessionToken()) && browser != null && browser.matchesToken(actual.getSessionToken())) return true;''', '''if (followedToken != null && followedToken.equals(actual.getSessionToken()) && browser != null && browser.matchesToken(actual.getSessionToken())) { routePublic(trace,entry,traceStamp,traceAt,4); return true; }'''),
      ('''if (!followedBinding && SelectionGuard.current().uiId == entry.uiId && browser != null && browser.matchesToken(actual.getSessionToken())) return true;''', '''if (!followedBinding && SelectionGuard.current().uiId == entry.uiId && browser != null && browser.matchesToken(actual.getSessionToken())) { routePublic(trace,entry,traceStamp,traceAt,5); return true; }'''),
      ('''if(observation!=null && observation.selectedIntent(entry)) { observation.cardWaiting(); return false; }
        try {
            followSelection(entry);''', '''if(observation!=null && observation.selectedIntent(entry)) { observation.cardWaiting(); routePublic(trace,entry,traceStamp,traceAt,6); return false; }
        routePublic(trace,entry,traceStamp,traceAt,0);
        try {
            followSelection(entry);'''),
      ('''            return !browser.closed();
        } catch (ReflectiveOperationException | RuntimeException error) {
            followUnavailable(caller); FollowDiagnostics.record(FollowDiagnostics.HOST, entry.uiId, 0, 0, 0); return false;''','''            boolean accepted=!browser.closed(); routePublic(trace,entry,traceStamp,traceAt,accepted?8:7); return accepted;
        } catch (ReflectiveOperationException | RuntimeException error) {
            routePublic(trace,entry,traceStamp,traceAt,9);
            followUnavailable(caller); FollowDiagnostics.record(FollowDiagnostics.HOST, entry.uiId, 0, 0, 0); return false;'''),
      ('''        if (!SelectionGuard.externalSelected() && !SelectionGuard.emptySelected()) return false;
        if (!holderLeaseCurrent(owner) || holder.get()!=owner) { continuity(45,10); return true; } render(); return true;''', '''        if (!SelectionGuard.externalSelected() && !SelectionGuard.emptySelected()) {
            OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_HOLDER_GATE,0,-1,-1); return false;
        }
        if (!holderLeaseCurrent(owner) || holder.get()!=owner) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_HOLDER_GATE,1,-1,0); continuity(45,10); return true; }
        OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_HOLDER_GATE,2,-1,1); render(); return true;'''),
      ('''if (info == null) { com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(25,11,com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.current()); return false; }
        if (SelectionGuard.externalSelected()) return false;''', '''if (info == null) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,1,0,-1); com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(25,11,com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.current()); return false; }
        if (SelectionGuard.externalSelected()) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,2,0,-1); return false; }'''),
      ('''            boolean allowed=allowOemMetadata(id);
            SelectionGuard.Stamp waiting = oemAwaitingInfo;''', '''            boolean allowed=allowOemMetadata(id);
            OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,allowed?0:3,id,-1);
            SelectionGuard.Stamp waiting = oemAwaitingInfo;'''),
      ('''        catch (ReflectiveOperationException error) { return false; }
    }
    private static Object manager()''', '''        catch (ReflectiveOperationException error) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,4,0,-1); return false; }
    }
    private static Object manager()'''),
    ])
    edit('PlaybackSourceFollower.java',[
      ('''    boolean acceptsOem(int id, boolean externalSelected) {
        SelectionGuard.main(); if (!active()) return false;''', '''    boolean acceptsOem(int id, boolean externalSelected) { return acceptsOem(id,externalSelected,null); }
    boolean acceptsOem(int id, boolean externalSelected,SourceRuntime.OemNotice trace) {
        SelectionGuard.main(); if (!active()) { SourceRuntime.routeOemDecision(trace,id,0,0,0,externalSelected,false); return false; }'''),
      ('log(FollowDiagnostics.OEM_CONFLICT, id, facts); return false;', 'SourceRuntime.routeOemDecision(trace,id,32+reason,count,playing,externalSelected,false);\n            log(FollowDiagnostics.OEM_CONFLICT, id, facts); return false;'),
      ('pendingToken = null; SourceRuntime.followUnavailable(this); log(reason, id, facts); return false;', 'pendingToken = null; SourceRuntime.followUnavailable(this); SourceRuntime.routeOemDecision(trace,id,64+reason,count,playing,externalSelected,false); log(reason, id, facts); return false;'),
      ('oemConflict = false; pendingToken = null; boundToken = null; return true;', 'oemConflict = false; pendingToken = null; boundToken = null; SourceRuntime.routeOemDecision(trace,id,96+reason,count,playing,externalSelected,true); return true;'),
      ('''            if (entry == null || !entry.external() || !SourceRuntime.followJoined(entry))
                return new Sample(FollowDiagnostics.NOT_JOINED, present.size(), playing, tokens, only, entry);''', '''            int catalog=entry==null?0:1, external=-1, joined=-1;
            if(entry!=null) {
                external=entry.external()?1:0;
                if(external==1) joined=SourceRuntime.followJoined(entry)?1:0;
            }
            if (catalog==0 || external==0 || joined==0)
                return new Sample(FollowDiagnostics.NOT_JOINED,present.size(),playing,tokens,only,entry,0,-1,catalog,external,joined);'''),
      ('''        final int nullSource, nullIndex, nullOrigin, nullUid;''','''        final long routeSequence, routeAt;
        final SelectionGuard.Stamp routeStamp;
        final int routeUid, routeCatalog, routeExternal, routeJoined;
        final int nullSource, nullIndex, nullOrigin, nullUid;'''),
      ('''            reason = why; count = size; playing = active; tokens = packageTokens; only = selected; entry = row;''', '''            this(why,size,active,packageTokens,selected,row,origin,index,-1,-1,-1);
        }
        Sample(int why,int size,int active,int packageTokens,Watch selected,SourceCatalog.Entry row,
               int origin,int index,int catalog,int external,int joined) {
            reason = why; count = size; playing = active; tokens = packageTokens; only = selected; entry = row;
            routeSequence=why==FollowDiagnostics.NOT_JOINED?FollowDiagnostics.nextRouteSequence():0;
            routeAt=SystemClock.elapsedRealtime(); routeStamp=SelectionGuard.current();
            routeUid=selected==null?-1:selected.uid; routeCatalog=catalog; routeExternal=external; routeJoined=joined;'''),
      ('''    private void log(int reason, int id, Sample facts) {
        if (reason == FollowDiagnostics.STATE_MISSING''', '''    private void log(int reason, int id, Sample facts) {
        if(reason==FollowDiagnostics.NOT_JOINED && facts!=null && facts.routeSequence!=0)
            SourceRuntime.routeTrace(3,facts.routeSequence,0,FollowDiagnostics.ROUTE_NOT_JOINED,0,
                    facts.entry==null?0:facts.entry.uiId,facts.routeStamp,-1,facts.routeAt,
                    facts.routeUid,facts.routeCatalog,facts.routeExternal,facts.routeJoined,
                    facts.count,facts.playing,-1,-1,-1,-1,-1);
        if (reason == FollowDiagnostics.STATE_MISSING'''),
    ])
    edit('OemMetadataSnapshot.java',[
      ('private static Object replayValue, replayCallback;', '''private static Object replayValue, replayCallback;
    private static long replaySequence,replayParent,replayAt;
    private static int replaySource;
    private static SelectionGuard.Stamp replayStamp;
    private static void trace(long seq,long parent,int event,int reason,int id,SelectionGuard.Stamp stamp,long at) {
        SourceRuntime.routeTrace(2,seq,parent,event,reason,id,stamp,-1,at,
                -1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1);
    }
    static void traceGate(int event,int reason,int source,int lease) {
        try {
            boolean context=Looper.myLooper()==Looper.getMainLooper() && replaySequence!=0;
            SourceRuntime.routeTrace(2,context?replaySequence:FollowDiagnostics.nextRouteSequence(),context?replayParent:0,
                    event,reason,source<0?(context?replaySource:0):source,
                    context?replayStamp:SelectionGuard.current(),-1,context?replayAt:SystemClock.elapsedRealtime(),
                    -1,-1,-1,-1,-1,-1,-1,-1,-1,lease,-1);
        } catch(Throwable ignored) { }
    }'''),
      ('''        if (value == null) return false; // Original null diagnostic remains authoritative.''', '''        if (value == null) { trace(FollowDiagnostics.nextRouteSequence(),0,FollowDiagnostics.ROUTE_META_IN,1,0,null,-1); return false; } // Original null diagnostic remains authoritative.'''),
      ('''        final int id;
        try { id = source(value); }
        catch (ReflectiveOperationException | RuntimeException invalid) { return false; }
        if (!SourceCatalog.isOem(id)) return false;''', '''        final long sequence=FollowDiagnostics.nextRouteSequence();
        final int id;
        try { id = source(value); }
        catch (ReflectiveOperationException | RuntimeException invalid) { trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,2,0,null,-1); return false; }
        if (!SourceCatalog.isOem(id)) { trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,3,id,null,-1); return false; }'''),
      ('''            if (!SourceRuntime.allowOemMetadata(id)) return true;
            packet = new Packet(callback, value, id, SelectionGuard.current(), revision);''', '''            if (!SourceRuntime.allowOemMetadata(id)) { trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,4,id,SelectionGuard.current(),-1); return true; }
            packet = new Packet(callback, value, id, SelectionGuard.current(), revision,sequence);
            trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,0,id,packet.stamp,packet.at);'''),
      ('''                pendingNative = packet;
                if (!nativePosted)''', '''                if(pendingNative!=null) trace(pendingNative.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,6,pendingNative.id,pendingNative.stamp,pendingNative.at);
                pendingNative = packet;
                if (!nativePosted)'''),
      ('''        if (packet == null || !SelectionGuard.accepts(packet.stamp) || !SourceRuntime.allowOemMetadata(packet.id)) return;
        long age = SystemClock.elapsedRealtime() - packet.at;
        if (age < 0 || age > DEADLINE_MS) return;
        synchronized (LOCK) { if (REVISIONS[packet.id] != packet.revision) return; }
        if (!invokeCallback(packet.callback, packet.value)) return;''', '''        if (packet == null) return;
        if (!SelectionGuard.accepts(packet.stamp)) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,1,packet.id,packet.stamp,packet.at); return; }
        if (!SourceRuntime.allowOemMetadata(packet.id)) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,2,packet.id,packet.stamp,packet.at); return; }
        long age = SystemClock.elapsedRealtime() - packet.at;
        if (age < 0 || age > DEADLINE_MS) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,3,packet.id,packet.stamp,packet.at); return; }
        synchronized (LOCK) { if (REVISIONS[packet.id] != packet.revision) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,4,packet.id,packet.stamp,packet.at); return; } }
        if (!invokeTraced(packet.callback,packet.value,packet.traceSequence,0,packet.id,packet.stamp,packet.at)) return;
        trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,0,packet.id,packet.stamp,packet.at);'''),
      ('''    private static boolean invokeCallback(Object callback, Object value) {''', '''    private static boolean invokeTraced(Object callback,Object value,long sequence,long parent,int id,SelectionGuard.Stamp stamp,long at) {
        long oldSequence=replaySequence,oldParent=replayParent,oldAt=replayAt;
        int oldSource=replaySource; SelectionGuard.Stamp oldStamp=replayStamp;
        replaySequence=sequence; replayParent=parent; replaySource=id; replayStamp=stamp; replayAt=at;
        try {
            boolean result=invokeCallback(callback,value);
            trace(sequence,parent,FollowDiagnostics.ROUTE_META_REPLAY,result?0:1,id,stamp,at);
            return result;
        } finally { replaySequence=oldSequence; replayParent=oldParent; replaySource=oldSource; replayStamp=oldStamp; replayAt=oldAt; }
    }
    private static boolean invokeCallback(Object callback, Object value) {'''),
      ('''        Packet(Object sink, Object info, int source, SelectionGuard.Stamp captured, Object sequence) {''', '''        final long traceSequence;
        Packet(Object sink, Object info, int source, SelectionGuard.Stamp captured, Object sequence,long diagnosticSequence) {'''),
      ('''            callback = sink; value = info; id = source; stamp = captured; revision = sequence;''', '''            callback = sink; value = info; id = source; stamp = captured; revision = sequence; traceSequence=diagnosticSequence;'''),
      ('''        final SourceRuntime.OemNotice notice; final SelectionGuard.Stamp stamp;''', '''        final SourceRuntime.OemNotice notice; final SelectionGuard.Stamp stamp;
        final long traceSequence=FollowDiagnostics.nextRouteSequence();'''),
      ('''        FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_REQUEST, notice.id, 0, 0, 0);''', '''        trace(request.traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,0,notice.id,stamp,request.at);
        FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_REQUEST, notice.id, 0, 0, 0);'''),
      ('''                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_TIMEOUT, notice.id, 0, 0, 0);''', '''                trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,1,notice.id,stamp,at);
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_TIMEOUT, notice.id, 0, 0, 0);'''),
      ('''                    if (!invokeCallback(sink, value)) return;''', '''                    if (!invokeTraced(sink,value,traceSequence,notice.traceSequence,notice.id,stamp,at)) return;'''),
      ('''                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_ACCEPTED, notice.id, 0, 0, 0);''', '''                trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,2,notice.id,stamp,at);
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_ACCEPTED, notice.id, 0, 0, 0);'''),
    ])
    print('Four existing Java classes instrumented in isolated project only.')
if __name__=='__main__': main()
