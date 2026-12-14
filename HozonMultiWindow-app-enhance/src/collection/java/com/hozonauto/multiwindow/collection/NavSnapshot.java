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
    private static final String[] SIZE = {"obSize_length", "obSize_width", "obSize_height"};
    final long generation, sequence, callbackMs, wallMs;
    final long environmentSequence;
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
    // Diagnostic only: one existing sample; 2 denotes ambiguity, never a growing history.
    int decisionCalls, decisionSlot = -1, decisionState, decisionId, decisionIdStatus;
    float decisionC0;
    Object decisionEnvironment;
    boolean decisionSelectionObserved, decisionOutputObserved, decisionOutputMatches;
    String decisionCoefficientPath = "not_observed", decisionResult = "not_observed";
    String output = "null", context = "null", override = "null";

    NavSnapshot(Object raw, long gen, long seq, boolean advanced, long capturedMs) {
        generation = gen; sequence = seq; environmentSequence = seq; callbackMs = capturedMs;
        wallMs = System.currentTimeMillis(); sourceTime = sourceTime(raw); sourceAdvanced = advanced;
        String lanes = group(raw, "laneData", 8, 2800, 0);
        String decision = group(raw, "decisionInfo", 64, 3200, 1);
        String statics = group(raw, "staticSRData", 16, 1200, 3);
        int spare = 9400 - lanes.length() - decision.length() - statics.length();
        String dynamic = group(raw, "dynamicSRData", 64, Math.max(2200, Math.min(6000, spare)), 2);
        input = "{\"lanes\":" + lanes + ",\"decision\":" + decision
            + ",\"dynamic\":" + dynamic + ",\"static\":" + statics + "}";
    }

    NavSnapshot(NavSnapshot captured, long seq, long epoch) {
        generation = captured.generation; sequence = seq; environmentSequence = captured.sequence;
        callbackMs = captured.callbackMs; wallMs = captured.wallMs; gateEpoch = epoch;
        sourceTime = captured.sourceTime; sourceAdvanced = captured.sourceAdvanced;
        input = captured.input; inputValid = captured.inputValid;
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

    private String group(Object raw, String name, int cap, int budget, int kind) {
        Object wrapper = field(raw, name), array = field(wrapper, "data");
        if (array == null || !array.getClass().isArray()) {
            if (kind == 0) inputValid = false;
            return "{\"present\":false,\"count\":null,\"quality\":\"missing\",\"rows\":[]}";
        }
        int total = Array.getLength(array), recorded = 0;
        StringBuilder rows = new StringBuilder(Math.min(budget, 1024));
        boolean complete = true, nonzero = false;
        for (int i = 0; i < Math.min(total, cap); i++) {
            Object item = Array.get(array, i);
            int oldLength = rows.length();
            if (recorded != 0) rows.append(',');
            rows.append('[');
            int rowStart = rows.length();
            boolean rowNonzero;
            if (kind == 0) rowNonzero = appendCells(rows, item, LANE);
            else if (kind == 1) rowNonzero = appendCells(rows, item, XYZ);
            else {
                rowNonzero = appendCell(rows, field(item, "id"));
                rowNonzero |= appendCell(rows.append(','), field(item, "type"));
                rowNonzero |= appendCells(rows.append(','), field(item, "localPose"), XYZ);
                if (kind == 2) {
                    rowNonzero |= appendCells(rows.append(','), field(item, "obSize"), SIZE);
                    rowNonzero |= appendCell(rows.append(','), field(item, "heading"));
                    rowNonzero |= appendCell(rows.append(','), field(item, "isHighlight"));
                }
            }
            int rowContentLength = rows.length() - rowStart;
            // Use the original content-only budget, before brackets and any leading comma.
            if (oldLength + rowContentLength + 4 > budget) {
                rows.setLength(oldLength);
                break;
            }
            if (rows.indexOf("null", rowStart) >= 0) complete = false;
            nonzero |= rowNonzero;
            rows.append(']');
            recorded++;
        }
        if (kind == 0 && (total == 0 || !complete || recorded != total)) inputValid = false;
        String quality = total == 0 ? "empty" : recorded < total ? "truncated" : !complete ? "incomplete"
            : nonzero ? "nonzero" : "all_zero";
        return "{\"present\":true,\"count\":" + total + ",\"recorded\":" + recorded
            + ",\"truncated\":" + (total - recorded) + ",\"finite_complete\":" + complete
            + ",\"quality\":\"" + quality + "\",\"rows\":[" + rows + "]}";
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

    void output(Object environment) {
        Object x = field(environment, "n_x"), y = field(environment, "n_y"), z = field(environment, "n_z");
        int nx = length(x), ny = length(y), nz = length(z);
        outputValid = nx > 0 && nx == ny && nx == nz && nx <= 64;
        StringBuilder rows = new StringBuilder(2048);
        int recorded = 0;
        for (int i = 0; i < Math.min(64, Math.max(0, Math.min(nx, Math.min(ny, nz)))); i++) {
            int oldLength = rows.length();
            if (recorded != 0) rows.append(',');
            rows.append('[');
            int rowStart = rows.length();
            rows.append(number(Array.get(x, i))).append(',')
                .append(number(Array.get(y, i))).append(',').append(number(Array.get(z, i)));
            if (rows.indexOf("null", rowStart) >= 0) outputValid = false;
            int rowContentLength = rows.length() - rowStart;
            if (oldLength + rowContentLength + 4 > 3500) {
                rows.setLength(oldLength);
                outputValid = false;
                break;
            }
            rows.append(']');
            recorded++;
        }
        output = "{\"lengths\":[" + nx + "," + ny + "," + nz + "],\"recorded\":"
            + recorded + ",\"valid\":" + outputValid + ",\"rows\":[" + rows + "]}";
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
        String record = "{\"schema_version\":1,\"kind\":\"environment\",\"revision\":\"sr-environment-20261213-r2\""
            + ",\"session\":\"" + session + "\",\"seq\":" + sequence + ",\"generation\":" + generation
            + ",\"wall_ms\":" + wallMs + ",\"callback_ms\":" + callbackMs
            + ",\"capture\":" + capture + ",\"source_status\":\"" + sourceStatus + "\""
            + ",\"coordinate_frame\":\"unknown\",\"coordinate_unit\":\"unknown\""
            + ",\"source_time\":" + sourceTime + ",\"source_time_unit\":\"unknown\""
            + ",\"source_advanced\":" + sourceAdvanced + ",\"input_atomic\":false,\"association\":\"callback_copy\""
            + ",\"input_valid\":" + inputValid + ",\"input_stable_copy\":" + workerInputMatched
            + ",\"valid\":" + environmentValid() + ",\"production_send_allowed\":" + productionSendAllowed
            + ",\"output\":null,\"unity_ack\":null,\"rendered\":\"unknown\""
            + ",\"dropped\":" + dropped + ",\"failures\":" + failures + ",\"input\":" + input
            + ",\"state\":" + stateJson(SystemClock.elapsedRealtime()) + "}\n";
        if (record.length() > MAX_BYTES) throw new IllegalStateException("environment_budget");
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
            if (selection.length() > 768 || record.length() + tail.length() > MAX_BYTES
                    || !record.endsWith("}\n")) return record;
            return record.substring(0, record.length() - 2) + tail + "}\n";
        } catch (Throwable ignored) { return record; }
    }

    String encode(String session, long dropped, long failures, long previousSequence, long previousStartMs, long previousWriteMs, long queuedMs) {
        String record = "{\"schema_version\":1,\"revision\":\"" + BUILD_REVISION
            + "\",\"session\":\"" + session + "\",\"seq\":" + sequence + ",\"generation\":" + generation
            + ",\"environment_seq\":" + environmentSequence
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
        return appendDecision(NavCollector.appendDiagnostics(record, MAX_BYTES, diagnosticWorkerToken, true));
    }
}
