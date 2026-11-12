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
    private static final AtomicLong DROPPED=new AtomicLong();
    private static final ThreadPoolExecutor QUEUE=new ThreadPoolExecutor(1,1,30L,TimeUnit.SECONDS,
            new ArrayBlockingQueue<Runnable>(16),new ThreadFactory() {
                @Override public Thread newThread(Runnable task) { Thread t=new Thread(task,"MusicSourceFollowDiagnostics"); t.setDaemon(true); return t; }
            },new ThreadPoolExecutor.AbortPolicy());
    static { QUEUE.allowCoreThreadTimeOut(true); }
    private FollowDiagnostics() { }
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
    private static void append(final String tag,final String row) {
        try { QUEUE.execute(new Runnable(){@Override public void run(){
            try { RoadTestLog.ssLog(tag,row); }
            catch(Throwable ignored){DROPPED.incrementAndGet();}
        }}); } catch(RuntimeException busy){DROPPED.incrementAndGet();}
    }
}
