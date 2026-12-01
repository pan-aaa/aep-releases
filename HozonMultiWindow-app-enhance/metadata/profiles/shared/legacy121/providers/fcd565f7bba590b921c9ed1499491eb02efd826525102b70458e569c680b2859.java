package com.hozonauto.sr.util;

import android.os.SystemClock;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;

/** Keeps the existing SR worker timing around the original executor task. */
public final class SrWorkerTiming {
    private SrWorkerTiming() {}

    public static Runnable wrap(final Runnable original, final long callbackNs) {
        final long preparedNs = callbackNs == 0 ? 0 : SystemClock.elapsedRealtimeNanos();
        return new Runnable() {
            @Override public void run() {
                long owner = RoadTestLog.ssPerfWorker(callbackNs, preparedNs);
                boolean returned = false;
                try {
                    original.run();
                    returned = true;
                } finally {
                    RoadTestLog.ssPerfWorkerEnd(owner, returned);
                }
            }
        };
    }
}
