package com.hozonauto.sr.util;

import android.graphics.Matrix;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Surface;
import android.view.SurfaceView;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;
import com.hozonauto.multiwindow.roadtest.TurnDiagnostics;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.util.Arrays;

/** Event-only passive UI geometry/cache samples. No RT event or pixel claims. */
public final class SrSurfacePositionDiagnostics {
    private static volatile Data state;
    private static final long MISSING = Long.MIN_VALUE;
    private SrSurfacePositionDiagnostics() { }

    private static boolean ui() { return Looper.myLooper() == Looper.getMainLooper(); }
    public static boolean isUiThread() {
        try { return ui(); } catch (Throwable ignored) { return false; }
    }
    private static Data data() {
        Data d = state;
        if (d == null) state = d = new Data(); // UI-only, inside guarded entry points.
        return d;
    }
    private static int plus(int n) { return n == Integer.MAX_VALUE ? n : n + 1; }

    public static void card(View owner, View scope, int stage, int page, int override,
                            int moving, int finished) {
        try {
            if (!ui() || stage < 1 || stage > 3) return;
            observe(owner, scope, stage, page, override, moving, finished, stage != 3);
        } catch (Throwable ignored) { failActive(); }
    }
    public static void show(Object owner, SurfaceView surface) {
        try { if (ui()) observe(owner, surface, 4, -1, -1, -1, -1, true); }
        catch (Throwable ignored) { failActive(); }
    }
    public static void animationEnd(Object owner, View scope) {
        try { if (ui()) observe(owner, scope, 5, -1, -1, -1, -1, true); }
        catch (Throwable ignored) { failActive(); }
    }
    public static void detach(Object owner) {
        try {
            if (!ui()) return;
            Data d = state;
            if (d != null && d.active != null && d.active.owner.get() == owner)
                finish(d, d.active, 3);
        } catch (Throwable ignored) { failActive(); }
    }
    private static void failActive() {
        // Never touch Views off the UI thread; fail closed on a UI capture exception.
        try {
            if (!ui()) return;
            Data d = state;
            if (d != null) {
                d.failures = plus(d.failures);
                if (d.active != null) finish(d, d.active, 4);
            }
        } catch (Throwable ignored) { }
    }

    private static SurfaceView find(View view, Data d, int depth) {
        if (view == null || depth > 8 || d.walk >= 64) { d.searchTruncated = true; return null; }
        d.walk++;
        if (view instanceof SurfaceView) return (SurfaceView) view;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0, n = group.getChildCount(); i < n && d.walk < 64; i++) {
                SurfaceView found = find(group.getChildAt(i), d, depth + 1);
                if (found != null) return found;
            }
            if (d.walk >= 64) d.searchTruncated = true;
        }
        return null;
    }

    private static void observe(Object owner, View scope, int stage, int page, int override,
                                int moving, int finished, boolean trigger) {
        Data d = state;
        if (!trigger && (d == null || d.active == null)) return;
        if (d == null) d = data();
        if (d.pending) { d.pendingDropped = plus(d.pendingDropped); return; }
        d.walk = 0; d.searchTruncated = false;
        SurfaceView surface = find(scope, d, 0);
        Window w = d.active;
        if (w != null) {
            if (w.target.get() != surface || surface == null) { w.coalesced = plus(w.coalesced); return; }
            if (trigger) {
                w.coalesced = plus(w.coalesced);
                if (!w.extraCaptured) { w.extraCaptured = true; sample(d, w, scope, stage, page, override, moving, finished); }
            } else if (!w.layoutCaptured) {
                w.layoutCaptured = true; sample(d, w, scope, stage, page, override, moving, finished);
            }
            return;
        }
        if (!trigger || owner == null) return;
        long token = TurnDiagnostics.srPositionBegin(owner);
        observeSurface(d, surface, stage, token);
        if (token == 0) return;
        d.rows = 0;
        w = new Window(owner, surface, scope, token);
        d.active = w;
        sample(d, w, scope, stage, page, override, moving, finished);
        if (surface == null || !surface.isAttachedToWindow()) { finish(d, w, 5); return; }
        ViewTreeObserver observer = surface.getViewTreeObserver();
        w.observer = new WeakReference<ViewTreeObserver>(observer);
        observer.addOnPreDrawListener(w);
        if (d.active != w) { observer.removeOnPreDrawListener(w); return; }
        surface.addOnAttachStateChangeListener(w);
        if (d.active != w) { surface.removeOnAttachStateChangeListener(w); return; }
        if (!d.handler.postDelayed(w, 1000L)) finish(d, w, 6);
    }

    private static void observeSurface(Data data, SurfaceView surface, int stage, long token) {
        try {
            long now = SystemClock.elapsedRealtime();
            if (data.surfacePending || now - data.lastSurfaceMs < 1500L) { data.skipped++; return; }
            data.lastSurfaceMs = now;
            SurfaceCheck check = new SurfaceCheck(data, surface, stage, token, ++data.requests);
            check.log("begin");
            if (surface == null || !surface.isAttachedToWindow()) { check.log("unavailable"); return; }
            data.surfacePending = true;
            if (!data.handler.postDelayed(check, 1200L)) {
                data.surfacePending = false;
                check.log("schedule_failed");
                return;
            }
            ViewTreeObserver observer = surface.getViewTreeObserver();
            check.observer = new WeakReference<ViewTreeObserver>(observer);
            observer.addOnPreDrawListener(check);
        } catch (Throwable ignored) { data.failures = plus(data.failures); }
    }

    private static final class SurfaceCheck implements Runnable, ViewTreeObserver.OnPreDrawListener {
        final Data data;
        final WeakReference<SurfaceView> target;
        final int stage;
        final long token, request;
        WeakReference<ViewTreeObserver> observer;
        int draws;
        boolean finished;

        SurfaceCheck(Data data, SurfaceView surface, int stage, long token, long request) {
            this.data = data;
            target = new WeakReference<SurfaceView>(surface);
            this.stage = stage;
            this.token = token;
            this.request = request;
        }

        public boolean onPreDraw() {
            if (!finished) draws = plus(draws);
            return true;
        }

        void log(String phase) {
            SurfaceView view = target.get();
            Surface surface = view == null ? null : view.getHolder().getSurface();
            Rect frame = view == null ? null : view.getHolder().getSurfaceFrame();
            Rect visible = new Rect();
            boolean shown = view != null && view.isShown() && view.getGlobalVisibleRect(visible);
            RoadTestLog.ssLog("sr_surface", "v=1 request=" + request + " token=" + token + " stage=" + stage
                    + " phase=" + phase + " present=" + (view != null) + " attached=" + (view != null && view.isAttachedToWindow())
                    + " shown=" + shown + " valid=" + (surface != null && surface.isValid())
                    + " frame_w=" + (frame == null ? -1 : frame.width()) + " frame_h=" + (frame == null ? -1 : frame.height())
                    + " visible_w=" + visible.width() + " visible_h=" + visible.height() + " predraw=" + draws
                    + " elapsed_ms=" + (SystemClock.elapsedRealtime() - data.lastSurfaceMs)
                    + " skipped=" + data.skipped + " errors=" + data.failures + " pixels=unknown");
        }

        public void run() {
            finished = true;
            data.surfacePending = false;
            try {
                ViewTreeObserver owner = observer == null ? null : observer.get();
                if (owner != null && owner.isAlive()) owner.removeOnPreDrawListener(this);
                else if (target.get() != null) target.get().getViewTreeObserver().removeOnPreDrawListener(this);
                log("end");
            } catch (Throwable ignored) { data.failures = plus(data.failures); }
            finally { target.clear(); }
        }
    }

    private static void sample(Data d, Window w, View scope, int stage, int page,
                               int override, int moving, int finished) {
        if (d.rows >= 7) return; // Keep a terminal slot.
        int at = d.rows++ * 128;
        Arrays.fill(d.values, at, at + 128, MISSING);
        long[] a = d.values;
        a[at] = SystemClock.elapsedRealtimeNanos(); a[at + 2] = stage;
        // Only Card stages read these operands. Signed page/override -1 is a value.
        if (stage >= 1 && stage <= 3) {
            a[at + 3] = page; a[at + 4] = override; a[at + 5] = moving;
            // The host supplies -1 only when no scroller was read; booleans are 0/1.
            if (finished == 0 || finished == 1) a[at + 6] = finished;
        }
        a[at + 56] = w.coalesced; a[at + 57] = d.failures;
        a[at + 125] = d.searchTruncated ? 1 : 0; a[at + 126] = 1;
        SurfaceView v = w.target.get();
        a[at + 7] = v == null ? 0 : 1;
        if (v != null) {
            a[at + 8] = v.getLeft(); a[at + 9] = v.getTop();
            a[at + 10] = v.getRight(); a[at + 11] = v.getBottom();
            v.getLocationInWindow(d.location); a[at + 12] = d.location[0]; a[at + 13] = d.location[1];
            v.getLocationOnScreen(d.location); a[at + 14] = d.location[0]; a[at + 15] = d.location[1];
            a[at + 16] = v.getWidth(); a[at + 17] = v.getHeight();
            a[at + 18] = v.getVisibility(); a[at + 19] = v.getWindowVisibility();
            a[at + 20] = v.isAttachedToWindow() ? 1 : 0;
            a[at + 21] = v.isLayoutRequested() ? 1 : 0;
            a[at + 22] = v.getClipToOutline() ? 1 : 0;
            boolean clip = v.getClipBounds(d.clip);
            a[at + 63] = clip ? 1 : 0;
            if (clip) rect(d.clip, a, at + 23);
            Surface s = v.getHolder().getSurface();
            a[at + 27] = s != null && s.isValid() ? 1 : 0;
            Rect frame = v.getHolder().getSurfaceFrame();
            if (frame != null) { a[at + 28] = frame.width(); a[at + 29] = frame.height(); }
            int dest = at + 30;
            for (int i = 0; i < d.fields.length; i++) {
                Object value = read(d, i, v);
                if (value instanceof Rect) rect((Rect) value, a, dest);
                else if (value instanceof Boolean) a[dest] = ((Boolean) value) ? 1 : 0;
                else if (value instanceof Integer) a[dest] = ((Integer) value).intValue();
                dest += i < 2 ? 4 : 1;
                a[at + 45 + i] = d.cap[i];
            }
            View cursor = v; int total = 0, kept = 0;
            while (cursor != null && total < 12) {
                if (kept < 3) { parent(cursor, d, a, at + 64 + kept * 20); kept++; }
                total++;
                ViewParent p = cursor.getParent(); cursor = p instanceof View ? (View) p : null;
            }
            a[at + 54] = total; a[at + 55] = kept;
            a[at + 124] = total > kept || cursor != null ? 1 : 0;
        }
        if (scope != null) {
            a[at + 59] = scope.getLeft(); a[at + 60] = scope.getTop();
            a[at + 61] = scope.getRight(); a[at + 62] = scope.getBottom();
        }
        a[at + 1] = SystemClock.elapsedRealtimeNanos();
    }

    private static void rect(Rect r, long[] values, int at) {
        // Copy scalar components only. Never retain or modify the framework Rect.
        values[at] = r.left; values[at + 1] = r.top; values[at + 2] = r.right; values[at + 3] = r.bottom;
    }
    private static void parent(View v, Data d, long[] a, int at) {
        a[at] = v.getLeft(); a[at + 1] = v.getTop();
        a[at + 2] = v.getScrollX(); a[at + 3] = v.getScrollY();
        a[at + 4] = Float.floatToIntBits(v.getTranslationX()); a[at + 5] = Float.floatToIntBits(v.getTranslationY());
        a[at + 6] = Float.floatToIntBits(v.getScaleX()); a[at + 7] = Float.floatToIntBits(v.getScaleY());
        a[at + 8] = Float.floatToIntBits(v.getRotation()); a[at + 9] = Float.floatToIntBits(v.getAlpha());
        a[at + 10] = v.getVisibility();
        Matrix matrix = v.getMatrix(); matrix.getValues(d.matrix);
        for (int i = 0; i < 9; i++) a[at + 11 + i] = Float.floatToIntBits(d.matrix[i]);
    }

    private static Object read(Data d, int index, SurfaceView target) {
        if (d.cap[index] > 1) return null;
        try {
            if (d.cap[index] == 0) {
                // One permission probe per exact declared field, per process. No scanning/exemption.
                d.cap[index] = 4; // Fail closed even if a later operation throws unexpectedly.
                Field f = SurfaceView.class.getDeclaredField(d.names[index]);
                Class<?> expected = index < 2 ? Rect.class : (index == 2 || index >= 7 ? Boolean.TYPE : Integer.TYPE);
                if (f.getType() != expected) { d.cap[index] = 5; return null; }
                f.setAccessible(true);
                d.fields[index] = f; d.cap[index] = 1;
            }
            Object result = d.fields[index].get(target);
            if (result == null) return null; // Null value, access remains available.
            return result;
        } catch (NoSuchFieldException denied) { d.cap[index] = 2; }
          catch (SecurityException denied) { d.cap[index] = 3; }
          catch (Throwable denied) { d.cap[index] = 4; }
        d.fields[index] = null;
        return null;
    }

    private static void finish(Data d, Window w, int reason) {
        if (d.active != w) return;
        d.active = null; // Reentrant detach/callbacks are now inert.
        try { d.handler.removeCallbacks(w); } catch (Throwable ignored) { d.failures = plus(d.failures); }
        ViewTreeObserver observer = w.observer == null ? null : w.observer.get();
        try { if (observer != null && observer.isAlive()) observer.removeOnPreDrawListener(w); }
        catch (Throwable ignored) { d.failures = plus(d.failures); }
        SurfaceView target = w.target.get();
        try { if (target != null) target.removeOnAttachStateChangeListener(w); }
        catch (Throwable ignored) { d.failures = plus(d.failures); }
        int at = d.rows++ * 128;
        Arrays.fill(d.values, at, at + 128, MISSING);
        d.values[at] = SystemClock.elapsedRealtimeNanos(); d.values[at + 1] = d.values[at];
        d.values[at + 2] = 8; d.values[at + 56] = w.coalesced; d.values[at + 57] = d.failures;
        d.values[at + 58] = reason; d.values[at + 126] = 1;
        w.owner.clear(); w.target.clear(); w.scope.clear();
        if (w.observer != null) w.observer.clear();
        d.pending = true;
        boolean accepted = false;
        try { accepted = TurnDiagnostics.srPositionCommit(w.token, d.values, d.rows, d.pendingDropped); }
        finally { if (!accepted) d.pending = false; }
    }

    /** Worker-only ownership release; no Views, UI work, formatting, or allocation. */
    public static void release(long[] payload) {
        Data d = state;
        if (d != null && d.values == payload) d.pending = false;
    }

    private static final class Data {
        final long[] values = new long[8 * 128];
        final int[] location = new int[2];
        final float[] matrix = new float[9];
        final Rect clip = new Rect();
        final Handler handler = new Handler(Looper.getMainLooper());
        final String[] names = {"mScreenRect", "mRTLastReportedPosition", "mRtHandlingPositionUpdates",
                "mWindowSpaceLeft", "mWindowSpaceTop", "mSurfaceWidth", "mSurfaceHeight", "mHaveFrame", "mRtReleaseSurfaces"};
        final Field[] fields = new Field[9];
        final byte[] cap = new byte[9];
        volatile boolean pending;
        long lastSurfaceMs = -1500L, requests, skipped;
        boolean surfacePending;
        Window active;
        int rows, failures, walk, pendingDropped;
        boolean searchTruncated;
    }

    private static final class Window implements ViewTreeObserver.OnPreDrawListener,
            View.OnAttachStateChangeListener, Runnable {
        final WeakReference<Object> owner;
        final WeakReference<SurfaceView> target;
        final WeakReference<View> scope;
        final long token;
        WeakReference<ViewTreeObserver> observer;
        int draws, coalesced;
        boolean layoutCaptured, extraCaptured;
        Window(Object owner, SurfaceView target, View scope, long token) {
            this.owner = new WeakReference<Object>(owner); this.target = new WeakReference<SurfaceView>(target);
            this.scope = new WeakReference<View>(scope); this.token = token;
        }
        public boolean onPreDraw() {
            try {
                if (!ui()) return true;
                Data d = state;
                if (d != null && d.active == this) {
                    draws++;
                    sample(d, this, scope.get(), draws == 1 ? 6 : 7, -1, -1, -1, -1);
                    if (draws >= 2) finish(d, this, 1);
                }
            } catch (Throwable ignored) { failActive(); }
            return true;
        }
        public void run() {
            try { if (!ui()) return; Data d = state; if (d != null) finish(d, this, 2); }
            catch (Throwable ignored) { failActive(); }
        }
        public void onViewAttachedToWindow(View v) { }
        public void onViewDetachedFromWindow(View v) {
            try { if (!ui()) return; Data d = state; if (d != null) finish(d, this, 3); }
            catch (Throwable ignored) { failActive(); }
        }
    }
}
