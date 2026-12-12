package com.hozonauto.multiwindow.fresh;

import android.os.SystemClock;

public final class RibbonDisplay {
    private static int pilot = -1, nnp = -1, last = -1;
    private static long requestedAt;

    private RibbonDisplay() {}

    public static synchronized void pilot(int value) {
        if (pilot != value) { pilot = value; requestedAt = 0; }
    }

    public static synchronized void nnp(int value) {
        if (nnp != value) { nnp = value; requestedAt = 0; }
    }

    private static int projected() { return pilot == 2 ? 2 : Math.max(0, nnp); }

    public static synchronized String project(int property, String original) {
        if (property != 0x21400844) return original;
        try { nnp(Integer.parseInt(original)); }
        catch (NumberFormatException invalid) { return original; }
        return pilot == 2 ? "2" : original;
    }

    public static synchronized int pending() {
        if (pilot < 0 && nnp < 0) return -1;
        int value = projected();
        long now = SystemClock.elapsedRealtime();
        if (value < 0 || value == last && requestedAt != 0 && now - requestedAt < 1000) return -1;
        last = value;
        requestedAt = now;
        return value;
    }

    public static synchronized void submitted(int value) {
        Diagnostic.ribbonDisplay(pilot, nnp, value);
    }
}
