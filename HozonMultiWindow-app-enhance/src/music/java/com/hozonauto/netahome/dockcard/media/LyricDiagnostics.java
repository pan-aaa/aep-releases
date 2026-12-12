package com.hozonauto.netahome.dockcard.media;

import android.os.SystemClock;
import android.util.Log;

/** Fixed counters only: no lyrics, metadata, identities, tokens or exception messages. */
public final class LyricDiagnostics {
    public static final int NATIVE_RECEIVED=0, NATIVE_ACCEPTED=1, NATIVE_REJECTED=2,
            PROVIDER_STARTED=3, PROVIDER_INELIGIBLE=4, REQUEST_STARTED=5,
            REQUEST_FAILED=6, REQUEST_MATCHED=7, DOCUMENT_ACCEPTED=8, DOCUMENT_REJECTED=9,
            HOST_PRESENT=10, HOST_NO_DOCUMENT=11, HOST_GEOMETRY=12, HOST_HIDDEN=13,
            EXTERNAL_ROUTE=14, CACHE_HIT=15, SAMPLE_REJECTED=16, VIEW_DRAW=17;
    private static final String[] NAMES={"native_received","native_accepted","native_rejected",
            "provider_started","provider_ineligible","request_started","request_failed","request_matched",
            "document_accepted","document_rejected","host_present","host_no_document","host_geometry",
            "host_hidden","external_route","cache_hit","sample_rejected","view_draw"};
    private static final int[] COUNTS=new int[NAMES.length];
    private static final long[] LAST=new long[NAMES.length];
    private LyricDiagnostics() { }
    /** At most one record per fixed event per five seconds; counters saturate. */
    public static void record(int event) { record(event, null); }
    public static void record(int event, OfflineMusicDiagnostics.Trace trace) {
        OfflineMusicDiagnostics.record(event, OfflineMusicDiagnostics.OBSERVED, trace);
        try { logcat(event); } catch (Throwable ignored) { }
    }
    private static synchronized void logcat(int event) {
        if (event<0 || event>=NAMES.length) return;
        if (COUNTS[event]<1000000) COUNTS[event]++;
        long now=SystemClock.elapsedRealtime();
        if (LAST[event]!=0 && now-LAST[event]<5000L) return;
        LAST[event]=now;
        try { com.hozonauto.multiwindow.roadtest.RoadTestLog.ssSystemLog(Log.INFO, "music", "McLyricFlow", "event="+NAMES[event]+" count="+COUNTS[event], null); } catch (Throwable ignored) { }
    }
}
