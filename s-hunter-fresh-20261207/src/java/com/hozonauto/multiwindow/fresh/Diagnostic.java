package com.hozonauto.multiwindow.fresh;

import android.os.SystemClock;
import android.util.Log;
import java.util.UUID;

/** Logcat only. Defaults are engineering choices pending the product contract freeze. */
public final class Diagnostic {
    public static final String TAG = "SFeatureDiag";
    public static final int MAX_BYTES = 768;
    public static final long WINDOW_MS = 1000;
    public static final int GLOBAL_BURST = 32;
    public static final int EVENT_BURST = 4;
    public static final int SOURCE_BURST = 12;
    public static final long SUMMARY_MS = 10000;

    public enum Module { sr_naming, music_source, playback, session_restore, lyrics }
    public enum Feature { naming, directory, control, restore, lyric_input, diagnostic }
    public enum Event {
        startup, preference_read, card_attach, card_detach, card_visible, branch_input,
        branch_change, click, preference_write, indicator_bind, discovery_start,
        discovery_end, candidate, capability_gate, oem_projection, lyric_input, drop_summary,
        directory_read, member_add, member_remove, directory_write, identity_check,
        manager_open, manager_close, stale_result
    }
    public enum Result { requested, queued, observed, saved, failed, skipped, unknown, unsupported }
    public enum Reason {
        none, process_default, no_saved_value, invalid_saved_value, storage_failure,
        explicit_nnp, explicit_pilot, ambiguous_input, unchanged, stale_card,
        not_visible, package_unavailable, permission_denied, component_unavailable,
        not_implemented, contract_pending, rate_limit, repeated, oversized, output_failure, superseded,
        identity_changed, identity_unknown, worker_busy, capacity_limit, malformed_directory,
        partial_result, no_candidates, already_member, not_member, no_activity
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
        emit(module, feature, event, result, reason, source, observedBranch, effectiveBranch,
                before, after, count, preferenceBranch, -1, -1);
    }

    public static synchronized void directory(Event event, Result result, Reason reason,
            int count, long generation, long operation) {
        emit(Module.music_source, Feature.directory, event, result, reason, Source.music,
                -1, -1, -1, -1, count, -1, generation, operation);
    }

    private static void emit(Module module, Feature feature, Event event, Result result, Reason reason,
            Source source, int observedBranch, int effectiveBranch, int before, int after, int count,
            int preferenceBranch, long generation, long operation) {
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
                + "/" + generation + "/" + operation;
        // Allocate a sequence even when suppressed. A later record/summary exposes the gap.
        String body = envelope(module, feature, event, result, reason)
                + ",\"source\":\"" + source + "\",\"observed_branch\":" + bounded(observedBranch)
                + ",\"effective_branch\":" + bounded(effectiveBranch)
                + ",\"preference_branch\":" + Math.max(-1, Math.min(preferenceBranch, 1))
                + ",\"generation\":" + Math.max(-1, generation) + ",\"operation\":" + Math.max(-1, operation)
                + ",\"before\":" + bounded(before) + ",\"after\":" + bounded(after)
                + ",\"count\":" + Math.max(0, Math.min(count, 65535)) + "}";
        if (identity.equals(previous)) { repeated = increment(repeated); return; }
        if (global >= GLOBAL_BURST || events[event.ordinal()] >= EVENT_BURST
                || sources[source.ordinal()] >= SOURCE_BURST) {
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
                + "\",\"session\":\"" + session + "\",\"seq\":" + (++seq);
    }

    private static boolean write(String body) {
        // Everything above is ASCII. One bounded record, no segmentation, queue, retry, or file.
        if (body.length() > MAX_BYTES) { oversized = increment(oversized); return false; }
        try {
            if (Log.i(TAG, body) > 0) return true;
        } catch (RuntimeException ignored) { /* No raw exception logging. */ }
        outputFailed = increment(outputFailed);
        return false;
    }
}
