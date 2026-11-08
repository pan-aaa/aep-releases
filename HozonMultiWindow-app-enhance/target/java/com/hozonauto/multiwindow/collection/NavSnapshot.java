package com.hozonauto.multiwindow.collection;

import android.os.SystemClock;
import java.lang.reflect.Array;

/** A bounded copy of explicitly allowed SR fields. Never serializes an OEM object. */
final class NavSnapshot {
    static final String BUILD_REVISION = "V2.0.4-collection-1";
    static final int MAX_BYTES = 16384;
    private static final String[] LANE = {"lane_state", "lane_color", "lane_type", "lane_ID",
        "lane_equation_C0", "lane_equation_C1", "lane_equation_C2", "lane_equation_C3",
        "laneWidth", "laneLineWidth", "lane_start_X", "lane_start_Y", "lane_end_X", "lane_end_Y"};
    private static final String[] XYZ = {"posCoordLoca_X", "posCoordLoca_Y", "posCoordLoca_Z"};
    final long generation, sequence, callbackMs, wallMs;
    final Long sourceTime;
    final boolean sourceAdvanced;
    final String input;
    boolean inputValid = true;
    boolean outputValid, sendReturned, workerReturned;
    boolean workerInputMatched;
    boolean workerOverlap;
    long workerMs, outputMs, sendMs, finishMs;
    long gateEpoch;
    long diagnosticWorkerToken;
    String output = "null", context = "null", override = "null";

    NavSnapshot(Object raw, long gen, long seq, boolean advanced) {
        generation = gen; sequence = seq; callbackMs = SystemClock.elapsedRealtime();
        wallMs = System.currentTimeMillis(); sourceTime = sourceTime(raw); sourceAdvanced = advanced;
        String lanes = group(raw, "laneData", 8, 2800, 0);
        String decision = group(raw, "decisionInfo", 64, 3200, 1);
        String dynamic = group(raw, "dynamicSRData", 16, 2200, 2);
        String statics = group(raw, "staticSRData", 16, 1200, 3);
        input = "{\"lanes\":" + lanes + ",\"decision\":" + decision
            + ",\"dynamic\":" + dynamic + ",\"static\":" + statics + "}";
    }

    static Long sourceTime(Object raw) {
        Object value = field(raw, "timestamp");
        return value instanceof Long ? (Long) value : null;
    }

    void verifyWorkerInput(Object raw) {
        NavSnapshot observed = new NavSnapshot(raw, generation, sequence, sourceAdvanced);
        workerInputMatched = sourceTime != null && sourceTime.equals(observed.sourceTime)
            && input.equals(observed.input);
        inputValid &= observed.inputValid && workerInputMatched;
    }

    static Object field(Object object, String name) {
        if (object == null) return null;
        try { return object.getClass().getField(name).get(object); }
        catch (Exception failure) { return null; }
    }

    static Object staticField(String owner, String name) {
        try { return Class.forName(owner).getField(name).get(null); }
        catch (Exception failure) { return null; }
    }

    private String group(Object raw, String name, int cap, int budget, int kind) {
        Object wrapper = field(raw, name), array = field(wrapper, "data");
        if (array == null || !array.getClass().isArray()) {
            if (kind == 0) inputValid = false;
            return "{\"present\":false,\"count\":null,\"rows\":[]}";
        }
        int total = Array.getLength(array), recorded = 0;
        StringBuilder rows = new StringBuilder(Math.min(budget, 1024));
        boolean complete = true;
        for (int i = 0; i < Math.min(total, cap); i++) {
            Object item = Array.get(array, i);
            String row;
            if (kind == 0) row = cells(item, LANE);
            else if (kind == 1) row = cells(item, XYZ);
            else {
                row = number(field(item, "id")) + "," + number(field(item, "type")) + ","
                    + cells(field(item, "localPose"), XYZ);
                if (kind == 2) row += "," + cells(field(item, "obSize"),
                    new String[]{"obSize_length", "obSize_width", "obSize_height"})
                    + "," + number(field(item, "heading")) + "," + number(field(item, "isHighlight"));
            }
            if (row.contains("null")) complete = false;
            // Reserve the entire closing structure before accepting another complete row.
            if (rows.length() + row.length() + 4 > budget) break;
            if (recorded++ != 0) rows.append(',');
            rows.append('[').append(row).append(']');
        }
        if (kind == 0 && (!complete || recorded != total)) inputValid = false;
        return "{\"present\":true,\"count\":" + total + ",\"recorded\":" + recorded
            + ",\"truncated\":" + (total - recorded) + ",\"finite_complete\":" + complete
            + ",\"rows\":[" + rows + "]}";
    }

    private static String cells(Object object, String[] fields) {
        StringBuilder row = new StringBuilder();
        for (String key : fields) {
            if (row.length() != 0) row.append(',');
            row.append(number(field(object, key)));
        }
        return row.toString();
    }

    static String number(Object value) {
        if (value instanceof Boolean) return value.toString();
        if (!(value instanceof Number)) return "null";
        double n = ((Number) value).doubleValue();
        if (Double.isNaN(n) || Double.isInfinite(n)) return "null";
        return value.toString();
    }

    void output(Object environment) {
        Object x = field(environment, "n_x"), y = field(environment, "n_y"), z = field(environment, "n_z");
        int nx = length(x), ny = length(y), nz = length(z);
        outputValid = nx > 0 && nx == ny && nx == nz && nx <= 64;
        StringBuilder rows = new StringBuilder(2048);
        int recorded = 0;
        for (int i = 0; i < Math.min(64, Math.max(0, Math.min(nx, Math.min(ny, nz)))); i++) {
            String row = number(Array.get(x, i)) + "," + number(Array.get(y, i)) + "," + number(Array.get(z, i));
            if (row.contains("null")) outputValid = false;
            if (rows.length() + row.length() + 4 > 3500) { outputValid = false; break; }
            if (recorded++ != 0) rows.append(',');
            rows.append('[').append(row).append(']');
        }
        output = "{\"lengths\":[" + nx + "," + ny + "," + nz + "],\"recorded\":"
            + recorded + ",\"valid\":" + outputValid + ",\"rows\":[" + rows + "]}";
        outputMs = SystemClock.elapsedRealtime();
        String receiver = "com.hozonauto.multiwindow.roadtest.RoadTestReceiver";
        String[] names = {"sPilotState", "sNnpState", "sLccBandOn", "sNnpIconOn", "sAdasAlwaysOn", "sNamingMode"};
        StringBuilder state = new StringBuilder("{\"atomic\":false,\"observed_ms\":" + outputMs);
        for (String name : names) state.append(",\"").append(name).append("\":").append(number(staticField(receiver, name)));
        context = state.append(",\"observations\":").append(NavCollector.stateSnapshot()).append('}').toString();
    }

    private static int length(Object array) {
        return array != null && array.getClass().isArray() ? Array.getLength(array) : -1;
    }

    boolean valid() {
        return sourceTime != null && sourceAdvanced && inputValid && outputValid && sendReturned && workerReturned && !workerOverlap;
    }

    String encode(String session, long dropped, long failures, long previousSequence, long previousStartMs, long previousWriteMs, long queuedMs) {
        String record = "{\"schema_version\":1,\"revision\":\"" + BUILD_REVISION
            + "\",\"session\":\"" + session + "\",\"seq\":" + sequence + ",\"generation\":" + generation
            + ",\"wall_ms\":" + wallMs + ",\"callback_ms\":" + callbackMs + ",\"worker_ms\":" + workerMs
            + ",\"output_ms\":" + outputMs + ",\"send_ms\":" + sendMs + ",\"finish_ms\":" + finishMs
            + ",\"queued_ms\":" + queuedMs + ",\"source_time\":" + sourceTime
            + ",\"source_time_unit\":\"unknown\",\"source_advanced\":" + sourceAdvanced
            + ",\"input_atomic\":false,\"association\":\"runnable_token\",\"input_valid\":" + inputValid
            + ",\"worker_input_matched\":" + workerInputMatched
            + ",\"gate_epoch\":" + gateEpoch
            + ",\"worker_overlap\":" + workerOverlap
            + ",\"valid\":" + valid() + ",\"send_returned\":" + sendReturned
            + ",\"worker_returned\":" + workerReturned + ",\"unity_ack\":null,\"rendered\":\"unknown\""
            + ",\"dropped\":" + dropped + ",\"failures\":" + failures
            + ",\"previous_write_complete_ms\":" + previousWriteMs + ",\"input\":" + input + ",\"output\":" + output
            + ",\"previous_write_seq\":" + previousSequence + ",\"previous_write_start_ms\":" + previousStartMs
            + ",\"state\":" + context + ",\"nnp_override\":" + override + "}\n";
        // All serialized input values are finite numbers and fixed ASCII keys: chars == UTF-8 bytes.
        if (record.length() > MAX_BYTES) throw new IllegalStateException("sample_budget");
        return NavCollector.appendDiagnostics(record, MAX_BYTES, diagnosticWorkerToken, true);
    }
}
