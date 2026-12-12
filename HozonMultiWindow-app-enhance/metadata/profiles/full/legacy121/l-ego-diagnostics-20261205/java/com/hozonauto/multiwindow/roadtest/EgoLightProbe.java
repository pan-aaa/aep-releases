package com.hozonauto.multiwindow.roadtest;

import android.car.hardware.CarPropertyValue;
import android.os.SystemClock;
import com.hozonauto.bridge.bean.CarMapData;
import com.hozonauto.sr.unity.data.CarAdasValue;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.locks.ReentrantLock;

/** L121 passive diagnostics, enabled on existing callbacks; no render/control calls or file sink. */
public final class EgoLightProbe {
    private static final int SLOTS = 16, STAGES = 10, KEYS = STAGES * SLOTS;
    private static final ReentrantLock LOCK = new ReentrantLock();
    private static final AtomicLong OBSERVED = new AtomicLong(), SAMPLED = new AtomicLong();
    private static final AtomicLong CONTENTION = new AtomicLong(), FAILURES = new AtomicLong();
    private static final AtomicLong[] EPOCH = {new AtomicLong()};
    private static final long[] LAST = new long[KEYS], SOURCE_TIME = new long[KEYS];
    private static final int[] AREA = new int[KEYS];
    private static final boolean[] ADMITTED = new boolean[KEYS], SEEN = new boolean[KEYS];
    private static long windowAt;
    private static int windowCount;
    private EgoLightProbe() { }

    public static void manager121(CarPropertyValue value) { property(0, 0, value); }
    public static void ingress121(CarPropertyValue value) { property(0, 1, value); }
    public static void bridgeCall121(String source, Object value) { bridge(0, 2, source, value); }
    public static void bridgeReturn121(String source, Object value) { bridge(0, 3, source, value); }
    public static void bridgeMissing121(String source, Object value) { bridge(0, 4, source, value); }
    public static void code121(int live, int cache) { code(0, live, cache); }
    public static void variant121(int door, int drive, int tire) { variant(0, door, drive, tire); }
    public static void selected121(int vehicleType) { selected(0, vehicleType); }
    public static void start121(Object owner) { lifecycle(0, 8, owner); }
    public static void destroy121(Object owner) { lifecycle(0, 9, owner); }

    // Eleven existing diagnostic IDs remain opaque candidates, never a request enum.
    private static int slot(int id) {
        switch (id) {
            case 0x214008f4: return 1;
            case 0x21400844: return 2;
            case 0x26400826: return 3;
            case 0x21400825: return 4;
            case 0x21400827: return 5;
            case 0x214008c0: return 6;
            case 0x214009f2: return 7;
            case 0x214008e1: return 8;
            case 0x21400c14: return 9;
            case 0x26400c15: return 10;
            case 0x21400c0b: return 11;
            case 0x21400c0c: return 12;
            case 0x21400c58: return 13;
            case 0x11400408: return 14;
            case 0x11400e03: return 15;
            default: return -1;
        }
    }

    /** Admission before formatting/getValue: 2/s per fixed key, 8/s across this candidate. */
    private static long admit(int profile, int stage, int slot) {
        OBSERVED.incrementAndGet();
        if (!LOCK.tryLock()) { CONTENTION.incrementAndGet(); return -1; }
        try {
            long now = SystemClock.elapsedRealtimeNanos();
            int key = (profile * STAGES + stage) * SLOTS + slot;
            if (ADMITTED[key] && now >= LAST[key] && now - LAST[key] < 500000000L) {
                SAMPLED.incrementAndGet(); return -1;
            }
            if (now < windowAt || now - windowAt >= 1000000000L) { windowAt = now; windowCount = 0; }
            if (windowCount >= 8) { SAMPLED.incrementAndGet(); return -1; }
            windowCount++; ADMITTED[key] = true; LAST[key] = now;
            return now;
        } finally { LOCK.unlock(); }
    }

    private static String order(int profile, int stage, int slot, int area, long time) {
        if (!LOCK.tryLock()) { CONTENTION.incrementAndGet(); return "unobserved_contention"; }
        try {
            int key = (profile * STAGES + stage) * SLOTS + slot;
            String out = !SEEN[key] || AREA[key] != area ? "first_or_area_changed"
                    : time == SOURCE_TIME[key] ? "duplicate" : time > SOURCE_TIME[key] ? "advanced" : "regressed";
            SEEN[key] = true; AREA[key] = area; SOURCE_TIME[key] = time;
            return out;
        } finally { LOCK.unlock(); }
    }

    private static void property(int profile, int stage, CarPropertyValue value) {
        try {
            if (value == null) return;
            int id = value.getPropertyId(), slot = slot(id);
            if (slot < 0) return;
            long now = admit(profile, stage, slot); if (now < 0) return;
            // Existing callback object only, never a vehicle-service getter.
            Object raw = value.getValue();
            tuple(profile, stage, slot, id, value.getAreaId(), value.getStatus(), value.getTimestamp(),
                    raw instanceof Integer, raw instanceof Integer ? ((Integer) raw).intValue() : 0, now);
        } catch (Throwable ignored) { FAILURES.incrementAndGet(); }
    }

    private static void bridge(int profile, int stage, String source, Object object) {
        try {
            if (!"SR".equals(source) || !(object instanceof CarMapData)) return;
            CarMapData data = (CarMapData) object;
            if (!"ADAS_SIGNAL".equals(data.action) || data.canData == null) return;
            CarAdasValue value = data.canData;
            int slot = slot(value.mPropertyId); if (slot < 0) return;
            long now = admit(profile, stage, slot); if (now < 0) return;
            String raw = value.mValue;
            boolean known = raw != null && raw.length() > 0 && raw.length() <= 11;
            int number = 0;
            if (known) {
                try { number = Integer.parseInt(raw); }
                catch (NumberFormatException ignored) { known = false; }
            }
            tuple(profile, stage, slot, value.mPropertyId, value.mAreaId, value.mStatus,
                    value.mTimestamp, known, number, now);
        } catch (Throwable ignored) { FAILURES.incrementAndGet(); }
    }

    private static void tuple(int profile, int stage, int slot, int id, int area, int status,
            long timestamp, boolean known, int raw, long now) {
        String kind = id == 0x214008f4 ? "pilot_raw" : id == 0x21400844 ? "nnp_raw"
                : slot >= 14 ? "framework_constant_unbound" : "opaque_oem_candidate";
        emit(profile, stage, now, "input=" + kind + " property=" + id + " area=" + area + " status=" + status
                + " raw_known=" + known + " raw=" + (known ? Integer.toString(raw) : "unknown")
                + " source_time=" + timestamp + " source_unit=unknown source_clock=unknown receipt_ns=" + now
                + " source_age_ns=unknown freshness=unverified source_order_among_admitted="
                + order(profile, stage, slot, area, timestamp)
                + " tuple_atomicity=unknown active_semantic=unknown cached_or_replay=unknown"
                + " whole_turn_request=unknown hazard_request=unknown dark_phase=unknown"
                + " java_call=" + (stage == 2) + " java_normal_return=" + (stage == 3)
                + " interface_missing=" + (stage == 4));
    }

    private static void code(int profile, int live, int cache) {
        try {
            long now = admit(profile, 5, 0); if (now < 0) return;
            String used = live >= 0 ? "live_property" : cache >= 0 ? "persisted_cache" : "prior_static_default";
            emit(profile, 5, now, "input=CarConfig.initCarCode live_code=" + live + " cache_code=" + cache
                    + " selected_source_branch=" + used + " runtime_variant=unproved asset_selection=unknown");
        } catch (Throwable ignored) { FAILURES.incrementAndGet(); }
    }

    private static void variant(int profile, int door, int drive, int tire) {
        try {
            long now = admit(profile, 6, 0); if (now < 0) return;
            emit(profile, 6, now, "input=SrUnityHelper.initVehicleType door_type=" + door
                    + " wheel_drive_type=" + drive + " tire_specs=" + tire
                    + " source=existing_local_property_reads defaults_may_apply=true asset_selection=unknown");
        } catch (Throwable ignored) { FAILURES.incrementAndGet(); }
    }

    private static void selected(int profile, int vehicleType) {
        try {
            long now = admit(profile, 7, 0); if (now < 0) return;
            emit(profile, 7, now, "input=SrUnityHelper.initVehicleType unity_vehicle_type=" + vehicleType
                    + " source=final_java_field_write selector_native=unproved asset_selection=unknown");
        } catch (Throwable ignored) { FAILURES.incrementAndGet(); }
    }

    private static void lifecycle(int profile, int stage, Object owner) {
        try {
            long epoch = EPOCH[profile].incrementAndGet();
            long now = admit(profile, stage, 0); if (now < 0) return;
            emit(profile, stage, now, "input=SrUnityHelper.lifecycle_method_enter owner_identity="
                    + (owner == null ? 0 : System.identityHashCode(owner)) + " epoch_after_enter=" + epoch
                    + " init_completed=unknown connected=unknown clear_on_destroy=unknown");
        } catch (Throwable ignored) { FAILURES.incrementAndGet(); }
    }

    private static void emit(int profile, int stage, long now, String payload) {
        String version = "121";
        String boundary = stage == 0 ? "manager_raw_before_normalization" : stage == 1 ? "sr_input_before_gate"
                : stage == 2 ? "java_interface_call" : stage == 3 ? "java_interface_return"
                : stage == 4 ? "java_interface_missing" : stage == 5 ? "car_config_source"
                : stage == 6 ? "variant_inputs" : stage == 7 ? "variant_java_selected"
                : stage == 8 ? "init_enter" : stage == 9 ? "destroy_enter" : "core_desired_only";
        RoadTestLog.ssLog("sr_ego_probe", "profile=" + version + " boundary=" + boundary
                + " diagnostic_epoch_at_receipt=" + (profile >= 0 ? EPOCH[profile].get() : -1)
                + " epoch_scope=probe_lifecycle_not_source_token model_generation=unknown mono_ns=" + now
                + " config_scope=diagnostic121_default logging_enabled=true display_default=false rgb_default_configured=false"
                + " consumer_bound=false actual_apply=unknown actual_clear=unknown rendered=unknown"
                + " suppression_gate=disabled_rgb_unconfigured_unproven_inputs_consumer"
                + " sampling=fixed_key_2ps_global_8ps observed=" + OBSERVED.get() + " sampled=" + SAMPLED.get()
                + " lock_dropped=" + CONTENTION.get() + " capture_failures=" + FAILURES.get() + " " + payload);
    }
}
