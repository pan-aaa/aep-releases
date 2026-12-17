package com.hozonauto.multiwindow.fresh;

import android.os.SystemClock;
import android.content.Context;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.util.Arrays;
import java.util.Comparator;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.UUID;

/** Enum/numeric diagnostics only; bounded logcat and asynchronous local retention. */
public final class Diagnostic {
    public static final String TAG = "SFeatureDiag";
    public static final String BUILD = "s-hunter-v1.0.0-test-261214-02";
    static final boolean TEST_BUILD = BUILD.contains("-test-");
    public static final int MAX_BYTES = 1536;
    public static final long WINDOW_MS = 1000;
    public static final int GLOBAL_BURST = 32;
    public static final int EVENT_BURST = 4;
    public static final int SOURCE_BURST = 12;
    public static final long SUMMARY_MS = 10000;

    public enum Module { sr_naming, music_source, playback, session_restore, lyrics, sr_ribbon }
    public enum Feature { naming, directory, control, restore, lyric_input, diagnostic, ribbon }
    public enum Event {
        startup, preference_read, card_attach, card_detach, card_visible, branch_input,
        branch_change, click, preference_write, indicator_bind, discovery_start,
        discovery_end, candidate, capability_gate, oem_projection, lyric_input, drop_summary,
        directory_read, member_add, member_remove, directory_write, identity_check,
        manager_open, manager_close, stale_result, button_create, ui_submit, ui_draw,
        operation_end, export_start, export_end, remote_gate, remote_request, remote_result, remote_observation,
        indicator_clean, layout_measure, layout_commit, layout_draw, layout_visibility,
        ribbon_input, ribbon_lane, ribbon_endpoint, ribbon_points, ribbon_environment, ribbon_failure, ribbon_display,
        grid_refresh, grid_bind, grid_select, follow_gate, follow_session, follow_oem,
        sr_sample, sr_option, lyric_search, lyric_render, lyric_end, lamp_input, lamp_submit, lamp_draw, lamp_setting,
        sr_drive_frame, sr_drive_gear, diagnostic_mode
    }
    public enum Result { requested, queued, observed, saved, failed, skipped, unknown, unsupported }
    public enum Reason {
        none, process_default, no_saved_value, invalid_saved_value, storage_failure,
        explicit_nnp, explicit_pilot, ambiguous_input, unchanged, stale_card,
        not_visible, package_unavailable, permission_denied, component_unavailable,
        not_implemented, contract_pending, rate_limit, repeated, oversized, output_failure, superseded,
        identity_changed, identity_unknown, worker_busy, capacity_limit, malformed_directory,
        partial_result, no_candidates, already_member, not_member, no_activity,
        missing_id, duplicate_id, queue_full, remote_not_ready, remote_exception, remote_disconnected, submitted_unobserved,
        layout_capacity, zero_size, clipped, stale_parent,
        ribbon_not_initialized, ribbon_null_input, zero_c0_selected, endpoint_nonpositive,
        ribbon_lane_input_unavailable, ribbon_no_lane_selected
    }
    public enum Source { sr, music, oem, none }

    private static String session = UUID.randomUUID().toString().replace("-", "");
    private static long seq;
    private static long window = SystemClock.elapsedRealtime();
    private static long summaryAt = window;
    private static int global;
    private static final int[] events = new int[Event.values().length];
    private static final int[] sources = new int[Source.values().length];
    private static final long[] lampRequests = new long[24];
    private static int lampCount;
    private static int repeated, limited, oversized, outputFailed;
    private static long repeatedTotal, limitedTotal, oversizedTotal, outputFailedTotal;
    private static long fileDroppedTotal, fileFailedTotal, rotationsTotal, evictedTotal, fileQueuedTotal, fileWrittenTotal;
    private static long geometryOmittedTotal, geometryClampedTotal;
    private static String previous;
    private static final int FILE_BYTES = 2097152, FILE_COUNT = 10;
    private static volatile long deepEnd;
    private static long deepStartedWall, deepDeadlineWall;

    static synchronized long remaining() {
        long left = deepEnd - SystemClock.elapsedRealtime();
        if (deepEnd != 0 && left <= 0) { deepEnd = 0; mode("expired"); }
        return Math.max(0, left);
    }

    private static void mode(String cause) {
        write(envelope(Module.sr_naming, Feature.diagnostic, Event.diagnostic_mode, Result.observed, Reason.none)
                + ",\"cause\":\"" + cause + "\",\"started_wall_ms\":" + deepStartedWall
                + ",\"deadline_wall_ms\":" + deepDeadlineWall + ",\"remaining_ms\":" + remaining() + "}");
    }

    static synchronized void detail(boolean enable) {
        if (enable) { deepStartedWall = System.currentTimeMillis(); deepDeadlineWall = deepStartedWall + 1800000L; }
        deepEnd = enable ? SystemClock.elapsedRealtime() + 1800000L : 0;
        mode(enable ? "user_start" : "user_stop");
        record(Module.sr_naming, Feature.diagnostic, Event.preference_write, Result.observed,
                Reason.none, Source.none, -1, -1, -1, enable ? 1 : 0, 0);
    }
    private static final ThreadPoolExecutor FILES = new ThreadPoolExecutor(1, 1, 30,
            TimeUnit.SECONDS, new ArrayBlockingQueue<Runnable>(128));
    private static volatile Context app;
    private static int fileDropped, fileFailed;
    private static long nextSweep;
    private static boolean started;
    private static int exportReaders;
    private static File activeFile;
    private static final java.util.concurrent.locks.ReentrantLock RETENTION_LOCK = new java.util.concurrent.locks.ReentrantLock();
    private static long criticalRejectedTotal;
    static { FILES.allowCoreThreadTimeOut(true); }

    /** Immediately after framework attach, before OEM common/delegate initialization. */
    public static synchronized void initialize(Context context) {
        try {
            if (app == null) {
                Context value = context.getApplicationContext();
                app = value == null ? context : value;
            }
            if (!started) {
                try {
                    RibbonDisplay.load(app);
                    option(0, RibbonDisplay.options(), Result.observed);
                }
                catch (RuntimeException failed) { option(0, -1, Result.failed); }
                started = true;
                record(Module.sr_naming, Feature.diagnostic, Event.startup, Result.observed,
                        Reason.none, Source.none, -1, -1, -1, -1, 0);
                mode("process_start_normal");
            }
        } catch (Throwable ignored) { /* Never affect the OEM lifecycle. */ }
    }

    private Diagnostic() {}

    private static int increment(int value) { return value == Integer.MAX_VALUE ? value : value + 1; }

    /** No caller-supplied strings, Bundle, media data, token, or exception can enter this API. */
    public static synchronized void record(Module module, Feature feature, Event event,
            Result result, Reason reason, Source source, int observedBranch,
            int effectiveBranch, int before, int after, int count) {
        record(module, feature, event, result, reason, source, observedBranch, effectiveBranch,
                before, after, count, -1);
    }

    /** Stored slot identity is separate from the vehicle observation. -1 means inapplicable. */
    public static synchronized void record(Module module, Feature feature, Event event,
            Result result, Reason reason, Source source, int observedBranch,
            int effectiveBranch, int before, int after, int count, int preferenceBranch) {
        try {
            emit(module, feature, event, result, reason, source, observedBranch, effectiveBranch,
                    before, after, count, preferenceBranch, -1, -1);
        } catch (Throwable ignored) { /* Diagnostic isolation. */ }
    }

    public static synchronized void directory(Event event, Result result, Reason reason,
            int count, long generation, long operation) {
        try {
            emit(Module.music_source, Feature.directory, event, result, reason, Source.music,
                    -1, -1, -1, -1, count, -1, generation, operation);
        } catch (Throwable ignored) { /* Diagnostic isolation. */ }
    }

    public static synchronized void directoryScan(Result result, Reason reason, int count,
            long generation, long operation, int[] summary) {
        try {
            emit(Module.music_source, Feature.directory, Event.discovery_end, result, reason,
                    Source.music, -1, -1, -1, -1, count, -1, generation, operation, summary);
        } catch (Throwable ignored) { /* Diagnostic isolation. */ }
    }

    public static synchronized void music(Event event, Result result, Reason reason,
            int count, long generation, long operation) {
        try {
            emit(Module.playback, Feature.control, event, result, reason, Source.music,
                    -1, -1, -1, -1, count, -1, generation, operation);
        } catch (Throwable ignored) { }
    }

    public static synchronized void naming(Event event, Result result, Reason reason,
            int observed, int effective, int before, int after, int branch, long operation) {
        try {
            emit(Module.sr_naming, Feature.naming, event, result, reason, Source.sr,
                    observed, effective, before, after, 0, branch, -1, operation);
        } catch (Throwable ignored) { /* Diagnostic isolation. */ }
    }

    static synchronized void namingState(Event event, Result result, Reason reason,
            int observed, int effective, int before, int after, int branch, long generation,
            long operation, int[] values) {
        try {
            emit(Module.sr_naming, Feature.naming, event, result, reason,
                    event == Event.branch_input ? Source.oem : Source.sr,
                    observed, effective, before, after, 0, branch, generation, operation, values);
        } catch (Throwable ignored) { }
    }

    static synchronized void lamp(Event event, Result result, Reason reason, long operation, int... values) {
        try {
            emit(Module.sr_ribbon, Feature.ribbon, event, result, reason, Source.sr,
                    -1, -1, -1, -1, 0, -1, -1, operation, values);
        } catch (RuntimeException ignored) { }
    }

    public static synchronized void srGeometry(Event event, Result result, Reason reason,
            long generation, int[] values) {
        try {
            emit(Module.sr_naming, Feature.naming, event, result, reason, Source.sr,
                    -1, -1, -1, -1, 0, -1, generation, -1, values);
        } catch (Throwable ignored) { }
    }

    static synchronized void buttonDraw(android.widget.TextView button, boolean music, int branch, int slot, long operation) {
        try {
            int[] position = new int[2];
            android.view.View hit = music && button.getParent() instanceof android.view.View
                    ? (android.view.View) button.getParent() : button;
            hit.getLocationOnScreen(position);
            int color = button.getCurrentTextColor();
            boolean option = button instanceof RibbonOption;
            emit(music ? Module.music_source : option ? Module.sr_ribbon : Module.sr_naming,
                    music ? Feature.directory : option ? Feature.ribbon : Feature.naming,
                    Event.layout_draw, Result.observed, Reason.none, music ? Source.music : Source.sr,
                    -1, branch, -1, slot, 1, branch, music ? operation : -1, music ? -1 : operation,
                    new int[] { position[0], position[1], hit.getWidth(), hit.getHeight(),
                            button.getText().length(), (color >> 16) & 255, (color >> 8) & 255, color & 255,
                            hit.isClickable() ? 1 : 0, Math.round(hit.getAlpha() * 100), option ? branch : 0 });
        } catch (Throwable ignored) { }
    }

    private static long ribbonFrame;
    private static long sampledFrame = -1, nextFrameAt, nextErrorAt, nextDisplayAt;
    private static int lastPilot = -1, lastNnp = -1, lastDisplay = -1;

    static synchronized void lyricTrace(int request, int stage, int... fields) {
        try {
            int[] values = new int[fields.length + 1];
            values[0] = stage;
            System.arraycopy(fields, 0, values, 1, fields.length);
            emit(Module.lyrics, Feature.lyric_input, Event.lyric_search, Result.observed, Reason.none,
                    Source.music, -1, -1, -1, -1, 0, -1, -1, request, values);
        } catch (Throwable ignored) { }
    }

    static synchronized void lyric(int request, int stage, int result, int detail) {
        try {
            Event event = stage == 19 ? Event.lyric_end : stage >= 20 && stage < 30 ? Event.lyric_render : stage >= 10 ? Event.lyric_search : Event.lyric_input;
            Result outcome = stage >= 10 && stage <= 19 && result == 1 ? Result.requested
                    : stage == 19 && result == 4 ? Result.failed : stage == 19 && result == 5 ? Result.skipped : Result.observed;
            emit(Module.lyrics, Feature.lyric_input, event, outcome, stage == 19 && result == 5 ? Reason.superseded : Reason.none,
                    Source.music, -1, -1, -1, -1, 0, -1, -1, request, new int[] { stage, result, detail });
        } catch (RuntimeException ignored) { }
    }

    static synchronized void option(int option, int options, Result result) {
        try {
            emit(Module.sr_ribbon, Feature.ribbon, Event.sr_option, result,
                    result == Result.failed ? Reason.storage_failure : Reason.none, Source.sr,
                    -1, -1, -1, -1, 0, -1, ribbonFrame, -1, new int[] { option, options });
        } catch (RuntimeException ignored) { }
    }

    static synchronized void gear(String state, int raw) {
        try {
            boolean known = "drive".equals(state) || "not_drive".equals(state);
            write(envelope(Module.sr_ribbon, Feature.ribbon, Event.sr_drive_gear,
                    known ? Result.observed : Result.failed, known ? Reason.none : "denied".equals(state)
                            ? Reason.permission_denied : Reason.component_unavailable)
                    + ",\"state\":\"" + state + "\",\"raw\":" + raw + "}");
        } catch (Throwable ignored) { }
    }

    static synchronized void driveError(long frame) {
        try {
            write(envelope(Module.sr_ribbon, Feature.ribbon, Event.sr_drive_frame, Result.failed, Reason.partial_result)
                    + ",\"operation\":" + frame + "}");
        } catch (Throwable ignored) { }
    }

    static synchronized void drive(long frame, long windowId, boolean submitted, String data) {
        if (windowId == 0 || windowId != DriveGear.window() || frame != sampledFrame) return;
        final String line = envelope(Module.sr_ribbon, Feature.ribbon, Event.sr_drive_frame,
                submitted ? Result.observed : Result.failed, submitted ? Reason.submitted_unobserved : Reason.partial_result)
                + ",\"operation\":" + frame + ",\"drive\":" + data + "}";
        if (line.length() > 32768) { oversized = increment(oversized); oversizedTotal++; driveError(frame); return; }
        try { FILES.execute(new Runnable() { public void run() { append(line); } }); fileQueuedTotal++; }
        catch (Throwable failure) { fileDropped = increment(fileDropped); fileDroppedTotal++; }
    }

    static synchronized void environment(int[] values) {
        if (!DriveObservation.active()) return;
        try {
            emit(Module.sr_ribbon, Feature.ribbon, Event.sr_sample, Result.observed,
                    values[3] < 0 ? Reason.ribbon_lane_input_unavailable : values[6] != 0 ? Reason.partial_result
                    : values[4] == 0 ? Reason.ribbon_no_lane_selected : Reason.none, Source.sr,
                    -1, -1, -1, -1, values[4], -1, ribbonFrame, ribbonFrame, values);
        } catch (RuntimeException ignored) { }
    }

    public static synchronized void ribbonDisplay(int pilot, int nnp, int projected) {
        try {
            long now = SystemClock.elapsedRealtime();
            if (pilot == lastPilot && nnp == lastNnp && projected == lastDisplay && now < nextDisplayAt) return;
            lastPilot = pilot; lastNnp = nnp; lastDisplay = projected;
            nextDisplayAt = now + 30000;
            emit(Module.sr_ribbon, Feature.ribbon, Event.ribbon_display, Result.requested,
                    Reason.submitted_unobserved, Source.sr, -1, -1, -1, -1, 0, -1,
                    ribbonFrame, -1, new int[] { pilot, nnp, projected });
        } catch (Throwable ignored) { }
    }

    public static synchronized long ribbonBegin(boolean initialized, boolean present) {
        try {
            if (ribbonFrame == Long.MAX_VALUE) ribbonFrame = 0;
            long frame = ++ribbonFrame;
            long now = SystemClock.elapsedRealtime();
            if (DriveGear.window() == 0) { sampledFrame = -1; return frame; }
            if (now >= nextFrameAt) {
                nextFrameAt = now + WINDOW_MS;
                sampledFrame = frame;
            }
            if (frame == sampledFrame || (!initialized || !present) && now >= nextErrorAt) {
                if (!initialized || !present) nextErrorAt = now + SUMMARY_MS;
                ribbon(0, frame, new float[] { initialized ? 1 : 0, present ? 1 : 0 });
            }
            return frame;
        } catch (Throwable ignored) { return -1; }
    }

    public static synchronized boolean details(long frame) {
        return frame > 0 && frame == sampledFrame && DriveGear.window() != 0;
    }

    public static synchronized void ribbon(int stage, long frame, float[] samples) {
        try {
            DriveObservation.stage(stage, frame, samples);
            if (DriveGear.window() == 0) return;
            if (stage > 0 && stage < 5 && (!details(frame) || !DriveObservation.active())) return;
            if (stage == 5) {
                long now = SystemClock.elapsedRealtime();
                if (now < nextErrorAt) return;
                nextErrorAt = now + SUMMARY_MS;
                if (!RibbonDisplay.enabled(RibbonDisplay.SAMPLE)) samples = null;
            }
            Event event = stage == 0 ? Event.ribbon_input : stage == 1 ? Event.ribbon_lane
                    : stage == 2 ? Event.ribbon_endpoint : stage == 3 ? Event.ribbon_points
                    : stage == 4 ? Event.ribbon_environment : Event.ribbon_failure;
            int[] values = new int[Math.min(samples == null ? 0 : samples.length, 12)];
            for (int index = 0; index < values.length; index++) {
                float value = samples[index];
                float scale = stage == 1 && index >= 4 && index <= 6
                        ? (index == 4 ? 10000 : index == 5 ? 1000000 : 100000000) : 100;
                values[index] = Float.isNaN(value) || Float.isInfinite(value) ? -65535
                        : Math.round(Math.max(-65534, Math.min(value * scale, 65534)));
            }
            boolean gateSkipped = stage == 0 && samples != null && samples.length >= 2
                    && (samples[0] == 0 || samples[1] == 0);
            boolean laneInputUnavailable = stage == 1 && samples != null && samples.length > 8
                    && samples[8] == 0;
            boolean laneUnselected = stage == 1 && samples != null && samples.length >= 2
                    && samples[0] < 0 && samples[1] < 0;
            Reason reason = stage == 5 ? Reason.partial_result : stage == 4 ? Reason.submitted_unobserved
                    : gateSkipped ? (samples[0] == 0 ? Reason.ribbon_not_initialized : Reason.ribbon_null_input)
                    : laneInputUnavailable ? Reason.ribbon_lane_input_unavailable
                    : laneUnselected ? Reason.ribbon_no_lane_selected
                    : stage == 1 && samples != null && samples.length > 7 && samples[7] != 0 ? Reason.zero_c0_selected
                    : stage == 2 && samples != null && samples.length > 10 && samples[10] != 0 ? Reason.endpoint_nonpositive
                    : Reason.none;
            emit(Module.sr_ribbon, Feature.ribbon, event,
                    stage == 5 ? Result.failed : gateSkipped || laneInputUnavailable || laneUnselected
                            ? Result.skipped : stage == 4 ? Result.requested : Result.observed,
                    reason,
                    Source.sr, -1, -1, -1, -1, 0, -1, frame, frame, values);
        } catch (Throwable ignored) { }
    }

    private static long remoteOperation;

    /** One OEM visibility attempt; no retry, callback, or vehicle state is synthesized. */
    public static synchronized long remoteBegin(boolean visible, boolean available) {
        if (remoteOperation == Long.MAX_VALUE) remoteOperation = 0;
        long operation = ++remoteOperation;
        remoteEvent(Event.remote_gate, available ? Result.observed : Result.failed,
                available ? Reason.none : Reason.remote_disconnected, visible, operation);
        if (available) remoteEvent(Event.remote_request, Result.requested, Reason.none, visible, operation);
        return operation;
    }

    /** Outcomes: 0=returned, 1=remote Parcel NPE, 2=RemoteException, 3=no interface. */
    public static synchronized void remoteEnd(boolean visible, int outcome, long operation) {
        Reason reason = outcome == 1 ? Reason.remote_not_ready : outcome == 2
                ? Reason.remote_exception : outcome == 3 ? Reason.remote_disconnected : Reason.submitted_unobserved;
        remoteEvent(Event.remote_result, outcome == 0 ? Result.queued : Result.failed, reason, visible, operation);
        remoteEvent(Event.remote_observation, Result.unknown, reason, visible, operation);
    }

    /** Only the observed Android Parcel reconstruction origin is eligible for isolation. */
    public static boolean isRemoteVisibilityNpe(NullPointerException error) {
        StackTraceElement[] stack = error.getStackTrace();
        return stack.length > 0 && "android.os.Parcel".equals(stack[0].getClassName())
                && "createExceptionOrNull".equals(stack[0].getMethodName());
    }

    private static void remoteEvent(Event event, Result result, Reason reason, boolean visible, long operation) {
        // Existing bounded diagnostics isolate their own failures and retain build/PID/session/seq.
        naming(event, result, reason, -1, -1, -1, visible ? 1 : 0, -1, operation);
    }

    private static void emit(Module module, Feature feature, Event event, Result result, Reason reason,
            Source source, int observedBranch, int effectiveBranch, int before, int after, int count,
            int preferenceBranch, long generation, long operation) {
        emit(module, feature, event, result, reason, source, observedBranch, effectiveBranch,
                before, after, count, preferenceBranch, generation, operation, null);
    }

    static synchronized void driveHealth(String data) {
        try {
            write(envelope(Module.sr_ribbon, Feature.diagnostic, Event.sr_drive_frame, Result.observed, Reason.none)
                    + ",\"drive_health\":" + data + "}");
        } catch (Throwable ignored) { }
    }

    private static void emit(Module module, Feature feature, Event event, Result result, Reason reason,
            Source source, int observedBranch, int effectiveBranch, int before, int after, int count,
            int preferenceBranch, long generation, long operation, int[] values) {
        String geometry = "";
        if (values != null) {
            int omitted = Math.max(0, values.length - 12), clamped = 0;
            StringBuilder fields = new StringBuilder(",\"geometry\":[");
            for (int index = 0; index < Math.min(values.length, 12); index++) {
                if (index != 0) fields.append(',');
                if (values[index] < -65535 || values[index] > 65535) clamped++;
                fields.append(Math.max(-65535, Math.min(values[index], 65535)));
            }
            geometry = fields.append(']').append(",\"geometry_count\":").append(values.length)
                    .append(",\"geometry_omitted\":").append(omitted).append(",\"geometry_clamped\":").append(clamped).toString();
            geometryOmittedTotal += omitted; geometryClampedTotal += clamped;
        }
        long now = SystemClock.elapsedRealtime();
        if (now - window >= WINDOW_MS) {
            window = now;
            global = 0;
            lampCount = 0;
            java.util.Arrays.fill(events, 0);
            java.util.Arrays.fill(sources, 0);
            previous = null;
        }
        if (now - summaryAt >= SUMMARY_MS) {
            summaryAt = now;
            {
                int priorRepeated = repeated, priorLimited = limited, priorOversized = oversized, priorOutputFailed = outputFailed;
                String body = envelope(Module.sr_naming, Feature.diagnostic, Event.drop_summary,
                        Result.observed, Reason.none) + ",\"repeated\":" + repeated
                        + ",\"limited\":" + limited + ",\"oversized\":" + oversized
                        + ",\"output_failed\":" + outputFailed
                        + ",\"scope\":\"process_totals_non_atomic\",\"repeated_total\":" + repeatedTotal
                        + ",\"limited_total\":" + limitedTotal + ",\"oversized_total\":" + oversizedTotal
                        + ",\"output_failed_total\":" + outputFailedTotal + ",\"file_dropped_total\":" + fileDroppedTotal
                        + ",\"file_failed_total\":" + fileFailedTotal + ",\"rotations_total\":" + rotationsTotal
                        + ",\"files_evicted_total\":" + evictedTotal + ",\"file_written_total\":" + fileWrittenTotal
                        + ",\"geometry_omitted_total\":" + geometryOmittedTotal + ",\"geometry_clamped_total\":" + geometryClampedTotal + "}";
                if (write(body)) { repeated -= priorRepeated; limited -= priorLimited; oversized -= priorOversized; outputFailed -= priorOutputFailed; }
            }
        }
        String identity = module + "/" + feature + "/" + event + "/" + result + "/" + reason
                + "/" + source + "/" + observedBranch + "/" + effectiveBranch
                + "/" + before + "/" + after + "/" + count + "/" + preferenceBranch
                + "/" + generation + "/" + operation + geometry;
        // Allocate a sequence even when suppressed. A later record/summary exposes the gap.
        String body = envelope(module, feature, event, result, reason)
                + ",\"source\":\"" + source + "\",\"observed_branch\":" + bounded(observedBranch)
                + ",\"effective_branch\":" + bounded(effectiveBranch)
                + ",\"preference_branch\":" + Math.max(-1, Math.min(preferenceBranch, 1))
                + ",\"generation\":" + Math.max(-1, generation) + ",\"operation\":" + Math.max(-1, operation)
                + ",\"before\":" + bounded(before) + ",\"after\":" + bounded(after)
                + ",\"count\":" + Math.max(0, Math.min(count, 65535)) + geometry + "}";
        boolean terminal = event == Event.remote_result || event == Event.remote_observation
                || result == Result.saved || result == Result.failed
                || event == Event.operation_end || event == Event.startup || event == Event.lyric_end
                || event == Event.branch_change || event == Event.preference_write || event == Event.export_start || event == Event.export_end
                || event == Event.discovery_start || event == Event.discovery_end || event == Event.card_attach || event == Event.card_detach
                || module == Module.lyrics && values != null && (values[0] >= 40 || values[0] == 23
                || values[0] == 37 || values[0] == 12 || values[0] == 39 || values[0] == 5 || values[0] == 3);
        int factor = now < deepEnd ? 2 : 1;
        if (event == Event.lamp_input || event == Event.lamp_submit || event == Event.lamp_draw) {
            int index = 0;
            while (index < lampCount && lampRequests[index] != operation) index++;
            if (index == lampCount) {
                if (lampCount >= 12 * factor) { limited = increment(limited); limitedTotal++; return; }
                lampRequests[lampCount++] = operation;
            }
            write(body);
            return;
        }
        if (!terminal && factor == 1 && identity.equals(previous)) { repeated = increment(repeated); repeatedTotal++; return; }
        boolean interaction = event == Event.lamp_setting || event == Event.layout_draw || event == Event.click || event == Event.manager_open
                || event == Event.sr_option || event == Event.sr_sample || event == Event.lyric_render || event == Event.lyric_search
                || event == Event.grid_refresh || event == Event.grid_bind || event == Event.grid_select
                || event == Event.follow_gate || event == Event.follow_session || event == Event.follow_oem;
        int burst = event == Event.lyric_search ? 48 : event == Event.layout_draw ? 8 : EVENT_BURST;
        if (!terminal && !(interaction && events[event.ordinal()] < burst * factor)
                && (global >= GLOBAL_BURST * factor || events[event.ordinal()] >= EVENT_BURST * factor
                || sources[source.ordinal()] >= SOURCE_BURST * factor)) {
            limited = increment(limited); limitedTotal++; return;
        }
        global++;
        events[event.ordinal()]++;
        sources[source.ordinal()]++;
        previous = identity;
        write(body);
    }

    private static int bounded(int value) { return Math.max(-1, Math.min(value, 4)); }

    private static String envelope(Module module, Feature feature, Event event, Result result, Reason reason) {
        if (seq == Long.MAX_VALUE) {
            session = UUID.randomUUID().toString().replace("-", "");
            seq = 0;
        }
        return "{\"tag\":\"" + TAG + "\",\"module\":\"" + module + "\",\"feature\":\"" + feature
                + "\",\"event\":\"" + event + "\",\"result\":\"" + result + "\",\"reason\":\"" + reason
                + "\",\"build\":\"" + BUILD + "\",\"pid\":" + android.os.Process.myPid()
                + ",\"elapsed_ms\":" + SystemClock.elapsedRealtime()
                + ",\"wall_ms\":" + System.currentTimeMillis() + ",\"deep\":" + (remaining() > 0)
                + ",\"session\":\"" + session + "\",\"seq\":" + (++seq);
    }

    private static boolean write(String body) {
        // ASCII only; caller never performs disk I/O or waits for the bounded writer.
        if (body.length() > MAX_BYTES) { oversized = increment(oversized); oversizedTotal++; return false; }
        boolean accepted = false;
        boolean retained = false;
        try {
            accepted = Log.i(TAG, body) > 0;
        } catch (Throwable ignored) { /* No raw exception logging. */ }
        if (!accepted) { outputFailed = increment(outputFailed); outputFailedTotal++; }
        final String line = body;
        try {
            boolean critical = body.contains("\"result\":\"failed\"") || body.contains("\"result\":\"saved\"")
                    || body.contains("\"event\":\"operation_end\"") || body.contains("\"event\":\"lyric_end\"")
                    || body.contains("\"event\":\"export_") || body.contains("\"event\":\"diagnostic_mode\"")
                    || body.contains("\"event\":\"branch_change\"") || body.contains("\"event\":\"preference_write\"");
            if (!critical && FILES.getQueue().remainingCapacity() <= 16) {
                fileDropped = increment(fileDropped); fileDroppedTotal++; return accepted;
            }
            if (critical && FILES.getQueue().remainingCapacity() == 0) criticalRejectedTotal++;
            if (app != null) FILES.execute(new Runnable() {
                public void run() { append(line); }
            });
            else { fileDropped = increment(fileDropped); fileDroppedTotal++; return accepted; }
            fileQueuedTotal++;
            retained = true;
        } catch (Throwable ignored) { fileDropped = increment(fileDropped); fileDroppedTotal++; }
        return accepted || retained;
    }

    static File folder() {
        // Device-protected private storage is available before unlock; no external permission.
        File folder = new File(app.createDeviceProtectedStorageContext().getFilesDir(), "desktop-diagnostic");
        if (!folder.isDirectory() && !folder.mkdirs()) throw new IllegalStateException();
        return folder;
    }
    static File[] logs(File folder) {
        java.util.ArrayList<File> found = new java.util.ArrayList<File>();
        File legacy = new File(folder.getParentFile(), "s-feature-diag");
        File[] roots = {folder, legacy};
        for (File root : roots) {
            if (!root.isDirectory()) continue;
            final boolean old = root.equals(legacy);
            File[] matching = root.listFiles(new java.io.FilenameFilter() {
            public boolean accept(File dir, String name) { return name.startsWith("diag-") && name.endsWith(".jsonl"); }
            });
            if (!old) matching = root.listFiles((dir, name) -> name.startsWith("events-") && name.endsWith(".jsonl"));
            if (matching == null) throw new IllegalStateException();
            for (File file : matching) if (file.isFile()) found.add(file);
        }
        File[] files = found.toArray(new File[0]);
        Arrays.sort(files, new Comparator<File>() {
            public int compare(File a, File b) {
                int order = Long.compare(b.lastModified(), a.lastModified());
                return order != 0 ? order : a.getAbsolutePath().compareTo(b.getAbsolutePath());
            }
        });
        return files;
    }

    static File[] beginExport() {
        RETENTION_LOCK.lock();
        try { File[] files = logs(folder()); exportReaders++; return files; }
        finally { RETENTION_LOCK.unlock(); }
    }

    static void endExport() {
        RETENTION_LOCK.lock();
        try { if (exportReaders > 0) exportReaders--; }
        finally { RETENTION_LOCK.unlock(); }
    }

    private static void append(String body) {
        try {
            File dir = folder();
            int dropped, failed;
            String recovery = null;
            synchronized (Diagnostic.class) {
                dropped = fileDropped; failed = fileFailed;
                if (dropped != 0 || failed != 0) recovery = envelope(Module.sr_naming, Feature.diagnostic,
                        Event.drop_summary, Result.observed, Reason.output_failure)
                        + ",\"file_dropped\":" + dropped + ",\"file_failed\":" + failed + "}\n";
            }
            byte[] bytes = ((recovery == null ? "" : recovery) + body + "\n").getBytes("UTF-8");
            if (bytes.length > FILE_BYTES) throw new IllegalStateException();
            RETENTION_LOCK.lock();
            try {
                boolean rotate = activeFile == null || !activeFile.exists() || activeFile.length() + bytes.length > FILE_BYTES
                        || activeFile.lastModified() < System.currentTimeMillis() - 86400000L;
                if (rotate) {
                    activeFile = File.createTempFile("events-", ".jsonl", dir);
                    synchronized (Diagnostic.class) { rotationsTotal++; }
                }
                try (FileOutputStream output = new FileOutputStream(activeFile, true)) { output.write(bytes); }
                synchronized (Diagnostic.class) { fileDropped -= dropped; fileFailed -= failed; fileWrittenTotal++; }
                if (exportReaders > 0 || !rotate && SystemClock.elapsedRealtime() < nextSweep) return;
                long cutoff = System.currentTimeMillis() - 86400000L;
                int retained = 1;
                for (File file : logs(dir)) {
                    if (file.equals(activeFile)) continue;
                    if (file.lastModified() < cutoff || ++retained > FILE_COUNT) {
                        if (!file.delete() && file.exists()) throw new IllegalStateException();
                        synchronized (Diagnostic.class) { evictedTotal++; }
                    }
                }
                nextSweep = SystemClock.elapsedRealtime() + 60000;
            } finally { RETENTION_LOCK.unlock(); }
        } catch (Throwable ignored) {
            synchronized (Diagnostic.class) { fileFailed = increment(fileFailed); fileFailedTotal++; }
        }
    }

    static synchronized String health() {
        return "未汇总的队列丢弃 " + fileDropped + "，写入失败 " + fileFailed + "，限流 " + limited + "，重复 " + repeated + "，超长 " + oversized
                + "，logcat失败 " + outputFailed + "。余量为0不代表历史无抑制。"
                + "\n本进程累计（全部功能，非历史总量）：重复=" + repeatedTotal + " 限流=" + limitedTotal + " 超长拒绝=" + oversizedTotal
                + " logcat失败=" + outputFailedTotal + " 文件队列丢弃=" + fileDroppedTotal + " 文件失败=" + fileFailedTotal
                + " 入队=" + fileQueuedTotal + " 写入=" + fileWrittenTotal + " 轮转=" + rotationsTotal + " 淘汰文件=" + evictedTotal
                + " geometry省略值=" + geometryOmittedTotal + " geometry夹限值=" + geometryClampedTotal
                + " 关键队列拒绝=" + criticalRejectedTotal + "（关键终态/模式预留16队列槽，满时仍会拒绝；logcat和文件成功分别计量）"
                + "\n当前模式=" + (remaining() > 0 ? "深度" : "普通") + " 深度剩余ms=" + remaining()
                + " 最近深度开始/截止wall_ms=" + deepStartedWall + "/" + deepDeadlineWall;
    }

    static String buildIdentity() { return BUILD; }

    static void flushPending() throws Exception {
        FILES.submit(new Runnable() { public void run() {} }).get(3, TimeUnit.SECONDS);
    }

    static synchronized void transfer(Event event, Result result, Reason reason, long request) {
        emit(Module.sr_naming, Feature.diagnostic, event, result, reason, Source.none, -1, -1, -1, -1, 0, -1, -1, request);
    }

    public static void export(final Context context) {
        initialize(context);
        try { new DiagnosticExport(context).show(); }
        catch (RuntimeException failure) { transfer(Event.export_end, Result.failed, Reason.no_activity, SystemClock.elapsedRealtimeNanos()); }
    }
}
