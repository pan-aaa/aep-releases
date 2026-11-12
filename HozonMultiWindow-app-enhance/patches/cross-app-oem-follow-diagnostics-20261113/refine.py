from pathlib import Path
SRC=Path(__file__).resolve().parent/'candidate/project/target/java/com/hozonauto/netahome/dockcard/media/sources'
def edit(name,edits):
    p=SRC/name;t=p.read_text('utf-8')
    for a,b in edits:
        assert t.count(a)==1,(name,a[:120],t.count(a))
        t=t.replace(a,b)
    p.write_text(t,'utf-8')
def main():
    edit('SourceRuntime.java',[
      ('''        routeTrace(1,notice.traceSequence,0,event,reason,notice.id,notice.traceStamp,notice.explicitEpoch,notice.at,
                -1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1);''','''        int root=-1,live=-1,latest=-1,catalog=-1,joined=-1;
        if(event==FollowDiagnostics.ROUTE_DELIVERY) {
            if(reason==3) root=0;
            if(reason==4) { root=1; live=0; }
            if(reason==5 || reason>=7 && reason<=10) { root=1; live=1; }
            if(reason==7) catalog=0;
            if(reason>=8 && reason<=10) catalog=1;
            if(reason==8) joined=0;
            if(reason==9 || reason==10) joined=1;
            if(reason==9) latest=0;
            if(reason==10) latest=1;
        } else if(event==FollowDiagnostics.ROUTE_COMMIT) { root=1; live=1; latest=1; catalog=1; joined=1; }
        routeTrace(1,notice.traceSequence,0,event,reason,notice.id,notice.traceStamp,notice.explicitEpoch,notice.at,
                -1,catalog,-1,joined,-1,-1,root,live,latest,-1,-1);'''),
      ('''        if (!holderLeaseCurrent(owner) || holder.get()!=owner) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_HOLDER_GATE,1,-1,0); continuity(45,10); return true; }
        OemMetadataSnapshot.traceGate''','''        if (!holderLeaseCurrent(owner)) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_HOLDER_GATE,1,-1,0); continuity(45,10); return true; }
        if (holder.get()!=owner) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_HOLDER_GATE,3,-1,1); continuity(45,10); return true; }
        OemMetadataSnapshot.traceGate'''),
    ])
    p=SRC/'SourceRuntime.java';t=p.read_text('utf-8');old='pendingOem=null; latestOem=null;'
    assert t.count(old)==2
    t=t.replace(old,'routeNotice(pendingOem,FollowDiagnostics.ROUTE_DELIVERY,11); '+old)
    p.write_text(t,'utf-8')
    edit('OemMetadataSnapshot.java',[
      ('''            if (REVISIONS[packet.id] != packet.revision) return;
            com.hozonauto''','''            if (REVISIONS[packet.id] != packet.revision) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,5,packet.id,packet.stamp,packet.at); return; }
            com.hozonauto'''),
      ('''            if (active != null) { active.expired = true; MAIN.removeCallbacks(active.timeout); }
            active = null; WORKER.getQueue().clear(); pendingResult = null;''','''            if (active != null) { trace(active.traceSequence,active.notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,3,active.notice.id,active.stamp,active.at); active.expired = true; MAIN.removeCallbacks(active.timeout); }
            if(pendingNative!=null) trace(pendingNative.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,7,pendingNative.id,pendingNative.stamp,pendingNative.at);
            active = null; WORKER.getQueue().clear(); pendingResult = null;'''),
      ('''        if (!SourceRuntime.snapshotCurrent(notice, stamp, follower, owner, root, directory)) return;''','''        if (!SourceRuntime.snapshotCurrent(notice, stamp, follower, owner, root, directory)) {
            trace(FollowDiagnostics.nextRouteSequence(),notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,4,notice.id,stamp,-1); return;
        }'''),
      ('''        catch (ReflectiveOperationException | RuntimeException unavailable) {
            FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, notice.id, 0, 0, 0); return;
        }''','''        catch (ReflectiveOperationException | RuntimeException unavailable) {
            trace(FollowDiagnostics.nextRouteSequence(),notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,5,notice.id,stamp,-1);
            FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, notice.id, 0, 0, 0); return;
        }'''),
      ('''            if (active != null) { active.expired = true; MAIN.removeCallbacks(active.timeout); }
            WORKER.getQueue().clear(); active = request;''','''            if (active != null) { trace(active.traceSequence,active.notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,14,active.notice.id,active.stamp,active.at); active.expired = true; MAIN.removeCallbacks(active.timeout); }
            WORKER.getQueue().clear(); active = request;'''),
      ('''                request.expired = true; active = null; MAIN.removeCallbacks(request.timeout);
                FollowDiagnostics.record''','''                request.expired = true; active = null; MAIN.removeCallbacks(request.timeout);
                trace(request.traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,6,notice.id,stamp,request.at);
                FollowDiagnostics.record'''),
      ('''                    || SystemClock.elapsedRealtime() - at >= DEADLINE_MS) return;''','''                    || SystemClock.elapsedRealtime() - at >= DEADLINE_MS) {
                trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,13,notice.id,stamp,at); return;
            }'''),
      ('''                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
            }
            try {''','''                trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,7,notice.id,stamp,at);
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
            }
            try {'''),
      ('''                    FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
                }
                if (failed || value == null)''','''                    trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,8,notice.id,stamp,at);
                    FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
                }
                if (failed || value == null)'''),
      ('''                if (failed || value == null) {
                    FollowDiagnostics.record''','''                if (failed || value == null) {
                    trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,9,notice.id,stamp,at);
                    FollowDiagnostics.record'''),
      ('''                if (source(value) != notice.id) {
                    FollowDiagnostics.record''','''                if (source(value) != notice.id) {
                    trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,10,notice.id,stamp,at);
                    FollowDiagnostics.record'''),
      ('''                    if (revision != REVISIONS[notice.id] || !SourceRuntime.latestOem(notice)) {
                        FollowDiagnostics.record''','''                    if (revision != REVISIONS[notice.id] || !SourceRuntime.latestOem(notice)) {
                        trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,11,notice.id,stamp,at);
                        FollowDiagnostics.record'''),
      ('''            } catch (ReflectiveOperationException | RuntimeException unavailable) {
                FollowDiagnostics.record''','''            } catch (ReflectiveOperationException | RuntimeException unavailable) {
                trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,12,notice.id,stamp,at);
                FollowDiagnostics.record'''),
    ])
    print('Precise observed flags and snapshot retirement diagnostics added; business gates retained.')
if __name__=='__main__': main()
