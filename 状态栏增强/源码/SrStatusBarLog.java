package com.hozonauto.systemui.sr;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewParent;
import android.widget.ImageView;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.WeakHashMap;

/** Diagnostics only: the L MWEnhance wire; no files, file queue or worker. */
public final class SrStatusBarLog {
    private static final String BUILD = "__SYSTEMUI_BUILD_ID__";
    private static final int PID = Process.myPid();
    private static final long SESSION_NS = SystemClock.elapsedRealtimeNanos();
    private static final int MAX_RECORD_CHARS = 32768;
    private static final int MAX_STATES = 128;
    private static final Object GUARD = new Object();
    private static final LinkedHashMap<String, String> STATES = new LinkedHashMap<String, String>();
    private static final long ACC_DRAW_SAMPLE_MS = 1000L;
    private static final int ACC_DRAW_MAX_VIEWS = 16;
    private static final WeakHashMap<View, Long> ACC_DRAW_NEXT = new WeakHashMap<View, Long>();
    private SrStatusBarLog() {}

    /** Existing changed-state sampling stays bounded; rejected writes can be retried. */
    public static void event(String key, String detail) {
        try {
            if (key == null || detail == null || key.length() > 120 || detail.length() > MAX_RECORD_CHARS) {
                SYSTEM_DROPPED.incrementAndGet(); return;
            }
            synchronized (GUARD) {
                if (detail.equals(STATES.get(key))) return;
                boolean accepted = ssSystemLog(Log.INFO,
                        key.startsWith("application.") || key.startsWith("service:") ? "core" : "sr", key, detail, null);
                if (accepted) {
                    STATES.remove(key); STATES.put(key, detail);
                    if (STATES.size() > MAX_STATES) STATES.remove(STATES.keySet().iterator().next());
                }
            }
        } catch (Throwable ignored) { SYSTEM_FAILURES.incrementAndGet(); }
    }

    private static final String SYSTEM_TAG = "MWEnhance";
    private static final String REVISION = "systemui-signs-20261213";
    private static final String SYSTEM_IDENTITY = "versionProfile=systemui-ep32-v121 buildId=" + BUILD + " sourceRevision=" + REVISION;
    private static final int SYSTEM_PAYLOAD_BYTES = 3000;
    private static final int SYSTEM_FRAGMENT_BYTES = 1800;
    private static final int SYSTEM_PARTS_PER_SECOND = 128;
    private static final int SYSTEM_BYTES_PER_SECOND = 262144;
    private static final java.util.concurrent.atomic.AtomicLong SYSTEM_SEQUENCE = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong SYSTEM_DROPPED = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong SYSTEM_FAILURES = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicBoolean SYSTEM_FIRST = new java.util.concurrent.atomic.AtomicBoolean();
    private static final java.util.concurrent.locks.ReentrantLock SYSTEM_RATE_LOCK = new java.util.concurrent.locks.ReentrantLock();
    private static long systemRateAt;
    private static int systemRateParts, systemRateBytes;

    /** Existing direct-log callers keep their level; no exception may escape this seam. */
    public static boolean ssSystemLog(int priority, String module, String event, String message, Throwable error) {
        try {
            String text = message == null ? "unknown" : message;
            if (error != null) text += " error=" + android.util.Log.getStackTraceString(error);
            return systemWrite(priority, module, event, text, System.currentTimeMillis(),
                    android.os.SystemClock.elapsedRealtimeNanos(), 0, android.os.Process.myTid(), Thread.currentThread().getId());
        } catch (Throwable ignored) { SYSTEM_FAILURES.incrementAndGet(); return false; }
    }

    private static String systemModule(String tag) {
        if (tag == null) return "core";
        if (tag.startsWith("music") || tag.startsWith("lyric") || tag.startsWith("source")) return "music";
        if (tag.startsWith("resource") || tag.startsWith("perf")) return "memory";
        if (tag.startsWith("nav")) return "nav";
        if (tag.startsWith("sr") || tag.startsWith("SR") || tag.startsWith("turn")
                || tag.equals("state") || tag.equals("gate") || tag.equals("geom_decision_pts")) return "sr";
        return "core";
    }

    private static String systemToken(String value, int limit) {
        if (value == null) return "unknown";
        int end = Math.min(value.length(), limit);
        StringBuilder out = new StringBuilder(end);
        for (int i = 0; i < end; i++) {
            char c = value.charAt(i);
            out.append(c >= 33 && c <= 126 && c != '=' && c != '\\' ? c : '_');
        }
        return out.toString();
    }

    // Reversible single-physical-line representation. Reassemble parts, then unescape once.
    private static String systemEscape(String value) {
        StringBuilder out = new StringBuilder(Math.min(value.length() + 64, 65536));
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            if (c == '\\') out.append("\\\\");
            else if (c == '\n') out.append("\\n");
            else if (c == '\r') out.append("\\r");
            else if (c == '\t') out.append("\\t");
            else if (c == 0) out.append("\\0");
            else out.append(c);
        }
        return out.toString();
    }

    private static int systemChunkEnd(String value, int start, int maximumBytes) {
        int end = start, bytes = 0;
        while (end < value.length()) {
            int point = value.codePointAt(end);
            int count = Character.charCount(point);
            int encoded = point <= 127 ? 1 : point <= 2047 ? 2 : point <= 65535 ? 3 : 4;
            if (bytes + encoded > maximumBytes) break;
            bytes += encoded; end += count;
        }
        return end;
    }

    private static boolean systemWrite(int priority, String module, String event, String message,
            long wall, long mono, long eventSequence, long tid, long javaThread) {
        try {
            String raw = message == null ? "unknown" : message;
            // All valid 16 KiB collector records fit intact. Oversize records are rejected, never silently cut.
            if (raw.length() > MAX_RECORD_CHARS) { SYSTEM_DROPPED.incrementAndGet(); return false; }
            String escaped = systemEscape(raw);
            int parts = 0, offset = 0;
            do { offset = systemChunkEnd(escaped, offset, SYSTEM_FRAGMENT_BYTES); parts++; }
            while (offset < escaped.length());
            int charged = escaped.getBytes(StandardCharsets.UTF_8).length + parts * 640;
            if (!SYSTEM_RATE_LOCK.tryLock()) { SYSTEM_DROPPED.incrementAndGet(); return false; }
            try {
                long now = android.os.SystemClock.elapsedRealtimeNanos();
                if (now - systemRateAt >= 1000000000L) { systemRateAt = now; systemRateParts = 0; systemRateBytes = 0; }
                if (parts > SYSTEM_PARTS_PER_SECOND - systemRateParts || charged > SYSTEM_BYTES_PER_SECOND - systemRateBytes) {
                    SYSTEM_DROPPED.incrementAndGet(); return false;
                }
                // Admit a whole record before emitting its first part.
                systemRateParts += parts; systemRateBytes += charged;
            } finally { SYSTEM_RATE_LOCK.unlock(); }
            int level = priority >= android.util.Log.ERROR ? android.util.Log.ERROR
                    : priority >= android.util.Log.WARN ? android.util.Log.WARN : android.util.Log.INFO;
            if (SYSTEM_FIRST.compareAndSet(false, true)) android.util.Log.println(android.util.Log.INFO, SYSTEM_TAG,
                    "module=core event=system_log_start sink=logcat " + SYSTEM_IDENTITY + " pid=" + PID + " session=" + SESSION_NS
                    + " seq=" + SYSTEM_SEQUENCE.incrementAndGet() + " part=1 parts=1 durable=false payload_limit_bytes=3000 fragment_encoding=backslash");
            long seq = SYSTEM_SEQUENCE.incrementAndGet();
            String prefix = "module=" + systemToken(module, 16) + " event=" + systemToken(event, 96)
                    + " sink=logcat " + SYSTEM_IDENTITY + " pid=" + PID + " session=" + SESSION_NS + " seq=" + seq
                    + " event_seq=" + eventSequence + " wall_ms=" + wall + " mono_ns=" + mono
                    + " droppedTotal=" + SYSTEM_DROPPED.get() + " writeFailuresTotal=" + SYSTEM_FAILURES.get()
                    + " tid=" + tid + " java_thread=" + javaThread + " chars=" + raw.length()
                    + " escaped_chars=" + escaped.length() + " encoding=backslash parts=" + parts;
            offset = 0;
            for (int part = 1; part <= parts; part++) {
                int end = systemChunkEnd(escaped, offset, SYSTEM_FRAGMENT_BYTES);
                String line = prefix + " part=" + part + " offset=" + offset + " end=" + end + " | " + escaped.substring(offset, end);
                if (line.getBytes(StandardCharsets.UTF_8).length + SYSTEM_TAG.length() + 1 > SYSTEM_PAYLOAD_BYTES) {
                    SYSTEM_FAILURES.incrementAndGet(); return false;
                }
                if (android.util.Log.println(level, SYSTEM_TAG, line) < 0) { SYSTEM_FAILURES.incrementAndGet(); return false; }
                offset = end;
            }
            return true;
        } catch (Throwable ignored) { SYSTEM_FAILURES.incrementAndGet(); return false; }
    }

    public static void failure(String stage, Throwable error) {
        try {
            StringBuilder detail = new StringBuilder(error.getClass().getName());
            StackTraceElement[] frames = error.getStackTrace();
            for (int i = 0; i < Math.min(6, frames.length); i++) detail.append(" at " ).append(frames[i]);
            // Avoid arbitrary exception messages / protocol strings in persisted diagnostics.
            event("error:" + stage, detail.toString());
        } catch (Throwable ignored) {}
    }

    public static String view(View view) {
        try {
            if (view == null) return "null";
            ViewParent parent = view.getParent();
            int[] screen = new int[2];
            view.getLocationOnScreen(screen);
            return view.getClass().getName() + "@" + Integer.toHexString(System.identityHashCode(view))
                    + " id=" + Integer.toHexString(view.getId()) + " vis=" + view.getVisibility()
                    + " attached=" + view.isAttachedToWindow()
                    + " bounds=" + view.getLeft() + "," + view.getTop() + "," + view.getRight() + "," + view.getBottom()
                    + " screen=" + screen[0] + "," + screen[1]
                    + " parent=" + (parent == null ? "null" : parent.getClass().getName() + "@"
                    + Integer.toHexString(System.identityHashCode(parent)))
                    + " loader=" + view.getClass().getClassLoader();
        } catch (Throwable error) { return "view-unavailable:" + error.getClass().getName(); }
    }

    private static String objectIdentity(Object value) {
        if (value == null) return "null";
        ClassLoader loader = value.getClass().getClassLoader();
        return value.getClass().getName() + "@" + Integer.toHexString(System.identityHashCode(value))
                + " loader=" + (loader == null ? "boot" : loader.getClass().getName() + "@"
                + Integer.toHexString(System.identityHashCode(loader)));
    }

    /**
     * At most one snapshot/second/view (16 weak entries). event() emits only changed details.
     * No strings, text measurements or matrices are created before this sampling gate.
     * A short-lived state within that second may be omitted; never treat absence as no draw.
     */
    private static boolean sampleAccDraw(View view) {
        long now = SystemClock.uptimeMillis();
        synchronized (GUARD) {
            Long next = ACC_DRAW_NEXT.get(view);
            if (next != null && now < next.longValue()) return false;
            if (next == null && ACC_DRAW_NEXT.size() >= ACC_DRAW_MAX_VIEWS) {
                // Do not evict a live view: cycling 17 instances would defeat the per-view rate cap.
                event("acc.draw.capacity", "maxActiveWeakViews=16 skippedNewView=true");
                return false;
            }
            ACC_DRAW_NEXT.put(view, Long.valueOf(now + ACC_DRAW_SAMPLE_MS));
            return true;
        }
    }

    /** Only observes the Paint used by this draw; never stores text or changes the image/Paint. */
    public static void accDraw(View view, String text, Paint paint, Object owner, View ownerAcc,
                               boolean ready, boolean failed, float originalTextSize,
                               float scale, float x, float baseline) {
        try {
            if (!sampleAccDraw(view)) return;
            Resources resources = view.getResources();
            Configuration configuration = resources.getConfiguration();
            DisplayMetrics metrics = resources.getDisplayMetrics();
            int width = view.getWidth(), height = view.getHeight();
            String reason = scale > 0f ? "adapted" : owner == null ? "parent-not-owned-container"
                    : ownerAcc != view ? "owner-acc-mismatch" : !ready ? "owner-not-ready"
                    : failed ? "owner-failed"
                    : configuration.orientation != Configuration.ORIENTATION_LANDSCAPE ? "not-landscape"
                    : width <= 0 || height <= 0 ? "invalid-size" : "nonpositive-scale";
            String key = ":" + Integer.toHexString(System.identityHashCode(view));
            event("acc.draw" + key, "reason=" + reason + " view=" + view(view)
                    + " directParent=" + objectIdentity(view.getParent())
                    + " owner=" + objectIdentity(owner) + " ownerAcc=" + objectIdentity(ownerAcc)
                    + " ownerAccMatches=" + (ownerAcc == view) + " ready=" + ready + " failed=" + failed);
            int dimension = resources.getIdentifier("px_18", "dimen", view.getContext().getPackageName());
            String px18 = dimension == 0 ? "missing" : Integer.toString(resources.getDimensionPixelSize(dimension));
            event("acc.config" + key, "orientation=" + configuration.orientation
                    + " uiMode=" + configuration.uiMode + " fontScale=" + configuration.fontScale
                    + " density=" + metrics.density + " densityDpi=" + metrics.densityDpi
                    + " scaledDensity=" + metrics.scaledDensity + " w=" + width + " h=" + height
                    + " padding=" + view.getPaddingLeft() + "," + view.getPaddingTop()
                    + "," + view.getPaddingRight() + "," + view.getPaddingBottom() + " px_18=" + px18);
            float actualTextSize = paint.getTextSize();
            if (Float.isNaN(originalTextSize)) originalTextSize = actualTextSize;
            Rect ink = new Rect();
            if (text != null) paint.getTextBounds(text, 0, text.length(), ink);
            Paint.FontMetrics font = paint.getFontMetrics();
            event("acc.text" + key, "reason=" + reason + " originalSize=" + originalTextSize
                    + " actualSizeBeforeRestore=" + actualTextSize + " scale=" + scale
                    + " x=" + x + " baseline=" + baseline + " align=" + paint.getTextAlign()
                    + " textLength=" + (text == null ? -1 : text.length())
                    + " advance=" + (text == null ? 0f : paint.measureText(text)) + " inkBounds=" + ink
                    + " font(top,ascent,descent,bottom,leading)=" + font.top + "," + font.ascent
                    + "," + font.descent + "," + font.bottom + "," + font.leading);
            if (view instanceof ImageView) {
                ImageView image = (ImageView) view;
                Drawable drawable = image.getDrawable();
                // ImageView draws its matrix inside padding; log both, without mutating that matrix.
                RectF projected = drawable == null ? new RectF() : new RectF(drawable.getBounds());
                image.getImageMatrix().mapRect(projected);
                event("acc.image" + key, "drawable=" + objectIdentity(drawable)
                        + " intrinsic=" + (drawable == null ? "none"
                        : drawable.getIntrinsicWidth() + "," + drawable.getIntrinsicHeight())
                        + " drawableBounds=" + (drawable == null ? "none" : drawable.getBounds())
                        + " scaleType=" + image.getScaleType() + " imageMatrix=" + image.getImageMatrix().toShortString()
                        + " matrixMappedBoundsBeforePadding=" + projected
                        + " paddingTranslation=" + image.getPaddingLeft() + "," + image.getPaddingTop()
                        + " scroll=" + image.getScrollX() + "," + image.getScrollY());
            }
        } catch (Throwable error) { failure("ACC_DRAW_SNAPSHOT", error); }
    }

    private static String token(String value) {
        if (value == null) return "null";
        if (value.equals("type_speedlimit") || value.equals("type_accarrow") || value.equals("type_tsrprohibit")
                || (value.length() == 11 && value.matches("sl1;c=[01u];e=[01u]"))
                || (value.length() == 8 && value.matches("tsr1;v=[u0-8]"))
                || value.equals("accarrow_up") || value.equals("accarrow_down")) return value;
        if (value.equals("container") || value.equals("type_acc") || value.equals("type_cc")
                || value.equals("type_pilot") || value.equals("type_nnp") || value.equals("type_adas")
                || value.equals("pilot_stop") || value.equals("pilot_on") || value.equals("pilot_off")
                || value.equals("nnp_stop") || value.equals("nnp_on") || value.equals("nnp_off")
                || value.equals("acc_off") || value.equals("acc_on") || value.equals("acc_max")
                || value.equals("cc_off") || value.equals("cc_on") || value.equals("cc_fault")
                || value.equals("0") || value.equals("1") || value.equals("2") || value.equals("3")) return value;
        return "other(length=" + value.length() + ")";
    }

    public static void controller(String type, String status, int speed, Boolean visible, int callbacks) {
        try { event("controller:" + token(type), "received type=" + token(type) + " status=" + token(status)
                + " speed=" + speed + " visible=" + visible + " callbacks=" + callbacks); }
        catch (Throwable ignored) {}
    }

    public static void adas(String phase, View root, String type, String status, int speed, Boolean visible) {
        try { event(phase + ":" + System.identityHashCode(root) + ":" + token(type),
                (phase.equals("window.applied") ? "runnableExitOnly=true " : "")
                + "type=" + token(type) + " status=" + token(status) + " speed=" + speed + " visible=" + visible
                + " root=" + view(root)); }
        catch (Throwable ignored) {}
    }

    public static void service(Context context, String phase) {
        try { event("service:" + System.identityHashCode(context), phase
                + " class=" + context.getClass().getName() + " loader=" + context.getClass().getClassLoader()); }
        catch (Throwable ignored) {}
    }

    public static void boot(Context context) {
        String packageVersion = "unavailable";
        try {
            android.content.pm.PackageInfo info = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            packageVersion = (info.versionName == null ? "unavailable" : info.versionName) + "/" + info.versionCode;
        } catch (Throwable unavailable) { /* Keep explicit missing identity. */ }
        event("application.identity", "buildId=" + (BUILD.startsWith("__") ? "unavailable" : BUILD)
                + " packageVersion=" + packageVersion);
        try { event("application.attach", "runtimeInjectorReturned=true package=" + context.getPackageName()
                + " loggerLoader=" + SrStatusBarLog.class.getClassLoader()
                + " loadedSource=" + REVISION + " refreshPolicy=external-explicit-only"); }
        catch (Throwable ignored) {}
    }

}
