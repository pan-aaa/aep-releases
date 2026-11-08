package com.hozonauto.multiwindow.roadtest;

import android.car.hardware.CarPropertyValue;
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

    public static void bridge(int stage, String source, Object object) {
        try {
            if (!"SR".equals(source) || !(object instanceof CarMapData)) return;
            CarMapData data = (CarMapData) object;
            if (!"ADAS_SIGNAL".equals(data.action) || data.canData == null) return;
            CarAdasValue value = data.canData;
            if (propertySlot(value.mPropertyId) < 0) return;
            // A copied, fixed-width numeric payload only. Never serialize arbitrary objects/text.
            String raw = value.mValue;
            boolean known = raw != null && raw.length() > 0 && raw.length() <= 11;
            int number = 0;
            if (known) {
                try { number = Integer.parseInt(raw); }
                catch (NumberFormatException ignored) { known = false; }
            }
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
                "card_hide_return", "card_execute", "switch_map_presence", "switch_map_member"};
        final String process = android.os.Process.myPid() + "-" + SystemClock.elapsedRealtimeNanos();
        final ReentrantLock lock = new ReentrantLock();
        final AtomicLong observed = new AtomicLong(), suppressed = new AtomicLong(), lockDropped = new AtomicLong(),
                rateDropped = new AtomicLong(), queueDropped = new AtomicLong(), captureFailures = new AtomicLong();
        final Entry[] last = new Entry[(properties.length + 1) * stages.length * 4];
        final ThreadPoolExecutor writer;
        long credit = 64000L, refilledAt = SystemClock.elapsedRealtime();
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
        Entry(State owner, int stage, int property, int area, int status, long timestamp, boolean known,
              int value, int detail, boolean tuple, long mono, long wall, long thread) {
            this.owner = owner; this.stage = stage; this.property = property; this.area = area;
            this.status = status; this.timestamp = timestamp; this.known = known; this.value = value;
            this.detail = detail; this.tuple = tuple; this.mono = mono; this.wall = wall; this.thread = thread;
        }
        public void run() {
            try {
                long[] io = RoadTestLog.ssDiagnosticCounters();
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
                        + " io_failures_before=" + io[0] + " lock_contentions_before=" + io[1]
                        + " rotations_before=" + io[2] + " rendered=unknown audio=unknown side_view=unknown");
            } catch (Throwable ignored) { owner.captureFailures.incrementAndGet(); }
        }
    }
}
