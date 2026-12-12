package com.hozonauto.multiwindow.ui;

import android.app.Activity;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.widget.ImageView;
import java.lang.ref.WeakReference;

/** Updates the four existing shortcut icons without owning their state or click behavior. */
public final class ShortcutButtonIcons {
    // Slots follow the existing left-to-right order: ADAS, NNP option, naming, LCC option.
    private static final WeakReference<?>[] BUTTONS = new WeakReference<?>[4];
    private static WeakReference<Activity> owner = new WeakReference<Activity>(null);
    private static long lastFailureMs;

    private ShortcutButtonIcons() { }

    public static void bind(Activity activity, ImageView button, int slot) {
        if (!mainThread() || activity == null || button == null || !validSlot(slot)) return;
        if (owner.get() != activity) {
            clear();
            owner = new WeakReference<Activity>(activity);
        }
        BUTTONS[slot] = new WeakReference<ImageView>(button);
    }

    /** The existing host supplies its resource mapping after updating the shared option. */
    public static void setIcon(int slot, int resourceId) {
        if (!mainThread() || !validSlot(slot)) return;
        Activity activity = owner.get();
        if (activity == null || activity.isDestroyed()) { clear(); return; }
        WeakReference<?> reference = BUTTONS[slot];
        ImageView button = reference == null ? null : (ImageView) reference.get();
        if (button == null) return;
        try {
            button.setImageResource(resourceId);
        } catch (RuntimeException error) {
            long now = SystemClock.elapsedRealtime();
            if (now - lastFailureMs >= 5000L) {
                lastFailureMs = now;
                try { com.hozonauto.multiwindow.roadtest.RoadTestLog.ssSystemLog(Log.WARN, "sr", "ShortcutButtonIcons", "icon_update", error); } catch (Throwable ignored) { }
            }
        }
    }

    public static void release(Activity activity) {
        if (mainThread() && owner.get() == activity) clear();
    }

    private static void clear() {
        for (int i = 0; i < BUTTONS.length; i++) BUTTONS[i] = null;
        owner.clear();
    }

    private static boolean validSlot(int slot) { return slot >= 0 && slot < BUTTONS.length; }
    private static boolean mainThread() { return Looper.myLooper() == Looper.getMainLooper(); }
}
