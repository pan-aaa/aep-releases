package com.hozonauto.netahome.dockcard.media;

import android.os.Binder;
import android.os.SystemClock;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;
import com.hozonauto.netahome.dockcard.media.sources.SelectionGuard;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.locks.ReentrantLock;

/** Numeric observations only. Current selection and Binder UID never prove a lyric producer. */
final class AnonymousOemDiagnostics {
    private static final ReentrantLock LOCK = new ReentrantLock();
    private static final AtomicLong BUSY = new AtomicLong();
    private static final long[] COUNTS = new long[6], LAST = new long[6], OMITTED = new long[6];
    private AnonymousOemDiagnostics() { }

    // phase: 1 native receipt, 2 progress enqueue, 3 progress clock apply,
    // 4 explicit seek, 5 native window accepted. At most one row/phase/second.
    static void record(int phase, long ingress, LyricProtocol.Track track, int rowIndex,
                       long rawMs, long expectedMs, long receiptMs, boolean clearsWindow) {
        try {
            if (phase < 1 || phase > 5) return;
            long now = SystemClock.elapsedRealtime();
            if (!LOCK.tryLock()) { BUSY.incrementAndGet(); return; }
            String row;
            try {
                long count = ++COUNTS[phase];
                if (count > 1 && now >= LAST[phase] && now - LAST[phase] < 1000L) {
                    OMITTED[phase]++; return;
                }
                LAST[phase] = now;
                SelectionGuard.Stamp selected = SelectionGuard.current();
                // Only primitive fields cross this boundary. No text, hashes of
                // text, package strings, track IDs, lists or host references.
                row = "v=1 phase=" + phase + " producer=-1 pid=" + android.os.Process.myPid()
                        + " caller_uid=" + Binder.getCallingUid()
                        + " binder_remote=" + (Binder.getCallingPid() != android.os.Process.myPid() ? 1 : 0)
                        + " selected_ui=" + selected.uiId + " selection=" + selected.selectionEpoch
                        + " connection=" + selected.connectionEpoch + " ingress=" + ingress
                        + " track_ui=" + (track == null ? 0 : track.source)
                        + " track_generation=" + (track == null ? -1 : track.generation)
                        + " duration_ms=" + (track == null ? -1 : track.durationMs)
                        + " row_index=" + rowIndex + " raw_ms=" + rawMs + " expected_ms=" + expectedMs
                        + " receipt_ms=" + receiptMs + " mono_ms=" + now
                        + " wall_ms=" + System.currentTimeMillis() + " clears_window=" + (clearsWindow ? 1 : 0)
                        + " phase_count=" + count + " phase_omitted=" + OMITTED[phase]
                        + " lock_busy=" + BUSY.get();
            } finally { LOCK.unlock(); }
            RoadTestLog.ssLog("music_anon_clock", row);
        } catch (Throwable ignored) {
            // Optional diagnostic failure must not change OEM delivery or clocks.
        }
    }
}
