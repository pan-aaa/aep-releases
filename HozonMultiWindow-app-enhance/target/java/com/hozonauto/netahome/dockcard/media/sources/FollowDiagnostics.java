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
    private static final AtomicLong DROPPED=new AtomicLong();
    private static final ThreadPoolExecutor QUEUE=new ThreadPoolExecutor(1,1,30L,TimeUnit.SECONDS,
            new ArrayBlockingQueue<Runnable>(16),new ThreadFactory() {
                @Override public Thread newThread(Runnable task) { Thread t=new Thread(task,"MusicSourceFollowDiagnostics"); t.setDaemon(true); return t; }
            },new ThreadPoolExecutor.AbortPolicy());
    static { QUEUE.allowCoreThreadTimeOut(true); }
    private FollowDiagnostics() { }
    static synchronized void record(final int reason,final int source,final int sessions,final int playing,final int tokens) {
        if(reason<0 || reason>=COUNTS.length)return;
        long n=COUNTS[reason];final long count=n==Long.MAX_VALUE?n:n+1;COUNTS[reason]=count;
        final long mono=SystemClock.elapsedRealtime();if(LAST[reason]!=0 && mono-LAST[reason]<5000L)return;LAST[reason]=mono;
        final SelectionGuard.Stamp stamp=SelectionGuard.current();final long dropped=DROPPED.get();
        try { QUEUE.execute(new Runnable(){@Override public void run(){
            try { RoadTestLog.ssLog("music_follow","v=1 pid="+android.os.Process.myPid()+" mono_ms="+mono
                    +" reason="+reason+" source="+source+" sessions="+sessions+" playing="+playing+" tokens="+tokens
                    +" selection="+stamp.selectionEpoch+" connection="+stamp.connectionEpoch+" count="+count+" dropped="+dropped); }
            catch(Throwable ignored){DROPPED.incrementAndGet();}
        }}); } catch(RuntimeException busy){DROPPED.incrementAndGet();}
    }
}
