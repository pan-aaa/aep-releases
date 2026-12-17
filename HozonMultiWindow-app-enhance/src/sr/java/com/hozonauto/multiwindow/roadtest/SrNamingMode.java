package com.hozonauto.multiwindow.roadtest;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import com.hozonauto.adas.view.AdasNnpView;

public final class SrNamingMode {
    private static final String OPTION = "lcc_nnp_label";
    private static SharedPreferences preferences;
    private static int pilotMode, nnpMode;
    private static boolean enabled;
    private static long request, submitted;
    private static int prior = -1;
    private static final java.util.concurrent.Executor WRITER = java.util.concurrent.Executors.newSingleThreadExecutor();

    public static void init(Context context) {
        if (preferences != null) return;
        preferences = context.getSharedPreferences("roadtest_sp", Context.MODE_PRIVATE);
        try {
            enabled = preferences.getBoolean(OPTION, false);
            int legacy = valid(preferences.getInt("naming_mode", 0), 4);
            pilotMode = valid(preferences.getInt("naming_mode_pilot", legacy), enabled ? 5 : 4);
            nnpMode = valid(preferences.getInt("naming_mode_nnp", legacy), 4);
        } catch (ClassCastException invalid) {
            enabled = false;
            pilotMode = nnpMode = 0;
            RoadTestLog.ssLog("naming", "reason=invalid_preference result=reset");
        }
        persist("init");
    }

    private static int valid(int mode, int count) { return mode >= 0 && mode < count ? mode : 0; }
    public static boolean enabled() { return enabled; }
    public static int current() {
        int mode = AdasNnpView.ssIsPilotBranch() ? pilotMode : nnpMode;
        RoadTestReceiver.sNamingMode = mode;
        return mode;
    }
    public static int count() { return enabled && AdasNnpView.ssIsPilotBranch() ? 5 : 4; }

    public static void next(Context context) {
        if (preferences == null) init(context);
        save(context, (current() + 1) % count());
        AdasNnpView.ssRefresh();
        RoadTestLog.ssLogNaming(current());
    }

    public static void save(Context context, int mode) {
        if (preferences == null) init(context);
        boolean pilot = AdasNnpView.ssIsPilotBranch();
        if (pilot) pilotMode = valid(mode, enabled ? 5 : 4);
        else nnpMode = valid(mode, 4);
        persist("selection pilot=" + pilot);
    }

    public static void setEnabled(Context context, boolean value) {
        if (preferences == null) init(context);
        enabled = value;
        if (!value) pilotMode = valid(pilotMode, 4);
        persist("option");
        AdasNnpView.ssRefresh();
    }

    private static void persist(String reason) {
        long id = request = Math.max(request + 1, android.os.SystemClock.elapsedRealtime());
        int mode = current(), lcc = pilotMode, nnp = nnpMode;
        boolean option = enabled;
        RoadTestLog.ssLog("naming", "request=" + id + " reason=" + reason + " enabled=" + option
                + " lcc=" + lcc + " nnp=" + nnp + " mode=" + mode + " pilot=" + AdasNnpView.ssIsPilotBranch());
        WRITER.execute(() -> {
            boolean saved;
            try {
                saved = preferences.edit().putBoolean(OPTION, option).putInt("naming_mode_pilot", lcc)
                        .putInt("naming_mode_nnp", nnp).commit();
            } catch (RuntimeException failure) { saved = false; }
            RoadTestLog.ssLog("naming", "request=" + id + " saved=" + saved);
        });
    }

    public static String name(int mode) {
        boolean pilot = AdasNnpView.ssIsPilotBranch();
        String[] names = {pilot ? "LCC" : "NNP", "NCA", "NOA", "MMP", "NNP"};
        int index = valid(mode, pilot && enabled ? 5 : 4);
        return index == 0 ? names[0] : names[0] + " · " + names[index] + "（仅换标）";
    }

    public static void display(ImageView icon, Drawable drawable) {
        boolean pilot = AdasNnpView.ssIsPilotBranch();
        int mode = current();
        boolean badge = enabled && pilot && mode == 4 && drawable != null;
        icon.setImageDrawable(drawable);
        int selection = mode + (pilot ? 8 : 0);
        if (prior != selection || submitted != request) {
            prior = selection;
            submitted = request;
            RoadTestLog.ssLog("naming", "request=" + request + " phase=resource_submit pilot=" + pilot + " mode=" + mode
                    + " lcc=" + badge + " resource=" + (badge ? "normal_nnp" : "host")
                    + " visible=" + icon.isShown() + " pixel_observed=false");
        }
    }

}
