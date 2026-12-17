package com.hozonauto.netahome.dockcard.media.sources;

import android.os.SystemClock;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;

/** Fixed numeric observations only; reuses the existing local bounded F10 sink off the UI/Binder thread. */
final class FollowDiagnostics {
    static final int OK=0, PERMISSION=1, UNREADABLE=2, LIMIT=3, NO_PLAYING=4, MULTI_PLAYING=5,
            MULTI_TOKEN=6, NOT_JOINED=7, IDENTITY=8, STATE_MISSING=9, CHANGED=10, CONFIRMING=11,
            PUBLIC_BOUND=12, OEM_BOUND=13, OEM_CONFLICT=14, STALE=15, DETACHED=16, MANUAL=17, HOST=18,
            OEM_DIRECT=19, OEM_PENDING=20, OEM_INFO_WAIT=21, OEM_INFO_TIMEOUT=22, OEM_INFO_ACCEPTED=23,
            OEM_SNAPSHOT_REQUEST=24, OEM_SNAPSHOT_ACCEPTED=25, OEM_SNAPSHOT_FAILED=26,
            OEM_SNAPSHOT_TIMEOUT=27, OEM_SNAPSHOT_STALE=28;
    private static final long[] COUNTS=new long[29], LAST=new long[29];
    private static final long[] IDENTITY_COUNTS=new long[7], IDENTITY_LAST=new long[7];
    private static final long[] ROUTE_COUNTS=new long[14*128], ROUTE_LAST=new long[14*128];
    private static long routeSequence, routeWindow, routeSuppressed;
    private static int routeWindowRows;
    static final int ROUTE_IN=1, ROUTE_PENDING=2, ROUTE_DELIVERY=3, ROUTE_ARBITRATION=4,
            ROUTE_COMMIT=5, ROUTE_NOT_JOINED=6, ROUTE_PUBLIC=7, ROUTE_META_IN=8,
            ROUTE_META_DELIVERY=9, ROUTE_META_REPLAY=10, ROUTE_INFO_GATE=11,
            ROUTE_HOLDER_GATE=12, ROUTE_SNAPSHOT=13;
    private static final AtomicLong DROPPED=new AtomicLong();
    private static final long[] ARBITRATION_LAST=new long[4], ARBITRATION_COUNTS=new long[4];
    private static final int[] ARBITRATION_STATE=new int[4];
    private static final long[] ARBITRATION_SELECTION=new long[4], ARBITRATION_CONNECTION=new long[4];
    private static final ThreadPoolExecutor QUEUE=new ThreadPoolExecutor(1,1,30L,TimeUnit.SECONDS,
            new ArrayBlockingQueue<Runnable>(16),new ThreadFactory() {
                @Override public Thread newThread(Runnable task) { Thread t=new Thread(task,"MusicSourceFollowDiagnostics"); t.setDaemon(true); return t; }
            },new ThreadPoolExecutor.AbortPolicy());
    static { QUEUE.allowCoreThreadTimeOut(true); }
    private FollowDiagnostics() { }
    static synchronized void arbitration(int origin,int sessions,int playing,int unknown,int candidate) {
        try {
            if(origin<1 || origin>3 || sessions<1 || sessions>64 || playing<0 || unknown<1
                    || playing+unknown>sessions || candidate<0 || candidate>3) return;
            SelectionGuard.Stamp stamp=SelectionGuard.current();long now=SystemClock.elapsedRealtime();
            if(ARBITRATION_COUNTS[origin]<Long.MAX_VALUE) ARBITRATION_COUNTS[origin]++;
            int state=((sessions*65+playing)*65+unknown)*4+candidate;
            if(ARBITRATION_LAST[origin]!=0 && now-ARBITRATION_LAST[origin]<5000L
                    && ARBITRATION_STATE[origin]==state && ARBITRATION_SELECTION[origin]==stamp.selectionEpoch
                    && ARBITRATION_CONNECTION[origin]==stamp.connectionEpoch) return;
            ARBITRATION_LAST[origin]=now;ARBITRATION_STATE[origin]=state;
            ARBITRATION_SELECTION[origin]=stamp.selectionEpoch;ARBITRATION_CONNECTION[origin]=stamp.connectionEpoch;
            append("music_arbitration","v=1 pid="+android.os.Process.myPid()+" mono_ms="+now
                    +" origin="+origin+" selected="+stamp.uiId+" selection="+stamp.selectionEpoch+" connection="+stamp.connectionEpoch
                    +" sessions="+sessions+" playing="+playing+" unknown="+unknown+" candidate="+candidate
                    +" count="+ARBITRATION_COUNTS[origin]+" dropped="+DROPPED.get());
        } catch(Throwable ignored) { DROPPED.incrementAndGet(); }
    }
    static synchronized void record(final int reason,final int source,final int sessions,final int playing,final int tokens) {
        enqueue(reason,source,sessions,playing,tokens,0,0,-1,-1,-1L,null,0L);
    }
    /** Same-pass scalar evidence only. It cannot grant source permission or alter a decision. */
    static synchronized void missing(int sessions,int playing,int origin,int source,int index,int uid,
                                     long updated,SelectionGuard.Stamp selected,long observed) {
        try {
            boolean valid=(origin==1 || origin==2) && source<=0 && sessions>=1 && sessions<=64
                    && index>=0 && index<sessions && playing>=0 && playing<=index
                    && uid>=0 && updated>=0 && selected!=null && observed>=0;
            enqueue(STATE_MISSING,0,sessions,playing,0,valid?origin:0,source,index,uid,updated,selected,observed);
        } catch(Throwable ignored) { DROPPED.incrementAndGet(); }
    }
    private static void enqueue(final int reason,final int source,final int sessions,final int playing,final int tokens,
                                int origin,final int nullSource,final int nullIndex,final int nullUid,
                                final long nullUpdated,SelectionGuard.Stamp observedSelection,long observedMono) {
        if(reason<0 || reason>=COUNTS.length)return;
        long n=COUNTS[reason];final long count=n==Long.MAX_VALUE?n:n+1;COUNTS[reason]=count;
        final long now=SystemClock.elapsedRealtime();if(LAST[reason]!=0 && now-LAST[reason]<5000L)return;LAST[reason]=now;
        final int detailOrigin=origin!=0 && observedMono<=now?origin:0;
        final SelectionGuard.Stamp stamp=detailOrigin==0?SelectionGuard.current():observedSelection;
        final long selection=stamp.selectionEpoch,connection=stamp.connectionEpoch;
        final long mono=detailOrigin==0?now:observedMono,dropped=DROPPED.get();
        append("music_follow","v=1 pid="+android.os.Process.myPid()+" mono_ms="+mono
                    +" reason="+reason+" source="+source+" sessions="+sessions+" playing="+playing+" tokens="+tokens
                    +" selection="+selection+" connection="+connection+" count="+count+" dropped="+dropped
                    +(detailOrigin==0?"":" origin="+detailOrigin+" null_source="+nullSource+" null_known="+(nullSource==0?0:1)
                            +" null_index="+nullIndex+" null_uid="+nullUid+" null_updated="+nullUpdated));
    }
    /** Separate F10 schema; never consumes OfflineMusicDiagnostics stage/reason slots. */
    static synchronized void identity(int kind,int source,long desktop,long observation,int expectedUid,int actualUid,
                                      long expectedUpdated,long actualUpdated,long expectedInstalled,long actualInstalled,int signer) {
        try {
            if(kind<0 || kind>=IDENTITY_COUNTS.length) return;
            long n=IDENTITY_COUNTS[kind]; long count=n==Long.MAX_VALUE?n:n+1; IDENTITY_COUNTS[kind]=count;
            long now=SystemClock.elapsedRealtime();
            if(IDENTITY_LAST[kind]!=0 && now-IDENTITY_LAST[kind]<5000L) return;
            IDENTITY_LAST[kind]=now;
            SelectionGuard.Stamp stamp=SelectionGuard.current();
            append("music_identity","v=1 pid="+android.os.Process.myPid()+" mono_ms="+now+" kind="+kind
                    +" source="+source+" desktop="+desktop+" observation="+observation
                    +" selection="+stamp.selectionEpoch+" connection="+stamp.connectionEpoch
                    +" expected_uid="+expectedUid+" actual_uid="+actualUid
                    +" expected_updated="+expectedUpdated+" actual_updated="+actualUpdated
                    +" expected_installed="+expectedInstalled+" actual_installed="+actualInstalled
                    +" signer="+signer+" count="+count+" dropped="+DROPPED.get());
        } catch(Throwable ignored) { DROPPED.incrementAndGet(); }
    }
    static synchronized long nextRouteSequence() {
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
            SelectionGuard.Stamp diagnosticStamp=SelectionGuard.current();
            RouteChainDiagnostics.route(flow,sequence,parent,event,reason,source,diagnosticStamp,currentExplicit,card,sessions,playing,SystemClock.elapsedRealtime());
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
    private static long delegateSequence,delegateLastAt,delegateSuppressed,delegateCount;
    private static int delegateLastResult=-1,delegateLastConfirmation=-1;
    private static long delegateLastSelection=-1,delegateLastConnection=-1,delegateLastCard=-1;
    /** Dedicated bounded delegate reconciliation schema; shares this existing diagnostics queue. */
    static synchronized void delegate(int result,long desktop,long card,long observation,int origin,
            int metadataChanged,int playbackChanged,int confirmation) {
        try {
            if(result<0 || result>9 || desktop<=0 || card<0 || observation<0 || origin<0 || origin>3
                    || metadataChanged<0 || metadataChanged>1 || playbackChanged<0 || playbackChanged>1
                    || confirmation<0 || confirmation>2) return;
            SelectionGuard.Stamp stamp=SelectionGuard.current();long now=SystemClock.elapsedRealtime();
            if(delegateCount<Long.MAX_VALUE) delegateCount++;
            boolean same=result==delegateLastResult && confirmation==delegateLastConfirmation
                    && stamp.selectionEpoch==delegateLastSelection && stamp.connectionEpoch==delegateLastConnection && card==delegateLastCard;
            if(same && delegateLastAt!=0 && now-delegateLastAt<30000L) { if(delegateSuppressed<Long.MAX_VALUE)delegateSuppressed++;return; }
            delegateLastResult=result;delegateLastConfirmation=confirmation;delegateLastSelection=stamp.selectionEpoch;
            delegateLastConnection=stamp.connectionEpoch;delegateLastCard=card;delegateLastAt=now;
            if(delegateSequence<Long.MAX_VALUE)delegateSequence++;
            append("music_delegate","v=1 pid="+android.os.Process.myPid()+" seq="+delegateSequence+" mono_ms="+now
                    +" selection="+stamp.selectionEpoch+" connection="+stamp.connectionEpoch+" desktop="+desktop
                    +" card="+card+" observation="+observation+" origin="+origin+" result="+result
                    +" metadata_changed="+metadataChanged+" playback_changed="+playbackChanged+" confirmation="+confirmation
                    +" count="+delegateCount+" suppressed="+delegateSuppressed+" dropped="+DROPPED.get());
        } catch(Throwable ignored) { DROPPED.incrementAndGet(); }
    }
    private static final long[] INTENT_COUNTS=new long[5*16], INTENT_LAST=new long[5*16],
            INTENT_SELECTION=new long[5*16], INTENT_CONNECTION=new long[5*16];
    private static final int[] INTENT_NEXT=new int[5*16];
    private static long intentWindow,intentSuppressed;private static int intentWindowRows;
    /** Selection/order projection evidence only. Uses the existing bounded queue and F10 writer. */
    static synchronized void intent(int event,int result,int desired,int next,int order,int visible,int suspended) {
        try {
            if(event<1 || event>4 || result<0 || result>12 || order<0 || visible<0 || suspended<0)return;
            int key=event*16+result;long n=INTENT_COUNTS[key];long count=n==Long.MAX_VALUE?n:n+1;INTENT_COUNTS[key]=count;
            long now=SystemClock.elapsedRealtime();SelectionGuard.Stamp stamp=SelectionGuard.current();
            if(INTENT_LAST[key]!=0 && now-INTENT_LAST[key]<5000L && INTENT_SELECTION[key]==stamp.selectionEpoch
                    && INTENT_CONNECTION[key]==stamp.connectionEpoch && INTENT_NEXT[key]==next) {
                if(intentSuppressed<Long.MAX_VALUE)intentSuppressed++;return;
            }
            if(intentWindow==0 || now-intentWindow>=10000L) {intentWindow=now;intentWindowRows=0;}
            if(intentWindowRows>=24) {if(intentSuppressed<Long.MAX_VALUE)intentSuppressed++;return;}
            INTENT_LAST[key]=now;INTENT_SELECTION[key]=stamp.selectionEpoch;INTENT_CONNECTION[key]=stamp.connectionEpoch;
            INTENT_NEXT[key]=next;intentWindowRows++;
            append("music_intent","v=1 pid="+android.os.Process.myPid()+" mono_ms="+now
                    +" event="+event+" result="+result+" desired="+desired+" next="+next+" selected="+stamp.uiId
                    +" selection="+stamp.selectionEpoch+" connection="+stamp.connectionEpoch+" card="+SourceRuntime.cardEpoch()
                    +" order="+order+" visible="+visible+" suspended="+suspended
                    +" count="+count+" suppressed="+intentSuppressed+" dropped="+DROPPED.get());
        } catch(Throwable ignored) { }
    }
    /** D1 scalar capture submits bounded tasks; formatting and F10 writing run on the existing worker. */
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
    private static void append(final String tag,final String row) {
        try { QUEUE.execute(new Runnable(){@Override public void run(){
            try { RoadTestLog.ssLog(tag,row); }
            catch(Throwable ignored){DROPPED.incrementAndGet();}
        }}); } catch(RuntimeException busy){DROPPED.incrementAndGet();}
    }
}
