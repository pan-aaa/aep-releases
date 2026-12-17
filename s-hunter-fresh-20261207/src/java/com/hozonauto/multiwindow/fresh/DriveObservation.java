package com.hozonauto.multiwindow.fresh;

import android.os.SystemClock;
import org.json.JSONArray;
import org.json.JSONObject;
import java.util.HashSet;
import java.lang.reflect.Array;

public final class DriveObservation {
    private static final ThreadLocal<DriveObservation> CURRENT = new ThreadLocal<>();
    private static final ThreadLocal<DriveObservation> CALLBACK = new ThreadLocal<>();
    private static final String[] LANE = {"lane_ID", "lane_type", "lane_state", "lane_color", "lane_equation_C0",
            "lane_equation_C1", "lane_equation_C2", "lane_equation_C3", "laneWidth", "laneLineWidth",
            "lane_start_X", "lane_start_Y", "lane_end_X", "lane_end_Y", "confidence", "validity"};
    private static final String[] POINT = {"posCoordLoca_X", "posCoordLoca_Y", "posCoordLoca_Z"};
    private static final String[] OBJECT = {"id", "type", "localPose.posCoordLoca_X", "localPose.posCoordLoca_Y",
            "localPose.posCoordLoca_Z", "obSize.obSize_length", "obSize.obSize_width", "obSize.obSize_height",
            "heading", "isHighlight", "velocityX", "velocityY", "velocityZ", "speed"};
    private static final Object MISSING = new Object(), UNREADABLE = new Object(), PARENT_NULL = new Object();
    private static long sequence, callbacks, rejected, sampled, failures, queued, workers, workerFailed, lastCapture, captureCost;
    private static long lastHealth, repeated, repeatFirst;
    private static String previousInput, previousHealth;
    private static JSONObject previousStoreHealth;
    private static final int[] PILOT = {0, 1, 2, 3, 0, 4};
    private static final int[] NNP = {0, 1, 2, 2, 3, 4, 0};
    private final JSONObject data = new JSONObject();
    private long frame;
    private final long window;
    private long generation;
    private Object source;
    private String input;
    private boolean finished;
    private String reason = "conversion_incomplete";
    private boolean generated;

    private DriveObservation(long frame, long window) {
        this.frame = frame;
        this.window = window;
    }

    static boolean active() {
        DriveObservation sample = CURRENT.get();
        return sample != null && sample.window == DriveGear.window()
                && sample.generation == RibbonDisplay.observationGeneration();
    }

    private static Object field(Object source, String name) {
        if (source == null) return null;
        try { return source.getClass().getField(name).get(source); }
        catch (ReflectiveOperationException unavailable) { return null; }
    }

    private static Object number(Object value) {
        return value instanceof Number && Double.isFinite(((Number) value).doubleValue()) ? value : JSONObject.NULL;
    }

    private static Object observedField(Object source, String path) {
        for (String key : path.split("\\.")) {
            if (source == null) return PARENT_NULL;
            try { source = source.getClass().getField(key).get(source); }
            catch (NoSuchFieldException missing) { return MISSING; }
            catch (ReflectiveOperationException | SecurityException unavailable) { return UNREADABLE; }
        }
        return source;
    }

    private static char fieldStatus(Object value) {
        if (value == MISSING) return 'm';
        if (value == UNREADABLE) return 'u';
        if (value == PARENT_NULL) return 'p';
        if (value == null) return 'n';
        if (!(value instanceof Number)) return 't';
        return Double.isFinite(((Number) value).doubleValue()) ? 'o' : 'f';
    }

    private static String statusName(char status) {
        switch (status) {
            case 'm': return "missing_field";
            case 'u': return "unreadable";
            case 'p': return "parent_null";
            case 'n': return "null";
            case 'f': return "nonfinite";
            case 'o': return "observed";
            default: return "wrong_type";
        }
    }

    private static Object observedNumber(Object source, String path, StringBuilder states) {
        Object value = observedField(source, path);
        states.append(fieldStatus(value));
        return number(value);
    }

    private static JSONArray xyz(Object point) {
        return new JSONArray().put(number(field(point, "posCoordLoca_X")))
                .put(number(field(point, "posCoordLoca_Y"))).put(number(field(point, "posCoordLoca_Z")));
    }

    private static JSONObject group(Object source, String name, int limit) throws Exception {
        Object array = observedField(source, name + ".data");
        JSONObject result = new JSONObject();
        if (!(array instanceof Object[])) return result.put("count", JSONObject.NULL)
                .put("recorded", JSONObject.NULL).put("truncated", JSONObject.NULL)
                .put("state", fieldStatus(array) == 'o' ? "wrong_type" : statusName(fieldStatus(array))).put("data", new JSONArray()).put("field_status", new JSONArray());
        Object[] values = (Object[]) array;
        JSONArray rows = new JSONArray();
        boolean points = name.equals("decisionInfo");
        String[] fields = points ? POINT : name.equals("laneData") ? LANE : OBJECT;
        JSONArray columns = new JSONArray(), statuses = new JSONArray();
        for (String key : fields) columns.put(key);
        HashSet<String> seen = new HashSet<>();
        int invalid = 0, repeated = 0, nonzero = 0;
        int bytes = 0;
        for (int index = 0; index < Math.min(values.length, limit); index++) {
            Object item = values[index];
            JSONArray row;
            StringBuilder states = new StringBuilder(fields.length);
            if (points) {
                row = new JSONArray();
                for (String key : POINT) row.put(observedNumber(item, key, states));
            } else if (name.equals("laneData")) {
                row = new JSONArray();
                for (String key : LANE) row.put(observedNumber(item, key, states));
            } else {
                row = new JSONArray().put(observedNumber(item, OBJECT[0], states)).put(observedNumber(item, OBJECT[1], states));
                JSONArray position = new JSONArray();
                for (int field = 2; field < 5; field++) position.put(observedNumber(item, OBJECT[field], states));
                row.put(position);
                for (int field = 5; field < OBJECT.length; field++) row.put(observedNumber(item, OBJECT[field], states));
            }
            int rowBytes = row.toString().length() + states.length() + 6;
            if (bytes + rowBytes > 196608) break;
            bytes += rowBytes;
            rows.put(row);
            statuses.put(states.toString());
            if (points) {
                if (row.isNull(0) || row.isNull(1) || row.isNull(2)) invalid++;
                else {
                    if (!seen.add(row.toString())) repeated++;
                    if (row.getDouble(0) != 0 || row.getDouble(1) != 0 || row.getDouble(2) != 0) nonzero++;
                }
            }
        }
        if (points) result.put("invalid", invalid).put("duplicates", repeated).put("all_zero",
                nonzero > 0 ? Boolean.FALSE : invalid > 0 || values.length == 0 || rows.length() != values.length ? JSONObject.NULL : Boolean.TRUE);
        return result.put("count", values.length).put("state", values.length == 0 ? "empty" : "received")
                .put("recorded", rows.length()).put("truncated", values.length - rows.length()).put("data", rows)
                .put("fields", columns).put("field_status", statuses).put("field_status_codes", new JSONObject()
                        .put("o", "observed").put("m", "missing_field").put("n", "null").put("u", "unreadable")
                        .put("f", "nonfinite").put("t", "wrong_type").put("p", "parent_null"));
    }

    private static JSONObject signal(int raw, int[] mapping) throws Exception {
        return new JSONObject().put("raw", raw).put("normalized", raw < 0 || raw >= mapping.length ? JSONObject.NULL : mapping[raw]);
    }

    public static void begin(Object source, long frame) {
        try {
            DriveObservation sample = CURRENT.get();
            if (sample == null || sample.source != source || !active()) return;
            sample.frame = frame;
            sample.data.put("request", frame).put("worker_input_matched", sample.input.equals(inputs(source).toString()));
        } catch (Throwable failure) { Diagnostic.driveError(frame); }
    }

    private static JSONObject inputs(Object source) throws Exception {
        return new JSONObject().put("decisionInfo", group(source, "decisionInfo", 4096))
                .put("laneData", group(source, "laneData", 512)).put("dynamicSRData", group(source, "dynamicSRData", 1024))
                .put("staticSRData", group(source, "staticSRData", 1024));
    }

    public static void observe(Object source, boolean allowed) {
        long now = SystemClock.elapsedRealtime();
        try {
            CALLBACK.remove();
            final long id;
            synchronized (DriveObservation.class) {
                callbacks++;
                if (DriveGear.window() == 0) { rejected++; return; }
                id = ++sequence;
            }
            DriveGear.Reading gear = DriveGear.read();
            DriveObservation sample = new DriveObservation(-1, gear.window);
            sample.generation = RibbonDisplay.observationGeneration();
            sample.source = source;
            JSONObject input = inputs(source);
            sample.input = input.toString();
            sample.data.put("schema_version", 2).put("field_schema", "S261217").put("buildId", Diagnostic.buildIdentity())
                    .put("versionProfile", "S-EP41").put("packageProfile", Diagnostic.TEST_BUILD ? "test" : "release").put("session", DriveStore.SESSION)
                    .put("generation", sample.generation).put("drive_window", gear.window).put("frame", id).put("environment_seq", id)
                    .put("wall_ms", System.currentTimeMillis()).put("callback_ms", now)
                    .put("source_time", number(field(source, "timestamp"))).put("source_time_unit", "unknown")
                    .put("coordinate_unit", "unknown").put("coordinate_frame", "unknown").put("input", input)
                    .put("input_stable_copy", sample.input.equals(inputs(source).toString())).put("input_atomic", false)
                    .put("gear", gear.observation(now)).put("drive_eligible", true).put("state", RibbonDisplay.observation())
                    .put("production_send_allowed", allowed).put("before", JSONObject.NULL).put("after", JSONObject.NULL)
                    .put("source_sequence", JSONObject.NULL).put("source_age_ms", JSONObject.NULL)
                    .put("submitted", JSONObject.NULL).put("consumed", JSONObject.NULL).put("rendered", "unknown")
                    .put("material", "unknown").put("alpha", "unknown").put("color", "unknown").put("clip", "unknown");
            synchronized (DriveObservation.class) {
                sample.data.put("interval_ms", lastCapture == 0 ? JSONObject.NULL : now - lastCapture)
                        .put("callbacks", callbacks).put("rejected", rejected);
                lastCapture = now; sampled++;
                if (sample.input.equals(previousInput)) repeated++;
                else { repeated = 1; repeatFirst = now; previousInput = sample.input; }
                sample.data.put("repeat_count", repeated).put("repeat_first_ms", repeatFirst).put("repeat_last_ms", now)
                        .put("repeat_encoding", "standalone_zlib_each_frame_no_external_reference");
            }
            if (sample.window != DriveGear.window()) return;
            if (allowed) CALLBACK.set(sample);
            else { sample.data.put("worker", "not_scheduled_page_gate"); sample.persist(); }
        } catch (Throwable error) { synchronized (DriveObservation.class) { failures++; } }
        finally {
            synchronized (DriveObservation.class) { captureCost = Math.max(0, SystemClock.elapsedRealtime() - now); }
            health();
        }
    }

    private static final class ObservedWorker implements Runnable {
        final Runnable original;
        final DriveObservation sample;
        ObservedWorker(Runnable original, DriveObservation sample) { this.original = original; this.sample = sample; }
        public void run() {
            DriveObservation prior = CURRENT.get();
            try {
                if (sample.window == DriveGear.window()) {
                    CURRENT.set(sample);
                    sample.data.put("worker_ms", SystemClock.elapsedRealtime()).put("worker_thread", Thread.currentThread().getId())
                            .put("worker_input_matched", sample.input.equals(inputs(sample.source).toString()));
                }
            } catch (Throwable error) { synchronized (DriveObservation.class) { failures++; } }
            boolean returned = false;
            try { synchronized (DriveObservation.class) { workers++; } original.run(); returned = true; }
            finally {
                try {
                    sample.data.put("worker_returned", returned).put("finish_ms", SystemClock.elapsedRealtime());
                    if (!sample.finished) sample.persist();
                    synchronized (DriveObservation.class) { if (!returned) workerFailed++; }
                } catch (Throwable error) { synchronized (DriveObservation.class) { failures++; } }
                finally { if (prior == null) CURRENT.remove(); else CURRENT.set(prior); }
            }
        }
    }

    public static Runnable wrap(Runnable original, Object source) {
        try {
            DriveObservation sample = CALLBACK.get(); CALLBACK.remove();
            if (sample == null || sample.source != source) return original;
            sample.data.put("worker", "wrapped");
            return new ObservedWorker(original, sample);
        } catch (Throwable error) { CALLBACK.remove(); return original; }
    }

    public static void rejected(Runnable runnable) {
        try {
            synchronized (DriveObservation.class) { rejected++; }
            if (runnable instanceof ObservedWorker) {
                DriveObservation sample = ((ObservedWorker) runnable).sample;
                sample.data.put("worker", "executor_rejected"); sample.persist();
            }
        } catch (Throwable ignored) { }
    }

    public static void snapshot(Object environment, boolean after) {
        try {
            DriveObservation sample = CURRENT.get();
            if (!active()) return;
            JSONObject values = new JSONObject();
            for (String axis : new String[] {"n_x", "n_y", "n_z"}) {
                Object value = observedField(environment, axis);
                if (!(value instanceof float[])) {
                    values.put(axis, JSONObject.NULL).put(axis + "_state", fieldStatus(value) == 'o' ? "wrong_type" : statusName(fieldStatus(value)));
                    continue;
                }
                float[] coordinates = (float[]) value;
                JSONArray series = new JSONArray();
                int invalid = 0, nonzero = 0;
                for (int index = 0; index < Math.min(coordinates.length, 4096); index++) {
                    Object coordinate = number(coordinates[index]); series.put(coordinate);
                    if (coordinate == JSONObject.NULL) invalid++;
                    else if (((Number) coordinate).doubleValue() != 0) nonzero++;
                }
                values.put(axis, series).put(axis + "_count", coordinates.length).put(axis + "_recorded", series.length())
                        .put(axis + "_truncated", coordinates.length - series.length()).put(axis + "_nonfinite", invalid)
                        .put(axis + "_all_zero", coordinates.length == 0 || invalid > 0 || coordinates.length != series.length()
                                ? JSONObject.NULL : nonzero == 0);
            }
            sample.data.put(after ? "after" : "before", values);
            if (!after) sample.reason = "generation_disabled";
        } catch (Throwable failure) { Diagnostic.driveError(-1); }
    }

    static void stage(int stage, long frame, float[] values) {
        DriveObservation sample = CURRENT.get();
        if (sample == null || sample.frame != frame || !active()) return;
        try {
            JSONArray actual = new JSONArray();
            if (values != null) for (int index = 0; index < Math.min(values.length, 64); index++) actual.put(number(values[index]));
            sample.data.put("stage_" + stage, actual).put("stage_" + stage + "_count", values == null ? -1 : values.length);
        } catch (Throwable ignored) { }
        if (stage == 1) sample.reason = "lane_selection";
        if (stage == 2 && values != null && values.length >= 3) {
            sample.reason = values[2] != 0 ? "static" : values[0] != 0 ? "dynamic" : values[1] != 0 ? "hold" : "lane";
        }
        if (stage == 3) sample.generated = true;
        if (stage == 5) sample.reason = "generation_error";
    }

    private void persist() throws Exception {
        if (finished) return;
        finished = true;
        data.put("generated", generated).put("generation_reason", reason).put("finish_ms", SystemClock.elapsedRealtime());
        if (data.optBoolean("production_send_allowed") && data.isNull("after")) data.put("output_state", "not_observed");
        if (DriveStore.offer(data.toString())) synchronized (DriveObservation.class) { queued++; }
    }

    static void health() {
        try {
            JSONObject settings = RibbonDisplay.observation();
            JSONObject gear = DriveGear.read().observation(SystemClock.elapsedRealtime());
            String report;
            synchronized (DriveObservation.class) {
                JSONObject store = DriveStore.healthSnapshot();
                long now = SystemClock.elapsedRealtime();
                String state = settings.getInt("options") + ":" + gear.getString("state") + ":" + store.getLong("state_changes");
                if (state.equals(previousHealth) && now - lastHealth < 30000) return;
                JSONArray interval = new JSONArray().put(previousStoreHealth == null ? JSONObject.NULL : now - lastHealth);
                for (String key : new String[] {"queued", "written", "failed", "dropped", "recovered", "rotations", "evicted_bytes"})
                    interval.put(previousStoreHealth == null ? JSONObject.NULL : store.getLong(key) - previousStoreHealth.getLong(key));
                report = healthSnapshot(store, settings, gear).put("interval_scope", "since_previous_health_attempt").put("store_interval", interval).toString();
                previousStoreHealth = store;
                previousHealth = state; lastHealth = now;
            }
            Diagnostic.driveHealth(report);
        } catch (Throwable ignored) { }
    }

    static String healthSnapshot() {
        try {
            JSONObject settings = RibbonDisplay.observation();
            JSONObject gear = DriveGear.read().observation(SystemClock.elapsedRealtime());
            return healthSnapshot(DriveStore.healthSnapshot(), settings, gear).toString();
        } catch (Throwable failure) { return "{\"state\":\"unknown\",\"store\":\"unknown\"}"; }
    }

    private static JSONObject healthSnapshot(JSONObject store, JSONObject state, JSONObject gear) throws Exception {
        JSONObject report;
        synchronized (DriveObservation.class) {
            report = new JSONObject().put("session", DriveStore.SESSION).put("callbacks", callbacks).put("sampled", sampled)
                .put("rejected", rejected).put("queued", queued).put("workers", workers).put("worker_failed", workerFailed)
                .put("capture_failures", failures).put("capture_cost_ms", captureCost).put("last_capture_ms", lastCapture);
        }
        JSONArray settings = new JSONArray();
        for (String key : new String[] {"pilot_raw", "nnp_raw", "pilot_event_ms", "nnp_event_ms", "options", "enabled",
                "preference_source", "save_result", "saved_ms", "conflict", "page_visibility", "normalized_pilot", "normalized_nnp"})
            settings.put(state.get(key));
        JSONArray eligibility = new JSONArray();
        for (String key : new String[] {"property_id", "expected_area", "area", "property_status", "type", "raw", "state",
                "read_ms", "age_ms", "mapping", "connection", "fresh_drive"}) eligibility.put(gear.get(key));
        return report.put("health_schema", "S261217").put("scope", "process_cumulative").put("snapshot_atomic", false)
                .put("store", store).put("state", settings).put("gear", eligibility);
    }

    public static void finish(long frame, boolean submitted) {
        try {
            DriveObservation sample = CURRENT.get();
            if (sample == null || sample.frame != frame || sample.window != DriveGear.window()) return;
            sample.data.put("generated", sample.generated).put("generation_reason", sample.reason)
                    .put("submitted", submitted).put("send_return_ms", SystemClock.elapsedRealtime()).put("rendered", "unknown");
        } catch (Throwable failure) { Diagnostic.driveError(frame); }
    }
}
