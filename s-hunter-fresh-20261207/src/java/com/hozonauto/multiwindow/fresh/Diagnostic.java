package com.hozonauto.multiwindow.fresh;

import android.os.SystemClock;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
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
    public static final int MAX_BYTES = 768;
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
        sr_sample, sr_option, lyric_search, lyric_render, lyric_end, lamp_input, lamp_submit, lamp_draw, lamp_setting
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
    private static int repeated, limited, oversized, outputFailed;
    private static String previous;
    private static final int FILE_BYTES = 131072, FILE_COUNT = 8;
    private static final ThreadPoolExecutor FILES = new ThreadPoolExecutor(1, 1, 30,
            TimeUnit.SECONDS, new ArrayBlockingQueue<Runnable>(128));
    private static volatile Context app;
    private static int fileDropped, fileFailed;
    private static boolean started;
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

    static synchronized void environment(int[] values) {
        if (!RibbonDisplay.enabled(RibbonDisplay.SAMPLE)) return;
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
            if (RibbonDisplay.enabled(RibbonDisplay.SAMPLE) && now >= nextFrameAt) {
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
        return frame == sampledFrame && RibbonDisplay.enabled(RibbonDisplay.SAMPLE);
    }

    public static synchronized void ribbon(int stage, long frame, float[] samples) {
        try {
            if (stage > 0 && stage < 5 && (frame != sampledFrame || !RibbonDisplay.enabled(RibbonDisplay.SAMPLE))) return;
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

    private static void emit(Module module, Feature feature, Event event, Result result, Reason reason,
            Source source, int observedBranch, int effectiveBranch, int before, int after, int count,
            int preferenceBranch, long generation, long operation, int[] values) {
        String geometry = "";
        if (values != null) {
            StringBuilder fields = new StringBuilder(",\"geometry\":[");
            for (int index = 0; index < Math.min(values.length, 12); index++) {
                if (index != 0) fields.append(',');
                fields.append(Math.max(-65535, Math.min(values[index], 65535)));
            }
            geometry = fields.append(']').toString();
        }
        long now = SystemClock.elapsedRealtime();
        if (now - window >= WINDOW_MS) {
            window = now;
            global = 0;
            java.util.Arrays.fill(events, 0);
            java.util.Arrays.fill(sources, 0);
            previous = null;
        }
        if (now - summaryAt >= SUMMARY_MS) {
            summaryAt = now;
            if (repeated != 0 || limited != 0 || oversized != 0 || outputFailed != 0) {
                String body = envelope(Module.sr_naming, Feature.diagnostic, Event.drop_summary,
                        Result.observed, Reason.none) + ",\"repeated\":" + repeated
                        + ",\"limited\":" + limited + ",\"oversized\":" + oversized
                        + ",\"output_failed\":" + outputFailed + "}";
                if (write(body)) repeated = limited = oversized = outputFailed = 0;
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
                || event == Event.operation_end || event == Event.startup || event == Event.lyric_end;
        if (!terminal && identity.equals(previous)) { repeated = increment(repeated); return; }
        boolean interaction = event == Event.lamp_input || event == Event.lamp_submit || event == Event.lamp_draw
                || event == Event.lamp_setting || event == Event.layout_draw || event == Event.click || event == Event.manager_open
                || event == Event.sr_option || event == Event.sr_sample || event == Event.lyric_render || event == Event.lyric_search
                || event == Event.grid_refresh || event == Event.grid_bind || event == Event.grid_select
                || event == Event.follow_gate || event == Event.follow_session || event == Event.follow_oem;
        int burst = event == Event.lyric_search ? 48 : event == Event.layout_draw ? 8 : EVENT_BURST;
        if (!terminal && !(interaction && events[event.ordinal()] < burst)
                && (global >= GLOBAL_BURST || events[event.ordinal()] >= EVENT_BURST
                || sources[source.ordinal()] >= SOURCE_BURST)) {
            limited = increment(limited); return;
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
                + ",\"session\":\"" + session + "\",\"seq\":" + (++seq);
    }

    private static boolean write(String body) {
        // ASCII only; caller never performs disk I/O or waits for the bounded writer.
        if (body.length() > MAX_BYTES) { oversized = increment(oversized); return false; }
        boolean accepted = false;
        try {
            accepted = Log.i(TAG, body) > 0;
        } catch (Throwable ignored) { /* No raw exception logging. */ }
        if (!accepted) outputFailed = increment(outputFailed);
        final String line = body;
        try {
            if (app != null) FILES.execute(new Runnable() {
                public void run() { append(line); }
            });
            else fileDropped = increment(fileDropped);
        } catch (Throwable ignored) { fileDropped = increment(fileDropped); }
        return accepted;
    }

    private static File folder() {
        // Device-protected private storage is available before unlock; no external permission.
        File folder = new File(app.createDeviceProtectedStorageContext().getFilesDir(), "s-feature-diag");
        if (!folder.isDirectory() && !folder.mkdirs()) throw new IllegalStateException();
        return folder;
    }
    private static File[] logs(File folder) {
        File[] files = folder.listFiles(new java.io.FilenameFilter() {
            public boolean accept(File dir, String name) { return name.startsWith("diag-") && name.endsWith(".jsonl"); }
        });
        if (files == null) throw new IllegalStateException();
        Arrays.sort(files, new Comparator<File>() {
            public int compare(File a, File b) { return Long.compare(b.lastModified(), a.lastModified()); }
        });
        return files;
    }
    private static void append(String body) {
        try {
            File dir = folder();
            File current = new File(dir, "diag-" + android.os.Process.myPid() + "-" + session + ".jsonl");
            int dropped, failed;
            String recovery = null;
            synchronized (Diagnostic.class) {
                dropped = fileDropped; failed = fileFailed;
                if (dropped != 0 || failed != 0) recovery = envelope(Module.sr_naming, Feature.diagnostic,
                        Event.drop_summary, Result.observed, Reason.output_failure)
                        + ",\"file_dropped\":" + dropped + ",\"file_failed\":" + failed + "}\n";
            }
            byte[] bytes = ((recovery == null ? "" : recovery) + body + "\n").getBytes("UTF-8");
            if (current.length() + bytes.length > FILE_BYTES) {
                File old = new File(dir, "diag-" + android.os.Process.myPid() + "-" + session + "-previous.jsonl");
                if (old.exists() && !old.delete()) throw new IllegalStateException();
                if (!current.renameTo(old)) throw new IllegalStateException();
            }
            try (FileOutputStream output = new FileOutputStream(current, true)) { output.write(bytes); }
            synchronized (Diagnostic.class) { fileDropped -= dropped; fileFailed -= failed; }
            File[] files = logs(dir);
            for (int i = FILE_COUNT; i < files.length; i++)
                if (!files[i].delete()) throw new IllegalStateException();
        } catch (Throwable ignored) {
            synchronized (Diagnostic.class) { fileFailed = increment(fileFailed); }
        }
    }

    /** Explicit user export: newest bounded text, chooser only; no automatic upload. */
    public static void export(final Context context) {
        initialize(context);
        directory(Event.export_start, Result.requested, Reason.none, 0, -1, -1);
        try {
            FILES.execute(new Runnable() { public void run() {
                try {
                    StringBuilder text = new StringBuilder();
                    for (File file : logs(folder())) {
                        if (text.length() >= 65536) break;
                        try (RandomAccessFile input = new RandomAccessFile(file, "r")) {
                            int count = (int) Math.min(input.length(), 65536 - text.length());
                            input.seek(input.length() - count);
                            if (input.getFilePointer() != 0) input.readLine(); // Skip partial first JSON record.
                            // Another process may append after the first length snapshot.
                            int remaining = 65536 - text.length();
                            byte[] data = new byte[(int) Math.max(0, Math.min(remaining, input.length() - input.getFilePointer()))];
                            input.readFully(data); text.append(new String(data, "UTF-8"));
                        }
                    }
                    final String payload = text.toString();
                    boolean posted = new Handler(Looper.getMainLooper()).post(new Runnable() { public void run() {
                        try {
                            Intent send = new Intent(Intent.ACTION_SEND).setType("text/plain")
                                    .putExtra(Intent.EXTRA_SUBJECT, "SFeatureDiag " + BUILD)
                                    .putExtra(Intent.EXTRA_TEXT, payload);
                            context.startActivity(Intent.createChooser(send, "导出诊断").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
                            directory(Event.export_end, Result.requested, Reason.contract_pending, payload.length(), -1, -1);
                        } catch (Throwable ignored) {
                            directory(Event.export_end, Result.failed, Reason.component_unavailable, 0, -1, -1);
                        }
                    }});
                    if (!posted) directory(Event.export_end, Result.failed, Reason.output_failure, 0, -1, -1);
                } catch (Throwable ignored) {
                    directory(Event.export_end, Result.failed, Reason.storage_failure, 0, -1, -1);
                }
            }});
        } catch (Throwable ignored) { directory(Event.export_end, Result.failed, Reason.queue_full, 0, -1, -1); }
    }
}
