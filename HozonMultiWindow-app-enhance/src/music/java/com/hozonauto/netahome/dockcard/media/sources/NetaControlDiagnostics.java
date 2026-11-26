package com.hozonauto.netahome.dockcard.media.sources;

import android.os.SystemClock;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;

/** Dedicated numeric schema; does not allocate a music_diag stage or change v1-v5 output. */
final class NetaControlDiagnostics {
    static final int CAPABILITY=0, REQUEST=1, REPLY=2, METADATA=3, TIMEOUT=4, INVALIDATE=5;
    static final int OBSERVED=0, OK=1, IDENTITY=2, SELECTION=3, SESSION=4, ENDPOINT=5,
            PROTOCOL=6, TRACK=7, UNKNOWN=8, BUSY=9, STALE=10, MALFORMED=11,
            ERROR=12, DISPATCHED=13, ACK_ONLY=14, CONFIRMED=15, EXPIRED=16,
            CLOSED=17, IO=18, REGISTER=19, BUDGET=20;
    private static final long START=SystemClock.elapsedRealtime();
    private static final AtomicLong DROPPED=new AtomicLong();
    private static final long[] LAST=new long[126];
    private static int emitted;
    private static final ThreadPoolExecutor QUEUE=new ThreadPoolExecutor(1,1,30L,TimeUnit.SECONDS,
            new ArrayBlockingQueue<Runnable>(16),new ThreadFactory(){
                @Override public Thread newThread(Runnable task){Thread t=new Thread(task,"NetaControlDiagnostics");t.setDaemon(true);return t;}
            },new ThreadPoolExecutor.AbortPolicy());
    static { QUEUE.allowCoreThreadTimeOut(true); }
    private NetaControlDiagnostics() { }
    static synchronized void record(int stage,int reason,SelectionGuard.Stamp stamp,long binding,long track,long request,
                                    int command,NetaControlState state) {
        if(stage<0 || stage>5 || reason<0 || reason>20 || stamp==null)return;
        long now=SystemClock.elapsedRealtime();int key=stage*21+reason;
        if((stage==CAPABILITY || stage==METADATA && (reason==OBSERVED || reason==PROTOCOL) || reason==STALE)
                && LAST[key]!=0 && now-LAST[key]<2000L)return;
        LAST[key]=now;
        if(emitted>=512){DROPPED.incrementAndGet();return;}
        emitted++;
        if(emitted==512){stage=INVALIDATE;reason=BUDGET;}
        final String row="v=1 pid="+android.os.Process.myPid()+" process_mono="+START+" mono_ms="+now
                +" stage="+stage+" reason="+reason+" selection="+stamp.selectionEpoch+" connection="+stamp.connectionEpoch
                +" binding="+binding+" track="+track+" request="+request+" command="+command
                +" protocol="+(state.protocol?1:0)+" favorite="+state.favorite+" repeat="+state.repeat
                +" shuffle="+state.shuffle+" mode="+(state.mode==null?-1:"off".equals(state.mode)?0:"all".equals(state.mode)?1:"one".equals(state.mode)?2:3)
                +" busy="+(state.busy?1:0)+" count="+emitted+" dropped="+DROPPED.get();
        try { QUEUE.execute(new Runnable(){@Override public void run(){
            try { RoadTestLog.ssLog("neta_control",row); } catch(Throwable failed){DROPPED.incrementAndGet();}
        }}); } catch(RuntimeException full){DROPPED.incrementAndGet();}
    }
}
