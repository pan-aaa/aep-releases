package com.hozonauto.multiwindow.roadtest;

/** Existing SR diagnostic control/call boundary; transport is system logcat only. */
public final class SrLogStore {
    private SrLogStore() { }
    public static void append(String message) {
        try {
            if (!RoadTestReceiver.sSrFileLogOn || message == null) return;
            RoadTestLog.ssLog("SR", message);
        } catch (Throwable ignored) { /* Diagnostics cannot alter original SR execution. */ }
    }
}
