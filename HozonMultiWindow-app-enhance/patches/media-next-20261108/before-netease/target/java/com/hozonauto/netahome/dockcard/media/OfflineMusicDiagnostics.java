package com.hozonauto.netahome.dockcard.media;

import android.os.SystemClock;
import com.hozonauto.netahome.dockcard.media.sources.SelectionGuard;
import com.hozonauto.netahome.dockcard.media.sources.SourceCatalog;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;
import java.lang.ref.WeakReference;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;

/** Local diagnostic correlation only. Never accepts content, tokens, paths or exception messages. */
public final class OfflineMusicDiagnostics {
    public static final int SELECT=18, AVAILABILITY=19, BROWSER_CONNECT=20, BROWSER_CLOSE=21,
            CALLBACK_DROP=22, CLEAR=23, CAPABILITY=24, METADATA=25, PLAYBACK=26, PACKAGE_CHANGE=27,
            SESSION_COMPAT=28, EXTERNAL_METADATA=29, EXTERNAL_PLAYBACK=30;
    public static final int OBSERVED=0, OK=1, TIMEOUT=2, PERMISSION=3, IDENTITY=4,
            SIGNER=5, SERVICE=6, REFUSED=7, SUSPENDED=8, DESTROYED=9, STALE=10,
            UNAVAILABLE=11, DISABLED=12, LAUNCH=13, NO_LYRICS=14, FAILED=15, CANCELLED=16,
            METADATA_CHANGED=17, METADATA_MISSING=18, PLAYBACK_MISSING=19, CANDIDATE_MISMATCH=20,
            CANDIDATE_AMBIGUOUS=21, NETWORK=22, QUEUE_BUSY=23, SESSION_AMBIGUOUS=24, SESSION_MISSING=25,
            GEOMETRY_WIDTH=26, GEOMETRY_HEIGHT=27, GEOMETRY_DISC=28, SEARCH_EMPTY=29,
            TITLE_MISMATCH=30, CANDIDATE_INVALID=31, ARTIST_MISMATCH=32, DURATION_MISMATCH=33;
    private static final String[] STAGES={"native_received","native_accepted","native_rejected",
            "provider_started","provider_ineligible","request_started","request_failed","request_matched",
            "document_accepted","document_rejected","host_present","host_no_document","host_geometry",
            "host_hidden","external_route","cache_hit","sample_rejected","view_draw",
            "selection","availability","browser_connect","browser_close","callback_drop","clear","capability","metadata","playback","package_change","session_compat","external_metadata","external_playback"};
    private static final String[] REASONS={"observed","ok","timeout","permission","identity","signer",
            "service","refused","suspended","destroyed","stale","unavailable","disabled","launch",
            "lyrics_unavailable","failed","cancelled","metadata_changed","metadata_missing","playback_missing",
            "candidate_mismatch","candidate_ambiguous","network","queue_busy","session_ambiguous","session_missing",
            "geometry_width","geometry_height","geometry_disc","search_empty","title_mismatch",
            "candidate_invalid","artist_mismatch","duration_mismatch"};
    private static final String[] FIXED_KEYS={"unknown","oem:bluetooth","oem:usb","oem:fm","oem:mini",
            "oem:qq","oem:ximalaya","oem:vohico","oem:netease","oem:bilibili","oem:yunting",
            "app:com.luna.music.car","app:com.fenghuolun.audio.player"};
    // OEM transport identity is its fixed source key; do not guess its implementation package.
    private static final String[] FIXED_PACKAGES={"none","none","none","none","none","none","none","none",
            "none","none","none","com.luna.music.car","com.fenghuolun.audio.player"};
    private static final int DYNAMIC_LIMIT=64;
    private static final String[] KEYS=java.util.Arrays.copyOf(FIXED_KEYS,FIXED_KEYS.length+DYNAMIC_LIMIT);
    private static final String[] PACKAGES=java.util.Arrays.copyOf(FIXED_PACKAGES,KEYS.length);
    private static int registered=FIXED_KEYS.length;
    private static long sourceOverflow;
    private static final long[][][] COUNTS=new long[KEYS.length][STAGES.length][REASONS.length], LAST=new long[KEYS.length][STAGES.length][REASONS.length];
    private static final Trace[][][] LAST_TRACE=new Trace[KEYS.length][STAGES.length][REASONS.length];
    private static final Trace[] TRACKS=new Trace[16];
    private static final WeakReference<?>[] OWNERS=new WeakReference<?>[16];
    private static int nextOwner;
    private static final AtomicLong IDS=new AtomicLong(), DROPPED=new AtomicLong();
    private static final String PROCESS=android.os.Process.myPid()+"-"+SystemClock.elapsedRealtimeNanos();
    private OfflineMusicDiagnostics() { }
    public static final class Trace {
        final int slot;
        final long selection, connection, flow, request;
        private Trace(int slot,long selection,long connection,long flow,long request) {
            this.slot=slot; this.selection=selection; this.connection=connection; this.flow=flow; this.request=request;
        }
    }
    private static synchronized int slot(int id) {
        if(id>=1 && id<=10) return id;
        if(id==-1001) return 11;
        if(id==-1002) return 12;
        SourceCatalog.Entry entry=SourceCatalog.byUi(id);
        if(entry==null || !entry.external()) return 0;
        String pkg=entry.packageName;
        // Names come only from the current user's registered PackageManager catalog.
        // Keep source keys stable across launches, without accepting arbitrary log text.
        if(pkg==null || pkg.length()>255 || !pkg.matches("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*)+")) return 0;
        for(int i=FIXED_KEYS.length;i<registered;i++) if(pkg.equals(PACKAGES[i])) return i;
        if(registered==KEYS.length) { if(sourceOverflow<Long.MAX_VALUE) sourceOverflow++; return 0; }
        int next=registered++;PACKAGES[next]=pkg;KEYS[next]="app:"+pkg;return next;
    }
    public static Trace capture(SelectionGuard.Stamp stamp) {
        try { return new Trace(slot(stamp.uiId),stamp.selectionEpoch,stamp.connectionEpoch,0,0); }
        catch (Throwable ignored) { return null; }
    }
    public static Trace source(int id) {
        try { SelectionGuard.Stamp s=SelectionGuard.current(); return new Trace(slot(id),s.selectionEpoch,s.connectionEpoch,0,0); }
        catch(Throwable ignored) { return null; }
    }
    public static Trace current() { try { return capture(SelectionGuard.current()); } catch (Throwable ignored) { return null; } }
    public static synchronized Trace track(LyricProtocol.Track track) {
        try {
            if (track==null) return current();
            for(int i=0;i<16;i++) if(OWNERS[i]!=null && OWNERS[i].get()==track) return TRACKS[i];
            SelectionGuard.Stamp stamp=SelectionGuard.current();
            Trace trace=new Trace(slot(track.source),stamp.selectionEpoch,stamp.connectionEpoch,IDS.incrementAndGet(),0);
            int index=nextOwner++ & 15; OWNERS[index]=new WeakReference<LyricProtocol.Track>(track); TRACKS[index]=trace;
            return trace;
        } catch (Throwable ignored) { return null; }
    }
    public static synchronized Trace request(LyricProtocol.Track track) {
        try {
            Trace before=track(track); if(before==null) return null;
            Trace trace=new Trace(before.slot,before.selection,before.connection,before.flow,IDS.incrementAndGet());
            for(int i=0;i<16;i++) if(OWNERS[i]!=null && OWNERS[i].get()==track) TRACKS[i]=trace;
            return trace;
        } catch (Throwable ignored) { return null; }
    }
    private static final class Writer {
        static final ThreadPoolExecutor QUEUE=new ThreadPoolExecutor(1,1,30L,TimeUnit.SECONDS,
                new ArrayBlockingQueue<Runnable>(128),new ThreadFactory() {
                    public Thread newThread(Runnable work) { Thread t=new Thread(work,"MusicDiagnostics"); t.setDaemon(true); return t; }
                },new ThreadPoolExecutor.AbortPolicy());
        static { QUEUE.allowCoreThreadTimeOut(true); }
    }
    public static void record(int stage,int reason,Trace trace) {
        try { enqueue(stage,reason,trace); } catch (Throwable ignored) { DROPPED.incrementAndGet(); }
    }
    private static synchronized void enqueue(final int stage,final int reason,Trace trace) {
        if(stage<0 || stage>=STAGES.length || reason<0 || reason>=REASONS.length) return;
        final Trace captured=trace==null ? current() : trace; if(captured==null) return;
        final long mono=SystemClock.elapsedRealtime(), wall=System.currentTimeMillis();
        long n=COUNTS[captured.slot][stage][reason];
        final long count=n==Long.MAX_VALUE ? n : n+1; COUNTS[captured.slot][stage][reason]=count;
        long last=LAST[captured.slot][stage][reason];
        long interval=(stage<=2 || (stage>=10 && stage<=17)) ? 5000L : 250L;
        Trace previous=LAST_TRACE[captured.slot][stage][reason];
        boolean same=previous!=null && previous.selection==captured.selection && previous.connection==captured.connection
                && previous.flow==captured.flow && previous.request==captured.request;
        if(same && last!=0 && mono-last<interval) return;
        LAST_TRACE[captured.slot][stage][reason]=captured;
        LAST[captured.slot][stage][reason]=mono;
        final long dropped=DROPPED.get();
        final long overflow=sourceOverflow;
        // No caller thread touches the filesystem or the synchronous RoadTestLog monitor.
        Writer.QUEUE.execute(new Runnable() { public void run() {
            try {
                long[] io=RoadTestLog.ssDiagnosticCounters();
                RoadTestLog.ssLog("music_diag","v=2 process="+PROCESS+" source="+KEYS[captured.slot]
                        +" package="+PACKAGES[captured.slot]+" selection="+captured.selection+" connection="+captured.connection
                        +" flow="+captured.flow+" request="+captured.request+" wall_ms="+wall+" mono_ms="+mono
                        +" io_failures_before="+io[0]+" lock_contentions_before="+io[1]+" rotations_before="+io[2]
                        +" stage="+STAGES[stage]+" reason="+REASONS[reason]+" count="+count+" queue_dropped="+dropped
                        +" source_overflow="+overflow);
            } catch(Throwable ignored) { DROPPED.incrementAndGet(); }
        }});
    }
}
