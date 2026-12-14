package com.hozonauto.multiwindow.roadtest;

import android.car.hardware.CarPropertyValue;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.hozonauto.bridge.bean.CarMapData;
import com.hozonauto.sr.unity.data.CarAdasValue;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.locks.ReentrantLock;

/** Passive, bounded F10 observations. Never subscribes, changes a gate or claims rendering. */
public final class TurnDiagnostics {
    private static volatile State state;
    private TurnDiagnostics() { }

    // Allocation and worker startup occur inside guarded entry points, not class initialization.
    private static State state() {
        State current = state;
        if (current != null) return current;
        synchronized (TurnDiagnostics.class) {
            current = state;
            if (current == null) state = current = new State();
        }
        return current;
    }

    private static int propertySlot(int property) {
        switch (property) {
            case 0x26400826: return 1;
            case 0x21400825: return 2;
            case 0x21400827: return 3;
            case 0x214008c0: return 4;
            case 0x214009f2: return 5;
            case 0x214008e1: return 6;
            case 0x21400c14: return 7;
            case 0x26400c15: return 8;
            case 0x21400c0b: return 9;
            case 0x21400c0c: return 10;
            case 0x21400c58: return 11;
            default: return -1;
        }
    }

    public static void event(CarPropertyValue value, int stage, int detail) {
        try {
            if (value == null || propertySlot(value.getPropertyId()) < 0) return;
            Object raw = value.getValue();
            emit(stage, value.getPropertyId(), value.getAreaId(), value.getStatus(),
                    value.getTimestamp(), raw instanceof Integer, raw instanceof Integer ? (Integer) raw : 0,
                    detail, true);
        } catch (Throwable ignored) { failed(); }
    }

    public static void present(CarPropertyValue value, int stage, Object object) {
        event(value, stage, object == null ? 0 : 1);
    }

    public static void scalar(int stage, int property, int area, int detail) {
        try {
            if (property != 0 && propertySlot(property) < 0) return;
            emit(stage, property, area, 0, 0, false, 0, detail, false);
        } catch (Throwable ignored) { failed(); }
    }

    public static void card(int stage, int detail) {
        // The original callback carries only boolean. No last-event correlation is attempted.
        scalar(stage, 0, 0, detail);
    }

    public static void manager(Object manager) { card(3, manager == null ? 0 : 1); }
    public static void registrationStart() { card(2, -1); }
    public static void registerCall(int property) { scalar(4, property, 0, -1); }
    public static void registerReturn(int property, boolean result) { scalar(5, property, 0, result ? 1 : 0); }
    public static void error(int property, int area) { scalar(35, property, area, -1); }
    public static void view(Object view) { card(23, view == null ? 0 : 1); }

    public static void requested(int[] ids) {
        try {
            State current = state();
            int length = ids == null ? -1 : ids.length;
            card(0, length);
            for (int property : current.properties) {
                int found = length < 0 || length > 256 ? -1 : 0;
                for (int i = 0; i < Math.min(Math.max(length, 0), 256); i++) {
                    if (ids[i] == property) { found = 1; break; }
                }
                scalar(0, property, 0, found);
            }
        } catch (Throwable ignored) { failed(); }
    }

    public static void decision(CarPropertyValue value, boolean alert, boolean pdc, Object listener) {
        // Bits retain the original computed operands, not a second implementation of the condition.
        event(value, 15, (alert ? 1 : 0) | (pdc ? 2 : 0) | (listener != null ? 4 : 0));
    }

    public static void oemEvent(int stage, CarPropertyValue value, int detail) {
        try {
            if (stage < 1 || stage > 5 || value == null) return;
            if (stage == 1 || stage == 5) SignalProbe.observe(value, stage, detail);
            if (!oemProperty(value.getPropertyId())) return;
            Object raw = value.getValue();
            emitOem(39 + stage, value.getPropertyId(), value.getAreaId(), value.getStatus(),
                    value.getTimestamp(), rawType(raw), rawValue(raw), detail);
        } catch (Throwable ignored) { failed(); }
    }

    public static void observeSignals(Context app) {
        try { SignalProbe.install(app); }
        catch (Throwable ignored) { failed(); }
    }

    public static void observeLamp(android.widget.LinearLayout group, int left, int straight, int right) {
        try {
            boolean shown = group.isShown();
            int code = (left << 4) | (straight << 2) | right | (shown ? 64 : 0);
            long now = SystemClock.elapsedRealtime();
            if (SignalProbe.lastLampCode == code && now - SignalProbe.lastLampTime < 5000L) {
                SignalProbe.DROPPED.incrementAndGet();
                return;
            }
            SignalProbe.lastLampCode = code;
            SignalProbe.lastLampTime = now;
            SignalProbe.log("source=view left=" + left + " straight=" + straight + " right=" + right
                    + " visibility=" + group.getVisibility() + " shown=" + shown
                    + " attached=" + group.isAttachedToWindow() + " width=" + group.getWidth()
                    + " height=" + group.getHeight() + " slots=" + group.getChildCount()
                    + " seconds=unavailable");
        } catch (Throwable ignored) { failed(); }
    }

    public static String mapObservation() {
        SignalProbe probe = SignalProbe.active;
        if (probe == null || !probe.registered) return "未监听";
        if (probe.lastSeen < 0) return "尚未收到地图灯态广播";
        return "收到候选广播 " + probe.received + " 次，最近 "
                + ((SystemClock.elapsedRealtime() - probe.lastSeen) / 1000) + " 秒前，待确认字段";
    }

    private static final class SignalProbe extends BroadcastReceiver implements Runnable {
        private static final String ACTION = "com.autonavi.amapauto.AUTO_WIDGET_UPDATE_TRAFFIC_LIGHT_INFO";
        private static final AtomicLong SEQUENCE = new AtomicLong();
        private static final AtomicLong DROPPED = new AtomicLong();
        private static final AtomicLong ERRORS = new AtomicLong();
        private static final java.util.concurrent.atomic.AtomicLongArray LAST =
                new java.util.concurrent.atomic.AtomicLongArray(128);
        private static volatile SignalProbe active;
        private static int lastLampCode = -1;
        private static long lastLampTime;
        private final Handler handler = new Handler(Looper.getMainLooper());
        private final long started = SystemClock.elapsedRealtime();
        private volatile long lastSeen = -1, received;
        private long lastSample = -1;
        private volatile boolean registered;

        static synchronized void install(Context app) {
            if (app == null || active != null) return;
            Context context = app.getApplicationContext();
            if (context == null) return;
            SignalProbe probe = new SignalProbe();
            active = probe;
            try {
                IntentFilter filter = new IntentFilter(ACTION);
                if (android.os.Build.VERSION.SDK_INT >= 33) context.registerReceiver(probe, filter, Context.RECEIVER_EXPORTED);
                else context.registerReceiver(probe, filter);
                probe.registered = true;
            } catch (RuntimeException ignored) { ERRORS.incrementAndGet(); }
            probe.handler.post(probe);
        }

        private static void log(String fields) {
            RoadTestLog.ssLog("sr_signal", "v=1 request=" + SEQUENCE.incrementAndGet() + " " + fields
                    + " dropped=" + DROPPED.get() + " errors=" + ERRORS.get() + " applied=unknown rendered=unknown");
        }

        public void run() {
            try {
                long now = SystemClock.elapsedRealtime();
                log("source=monitor registered=" + registered + " uptime_ms=" + (now - started)
                        + " received=" + received + " last_rx_age_ms=" + (lastSeen < 0 ? -1 : now - lastSeen));
                if (!handler.postDelayed(this, 60000L)) ERRORS.incrementAndGet();
            } catch (Throwable ignored) { ERRORS.incrementAndGet(); }
        }

        private static int slot(int property) {
            switch (property) {
                case 0x21400816: return 0;
                case 0x26400817: return 1;
                case 0x26400826: return 2;
                case 0x2140087d: return 3;
                case 0x2640052d: return 4;
                case 0x214008f4: return 5;
                case 0x21401800: return 6;
                case 0x214008f2: return 7;
                default: return -1;
            }
        }

        static void observe(CarPropertyValue value, int stage, int detail) {
            try {
                int property = value.getPropertyId();
                if (slot(property) < 0) return;
                Object raw = value.getValue();
                record(property, value.getAreaId(), value.getStatus(), value.getTimestamp(), stage,
                        detail, raw instanceof Integer, raw instanceof Integer ? (Integer) raw : 0);
            } catch (Throwable ignored) { ERRORS.incrementAndGet(); }
        }

        static void record(int property, int area, int status, long timestamp, int stage,
                           int detail, boolean known, int value) {
            int index = slot(property);
            if (index < 0) return;
            int channel = stage == 1 ? 0 : stage == 5 ? 1 : stage == 29 ? 2 : 3;
            int key = index * 16 + channel * 4 + (area == 0 ? 0 : area == 1 ? 1 : area == 4 ? 2 : 3);
            int code = !known || status != 0 || value < 0 || value > 253 ? 255 : value + 1;
            if (!allow(key, code)) return;
            log("source=" + (channel < 2 ? "oem" : "bridge") + " stage=" + stage
                    + " property=" + property + " area=" + area + " status=" + status
                    + " source_ts=" + timestamp + " known=" + known + " value=" + value + " detail=" + detail);
        }

        static boolean allow(int key, int code) {
            long now = SystemClock.elapsedRealtime();
            long prior = LAST.get(key);
            long gap = now - (prior >>> 8);
            if ((prior != 0 && gap < ((prior & 255) == code ? 5000L : 80L))
                    || !LAST.compareAndSet(key, prior, (now << 8) | code)) {
                DROPPED.incrementAndGet();
                return false;
            }
            return true;
        }

        @Override public void onReceive(Context context, Intent intent) {
            try {
                if (intent == null || !ACTION.equals(intent.getAction())) return;
                long now = SystemClock.elapsedRealtime();
                received++;
                lastSeen = now;
                if (lastSample >= 0 && now - lastSample < 250L) { DROPPED.incrementAndGet(); return; }
                lastSample = now;
                Bundle data = intent.getExtras();
                SignalShape shape = new SignalShape();
                if (data != null) shape.visit(data, 0, "root");
                log("source=map trusted=false rx=" + received + " result=" + (data == null ? "empty" : "observed")
                        + " limited=" + shape.limited + " fields=" + (shape.fields.length() == 0 ? "none" : shape.fields));
            } catch (Throwable ignored) {
                ERRORS.incrementAndGet();
                try { log("source=map trusted=false rx=" + received + " result=unreadable"); }
                catch (Throwable failure) { ERRORS.incrementAndGet(); }
            }
        }
    }

    private static final class SignalShape {
        final StringBuilder fields = new StringBuilder();
        boolean limited;
        int remaining = 32;

        void visit(Object data, int depth, String path) throws org.json.JSONException {
            if (depth > 4 || remaining-- <= 0 || fields.length() > 900) { limited = true; return; }
            if (data instanceof Bundle || data instanceof org.json.JSONObject) {
                java.util.Iterator<String> keys = data instanceof Bundle ? ((Bundle) data).keySet().iterator()
                        : ((org.json.JSONObject) data).keys();
                while (keys.hasNext() && !limited) {
                    String key = keys.next();
                    if (key == null || key.length() > 64) { limited = true; break; }
                    String name = key.toLowerCase(java.util.Locale.ROOT).replace("_", "");
                    boolean number = name.matches("(light|trafficlight|signal|phase)?(direction|dir|color|state|status|countdown|remain|remaining|lefttime|remaintime|remainingtime|seconds|second|remainseconds|countdownseconds|endtime|timestamp|valid|type|time)");
                    boolean group = name.matches("(extra|key|widget|auto|navi|amap|traffic|light|signal|cross|phase|list|array|info|data|json|result|content|group|straight|left|right){1,6}");
                    String label = number || group ? name : "k" + Integer.toHexString(key.hashCode());
                    Object value = data instanceof Bundle ? ((Bundle) data).get(key) : ((org.json.JSONObject) data).opt(key);
                    String child = path + "." + label;
                    if (number && (value instanceof Integer || value instanceof Long || value instanceof Boolean
                            || (value instanceof String && ((String) value).length() <= 13 && ((String) value).matches("-?[0-9]+")))) {
                        fields.append(child).append(':').append(value).append(',');
                        remaining--;
                        if (remaining <= 0 || fields.length() > 900) limited = true;
                    } else visit(value, depth + 1, child);
                }
            } else if (data instanceof org.json.JSONArray || data instanceof java.util.ArrayList) {
                int size = data instanceof org.json.JSONArray ? ((org.json.JSONArray) data).length() : ((java.util.ArrayList<?>) data).size();
                fields.append(path).append(":array").append(size).append(',');
                for (int index = 0; index < Math.min(size, 4) && !limited; index++) {
                    Object entry = data instanceof org.json.JSONArray ? ((org.json.JSONArray) data).opt(index) : ((java.util.ArrayList<?>) data).get(index);
                    visit(entry, depth + 1, path + "." + index);
                }
                if (size > 4) limited = true;
            } else if (data instanceof String) {
                String text = (String) data;
                fields.append(path).append(":str").append(text.length()).append(',');
                if (text.length() > 4096) { limited = true; return; }
                text = text.trim();
                if (text.startsWith("{") || text.startsWith("[")) {
                    int nesting = 0;
                    for (int index = 0; index < text.length(); index++) {
                        char symbol = text.charAt(index);
                        if (symbol == '{' || symbol == '[') nesting++;
                        if (nesting > 48) { limited = true; return; }
                    }
                    if (text.startsWith("{")) visit(new org.json.JSONObject(text), depth, path);
                    else visit(new org.json.JSONArray(text), depth, path);
                }
            } else fields.append(path).append(data instanceof Number ? ":numeric," : ":other,");
        }
    }

    private static boolean oemProperty(int property) {
        return propertySlot(property) >= 0 || property == 0x2140087d
                || property == 0x21400590 || property == 0x2160087b
                || property == 0x21400844 || property == 0x214008f4
                || property == 0x2160064d;
    }

    private static String rawType(Object raw) {
        if (raw == null) return "null";
        if (raw instanceof Integer) return "integer";
        if (raw instanceof Long) return "long";
        if (raw instanceof Float) return "float";
        if (raw instanceof Double) return "double";
        if (raw instanceof Boolean) return "boolean";
        if (raw instanceof String) return "string";
        return "unsupported";
    }

    private static String rawValue(Object raw) {
        if (raw instanceof Integer || raw instanceof Long || raw instanceof Float
                || raw instanceof Double || raw instanceof Boolean) return String.valueOf(raw);
        if (raw instanceof String) {
            String value = (String) raw;
            return numericText(value) ? value : "omitted";
        }
        return raw == null ? "null" : "omitted";
    }

    private static boolean numericText(String value) {
        if (value.length() == 0 || value.length() > 12) return false;
        int start = value.charAt(0) == '-' ? 1 : 0;
        if (start == value.length()) return false;
        for (int index = start; index < value.length(); index++) {
            char character = value.charAt(index);
            if (character < '0' || character > '9') return false;
        }
        return true;
    }

    public static void bridge(int stage, String source, Object object) {
        try {
            if (!"SR".equals(source) || !(object instanceof CarMapData)) return;
            CarMapData data = (CarMapData) object;
            if (!"ADAS_SIGNAL".equals(data.action) || data.canData == null) return;
            CarAdasValue value = data.canData;
            if (propertySlot(value.mPropertyId) < 0 && SignalProbe.slot(value.mPropertyId) < 0) return;
            // A copied, fixed-width numeric payload only. Never serialize arbitrary objects/text.
            String raw = value.mValue;
            boolean known = raw != null && raw.length() > 0 && raw.length() <= 11;
            int number = 0;
            if (known) {
                try { number = Integer.parseInt(raw); }
                catch (NumberFormatException ignored) { known = false; }
            }
            if (stage == 29 || stage == 30 || stage == 31 || stage == 32) SignalProbe.record(value.mPropertyId, value.mAreaId,
                    value.mStatus, value.mTimestamp, stage, -1, known, number);
            if (propertySlot(value.mPropertyId) < 0) return;
            emit(stage, value.mPropertyId, value.mAreaId, value.mStatus, value.mTimestamp,
                    known, number, -1, true);
        } catch (Throwable ignored) { failed(); }
    }

    private static void failed() {
        State current = state;
        if (current != null) current.captureFailures.incrementAndGet();
    }

    private static void emit(int stage, int property, int area, int status, long timestamp,
                             boolean valueKnown, int value, int detail, boolean tuple) {
        State current = state();
        if (stage < 0 || stage >= current.stages.length) return;
        int slot = property == 0 ? 0 : propertySlot(property);
        if (slot < 0) return;
        current.observed.incrementAndGet();
        if (!current.lock.tryLock()) { current.lockDropped.incrementAndGet(); return; }
        try {
            long now = SystemClock.elapsedRealtime();
            // Fixed slots. The exact area remains in each record; never infer left/right.
            int areaSlot = area == 0 ? 0 : area == 1 ? 1 : area == 4 ? 2 : 3;
            int key = (slot * current.stages.length + stage) * 4 + areaSlot;
            Entry previous = current.last[key];
            if (previous != null && now - previous.mono < 5000L
                    && previous.area == area && previous.status == status && previous.known == valueKnown
                    && previous.value == value && previous.detail == detail && previous.tuple == tuple) {
                current.suppressed.incrementAndGet(); return;
            }
            long refill = Math.max(0, now - current.refilledAt);
            current.credit = Math.min(64000L, current.credit + Math.min(refill, 4000L) * 16L);
            current.refilledAt = now;
            if (current.credit < 1000L) { current.rateDropped.incrementAndGet(); return; }
            current.credit -= 1000L;
            Entry entry = new Entry(current, stage, property, area, status, timestamp, valueKnown,
                    value, detail, tuple, now, System.currentTimeMillis(), Thread.currentThread().getId());
            try {
                current.writer.execute(entry);
                current.last[key] = entry;
            } catch (Throwable ignored) { current.queueDropped.incrementAndGet(); }
        } finally { current.lock.unlock(); }
    }

    private static void emitOem(int stage, int property, int area, int status, long timestamp,
                                String rawType, String rawValue, int detail) {
        State current = state();
        current.observed.incrementAndGet();
        if (!current.lock.tryLock()) {
            current.lockDropped.incrementAndGet();
            current.oemLockDropped.incrementAndGet();
            return;
        }
        try {
            long now = SystemClock.elapsedRealtime();
            if (stage == 40 && property == 0x2160064d && status == 0 && detail == 0
                    && area == 0 && ("float".equals(rawType) || "double".equals(rawType))) {
                double numeric = Double.parseDouble(rawValue);
                if (!Double.isNaN(numeric) && !Double.isInfinite(numeric)) {
                    summarizeOem(current, property, area, timestamp, numeric, now);
                    return;
                }
            }
            int areaSlot = area == 0 ? 0 : area == 1 ? 1 : area == 4 ? 2 : 3;
            int propertySlot = Math.floorMod(property, 64);
            int key = (propertySlot * current.stages.length + stage) * 4 + areaSlot;
            Entry previous = current.oemLast[key];
            if (previous != null && now - previous.mono < 1000L
                    && previous.property == property && previous.area == area && previous.status == status
                    && previous.timestamp == timestamp && previous.detail == detail
                    && previous.rawType.equals(rawType) && previous.rawValue.equals(rawValue)) {
                current.suppressed.incrementAndGet();
                return;
            }
            long refill = Math.max(0, now - current.refilledAt);
            current.credit = Math.min(64000L, current.credit + Math.min(refill, 4000L) * 16L);
            current.refilledAt = now;
            long oemRefill = Math.max(0, now - current.oemRefilledAt);
            current.oemCredit = Math.min(8000L, current.oemCredit + Math.min(oemRefill, 4000L) * 8L);
            current.oemRefilledAt = now;
            long mapRefill = Math.max(0, now - current.oemMapRefilledAt);
            current.oemMapCredit = Math.min(2000L, current.oemMapCredit + Math.min(mapRefill, 1000L) * 2L);
            current.oemMapRefilledAt = now;
            boolean mapOnly = stage == 40 && status == 0;
            if (current.credit < 1000L || current.oemCredit < 1000L || (mapOnly && current.oemMapCredit < 1000L)) {
                current.rateDropped.incrementAndGet();
                current.oemRateDropped.incrementAndGet();
                return;
            }
            current.credit -= 1000L;
            current.oemCredit -= 1000L;
            if (mapOnly) current.oemMapCredit -= 1000L;
            Entry entry = new Entry(current, stage, property, area, status, timestamp, false, 0,
                    detail, true, now, System.currentTimeMillis(), Thread.currentThread().getId(),
                    rawType, rawValue, true);
            try {
                current.writer.execute(entry);
                current.oemLast[key] = entry;
            } catch (Throwable ignored) {
                current.queueDropped.incrementAndGet();
                current.oemQueueDropped.incrementAndGet();
            }
        } finally { current.lock.unlock(); }
    }

    private static void summarizeOem(final State current, final int property, final int area,
                                     final long sourceTime, double numeric, final long now) {
        if (current.summaryCount == 0) {
            current.summaryStart = now;
            current.summaryMinimum = numeric;
            current.summaryMaximum = numeric;
        }
        current.summaryCount++;
        current.summaryMinimum = Math.min(current.summaryMinimum, numeric);
        current.summaryMaximum = Math.max(current.summaryMaximum, numeric);
        if (now - current.summaryStart < 1000L) return;
        long refill = Math.max(0, now - current.refilledAt);
        current.credit = Math.min(64000L, current.credit + Math.min(refill, 4000L) * 16L);
        current.refilledAt = now;
        long oemRefill = Math.max(0, now - current.oemRefilledAt);
        current.oemCredit = Math.min(8000L, current.oemCredit + Math.min(oemRefill, 4000L) * 8L);
        current.oemRefilledAt = now;
        long mapRefill = Math.max(0, now - current.oemMapRefilledAt);
        current.oemMapCredit = Math.min(2000L, current.oemMapCredit + Math.min(mapRefill, 1000L) * 2L);
        current.oemMapRefilledAt = now;
        if (current.credit < 1000L || current.oemCredit < 1000L || current.oemMapCredit < 1000L) return;
        final long count = current.summaryCount, start = current.summaryStart;
        final double minimum = current.summaryMinimum, maximum = current.summaryMaximum, last = numeric;
        current.credit -= 1000L; current.oemCredit -= 1000L; current.oemMapCredit -= 1000L;
        try {
            current.writer.execute(new Runnable() {
                public void run() {
                    try {
                        RoadTestLog.ssLog("turn_oem_summary", "v=1 process=" + current.process
                            + " property=" + property + " area=" + area + " status=0 detail=0 count=" + count
                            + " start_mono_ms=" + start + " end_mono_ms=" + now
                            + " minimum=" + minimum + " maximum=" + maximum + " last=" + last
                            + " last_source_time_raw=" + sourceTime + " source_unit=unknown"
                            + " scope=admitted_callback_map aggregate=finite_numeric rendered=unknown");
                    } catch (Throwable ignored) { current.captureFailures.incrementAndGet(); }
                }
            });
            current.summaryCount = 0;
        } catch (Throwable ignored) {
            current.queueDropped.incrementAndGet(); current.oemQueueDropped.incrementAndGet();
        }
    }

    private static final class State {
        final int[] properties = {0x26400826, 0x21400825, 0x21400827, 0x214008c0, 0x214009f2,
                0x214008e1, 0x21400c14, 0x26400c15, 0x21400c0b, 0x21400c0c, 0x21400c58};
        final String[] stages = {"subscription_list", "subscription_post", "registration_start",
                "manager_available", "register_call", "register_return", "registration_exception",
                "service_connected", "service_disconnected", "service_event", "helper_event",
                "map_presence", "map_size", "map_member", "sr_gate", "switch_decision",
                "switch_call", "switch_return", "card_dispatch", "card_dispatch_return",
                "card_fault", "card_ep40_41", "card_ep32", "card_view", "card_page_return",
                "queue_thread", "queue_add_return", "queue_poll", "unity_initialized",
                "bridge_schedule_call", "bridge_schedule_return", "bridge_call", "bridge_return",
                "registration_lambda_enter", "registration_lambda_return", "property_error",
                "card_hide_return", "card_execute", "switch_map_presence", "switch_map_member",
                "oem_callback_map", "oem_callback_value_change", "oem_callback_rate_drop",
                "oem_callback_executor_attempt", "oem_callback_executor_return"};
        final String process = android.os.Process.myPid() + "-" + SystemClock.elapsedRealtimeNanos();
        final ReentrantLock lock = new ReentrantLock();
        final AtomicLong observed = new AtomicLong(), suppressed = new AtomicLong(), lockDropped = new AtomicLong(),
                rateDropped = new AtomicLong(), queueDropped = new AtomicLong(), captureFailures = new AtomicLong(),
                oemRateDropped = new AtomicLong(), oemLockDropped = new AtomicLong(), oemQueueDropped = new AtomicLong();
        final Entry[] last = new Entry[(properties.length + 1) * stages.length * 4];
        final Entry[] oemLast = new Entry[64 * stages.length * 4];
        final SrStore sr = new SrStore();
        final ThreadPoolExecutor writer;
        long credit = 64000L, refilledAt = SystemClock.elapsedRealtime();
        long oemCredit = 8000L, oemRefilledAt = SystemClock.elapsedRealtime();
        long oemMapCredit = 2000L, oemMapRefilledAt = SystemClock.elapsedRealtime();
        long summaryCount, summaryStart;
        double summaryMinimum, summaryMaximum;
        State() {
            writer = new ThreadPoolExecutor(1, 1, 30L, TimeUnit.SECONDS,
                    new ArrayBlockingQueue<Runnable>(64), new ThreadFactory() {
                public Thread newThread(Runnable work) {
                    Thread thread = new Thread(work, "TurnDiagnostics"); thread.setDaemon(true); return thread;
                }
            }, new ThreadPoolExecutor.AbortPolicy());
            writer.allowCoreThreadTimeOut(true);
        }
    }

    private static final class Entry implements Runnable {
        final State owner;
        final int stage, property, area, status, value, detail;
        final long timestamp, mono, wall, thread;
        final boolean known, tuple;
        final String rawType, rawValue;
        final boolean oem;
        Entry(State owner, int stage, int property, int area, int status, long timestamp, boolean known,
              int value, int detail, boolean tuple, long mono, long wall, long thread) {
            this(owner, stage, property, area, status, timestamp, known, value, detail, tuple, mono, wall,
                    thread, "unknown", "unknown", false);
        }
        Entry(State owner, int stage, int property, int area, int status, long timestamp, boolean known,
              int value, int detail, boolean tuple, long mono, long wall, long thread,
              String rawType, String rawValue, boolean oem) {
            this.owner = owner; this.stage = stage; this.property = property; this.area = area;
            this.status = status; this.timestamp = timestamp; this.known = known; this.value = value;
            this.detail = detail; this.tuple = tuple; this.mono = mono; this.wall = wall; this.thread = thread;
            this.rawType = rawType; this.rawValue = rawValue; this.oem = oem;
        }
        public void run() {
            try {
                String sinkCounters = RoadTestLog.ssLogcatCountersBeforeDispatch();
                RoadTestLog.ssLog("turn_diag", "v=1 process=" + owner.process + " thread=" + thread
                        + " stage=" + owner.stages[stage] + " detail=" + detail
                        + " identity=" + (tuple ? "property_tuple" : "unknown")
                        + " property=" + property + " area=" + area + " status=" + (tuple ? status : "unknown")
                        + " source_time_raw=" + (tuple ? timestamp : "unknown") + " source_unit=unknown"
                        + " value=" + (known ? value : "unknown") + " wall_ms=" + wall + " mono_ms=" + mono
                        + " write_mono_ms=" + SystemClock.elapsedRealtime()
                        + " observed=" + owner.observed.get() + " suppressed=" + owner.suppressed.get()
                        + " lock_dropped=" + owner.lockDropped.get() + " rate_dropped=" + owner.rateDropped.get()
                        + " queue_dropped=" + owner.queueDropped.get() + " capture_failures=" + owner.captureFailures.get()
                        + sinkCounters + (oem ? " oem_raw_type=" + rawType
                                + " oem_raw_value=" + rawValue + " oem_rate_dropped=" + owner.oemRateDropped.get()
                                + " oem_lock_dropped=" + owner.oemLockDropped.get()
                                + " oem_queue_dropped=" + owner.oemQueueDropped.get() : "")
                        + " rendered=unknown audio=unknown side_view=unknown");
            } catch (Throwable ignored) { owner.captureFailures.incrementAndGet(); }
        }
    }
    // sr_display_begin: same writer and sink, independent fixed numeric capture budget.
    public static void srState(Object owner, boolean initialized, boolean paused, boolean current, int stage) {
        try {
            if (stage < 1 || stage > 7) return;
            srEmit(owner, stage, 0, -1, -1, (initialized ? 1 : 0) | (paused ? 2 : 0)
                    | (current ? 4 : 0), -1, 0);
        } catch (Throwable ignored) { srFailed(); }
    }

    public static void srCallback(Object owner, Object parsed) {
        try {
            if (!(parsed instanceof com.hozonauto.bridge.bean.CarSettingData)) return;
            com.hozonauto.bridge.bean.CarSettingData data = (com.hozonauto.bridge.bean.CarSettingData) parsed;
            int action = "SHOW_STATE".equals(data.action) ? 4 : "LOADING_STATE".equals(data.action) ? 5 : 0;
            if (action == 0) return;
            String value = data.value;
            srEmit(owner, 8, action, srParam(value), srLength(value), -1, -1, 0);
        } catch (Throwable ignored) { srFailed(); }
    }

    public static long srRequest(Object owner, String source, Object object) {
        try {
            int action = 0;
            String value = null;
            if ("MultiWindow".equals(source) && object instanceof com.hozonauto.bridge.bean.CarSettingData) {
                com.hozonauto.bridge.bean.CarSettingData data = (com.hozonauto.bridge.bean.CarSettingData) object;
                if ("switchwindow".equals(data.action)) { action = 1; value = data.value; }
            } else if ("SR".equals(source) && object instanceof CarMapData) {
                CarMapData data = (CarMapData) object;
                if ("ACTIVITY_STATE".equals(data.action)) { action = 2; value = data.activityState; }
                else if ("VIEW_STATE".equals(data.action)) { action = 3; value = data.viewState; }
            }
            if (action == 0) return 0;
            return srEmit(owner, 9, action, srParam(value), srLength(value), -1, -1, 0);
        } catch (Throwable ignored) { srFailed(); return 0; }
    }

    public static void srBoundary(int stage, long request) {
        try {
            if (request == 0 || stage < 10 || stage > 12) return;
            srEmit(null, stage, (int) ((request >>> 20) & 15), (int) ((request >>> 16) & 15),
                    ((int) request & 65535) - 1, -1, -1, request);
        } catch (Throwable ignored) { srFailed(); }
    }

    public static void srPoint(Object owner, int stage, int value, int detail) {
        try {
            if (stage < 13 || stage > 32) return;
            srEmit(owner, stage, 0, value, -1, -1, detail, 0);
        } catch (Throwable ignored) { srFailed(); }
    }

    private static int srLength(String value) { return value == null ? -1 : Math.min(65534, value.length()); }
    private static int srParam(String value) {
        if (value == null) return 0;
        if ("0".equals(value)) return 1;
        if ("1".equals(value)) return 2;
        if ("0,0".equals(value)) return 3;
        if ("0,1".equals(value)) return 4;
        if ("1,0".equals(value)) return 5;
        if ("1,1".equals(value)) return 6;
        if ("SR".equals(value)) return 7;
        if ("VehicleSetting".equals(value)) return 8;
        return 9;
    }

    private static void srFailed() {
        State current = state;
        if (current != null) current.sr.failures.incrementAndGet();
    }

    private static long srEmit(Object object, int stage, int action, int value, int length,
                               int bits, int detail, long request) {
        State current = state();
        SrStore store = current.sr;
        store.observed.incrementAndGet();
        if (!store.lock.tryLock()) { store.lockDropped.incrementAndGet(); return 0; }
        try {
            long mono = SystemClock.elapsedRealtimeNanos();
            long ms = mono / 1000000L;
            SrSlot slot = null;
            int ownerId = (int) ((request >>> 24) & 65535);
            int epoch = 0; // Request boundary has no owner epoch encoded; 0 means unknown.
            if (object != null) {
                int vacant = -1;
                for (int i = 0; i < store.slots.length; i++) {
                    SrSlot item = store.slots[i];
                    Object referent = item == null ? null : item.object.get();
                    if (referent == object) { slot = item; break; }
                    if (referent == null && vacant < 0) vacant = i;
                }
                if (slot == null) {
                    if (vacant < 0 || store.ownerSequence == 65535) {
                        store.slotDropped.incrementAndGet(); return 0;
                    }
                    slot = new SrSlot(object, ++store.ownerSequence);
                    store.slots[vacant] = slot;
                }
                ownerId = slot.id;
                if (stage == 1 || stage == 13 || stage == 27) slot.epoch++;
                epoch = slot.epoch;
                // Setter-only state transitions. Failed enqueue never advances remembered state.
                if ((stage == 4 || stage == 5) && bits == slot.stateBits) {
                    store.suppressed.incrementAndGet(); return 0;
                }
                if (slot.seen[stage] && ms - slot.time[stage] < 5000L
                        && slot.action[stage] == action && slot.value[stage] == value
                        && slot.length[stage] == length && slot.bits[stage] == bits
                        && slot.detail[stage] == detail && slot.lastEpoch[stage] == epoch) {
                    store.suppressed.incrementAndGet(); return 0;
                }
            }
            if (store.attempts >= 4096) { store.capDropped.incrementAndGet(); return 0; }
            long refill = Math.max(0L, ms - store.refilledAt);
            store.credit = Math.min(16000L, store.credit + Math.min(refill, 4000L) * 4L);
            store.refilledAt = ms;
            if (store.credit < 1000L) { store.rateDropped.incrementAndGet(); return 0; }
            store.credit -= 1000L;
            long seq = ++store.attempts;
            if (stage == 9) {
                // Seq <=4096, id <=65535, action/param <=15, length+1 <=65535.
                request = (seq << 40) | ((long) ownerId << 24) | ((long) action << 20)
                        | ((long) value << 16) | (length + 1);
            }
            SrEntry entry = new SrEntry(current, seq, mono, System.currentTimeMillis(),
                    Thread.currentThread().getId(), ownerId, epoch, stage, request,
                    action, value, length, bits, detail);
            try { current.writer.execute(entry); }
            catch (Throwable ignored) { store.queueDropped.incrementAndGet(); return 0; }
            if (slot != null) {
                slot.seen[stage] = true; slot.time[stage] = ms; slot.action[stage] = action;
                slot.value[stage] = value; slot.length[stage] = length; slot.bits[stage] = bits;
                slot.detail[stage] = detail; slot.lastEpoch[stage] = epoch;
                if (stage <= 7) slot.stateBits = bits;
            }
            return request;
        } finally { store.lock.unlock(); }
    }

    private static final class SrSlot {
        final java.lang.ref.WeakReference<Object> object;
        final int id;
        int positionOperations; // sr_position field
        int epoch, stateBits = -1;
        final boolean[] seen = new boolean[33];
        final long[] time = new long[33];
        final int[] action = new int[33], value = new int[33], length = new int[33],
                bits = new int[33], detail = new int[33], lastEpoch = new int[33];
        SrSlot(Object object, int id) { this.object = new java.lang.ref.WeakReference<Object>(object); this.id = id; }
    }

    private static final class SrStore {
        final ReentrantLock lock = new ReentrantLock();
        final SrSlot[] slots = new SrSlot[16];
        final AtomicLong observed = new AtomicLong(), suppressed = new AtomicLong(),
                lockDropped = new AtomicLong(), rateDropped = new AtomicLong(), queueDropped = new AtomicLong(),
                slotDropped = new AtomicLong(), capDropped = new AtomicLong(), failures = new AtomicLong();
        int observationAttempts, observationOutstanding; // sr_observation candidate
        int positionOperations; // sr_position field
        int ownerSequence;
        long attempts, credit = 16000L, refilledAt = SystemClock.elapsedRealtime();
        final String[] stages = {"unused", "helper_init_enter", "helper_init_return", "loading_applied",
                "current_applied", "paused_applied", "helper_destroy_enter", "helper_destroy_return",
                "callback_received", "request_captured", "post_return", "bridge_enter", "bridge_return",
                "view_init_enter", "view_init_return", "view_pause_enter", "player_pause_return", "view_pause_return",
                "view_resume_enter", "player_resume_return", "view_resume_return", "view_destroy_enter",
                "player_destroy_return", "view_destroy_return", "focus_call", "focus_return", "surface_visibility_return",
                "page_attach", "page_detach", "page_request", "page_method_return", "unused31", "page_field_write"};
    }

    private static final class SrEntry implements Runnable {
        final State owner;
        final long seq, mono, wall, thread, request;
        final int ownerId, epoch, stage, action, value, length, bits, detail;
        SrEntry(State owner, long seq, long mono, long wall, long thread, int ownerId, int epoch,
                int stage, long request, int action, int value, int length, int bits, int detail) {
            this.owner = owner; this.seq = seq; this.mono = mono; this.wall = wall; this.thread = thread;
            this.ownerId = ownerId; this.epoch = epoch; this.stage = stage; this.request = request;
            this.action = action; this.value = value; this.length = length; this.bits = bits; this.detail = detail;
        }
        public void run() {
            SrStore s = owner.sr;
            try {
                String sinkCounters = RoadTestLog.ssLogcatCountersBeforeDispatch();
                RoadTestLog.ssLog("sr_display", "v=1 process=" + owner.process + " seq=" + seq
                        + " mono_ns=" + mono + " wall_ms=" + wall + " thread=" + thread
                        + " owner=" + ownerId + " owner_epoch=" + epoch + " stage=" + s.stages[stage]
                        + " request=" + request + " action=" + action + " param=" + value
                        + " param_len=" + length + " state_bits=" + bits + " detail=" + detail
                        + " param_scope=" + (stage >= 10 && stage <= 12 ? "request_capture" : "local_capture")
                        + " write_mono_ns=" + SystemClock.elapsedRealtimeNanos()
                        + " observed=" + s.observed.get() + " suppressed=" + s.suppressed.get()
                        + " lock_dropped=" + s.lockDropped.get() + " rate_dropped=" + s.rateDropped.get()
                        + " queue_dropped=" + s.queueDropped.get() + " slot_dropped=" + s.slotDropped.get()
                        + " cap_dropped=" + s.capDropped.get() + " capture_failures=" + s.failures.get()
                        + sinkCounters
                        + " counters_at=write snapshot=non_atomic callback_link=unknown"
                        + " native_show_hide=unknown native_camera=unknown rendered=unknown");
            } catch (Throwable ignored) { s.failures.incrementAndGet(); }
        }
    }
    // sr_display_end

    // sr_position_begin: passive payloads share existing SR slots, budget and writer.
    public static long srPositionBegin(Object object) {
        try {
            if (object == null) return 0;
            State current = state(); SrStore store = current.sr;
            if (!store.lock.tryLock()) { store.lockDropped.incrementAndGet(); return 0; }
            try {
                if (store.positionOperations >= 16) { store.capDropped.incrementAndGet(); return 0; }
                SrSlot slot = null; int vacant = -1;
                for (int i = 0; i < store.slots.length; i++) {
                    SrSlot item = store.slots[i];
                    Object referent = item == null ? null : item.object.get();
                    if (referent == object) { slot = item; break; }
                    if (referent == null && vacant < 0) vacant = i;
                }
                if (slot == null) {
                    if (vacant < 0 || store.ownerSequence == 65535) { store.slotDropped.incrementAndGet(); return 0; }
                    slot = new SrSlot(object, ++store.ownerSequence); store.slots[vacant] = slot;
                }
                if (slot.positionOperations >= 2) { store.capDropped.incrementAndGet(); return 0; }
                slot.positionOperations++;
                int operation = ++store.positionOperations;
                return ((long) operation << 48) | ((long) slot.id << 32) | ((long) slot.epoch & 0xffffffffL);
            } finally { store.lock.unlock(); }
        } catch (Throwable ignored) { srFailed(); return 0; }
    }

    public static boolean srPositionCommit(long token, long[] data, int rows, int pendingDropped) {
        try {
            if (token == 0 || data == null || data.length != 1024 || rows < 1 || rows > 8) return false;
            State current = state; if (current == null) return false;
            SrStore store = current.sr; store.observed.incrementAndGet();
            if (!store.lock.tryLock()) { store.lockDropped.incrementAndGet(); return false; }
            try {
                if (store.attempts >= 4096) { store.capDropped.incrementAndGet(); return false; }
                long mono = SystemClock.elapsedRealtimeNanos(), ms = mono / 1000000L;
                long refill = Math.max(0L, ms - store.refilledAt);
                store.credit = Math.min(16000L, store.credit + Math.min(refill, 4000L) * 4L);
                store.refilledAt = ms;
                if (store.credit < 1000L) { store.rateDropped.incrementAndGet(); return false; }
                store.credit -= 1000L;
                long seq = ++store.attempts;
                SrPositionEntry entry = new SrPositionEntry(current, seq, token, mono,
                        System.currentTimeMillis(), Thread.currentThread().getId(), data, rows, pendingDropped);
                try { current.writer.execute(entry); return true; }
                catch (Throwable ignored) { store.queueDropped.incrementAndGet(); return false; }
            } finally { store.lock.unlock(); }
        } catch (Throwable ignored) { srFailed(); return false; }
    }

    private static final class SrPositionEntry implements Runnable {
        final State owner;
        final long seq, token, mono, wall, thread;
        final long[] data;
        final int rows, pendingDropped;
        SrPositionEntry(State owner, long seq, long token, long mono, long wall, long thread,
                        long[] data, int rows, int pendingDropped) {
            this.owner = owner; this.seq = seq; this.token = token; this.mono = mono;
            this.wall = wall; this.thread = thread; this.data = data;
            this.rows = rows; this.pendingDropped = pendingDropped;
        }
        public void run() {
            try {
                SrStore s = owner.sr;
                String sinkCounters = RoadTestLog.ssLogcatCountersBeforeDispatch();
                StringBuilder out = new StringBuilder(24576);
                out.append("v=1 process=").append(owner.process).append(" seq=").append(seq)
                   .append(" op=").append(token >>> 48).append(" owner=").append((token >>> 32) & 65535)
                   .append(" owner_epoch=").append((int) token).append(" mono_ns=").append(mono)
                   .append(" wall_ms=").append(wall).append(" thread=").append(thread)
                   .append(" rows=").append(rows).append(" stride=128 data=");
                for (int i = 0, n = rows * 128; i < n; i++) {
                    if (i != 0) out.append(','); out.append(data[i]);
                }
                out.append(" pending_dropped=").append(pendingDropped)
                   .append(" write_mono_ns=").append(SystemClock.elapsedRealtimeNanos())
                   .append(" observed=").append(s.observed.get()).append(" lock_dropped=").append(s.lockDropped.get())
                   .append(" rate_dropped=").append(s.rateDropped.get()).append(" queue_dropped=").append(s.queueDropped.get())
                   .append(" slot_dropped=").append(s.slotDropped.get()).append(" cap_dropped=").append(s.capDropped.get())
                   .append(" capture_failures=").append(s.failures.get())
                   .append(sinkCounters)
                   .append(" counters_at=write budget=shared_sr snapshot=sequential rt_events=unknown")
                   .append(" native_show_hide=unknown native_camera=unknown rendered=unknown");
                if (out.length() <= 32768) RoadTestLog.ssLog("sr_position", out.toString());
                else s.failures.incrementAndGet();
            } catch (Throwable ignored) { owner.sr.failures.incrementAndGet(); }
            finally { com.hozonauto.sr.util.SrSurfacePositionDiagnostics.release(data); }
        }
    }
    // sr_position_end

    // sr_observation additive candidate: old schemas and methods remain byte-identical.
    public static void srObservationCommit(int kind, long[] data, long[] loss) {
        try {
            if ((kind != 1 && kind != 2) || data == null || loss == null || loss.length != 5
                    || data.length < 32 || data.length > 848 || (kind == 1 && data.length != 32)
                    || (kind == 2 && (data.length - 32) % 34 != 0)) return;
            State current = state(); SrStore s = current.sr;
            s.observed.incrementAndGet();
            if (!s.lock.tryLock()) { s.lockDropped.incrementAndGet(); return; }
            try {
                if (s.observationAttempts >= 512 || s.attempts >= 4096) { s.capDropped.incrementAndGet(); return; }
                if (s.observationOutstanding >= 8) { s.queueDropped.incrementAndGet(); return; }
                long mono = SystemClock.elapsedRealtimeNanos(), ms = mono / 1000000L;
                long refill = Math.max(0L, ms - s.refilledAt);
                s.credit = Math.min(16000L, s.credit + Math.min(refill, 4000L) * 4L); s.refilledAt = ms;
                if (s.credit < 1000L) { s.rateDropped.incrementAndGet(); return; }
                s.credit -= 1000L; long seq = ++s.attempts;
                s.observationAttempts++; s.observationOutstanding++;
                try { current.writer.execute(new SrObservationEntry(current, seq, mono,
                        System.currentTimeMillis(), kind, data, loss)); }
                catch (Throwable ignored) { s.observationOutstanding--; s.queueDropped.incrementAndGet(); }
            } finally { s.lock.unlock(); }
        } catch (Throwable ignored) { srFailed(); }
    }
    private static final class SrObservationEntry implements Runnable {
        final State owner; final long seq,mono,wall; final int kind; final long[] data,loss;
        SrObservationEntry(State owner,long seq,long mono,long wall,int kind,long[] data,long[] loss) {
            this.owner=owner; this.seq=seq; this.mono=mono; this.wall=wall; this.kind=kind; this.data=data; this.loss=loss;
        }
        public void run() {
            SrStore s=owner.sr;
            try {
                String sinkCounters=RoadTestLog.ssLogcatCountersBeforeDispatch();
                StringBuilder out=new StringBuilder(18000);
                out.append("v=1 process=").append(owner.process).append(" seq=").append(seq)
                   .append(" mono_ns=").append(mono).append(" wall_ms=").append(wall)
                   .append(" kind=").append(kind).append(" count=").append(data.length).append(" data=");
                for(int i=0;i<data.length;i++) { if(i!=0)out.append(','); out.append(data[i]); }
                out.append(" request_dropped=").append(loss[0]).append(" event_dropped=").append(loss[1])
                   .append(" scope_dropped=").append(loss[2]).append(" capture_dropped=").append(loss[3])
                   .append(" capture_failed=").append(loss[4])
                   .append(" write_mono_ns=").append(SystemClock.elapsedRealtimeNanos())
                   .append(" observed=").append(s.observed.get()).append(" lock_dropped=").append(s.lockDropped.get())
                   .append(" rate_dropped=").append(s.rateDropped.get()).append(" queue_dropped=").append(s.queueDropped.get())
                   .append(" slot_dropped=").append(s.slotDropped.get()).append(" cap_dropped=").append(s.capDropped.get())
                   .append(" capture_failures=").append(s.failures.get())
                   .append(sinkCounters)
                   .append(" counters_at=write local_losses_at=commit budget=shared_sr snapshot=sequential")
                   .append(" vehicle_event=unknown dispatch_acceptance=unknown rt_events=unknown rendered=unknown");
                if(out.length()<=20480)RoadTestLog.ssLog("sr_observation",out.toString());
                else s.failures.incrementAndGet();
            } catch(Throwable ignored) { s.failures.incrementAndGet(); }
            finally { s.lock.lock(); try { s.observationOutstanding--; } finally { s.lock.unlock(); } }
        }
    }

}
