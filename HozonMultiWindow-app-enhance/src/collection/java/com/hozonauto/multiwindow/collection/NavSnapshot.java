package com.hozonauto.multiwindow.collection;

import android.os.SystemClock;
import java.lang.reflect.Array;

/** A bounded copy of explicitly allowed SR fields. Never serializes an OEM object. */
final class NavSnapshot {
    static final String BUILD_REVISION = "sr-drive-observe-20261216-r2";
    static final int MAX_BYTES = 16384;
    static final int MAX_FRAME_BYTES = 1048576;
    private static final int DRIVE_BUDGET = MAX_FRAME_BYTES - 1024;
    private static final String[] LANE = {"lane_state", "lane_color", "lane_type", "lane_ID",
        "lane_equation_C0", "lane_equation_C1", "lane_equation_C2", "lane_equation_C3",
        "laneWidth", "laneLineWidth", "lane_start_X", "lane_start_Y", "lane_end_X", "lane_end_Y", "confidence", "validity"};
    private static final String[] XYZ = {"posCoordLoca_X", "posCoordLoca_Y", "posCoordLoca_Z"};
    private static final String[] SIZE = {"obSize_length", "obSize_width", "obSize_height"};
    private static final String[] OBJECT = {"id", "type", "localPose.posCoordLoca_X", "localPose.posCoordLoca_Y",
        "localPose.posCoordLoca_Z", "obSize.obSize_length", "obSize.obSize_width", "obSize.obSize_height",
        "heading", "isHighlight", "velocityX", "velocityY", "velocityZ", "speed"};
    private static final Object MISSING = new Object(), UNREADABLE = new Object(), PARENT_NULL = new Object();
    final long generation, sequence, callbackMs, wallMs;
    final long environmentSequence;
    final Long sourceTime;
    final boolean sourceAdvanced;
    final String input;
    long window;
    boolean systemSample;
    String gear = "null";
    boolean inputValid = true;
    boolean outputValid, sendReturned, workerReturned;
    boolean workerInputMatched;
    boolean workerOverlap;
    long workerMs, outputMs, sendMs, finishMs;
    long gateEpoch;
    long diagnosticWorkerToken;
    // Diagnostic only: one existing sample; 2 denotes ambiguity, never a growing history.
    int decisionCalls, decisionSlot = -1, decisionState, decisionId, decisionIdStatus;
    float decisionC0;
    Object decisionEnvironment;
    boolean decisionSelectionObserved, decisionOutputObserved, decisionOutputMatches;
    String decisionCoefficientPath = "not_observed", decisionResult = "not_observed";
    String output = "null", context = "null", override = "null";
    String before = "null";

    NavSnapshot(Object raw, long gen, long seq, boolean advanced, long capturedMs) {
        generation = gen; sequence = seq; environmentSequence = seq; callbackMs = capturedMs;
        wallMs = System.currentTimeMillis(); sourceTime = sourceTime(raw); sourceAdvanced = advanced;
        String lanes = group(raw, "laneData", 512, 196608, 0);
        String decision = group(raw, "decisionInfo", 4096, 196608, 1);
        String statics = group(raw, "staticSRData", 1024, 196608, 3);
        String dynamic = group(raw, "dynamicSRData", 1024, 262144, 2);
        input = "{\"lanes\":" + lanes + ",\"decision\":" + decision
            + ",\"dynamic\":" + dynamic + ",\"static\":" + statics + "}";
    }

    NavSnapshot(NavSnapshot captured, long seq, long epoch) {
        generation = captured.generation; sequence = seq; environmentSequence = captured.sequence;
        callbackMs = captured.callbackMs; wallMs = captured.wallMs; gateEpoch = epoch;
        sourceTime = captured.sourceTime; sourceAdvanced = captured.sourceAdvanced;
        input = captured.input; inputValid = captured.inputValid;
        gear = captured.gear; window = captured.window; systemSample = captured.systemSample;
    }

    static Long sourceTime(Object raw) {
        Object value = field(raw, "timestamp");
        return value instanceof Long ? (Long) value : null;
    }

    void verifyWorkerInput(Object raw) {
        NavSnapshot observed = new NavSnapshot(raw, generation, sequence, sourceAdvanced, callbackMs);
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

    private static Object observedField(Object object, String path) {
        int start = 0;
        while (true) {
            if (object == null) return PARENT_NULL;
            int separator = path.indexOf('.', start);
            String name = separator < 0 ? path.substring(start) : path.substring(start, separator);
            try { object = object.getClass().getField(name).get(object); }
            catch (NoSuchFieldException missing) { return MISSING; }
            catch (Exception unreadable) { return UNREADABLE; }
            if (separator < 0) return object;
            start = separator + 1;
        }
    }

    private static char fieldStatus(Object value) {
        if (value == MISSING) return 'm';
        if (value == UNREADABLE) return 'u';
        if (value == PARENT_NULL) return 'p';
        if (value == null) return 'n';
        if (value instanceof Boolean) return 'o';
        if (!(value instanceof Number)) return 't';
        double numeric = ((Number) value).doubleValue();
        return Double.isNaN(numeric) || Double.isInfinite(numeric) ? 'f' : 'o';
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

    private String group(Object raw, String name, int cap, int budget, int kind) {
        Object array = observedField(raw, name + ".data");
        if (array == null || !array.getClass().isArray()) {
            if (kind == 0) inputValid = false;
            return "{\"present\":false,\"count\":null,\"recorded\":null,\"truncated\":null,\"quality\":\"missing\",\"state\":\""
                + (fieldStatus(array) == 'o' ? "wrong_type" : statusName(fieldStatus(array))) + "\",\"rows\":[],\"field_status\":[]}";
        }
        int total = Array.getLength(array), recorded = 0;
        StringBuilder rows = new StringBuilder(Math.min(budget, 1024));
        StringBuilder statuses = new StringBuilder();
        String[] fields = kind == 0 ? LANE : kind == 1 ? XYZ : OBJECT;
        StringBuilder columns = new StringBuilder();
        for (String key : fields) {
            if (columns.length() != 0) columns.append(',');
            columns.append('"').append(key).append('"');
        }
        boolean complete = true, nonzero = false;
        for (int i = 0; i < Math.min(total, cap); i++) {
            Object item = Array.get(array, i);
            int oldLength = rows.length();
            if (recorded != 0) rows.append(',');
            rows.append('[');
            int rowStart = rows.length();
            boolean rowNonzero = false, rowComplete = true;
            StringBuilder states = new StringBuilder(fields.length);
            for (String key : fields) {
                if (states.length() != 0) rows.append(',');
                Object value = observedField(item, key);
                char state = fieldStatus(value);
                states.append(state);
                rowNonzero |= appendCell(rows, value);
                if (state != 'o' && (kind != 0 || states.length() <= 14)) rowComplete = false;
            }
            int rowContentLength = rows.length() - rowStart;
            // Use the original content-only budget, before brackets and any leading comma.
            if (oldLength + rowContentLength + 4 + statuses.length() + states.length() + 3 > budget) {
                rows.setLength(oldLength);
                break;
            }
            complete &= rowComplete;
            nonzero |= rowNonzero;
            rows.append(']');
            if (recorded != 0) statuses.append(',');
            statuses.append('"').append(states).append('"');
            recorded++;
        }
        if (kind == 0 && (total == 0 || !complete || recorded != total)) inputValid = false;
        String quality = total == 0 ? "empty" : recorded < total ? "truncated" : !complete ? "incomplete"
            : nonzero ? "nonzero" : "all_zero";
        return "{\"present\":true,\"count\":" + total + ",\"recorded\":" + recorded
            + ",\"truncated\":" + (total - recorded) + ",\"finite_complete\":" + complete
            + ",\"quality\":\"" + quality + "\",\"rows\":[" + rows + "],\"fields\":[" + columns
            + "],\"field_status\":[" + statuses + "],\"field_status_codes\":{\"o\":\"observed\",\"m\":\"missing_field\",\"n\":\"null\",\"u\":\"unreadable\",\"f\":\"nonfinite\",\"t\":\"wrong_type\",\"p\":\"parent_null\"}}";
    }

    private static boolean appendCell(StringBuilder row, Object value) {
        row.append(number(value));
        return Boolean.TRUE.equals(value) || (value instanceof Number && ((Number) value).doubleValue() != 0);
    }

    private static boolean appendCells(StringBuilder row, Object object, String[] fields) {
        int start = row.length();
        boolean nonzero = false;
        for (String key : fields) {
            if (row.length() != start) row.append(',');
            nonzero |= appendCell(row, field(object, key));
        }
        return nonzero;
    }

    static String number(Object value) {
        if (value instanceof Boolean) return value.toString();
        if (!(value instanceof Number)) return "null";
        double n = ((Number) value).doubleValue();
        if (Double.isNaN(n) || Double.isInfinite(n)) return "null";
        return value.toString();
    }

    void before(Object environment) { before = coordinates(environment); }

    private String coordinates(Object environment) {
        Object x = observedField(environment, "n_x"), y = observedField(environment, "n_y"), z = observedField(environment, "n_z");
        int nx = length(x), ny = length(y), nz = length(z);
        outputValid = nx > 0 && nx == ny && nx == nz && nx <= 4096;
        StringBuilder rows = new StringBuilder(2048);
        int recorded = 0;
        for (int index = 0; index < Math.min(4096, Math.max(0, Math.min(nx, Math.min(ny, nz)))); index++) {
            int oldLength = rows.length();
            if (recorded != 0) rows.append(',');
            rows.append('[');
            int rowStart = rows.length();
            rows.append(number(Array.get(x, index))).append(',')
                .append(number(Array.get(y, index))).append(',').append(number(Array.get(z, index)));
            if (rows.indexOf("null", rowStart) >= 0) outputValid = false;
            int rowContentLength = rows.length() - rowStart;
            if (oldLength + rowContentLength + 4 > 196608) {
                rows.setLength(oldLength);
                outputValid = false;
                break;
            }
            rows.append(']');
            recorded++;
        }
        return "{\"lengths\":[" + nx + "," + ny + "," + nz + "],\"recorded\":"
            + recorded + ",\"truncated\":" + Math.max(0, Math.max(nx, Math.max(ny, nz)) - recorded)
            + ",\"valid\":" + outputValid + ",\"rows\":[" + rows + "],\"n_x\":" + axis(x)
            + ",\"n_y\":" + axis(y) + ",\"n_z\":" + axis(z) + "}";
    }

    private static String axis(Object array) {
        int count = length(array);
        if (count < 0) return "{\"state\":\"" + (fieldStatus(array) == 'o' ? "wrong_type" : statusName(fieldStatus(array)))
            + "\",\"count\":null,\"recorded\":null,\"truncated\":null}";
        StringBuilder values = new StringBuilder();
        int invalid = 0, nonzero = 0, recorded = Math.min(count, 4096);
        for (int index = 0; index < recorded; index++) {
            if (index != 0) values.append(',');
            String value = number(Array.get(array, index)); values.append(value);
            if ("null".equals(value)) invalid++;
            else if (((Number) Array.get(array, index)).doubleValue() != 0) nonzero++;
        }
        return "{\"count\":" + count + ",\"recorded\":" + recorded + ",\"truncated\":" + (count - recorded)
                + ",\"nonfinite_or_missing\":" + invalid + ",\"all_zero\":"
                + (count == 0 || invalid != 0 || recorded != count ? "null" : Boolean.toString(nonzero == 0))
                + ",\"values\":[" + values + "]}";
    }

    void output(Object environment) {
        output = coordinates(environment);
        outputMs = SystemClock.elapsedRealtime();
        context = stateJson(outputMs);
    }

    private static String stateJson(long observedMs) {
        String receiver = "com.hozonauto.multiwindow.roadtest.RoadTestReceiver";
        String[] names = {"sPilotState", "sNnpState", "sLccBandOn", "sNnpIconOn", "sAdasAlwaysOn", "sNamingMode"};
        StringBuilder state = new StringBuilder("{\"atomic\":false,\"observed_ms\":" + observedMs);
        for (String name : names) state.append(",\"").append(name).append("\":").append(number(staticField(receiver, name)));
        return state.append(",\"observations\":").append(NavCollector.stateSnapshot()).append('}').toString();
    }

    boolean environmentValid() {
        return sourceTime != null && sourceAdvanced && inputValid && workerInputMatched;
    }

    String encodeEnvironment(String session, boolean productionSendAllowed, String capture, String sourceStatus,
            long dropped, long failures) {
        String record = "{\"schema_version\":1,\"kind\":\"environment\",\"revision\":\"sr-environment-20261214-r3\""
            + ",\"drive_eligible\":" + (window > 0) + ",\"drive_window\":" + window + ",\"gear\":" + gear
            + ",\"session\":\"" + session + "\",\"seq\":" + sequence + ",\"generation\":" + generation
            + ",\"wall_ms\":" + wallMs + ",\"callback_ms\":" + callbackMs
            + ",\"capture\":" + capture + ",\"source_status\":\"" + sourceStatus + "\""
            + ",\"coordinate_frame\":\"unknown\",\"coordinate_unit\":\"unknown\""
            + ",\"source_time\":" + sourceTime + ",\"source_time_unit\":\"unknown\""
            + ",\"source_advanced\":" + sourceAdvanced + ",\"input_atomic\":false,\"association\":\"callback_copy\""
            + ",\"input_valid\":" + inputValid + ",\"input_stable_copy\":" + workerInputMatched
            + ",\"valid\":" + environmentValid() + ",\"production_send_allowed\":" + productionSendAllowed
            + ",\"frame\":" + environmentSequence + ",\"environment_seq\":" + environmentSequence
            + ",\"output\":null,\"unity_ack\":null,\"rendered\":\"unknown\""
            + ",\"dropped\":" + dropped + ",\"failures\":" + failures + ",\"input\":" + input
            + ",\"field_schema\":\"L261217\",\"state\":" + stateJson(SystemClock.elapsedRealtime()) + "}\n";
        if (record.length() > DRIVE_BUDGET) throw new IllegalStateException("environment_budget");
        return record;
    }

    private static int length(Object array) {
        return array != null && array.getClass().isArray() ? Array.getLength(array) : -1;
    }

    boolean valid() {
        return sourceTime != null && sourceAdvanced && inputValid && outputValid && sendReturned && workerReturned && !workerOverlap;
    }

    String decisionJson() {
        boolean single = decisionCalls == 1;
        boolean selected = single && decisionSelectionObserved && decisionSlot >= 0;
        String availability = decisionCalls > 1 ? "multiple_calls" : decisionCalls == 0 ? "hook_not_observed" : "observed";
        String idStatus = !single ? "unavailable" : !decisionSelectionObserved ? "scan_not_observed"
            : decisionIdStatus == 3 ? "observed_non_atomic" : decisionIdStatus == 2 ? "out_of_range"
            : decisionIdStatus == 1 ? "field_null" : "no_selected_slot";
        return "{\"availability\":\"" + availability + "\",\"scan_observed\":" + (single && decisionSelectionObserved)
            + ",\"calls_capped_2\":" + decisionCalls + ",\"rule\":\"state_eq_1_min_signed_c0\""
            + ",\"slot\":" + (selected ? Integer.toString(decisionSlot) : "null")
            + ",\"raw_state\":" + (selected ? Integer.toString(decisionState) : "null")
            + ",\"c0\":" + (selected ? number(Float.valueOf(decisionC0)) : "null")
            + ",\"c0_nonfinite\":" + (selected && (Float.isNaN(decisionC0) || Float.isInfinite(decisionC0)))
            + ",\"id\":" + (selected && decisionIdStatus == 3 ? Integer.toString(decisionId) : "null")
            + ",\"id_status\":\"" + idStatus + "\",\"coefficient_path\":\"" + (single ? decisionCoefficientPath : "unknown")
            + "\",\"result\":\"" + (single ? decisionResult : "unknown") + "\",\"output_observed\":" + decisionOutputObserved
            + ",\"environment_matches_output\":" + (single && decisionOutputMatches)
            + ",\"atomic\":false,\"lane_role\":\"unknown\",\"send_payload_version\":\"unknown\"}";
    }

    private String appendDecision(String record) {
        try {
            String selection = decisionJson();
            String tail = ",\"selection\":" + selection;
            // All keys/values are fixed ASCII or numbers. Preserve core and worker diagnostics if no room.
            if (selection.length() > 768 || record.length() + tail.length() > DRIVE_BUDGET
                    || !record.endsWith("}\n")) return record;
            return record.substring(0, record.length() - 2) + tail + "}\n";
        } catch (Throwable ignored) { return record; }
    }

    String encode(String session, long dropped, long failures, long previousSequence, long previousStartMs, long previousWriteMs, long queuedMs) {
        String record = "{\"schema_version\":1,\"revision\":\"" + BUILD_REVISION
            + "\",\"session\":\"" + session + "\",\"seq\":" + sequence + ",\"generation\":" + generation
            + ",\"drive_eligible\":" + (window > 0) + ",\"drive_window\":" + window
            + ",\"gear\":" + gear
            + ",\"frame\":" + environmentSequence + ",\"environment_seq\":" + environmentSequence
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
            + ",\"coordinate_frame\":\"unknown\",\"coordinate_unit\":\"unknown\",\"field_schema\":\"L261217\""
            + ",\"previous_write_complete_ms\":" + previousWriteMs + ",\"input\":" + input
            + ",\"before\":" + before + ",\"output\":" + output
            + ",\"previous_write_seq\":" + previousSequence + ",\"previous_write_start_ms\":" + previousStartMs
            + ",\"state\":" + context + ",\"nnp_override\":" + override + "}\n";
        // All serialized input values are finite numbers and fixed ASCII keys: chars == UTF-8 bytes.
        int budget = DRIVE_BUDGET;
        if (record.length() > budget) throw new IllegalStateException("sample_budget");
        return NavCollector.appendDiagnostics(appendDecision(record), budget, diagnosticWorkerToken, true);
    }
}
