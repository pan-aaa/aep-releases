package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.widget.TextView;
import android.widget.ImageView;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import static com.hozonauto.multiwindow.fresh.Diagnostic.*;

/** Display naming only: never writes vehicle state, icon dispatch, or media commands. */
public final class SrNaming {
    public enum Branch { UNKNOWN, PILOT, NNP }
    private static final String[] PILOT = { "LCC", "NCA", "NOA", "MMP" };
    private static final String[] NNP = { "NNP", "NCA", "NOA", "MMP" };
    private static final String[] KEYS = { "pilot_slot", "nnp_slot" };
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ArrayList<WeakReference<TextView>> LABELS = new ArrayList<>();
    private static final ArrayList<WeakReference<ImageView>> INDICATORS = new ArrayList<>();
    private static final int[] slots = new int[2];
    private static Branch effective = Branch.PILOT;
    private static Branch observed = Branch.UNKNOWN;
    private static SharedPreferences preferences;
    private static boolean initialized;
    private static boolean startupRecorded;
    private static boolean renderPending;
    private static boolean persistenceRunning;
    private static final boolean[] pendingWrites = new boolean[2];
    private static final long[] writeVersions = new long[2];

    private SrNaming() {}

    private static int index() { return effective == Branch.NNP ? 1 : 0; }
    private static String name() { return (index() == 1 ? NNP : PILOT)[slots[index()]]; }

    private static synchronized void log(Event event, Result result, Reason reason, int before, int after) {
        record(Module.sr_naming, Feature.naming, event, result, reason, Source.sr,
                observed.ordinal() - 1, effective.ordinal() - 1, before, after, 0);
    }

    private static synchronized void startup() {
        if (startupRecorded) return;
        startupRecorded = true;
        log(Event.startup, Result.observed, Reason.process_default, -1, 0);
    }

    private static synchronized void initialize(Context context) {
        if (initialized) return;
        initialized = true;
        // A new process starts PILOT, regardless of the previous process' branch.
        // Do not reset a signal that arrived before the card was inflated.
        startup();
        try {
            preferences = context.getApplicationContext().getSharedPreferences("fresh_sr_naming_v1", 0);
            for (int branch = 0; branch < 2; branch++) {
                Reason reason = Reason.no_saved_value;
                int slot = 0;
                if (preferences.contains(KEYS[branch])) {
                    try {
                        slot = preferences.getInt(KEYS[branch], -1);
                        if (slot < 0 || slot > 3) { slot = 0; reason = Reason.invalid_saved_value; }
                        else reason = Reason.none;
                    } catch (ClassCastException invalid) { reason = Reason.invalid_saved_value; }
                }
                slots[branch] = slot;
                record(Module.sr_naming, Feature.naming, Event.preference_read, Result.observed,
                        reason, Source.sr, observed.ordinal() - 1, effective.ordinal() - 1, -1, slot, 0, branch);
            }
        } catch (RuntimeException failed) {
            preferences = null;
            log(Event.preference_read, Result.failed, Reason.storage_failure, -1, slots[index()]);
        }
    }

    /** Explicit event seam. UNKNOWN never changes the confirmed branch or either slot. */
    public static synchronized void observe(final Branch branch) {
        startup();
        Branch next = branch == null ? Branch.UNKNOWN : branch;
        if (next == observed) return; // State changes, never a per-frame stream.
        observed = next;
        log(Event.branch_input, next == Branch.UNKNOWN ? Result.unknown : Result.observed,
                next == Branch.NNP ? Reason.explicit_nnp : next == Branch.PILOT
                        ? Reason.explicit_pilot : Reason.ambiguous_input, slots[index()], slots[index()]);
        if (next != Branch.UNKNOWN && next != effective) {
            int previous = slots[index()];
            effective = next;
            log(Event.branch_change, Result.observed, Reason.none, previous, slots[index()]);
            render();
        }
    }

    /** Raw producer values, before OEM normalization can reuse a stale value on invalid input. */
    public static void onNnpRaw(int raw) {
        // Proven by DrivingStatusHelper + AdasNnpView: active/suspend, explicit Pilot path.
        // Standby (1), off (0/6), and other values are deliberately ambiguous.
        observe(raw == 2 || raw == 3 || raw == 4 ? Branch.NNP
                : raw == 5 ? Branch.PILOT : Branch.UNKNOWN);
    }

    /** Preserve the OEM wheel/status art and its colour; replace only its baked-in caption. */
    public static synchronized void applyIndicator(ImageView view, Drawable original) {
        initialize(view.getContext());
        if (!(original instanceof BitmapDrawable)) {
            view.setImageDrawable(original);
            log(Event.indicator_bind, Result.unknown, Reason.component_unavailable, -1, slots[index()]);
            return;
        }
        NameDrawable drawable = new NameDrawable((BitmapDrawable) original);
        Iterator<WeakReference<ImageView>> iterator = INDICATORS.iterator();
        while (iterator.hasNext()) {
            ImageView current = iterator.next().get();
            if (current == null || current == view) iterator.remove();
        }
        INDICATORS.add(new WeakReference<>(view));
        view.setImageDrawable(drawable);
        log(Event.indicator_bind, Result.observed, Reason.none, -1, slots[index()]);
    }

    private static final class NameDrawable extends Drawable {
        private final BitmapDrawable original;
        private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
        private String caption;
        NameDrawable(BitmapDrawable original) {
            this.original = original;
            this.caption = name();
            text.setTextAlign(Paint.Align.CENTER);
            text.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            Bitmap bitmap = original.getBitmap();
            // The OEM state PNGs have a transparent background and a caption in this strip.
            int colour = 0xff888888;
            int alpha = 0;
            for (int y = bitmap.getHeight() * 3 / 4; y < bitmap.getHeight(); y++) {
                for (int x = 0; x < bitmap.getWidth(); x++) {
                    int pixel = bitmap.getPixel(x, y);
                    if ((pixel >>> 24) > alpha) { colour = pixel; alpha = pixel >>> 24; }
                }
            }
            text.setColor(colour);
        }
        @Override public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            int checkpoint = canvas.save();
            canvas.clipRect(bounds.left, bounds.top, bounds.right, bounds.top + bounds.height() * 0.75f);
            original.setBounds(bounds);
            original.draw(canvas);
            canvas.restoreToCount(checkpoint);
            text.setTextSize(bounds.height() * 0.20f);
            canvas.drawText(caption, bounds.exactCenterX(), bounds.top + bounds.height() * 0.96f, text);
        }
        @Override public int getIntrinsicWidth() { return original.getIntrinsicWidth(); }
        @Override public int getIntrinsicHeight() { return original.getIntrinsicHeight(); }
        @Override public void setAlpha(int alpha) { original.setAlpha(alpha); text.setAlpha(alpha); invalidateSelf(); }
        @Override public void setColorFilter(ColorFilter filter) { original.setColorFilter(filter); text.setColorFilter(filter); invalidateSelf(); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /** Inflated inside the fault card; parent visibility controls the button, never driving state. */
    public static final class NamingButton extends TextView implements View.OnClickListener {
        private boolean visibilityKnown;
        private boolean lastVisible;
        public NamingButton(Context context, android.util.AttributeSet attrs) {
            super(context, attrs);
            setGravity(Gravity.CENTER);
            setOnClickListener(this);
            setFocusable(true);
        }
        @Override protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            initialize(getContext());
            register(this);
            log(Event.card_attach, Result.observed, Reason.none, -1, slots[index()]);
            recordVisibility();
        }
        @Override protected void onDetachedFromWindow() {
            visibilityKnown = false;
            setPressed(false);
            unregister(this);
            log(Event.card_detach, Result.observed, Reason.none, slots[index()], -1);
            super.onDetachedFromWindow();
        }
        @Override protected void onWindowVisibilityChanged(int visibility) {
            super.onWindowVisibilityChanged(visibility);
            recordVisibility();
        }
        @Override protected void onVisibilityChanged(View changedView, int visibility) {
            super.onVisibilityChanged(changedView, visibility);
            recordVisibility();
        }
        private void recordVisibility() {
            synchronized (SrNaming.class) {
                if (!isAttachedToWindow()) return;
                boolean visible = isShown() && getWindowVisibility() == View.VISIBLE;
                if (visibilityKnown && visible == lastVisible) return;
                visibilityKnown = true;
                lastVisible = visible;
                log(Event.card_visible, visible ? Result.observed : Result.skipped,
                        visible ? Reason.none : Reason.not_visible, -1, slots[index()]);
            }
        }
        @Override public void onClick(View view) {
            synchronized (SrNaming.class) {
            if (!isAttachedToWindow() || !isShown()) {
                log(Event.click, Result.skipped, Reason.stale_card, -1, -1);
                return;
            }
            int branch = index();
            int before = slots[branch];
            slots[branch] = (before + 1) % 4;
            log(Event.click, Result.observed, Reason.none, before, slots[branch]);
            render();
            queueWrite(branch, before);
            }
        }
    }

    private static void writeLog(Result result, Reason reason, int branch, int before, int after) {
        record(Module.sr_naming, Feature.naming, Event.preference_write, result, reason, Source.sr,
                observed.ordinal() - 1, effective.ordinal() - 1, before, after, 0, branch);
    }

    /** At most one worker and two coalesced pending slots. Never commit under the state/UI lock. */
    private static void queueWrite(int branch, int before) {
        writeLog(Result.requested, Reason.none, branch, before, slots[branch]);
        if (pendingWrites[branch])
            writeLog(Result.skipped, Reason.superseded, branch, -1, slots[branch]);
        pendingWrites[branch] = true;
        writeVersions[branch]++;
        writeLog(Result.queued, Reason.none, branch, before, slots[branch]);
        if (persistenceRunning) return;
        persistenceRunning = true;
        try {
            new Thread(new Runnable() { public void run() { persist(); } }, "FreshSrSave").start();
        } catch (RuntimeException failed) {
            persistenceRunning = false;
            for (int i = 0; i < 2; i++) if (pendingWrites[i]) {
                pendingWrites[i] = false;
                writeLog(Result.failed, Reason.storage_failure, i, -1, slots[i]);
            }
        }
    }

    private static void persist() {
        while (true) {
            final int branch, slot;
            final long version;
            final SharedPreferences storage;
            synchronized (SrNaming.class) {
                branch = pendingWrites[0] ? 0 : pendingWrites[1] ? 1 : -1;
                if (branch < 0) { persistenceRunning = false; return; }
                pendingWrites[branch] = false;
                slot = slots[branch];
                version = writeVersions[branch];
                storage = preferences;
            }
            boolean saved = false;
            try {
                saved = storage != null && storage.edit().putInt(KEYS[branch], slot).commit();
                saved = saved && storage.getInt(KEYS[branch], -1) == slot;
            } catch (RuntimeException failed) { /* Retain visible choice; report actual failure. */ }
            synchronized (SrNaming.class) {
                if (!saved) writeLog(Result.failed, Reason.storage_failure, branch, -1, slot);
                if (version != writeVersions[branch])
                    writeLog(Result.skipped, Reason.superseded, branch, -1, slot);
                else if (saved) writeLog(Result.saved, Reason.none, branch, -1, slot);
            }
        }
    }

    private static synchronized void register(TextView label) {
        unregister(label);
        LABELS.add(new WeakReference<>(label));
        render();
    }

    private static synchronized void unregister(TextView label) {
        Iterator<WeakReference<TextView>> iterator = LABELS.iterator();
        while (iterator.hasNext()) {
            TextView current = iterator.next().get();
            if (current == null || current == label) iterator.remove();
        }
    }

    private static synchronized void render() {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            if (!renderPending) {
                renderPending = true;
                MAIN.post(new Runnable() { public void run() { render(); } });
            }
            return;
        }
        renderPending = false;
        Iterator<WeakReference<ImageView>> indicators = INDICATORS.iterator();
        while (indicators.hasNext()) {
            ImageView image = indicators.next().get();
            if (image == null) indicators.remove();
            else if (image.getDrawable() instanceof NameDrawable) {
                NameDrawable drawable = (NameDrawable) image.getDrawable();
                drawable.caption = name();
                drawable.invalidateSelf();
            }
        }
        Iterator<WeakReference<TextView>> iterator = LABELS.iterator();
        while (iterator.hasNext()) {
            TextView label = iterator.next().get();
            if (label == null) iterator.remove();
            else {
                label.setText("命名 · " + name());
                label.setContentDescription("智驾显示命名：" + name() + "，点击切换名称");
                label.setEnabled(true);
                label.setVisibility(View.VISIBLE);
            }
        }
    }
}
