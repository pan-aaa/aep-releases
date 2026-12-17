package com.hozonauto.multiwindow.fresh;

import android.os.SystemClock;
import android.content.Context;
import android.content.SharedPreferences;

public final class RibbonDisplay {
    private static int pilot = -1, nnp = -1, last = -1;
    private static long requestedAt;
    static final int NNP = 1, HOLD = 2, LCC = 4, SAMPLE = 8;
    private static final int DEFAULTS = NNP | (Diagnostic.TEST_BUILD ? SAMPLE : 0);
    private static boolean projectedActive;
    private static final String SAMPLE_KEY = "enabled_intent";
    private static volatile int flags = NNP;
    private static volatile boolean conflict, saveFailed;
    private static long previewWindow;
    private static SharedPreferences settings;
    private static int waitingOptions;
    private static boolean saving;
    private static long sampledAt;
    private static volatile float[] preview;
    private static long observationGeneration, pilotTime, nnpTime, savedAt;
    private static String preferenceSource = "not_loaded", saveResult = "unknown";

    private RibbonDisplay() {}

    public static synchronized void pilot(int value) {
        pilotTime = SystemClock.elapsedRealtime();
        if (pilot != value) { pilot = value; requestedAt = 0; }
    }

    public static synchronized void nnp(int value) {
        nnpTime = SystemClock.elapsedRealtime();
        if (nnp != value) { nnp = value; requestedAt = 0; }
    }

    static synchronized void load(Context context) {
        if (settings != null) return;
        SharedPreferences storage = context.getSharedPreferences("fresh_sr_display_v1", Context.MODE_PRIVATE);
        int restored = storage.getInt("options", DEFAULTS) & (NNP | HOLD | LCC);
        boolean sample = false;
        boolean migrate = !storage.contains(SAMPLE_KEY);
        preferenceSource = migrate ? "default_or_legacy" : "enabled_intent";
        try {
            if (!migrate) sample = storage.getBoolean(SAMPLE_KEY, false);
            else {
                boolean test = storage.contains("sample_test"), release = storage.contains("sample_release");
                sample = test ? storage.getBoolean("sample_test", false)
                        : storage.getBoolean("sample_release", Diagnostic.TEST_BUILD);
                conflict = test && release && storage.getBoolean("sample_release", false) != sample;
            }
        } catch (ClassCastException corrupt) { conflict = true; }
        flags = restored | (sample && !conflict ? SAMPLE : 0);
        observationGeneration++;
        settings = storage;
        requestedAt = 0;
        if (migrate && !conflict) save(SAMPLE);
        DriveGear.configure(context, enabled(SAMPLE));
    }

    static String collectionLabel() {
        return "D 挡环境采集 · " + (conflict ? "旧设置冲突，已暂停" : saveFailed ? "保存失败"
                : !enabled(SAMPLE) ? "已关闭" : DriveGear.status());
    }

    static synchronized int[] signals() { return new int[] {pilot, nnp, flags}; }
    static synchronized long observationGeneration() { return observationGeneration; }
    static synchronized org.json.JSONObject observation() throws Exception {
        return new org.json.JSONObject().put("pilot_raw", pilot).put("nnp_raw", nnp)
                .put("pilot_source", "DrivingStatusHelper.updatePilotState").put("nnp_source", "DrivingStatusHelper.updateNnpState_or_project")
                .put("pilot_event_ms", pilotTime).put("nnp_event_ms", nnpTime).put("state_ttl", "event_driven_no_poll_ttl")
                .put("options", flags).put("enabled", enabled(SAMPLE)).put("preference_source", preferenceSource)
                .put("save_result", saveResult).put("saved_ms", savedAt).put("conflict", conflict)
                .put("page_visibility", "unknown").put("normalized_pilot", "unknown").put("normalized_nnp", "unknown");
    }

    static boolean enabled(int option) { return (flags & option) != 0; }
    static int options() { return flags; }

    static synchronized int toggle(Context context, int option) {
        load(context);
        int next = flags ^ option;
        save(option);
        flags = next;
        requestedAt = 0;
        if (option == SAMPLE) {
            observationGeneration++;
            conflict = false;
            preview = null;
            sampledAt = 0;
            DriveGear.configure(context, enabled(SAMPLE));
        }
        return next;
    }

    private static void save(int option) {
        if (!saving) {
            new Thread(new Runnable() { public void run() { persist(); } }, "FreshRibbonSave").start();
            saving = true;
        }
        waitingOptions |= option;
    }

    private static void persist() {
        while (true) {
            final int changed, value;
            synchronized (RibbonDisplay.class) {
                if (waitingOptions == 0) { saving = false; return; }
                changed = waitingOptions;
                waitingOptions = 0;
                value = flags;
            }
            boolean saved = false;
            try {
                SharedPreferences.Editor edit = settings.edit();
                if ((changed & SAMPLE) != 0) edit.putBoolean(SAMPLE_KEY, (value & SAMPLE) != 0);
                if ((changed & ~SAMPLE) != 0) edit.putInt("options", value & ~SAMPLE);
                saved = edit.commit() && ((changed & ~SAMPLE) == 0 || settings.getInt("options", NNP) == (value & ~SAMPLE))
                        && ((changed & SAMPLE) == 0 || settings.getBoolean(SAMPLE_KEY, (value & SAMPLE) == 0) == ((value & SAMPLE) != 0));
            } catch (RuntimeException ignored) { }
            if ((changed & SAMPLE) != 0) saveFailed = !saved;
            synchronized (RibbonDisplay.class) {
                saveResult = saved ? "saved" : "failed";
                savedAt = SystemClock.elapsedRealtime();
            }
            Diagnostic.option(changed, value, saved ? Diagnostic.Result.saved : Diagnostic.Result.failed);
        }
    }

    public static synchronized boolean generate() {
        return enabled(NNP) && (nnp == 2 || nnp == 4 && enabled(HOLD))
                || enabled(LCC) && (pilot == 2 || pilot == 3 && enabled(HOLD));
    }

    public static synchronized String project(int property, String original) {
        if (property != 0x21400844) return original;
        try { nnp(Integer.parseInt(original)); }
        catch (NumberFormatException invalid) { return original; }
        projectedActive = generate();
        return projectedActive ? "2" : original;
    }

    public static synchronized int pending() {
        if (pilot < 0 && nnp < 0) return -1;
        boolean active = generate();
        if (!active && !projectedActive) return -1;
        int value = active ? 2 : Math.max(0, nnp);
        long now = SystemClock.elapsedRealtime();
        if (active && value == last && requestedAt != 0 && now - requestedAt < 1000) return -1;
        projectedActive = active;
        last = value;
        requestedAt = now;
        return value;
    }

    public static void submitted(int value) {
        int rawPilot, rawNnp;
        synchronized (RibbonDisplay.class) { rawPilot = pilot; rawNnp = nnp; }
        Diagnostic.ribbonDisplay(rawPilot, rawNnp, value);
    }

    public static void sample(float[] offsets, float[] slopes, float[] curves, float[] rates, byte[] states) {
        long window = DriveGear.window();
        if (window == 0 || !DriveObservation.active()) return;
        long now = SystemClock.elapsedRealtime();
        int options, rawPilot, rawNnp;
        synchronized (RibbonDisplay.class) {
            if (!enabled(SAMPLE) || DriveGear.window() != window) return;
            sampledAt = now;
            options = flags; rawPilot = pilot; rawNnp = nnp;
        }
        int count = offsets == null || slopes == null || curves == null || rates == null || states == null ? -1
                : Math.min(states.length, Math.min(Math.min(offsets.length, slopes.length), Math.min(curves.length, rates.length)));
        int best = -1, valid = 0, nonzero = 0;
        boolean truncated = count >= 0 && (count > 64 || count != states.length || count != offsets.length
                || count != slopes.length || count != curves.length || count != rates.length);
        for (int index = 0; index < count && index < 64; index++) {
            if (states[index] != 1 || !Float.isFinite(offsets[index]) || Math.abs(offsets[index]) > 4 || !Float.isFinite(slopes[index])
                    || !Float.isFinite(curves[index]) || !Float.isFinite(rates[index])) continue;
            valid++;
            if (offsets[index] == 0 && slopes[index] == 0 && curves[index] == 0 && rates[index] == 0) continue;
            nonzero++;
            if (best < 0 || Math.abs(offsets[index]) < Math.abs(offsets[best])) best = index;
        }
        float[] lane = best < 0 ? null : new float[] { offsets[best], slopes[best], curves[best], rates[best] };
        synchronized (RibbonDisplay.class) {
            if (!enabled(SAMPLE) || sampledAt != now || DriveGear.window() != window) return;
            previewWindow = window;
            preview = nonzero == 0 ? null : lane;
        }
        Diagnostic.environment(new int[] { options, rawPilot, rawNnp, count, valid, best, truncated ? 1 : 0,
                lane == null ? 0 : Math.round(lane[0] * 100), lane == null ? 0 : Math.round(lane[1] * 10000),
                lane == null ? 0 : Math.round(lane[2] * 1000000), lane == null ? 0 : Math.round(lane[3] * 100000000), nonzero });
    }

    static synchronized float[] recentLane() {
        return enabled(SAMPLE) && previewWindow != 0 && previewWindow == DriveGear.window()
                && SystemClock.elapsedRealtime() - sampledAt < 5000 ? preview : null;
    }
}
