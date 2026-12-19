package com.hozonauto.multiwindow.roadtest;

import java.util.HashMap;
import java.util.Map;
import java.nio.charset.StandardCharsets;
import java.io.*;
import java.util.concurrent.atomic.AtomicLong;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.json.JSONObject;

public class RoadTestLog {
    private static final String SYSTEM_TAG = "MWEnhance";
    private static volatile String systemIdentity = "versionProfile=unknown buildId=unknown sourceRevision=l-systemlog-20261203 identity_status=pending";
    private static volatile android.content.Context systemIdentityContext;
    private static final java.util.concurrent.atomic.AtomicBoolean SYSTEM_IDENTITY_QUEUED = new java.util.concurrent.atomic.AtomicBoolean();
    private static boolean systemIdentityRead;
    private static final int SYSTEM_PAYLOAD_BYTES = 3000;
    private static final int SYSTEM_FRAGMENT_BYTES = 1800;
    private static final int SYSTEM_PARTS_PER_SECOND = 128;
    private static final int SYSTEM_BYTES_PER_SECOND = 262144;
    private static final java.util.concurrent.atomic.AtomicLong SYSTEM_SEQUENCE = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong SYSTEM_DROPPED = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong SYSTEM_FAILURES = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicBoolean SYSTEM_FIRST = new java.util.concurrent.atomic.AtomicBoolean();
    private static final java.util.concurrent.locks.ReentrantLock SYSTEM_RATE_LOCK = new java.util.concurrent.locks.ReentrantLock();
    private static long systemRateAt;
    private static int systemRateParts, systemRateBytes;

    /** Existing direct-log callers keep their level; no exception may escape this seam. */
    public static boolean ssSystemLog(int priority, String module, String event, String message, Throwable error) {
        try {
            String text = message == null ? "unknown" : message;
            if (error != null) text += " error=" + android.util.Log.getStackTraceString(error);
            return systemWrite(priority, module, event, text, System.currentTimeMillis(),
                    android.os.SystemClock.elapsedRealtimeNanos(), 0, android.os.Process.myTid(), Thread.currentThread().getId());
        } catch (Throwable ignored) { SYSTEM_FAILURES.incrementAndGet(); return false; }
    }

    private static String systemModule(String tag) {
        if (tag == null) return "core";
        if (tag.startsWith("music") || tag.startsWith("lyric") || tag.startsWith("source")) return "music";
        if (tag.startsWith("resource") || tag.startsWith("perf")) return "memory";
        if (tag.startsWith("nav")) return "nav";
        if (tag.startsWith("sr") || tag.startsWith("SR") || tag.startsWith("turn")
                || tag.equals("state") || tag.equals("gate") || tag.equals("geom_decision_pts")) return "sr";
        return "core";
    }

    private static String systemToken(String value, int limit) {
        if (value == null) return "unknown";
        int end = Math.min(value.length(), limit);
        StringBuilder out = new StringBuilder(end);
        for (int i = 0; i < end; i++) {
            char c = value.charAt(i);
            out.append(c >= 33 && c <= 126 && c != '=' && c != '\\' ? c : '_');
        }
        return out.toString();
    }

    // Reversible single-physical-line representation. Reassemble parts, then unescape once.
    private static String systemEscape(String value) {
        StringBuilder out = new StringBuilder(Math.min(value.length() + 64, 65536));
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            if (c == '\\') out.append("\\\\");
            else if (c == '\n') out.append("\\n");
            else if (c == '\r') out.append("\\r");
            else if (c == '\t') out.append("\\t");
            else if (c == 0) out.append("\\0");
            else out.append(c);
        }
        return out.toString();
    }

    private static int systemChunkEnd(String value, int start, int maximumBytes) {
        int end = start, bytes = 0;
        while (end < value.length()) {
            int point = value.codePointAt(end);
            int count = Character.charCount(point);
            int encoded = point <= 127 ? 1 : point <= 2047 ? 2 : point <= 65535 ? 3 : 4;
            if (bytes + encoded > maximumBytes) break;
            bytes += encoded; end += count;
        }
        return end;
    }

    private static boolean systemWrite(int priority, String module, String event, String message,
            long wall, long mono, long eventSequence, long tid, long javaThread) {
        try {
            String raw = message == null ? "unknown" : message;
            long seq = SYSTEM_SEQUENCE.incrementAndGet();
            // All valid 16 KiB collector records fit intact. Oversize records are rejected, never silently cut.
            if (raw.length() > MAX_RECORD_CHARS) { SYSTEM_DROPPED.incrementAndGet(); return false; }
            try { Archive.offer(module, event, raw, wall, mono, priority, seq, eventSequence); }
            catch (RuntimeException ignored) { sLogFailures++; }
            String escaped = systemEscape(raw);
            int parts = 0, offset = 0;
            do { offset = systemChunkEnd(escaped, offset, SYSTEM_FRAGMENT_BYTES); parts++; }
            while (offset < escaped.length());
            int charged = escaped.getBytes(StandardCharsets.UTF_8).length + parts * 640;
            if (!SYSTEM_RATE_LOCK.tryLock()) { SYSTEM_DROPPED.incrementAndGet(); return false; }
            try {
                long now = android.os.SystemClock.elapsedRealtimeNanos();
                if (now - systemRateAt >= 1000000000L) { systemRateAt = now; systemRateParts = 0; systemRateBytes = 0; }
                if (parts > SYSTEM_PARTS_PER_SECOND - systemRateParts || charged > SYSTEM_BYTES_PER_SECOND - systemRateBytes) {
                    SYSTEM_DROPPED.incrementAndGet(); return false;
                }
                // Admit a whole record before emitting its first part.
                systemRateParts += parts; systemRateBytes += charged;
            } finally { SYSTEM_RATE_LOCK.unlock(); }
            int level = priority >= android.util.Log.ERROR ? android.util.Log.ERROR
                    : priority >= android.util.Log.WARN ? android.util.Log.WARN : android.util.Log.INFO;
            if (SYSTEM_FIRST.compareAndSet(false, true)) android.util.Log.println(android.util.Log.INFO, SYSTEM_TAG,
                    "module=core event=system_log_start sink=logcat " + systemIdentity + " pid=" + PID + " session=" + SESSION_NS
                    + " seq=" + SYSTEM_SEQUENCE.incrementAndGet() + " part=1 parts=1 durable=false payload_limit_bytes=3000 fragment_encoding=backslash");
            String prefix = "module=" + systemToken(module, 16) + " event=" + systemToken(event, 96)
                    + " sink=logcat " + systemIdentity + " pid=" + PID + " session=" + SESSION_NS + " seq=" + seq
                    + " event_seq=" + eventSequence + " wall_ms=" + wall + " mono_ns=" + mono
                    + " tid=" + tid + " java_thread=" + javaThread + " chars=" + raw.length()
                    + " escaped_chars=" + escaped.length() + " encoding=backslash parts=" + parts;
            offset = 0;
            for (int part = 1; part <= parts; part++) {
                int end = systemChunkEnd(escaped, offset, SYSTEM_FRAGMENT_BYTES);
                String line = prefix + " part=" + part + " offset=" + offset + " end=" + end + " | " + escaped.substring(offset, end);
                if (line.getBytes(StandardCharsets.UTF_8).length + SYSTEM_TAG.length() + 1 > SYSTEM_PAYLOAD_BYTES) {
                    SYSTEM_FAILURES.incrementAndGet(); return false;
                }
                if (android.util.Log.println(level, SYSTEM_TAG, line) < 0) { SYSTEM_FAILURES.incrementAndGet(); return false; }
                offset = end;
            }
            return true;
        } catch (Throwable ignored) { SYSTEM_FAILURES.incrementAndGet(); return false; }
    }

    private static final Map<String, Long> sTicks = new HashMap<String, Long>();
    private static String sGateLast;
    private static long sGateLoggedAtNs;
    private static String sSrLastPath = "";
    private static volatile long sLogFailures;
    private static volatile long sDiagnosticRotations;
    // Legacy ABI: [0] diagnostic worker/resource failures; [1]/[2] old file metrics (not applicable).
    public static long[] ssDiagnosticCounters() {
        return new long[]{sLogFailures, sLogLockContentions, sDiagnosticRotations};
    }

    /** Cumulative process sink observations before the caller's dispatch; not a delivery receipt.
     * Each counter is read independently. Sink failures may follow partially emitted fragments.
     * Dropped aggregates oversize/rate/tryLock rejection; external ring loss is not measured here.
     */
    public static String ssLogcatCountersBeforeDispatch() {
        return " system_dropped_records_before=" + SYSTEM_DROPPED.get()
                + " system_failures_before=" + SYSTEM_FAILURES.get()
                + " diagnostic_worker_or_resource_failures_before=" + sLogFailures
                + " sink_counters_scope=process_logcat sink_counters_at=before_dispatch sink_snapshot=non_atomic"
                + " file_io=false old_io_metrics_applicable=false";
    }
    private static volatile long sLogLockContentions;
    private static long sLogReportedFailures;
    private static String sLogLastFailure = "none";
    private static boolean sLogFallbackAttempted;
    private static long sLogFallbackAtNs;
    private static final StateObservation sPilotRaw = new StateObservation();
    private static final StateObservation sPilotNormalized = new StateObservation();
    private static final StateObservation sNnpRaw = new StateObservation();
    private static final StateObservation sNnpNormalized = new StateObservation();

    // Fixed diagnostic storage. Producers never wait for this lock or perform I/O.
    private static final int QUEUE_CAPACITY = 128;
    private static final int QUEUE_MEMORY_BYTES = 1048576;
    private static final int MAX_RECORD_CHARS = 32768;
    private static final int MAX_RECORDS_PER_SECOND = 256;
    private static final java.util.concurrent.locks.ReentrantLock QUEUE_LOCK = new java.util.concurrent.locks.ReentrantLock();
    private static final String[] QUEUE_TAGS = new String[QUEUE_CAPACITY];
    private static final String[] QUEUE_MESSAGES = new String[QUEUE_CAPACITY];
    // wall ms, monotonic ns, ordinal, kernel tid, Java thread id, memory charge.
    private static final long[][] QUEUE_META = new long[QUEUE_CAPACITY][6];
    private static int queueHead, queueSize, queueBytes, rateCount;
    private static int criticalRateCount;
    private static final AtomicLong CRITICAL_REJECTED = new AtomicLong();
    private static long rateWindow;
    private static final java.util.concurrent.atomic.AtomicLong OFFERS = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong ACCEPTED = new java.util.concurrent.atomic.AtomicLong();
    private static final AtomicLong dispatched = new AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong DROP_BUSY = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong DROP_FULL = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong DROP_RATE = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong DROP_ERROR = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong TRUNCATED = new java.util.concurrent.atomic.AtomicLong();
    private static volatile boolean writerReady;
    private static volatile long writtenRecords, writerAttempts;
    private static final int PID = android.os.Process.myPid();
    private static final long SESSION_NS = android.os.SystemClock.elapsedRealtimeNanos();
    private static volatile boolean perfEnabled = true;
    private static final String[] PERF_NAMES = {"log_offer", "callback_to_prepared", "prepared_to_worker",
            "worker", "unity_bridge_call", "callback_to_bridge_return", "callback", "nnp_raw_to_normalized",
            "pilot_raw_to_normalized", "nnp_normalized_to_notify_return", "pilot_normalized_to_notify_return",
            "writer_queue_age", "writer_record", "directory_lock_open", "file_lock_acquire", "path_prepare",
            "scan_rotate", "append_close", "file_lock_close"};
    // Each metric: count, sum ns, max ns, then six exclusive duration buckets.
    private static final java.util.concurrent.atomic.AtomicLongArray PERF = new java.util.concurrent.atomic.AtomicLongArray(19 * 9);
    private static final java.util.concurrent.atomic.AtomicLong PERF_ERRORS = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong CALLBACKS = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong WORKERS = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong WORKER_RETURNS = new java.util.concurrent.atomic.AtomicLong();
    private static final ThreadLocal<long[]> PERF_WORKER = new ThreadLocal<long[]>();
    private static final ThreadLocal<long[]> PERF_STATE = new ThreadLocal<long[]>();
    private static final java.util.concurrent.locks.ReentrantLock SLOW_LOCK = new java.util.concurrent.locks.ReentrantLock();
    // bounded slow-event ring: metric, token, start ns, end ns, kernel tid.
    private static final long[][] SLOW = new long[64][5];
    private static int slowHead, slowSize;
    private static final java.util.concurrent.atomic.AtomicLong SLOW_DROPPED = new java.util.concurrent.atomic.AtomicLong();
    // Writer-owned diagnostics: no new timer/thread, producer lock or business hook.
    private static final long RESOURCE_INTERVAL_NS = 30000000000L;
    private static final long PSS_INTERVAL_NS = 60000000000L;
    private static final long PSS_BACKOFF_NS = 120000000000L;
    private static long resourceNextNs = SESSION_NS + RESOURCE_INTERVAL_NS;
    private static long resourcePreviousCpuMs = -1, resourcePreviousUptimeMs = -1, resourcePreviousElapsedMs = -1;
    private static long resourceSequence, resourceUnexpectedFailures;
    // CPU, Java heap, native heap, proc status, ART counters, PSS: cumulative failed attempts.
    private static final long[] RESOURCE_ERRORS = new long[6];
    private static final byte[] RESOURCE_STATUS_BUFFER = new byte[16384];
    private static final String[] RESOURCE_STATUS_KEYS = {
            "VmRSS:", "VmHWM:", "VmSize:", "RssAnon:", "RssFile:", "RssShmem:", "Threads:", "VmSwap:"};
    private static final String[] RESOURCE_STATUS_NAMES = {
            "rss_kib", "rss_peak_kib", "virtual_kib", "rss_anon_kib", "rss_file_kib", "rss_shmem_kib", "threads", "vm_swap_kib"};
    private static final long[] RESOURCE_STATUS = new long[8];
    private static final String[] RESOURCE_GC_KEYS = {"art.gc.gc-count", "art.gc.gc-time",
            "art.gc.bytes-allocated", "art.gc.bytes-freed", "art.gc.blocking-gc-count", "art.gc.blocking-gc-time"};
    private static final String[] RESOURCE_GC_NAMES = {"gc_count", "gc_time_ms",
            "gc_allocated_bytes", "gc_freed_bytes", "gc_blocking_count", "gc_blocking_time_ms"};
    private static final String[] RESOURCE_PSS_KEYS = {"summary.java-heap", "summary.native-heap",
            "summary.graphics", "summary.code", "summary.stack", "summary.private-other", "summary.system", "summary.total-swap"};
    private static final String[] RESOURCE_PSS_NAMES = {"pss_total_kib", "private_dirty_kib",
            "private_clean_kib", "summary_java_kib", "summary_native_kib",
            "summary_graphics_kib", "summary_code_kib", "summary_stack_kib",
            "summary_private_other_kib", "summary_system_kib", "summary_swap_kib"};
    private static final long[] RESOURCE_PSS = new long[11];
    private static long resourcePssNextNs, resourcePssAttemptNs, resourcePssSuccessNs;
    private static long resourcePssDurationNs = -1, resourcePssIntervalNs = PSS_INTERVAL_NS;
    private static boolean resourcePssLastOk;
    private static long resourceAppendBytes, resourceDiskFiles = 0, resourceDiskBytes = 0, resourceDiskObservedNs;

    private static final Thread LOG_WRITER = new Thread("RoadLogWriter") {
        public void run() {
            try { android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_BACKGROUND); }
            catch (Throwable ignored) { }
            while (true) {
                try { writerLoop(); }
                catch (Throwable failure) {
                    logFailure("writer_loop", failure);
                    java.util.concurrent.locks.LockSupport.parkNanos(1000000000L);
                    Thread.interrupted();
                }
            }
        }
    };

    public static String srIdentity() { return systemIdentity; }

    public static void ssInitializeIdentity(android.content.Context context) {
        if (context == null) return;
        try {
            android.content.Context application = context.getApplicationContext();
            if (application == null || !SYSTEM_IDENTITY_QUEUED.compareAndSet(false, true)) return;
            systemIdentityContext = application;
            Archive.context = application;
            java.util.concurrent.locks.LockSupport.unpark(LOG_WRITER);
        } catch (Throwable ignored) { SYSTEM_FAILURES.incrementAndGet(); }
    }

    private static void readSystemIdentity() {
        android.content.Context context = systemIdentityContext;
        if (systemIdentityRead || context == null) return;
        systemIdentityRead = true;
        try (java.io.InputStream input = context.getAssets().open("lyrics-build.json")) {
            java.io.ByteArrayOutputStream output = new java.io.ByteArrayOutputStream();
            byte[] buffer = new byte[1024];
            int count;
            while ((count = input.read(buffer)) != -1) {
                if (output.size() + count > 4096) throw new IllegalArgumentException("identity_budget");
                output.write(buffer, 0, count);
            }
            org.json.JSONObject identity = new org.json.JSONObject(new String(output.toByteArray(), StandardCharsets.UTF_8));
            String build = identity.optString("buildId"), profile = identity.optString("versionProfile");
            String kind = identity.optString("packageProfile");
            if (!build.matches("[A-Za-z0-9_.-]{1,128}") || !profile.matches("1[.]([23])[.]1")
                    || !(kind.equals("full") || kind.equals("sr") || kind.equals("music")))
                throw new IllegalArgumentException("identity_fields");
            systemIdentity = "versionProfile=" + profile + " buildId=" + build
                + " packageProfile=" + kind + " sourceRevision=l-systemlog-20261203 identity_status=asset_loaded";
        } catch (Throwable ignored) {
            systemIdentity = "versionProfile=unknown buildId=unknown sourceRevision=l-systemlog-20261203 identity_status=unavailable";
            SYSTEM_FAILURES.incrementAndGet();
        } finally { systemIdentityContext = null; }
    }
    static {
        try { LOG_WRITER.setDaemon(true); LOG_WRITER.start(); writerReady = true; }
        catch (Throwable failure) { DROP_ERROR.incrementAndGet(); }
    }

    /** Optional fine-grained metrics only; async log transport remains active. No new device command. */
    public static void ssPerfEnabled(boolean enabled) { perfEnabled = enabled; }

    public static final class Archive {
        private static volatile android.content.Context context;
        private static volatile long until;
        private static final int LIMIT = 100 * 1024 * 1024;
        private static final AtomicLong missed = new AtomicLong();
        private static final AtomicLong failed = new AtomicLong();
        private static final AtomicLong sampled = new AtomicLong();
        private static final AtomicLong offers = new AtomicLong(), queued = new AtomicLong(), written = new AtomicLong();
        private static final AtomicLong missedTotal = new AtomicLong(), failedTotal = new AtomicLong(), sampledTotal = new AtomicLong();
        private static final AtomicLong unavailable = new AtomicLong(), rotations = new AtomicLong(), evicted = new AtomicLong();
        private static final AtomicLong filtered = new AtomicLong(), clipped = new AtomicLong();
        private static final AtomicLong criticalMissed = new AtomicLong();
        private static volatile long deepStartedWall, deepDeadlineWall;
        private static final java.util.concurrent.ThreadPoolExecutor writer = new java.util.concurrent.ThreadPoolExecutor(
                1, 1, 30, java.util.concurrent.TimeUnit.SECONDS, new java.util.concurrent.ArrayBlockingQueue<Runnable>(128));
        private static final Map<String,Long> ticks = new HashMap<>();
        private static final Map<String,String> states = new HashMap<>();
        private static final java.util.regex.Pattern SAFE = java.util.regex.Pattern.compile(
                "(?:^|\\s)(event|phase|stage|result|reason|state|status|action|source|mode|success|enabled|saved|observed|outcome|count|request|operation|seq|generation|visible|drop_full|drop_rate|drop_busy|failures|latency_ms|duration_ms|width|height|points|lanes|pilot|lcc|nnp|nnpIcon|override|requested_adas|requested|collection"
                + "|provider|attempt|selection|connection|flow|track_epoch|event_seq|http_status|business_status|score|threshold|candidate_count|detail_a|detail_b|detail_c|detail_d"
                + "|gear|raw|property_id|area_id|property_status|read_ms|age_ms|drive_window|drive_eligible|retries|permission|queue_dropped|recovered_drops|legacy_queue_dropped"
                + "|store_budget_dropped|store_queue_rejected|store_worker_failures|api_accepted_before|api_rejected_before|journal_dropped|journal_failed|sink_api|durable"
                + "|system_dropped_records|system_failures|offered|accepted|dispatched|written|drop_error|truncated|started_wall_ms|deadline_wall_ms|remaining_ms|scope|period)=([A-Za-z0-9_.:+-]{1,128})(?=\\s|$)");
        private static final String[] GROUPS = {"完整性", "SR与采集", "红绿灯与读秒", "音乐与歌词", "设置", "异常"};
        private static File active;
        private static long nextTrim;

        public static synchronized long remaining() {
            long left = until - android.os.SystemClock.elapsedRealtime();
            if (until != 0 && left <= 0) {
                until = 0;
                ssLog("diagnostic", "phase=mode_end enabled=false reason=expired started_wall_ms=" + deepStartedWall
                        + " deadline_wall_ms=" + deepDeadlineWall + " remaining_ms=0");
            }
            return Math.max(0, left);
        }
        public static synchronized void deep(boolean enabled) {
            deepStartedWall = enabled ? System.currentTimeMillis() : deepStartedWall;
            deepDeadlineWall = enabled ? deepStartedWall + 1800000 : deepDeadlineWall;
            until = enabled ? android.os.SystemClock.elapsedRealtime() + 1800000 : 0;
            ssLog("diagnostic", "phase=" + (enabled ? "mode_start" : "mode_end") + " enabled=" + enabled
                    + " reason=" + (enabled ? "user_start" : "user_stop") + " started_wall_ms=" + deepStartedWall
                    + " deadline_wall_ms=" + deepDeadlineWall + " remaining_ms=" + (enabled ? 1800000 : 0));
        }

        private static void offer(String module, String tag, String raw, long wall, long mono, int priority, long sequence, long eventSequence) {
            offers.incrementAndGet();
            if (context == null || tag == null || !tag.matches("[a-zA-Z_][a-zA-Z_0-9]{0,63}")) { unavailable.incrementAndGet(); return; }
            boolean detail = remaining() > 0;
            long startedWall = deepStartedWall, deadlineWall = deepDeadlineWall;
            String data = raw;
            try {
                boolean critical = criticalEvent(tag, raw);
                if (!critical && writer.getQueue().remainingCapacity() <= 16) { missed.incrementAndGet(); missedTotal.incrementAndGet(); return; }
                writer.execute(() -> {
                    try {
                        boolean lights = tag.equals("sr_lights");
                        boolean sr = "sr".equals(module) || "nav".equals(module) || tag.equals("nav_collection") || tag.startsWith("lane")
                                || tag.equals("icons") || tag.equals("switch") || tag.equals("naming") || tag.equals("swap");
                        int group = lights ? 2 : "music".equals(module) || tag.equals("neta_control") ? 3 : sr ? 1 : 0;
                        boolean fault = priority >= 5 || data.contains("failed") || data.contains("reject=") || data.contains("saved=false");
                        JSONObject fields = new JSONObject();
                        if (!lights) {
                            java.util.regex.Matcher match = SAFE.matcher(data);
                            while (match.find()) fields.put(match.group(1), match.group(2));
                            if (fields.length() == 0) filtered.incrementAndGet();
                        }
                        String phase = fields.optString("phase");
                        String stateKey = tag + ":" + phase + ":" + fields.optString("source");
                        String state = fields.optString("state") + ":" + fields.optString("status") + ":"
                                + fields.optString("success") + ":" + fields.optString("enabled") + ":" + fields.optString("reason");
                        boolean changed = !state.equals(states.get(stateKey));
                        boolean permission = phase.equals("powertrain_permission");
                        boolean terminal = phase.contains("terminal") || phase.endsWith("_end") || phase.endsWith("_start")
                                || phase.equals("start") || phase.equals("terminal") || tag.equals("switch") || tag.equals("naming");
                        if (!lights && !terminal && !tag.equals("diagnostic") && !changed
                                && (permission || !fault && !data.contains("request="))) {
                            Long last = ticks.get(stateKey);
                            long interval = permission ? (detail ? 2000000000L : 30000000000L) : (detail ? 100000000L : 2000000000L);
                            if (last != null && mono >= last && mono - last < interval) {
                                sampled.incrementAndGet(); sampledTotal.incrementAndGet(); return;
                            }
                        }
                        if (ticks.size() >= 256) { ticks.clear(); states.clear(); }
                        ticks.put(stateKey, mono);
                        states.put(stateKey, state);
                        JSONObject entry = new JSONObject().put("wall_ms", wall).put("mono_ns", mono).put("process_session", SESSION_NS)
                                .put("diagnostic_seq", sequence).put("event_seq", eventSequence).put("schema", 2)
                                .put("version", systemIdentity).put("group", group).put("event", tag).put("deep", detail)
                                .put("input_chars", data.length()).put("deep_started_wall_ms", startedWall).put("deep_deadline_wall_ms", deadlineWall)
                                .put("fault", fault).put("setting", tag.equals("diagnostic") || tag.equals("switch") || lights &&
                                        (data.contains("change=") || data.contains("saved=") || data.contains("collection") || data.contains("open mode=")));
                        if (lights) {
                            boolean cut = data.contains("[truncated_at_enqueue]");
                            if (cut) clipped.incrementAndGet();
                            entry.put("trace", data).put("trace_truncated", cut).put("trace_limit_chars", MAX_RECORD_CHARS);
                        }
                        else entry.put("fields", fields).put("field_policy", "causal_allowlist_v2");
                        entry.put("retention_process", counters());
                        long dropped = missed.get(), errors = failed.get(), skipped = sampled.get();
                        if (dropped + errors + skipped > 0) entry.put("lost", dropped).put("recovered_errors", errors).put("sampled", skipped);
                        append(folder(), entry.toString(), wall);
                        written.incrementAndGet();
                        missed.addAndGet(-dropped); failed.addAndGet(-errors); sampled.addAndGet(-skipped);
                    } catch (Exception failure) { failed.incrementAndGet(); failedTotal.incrementAndGet(); }
                });
                queued.incrementAndGet();
            } catch (java.util.concurrent.RejectedExecutionException busy) {
                missed.incrementAndGet(); missedTotal.incrementAndGet();
                if (criticalEvent(tag, raw)) criticalMissed.incrementAndGet();
            }
        }

        private static JSONObject counters() throws org.json.JSONException {
            return new JSONObject().put("scope", "process_non_atomic_before_write").put("offered", offers.get()).put("queued", queued.get())
                    .put("written", written.get()).put("queue_dropped", missedTotal.get()).put("write_failed", failedTotal.get())
                    .put("sampled", sampledTotal.get()).put("unavailable", unavailable.get()).put("rotations", rotations.get())
                    .put("critical_queue_dropped", criticalMissed.get())
                    .put("files_evicted", evicted.get()).put("fields_empty", filtered.get()).put("trace_truncated", clipped.get());
        }

        private static File folder() throws IOException {
            File dir = new File(context.createDeviceProtectedStorageContext().getFilesDir(), "desktop-diagnostic");
            if (!dir.isDirectory() && !dir.mkdirs() && !dir.isDirectory()) throw new IOException();
            return dir;
        }

        private static File[] records(File dir) throws IOException {
            File[] files = dir.listFiles((parent, name) -> name.startsWith("events-") && name.endsWith(".jsonl"));
            if (files == null) throw new IOException();
            java.util.Arrays.sort(files, java.util.Comparator.comparingLong(File::lastModified).reversed().thenComparing(File::getName));
            return files;
        }

        private static void append(File dir, String row, long now) throws IOException {
            byte[] bytes = (row + "\n").getBytes(StandardCharsets.UTF_8);
            boolean rotate = active == null || !active.exists() || active.length() + bytes.length > LIMIT || now - active.lastModified() > 86400000L;
            if (rotate || now >= nextTrim) {
                if (rotate) {
                    active = File.createTempFile("events-", ".jsonl", dir);
                    rotations.incrementAndGet();
                }
                int keep = 9;
                for (File item : records(dir)) {
                    if (item.equals(active)) continue;
                    if (now - item.lastModified() > 86400000L || keep-- <= 0) {
                        if (!item.delete() && item.exists()) throw new IOException();
                        evicted.incrementAndGet();
                    }
                }
                nextTrim = now + 60000;
            }
            try (FileOutputStream stream = new FileOutputStream(active, true)) { stream.write(bytes); }
        }

        public static void pack(OutputStream destination, int scope, int period, long request) throws Exception {
            long target = ACCEPTED.get();
            long deadline = System.nanoTime() + 3000000000L;
            while (dispatched.get() < target) {
                if (System.nanoTime() >= deadline) throw new IOException("diagnostic queue busy");
                Thread.sleep(10);
            }
            writer.submit(() -> {}).get(3, java.util.concurrent.TimeUnit.SECONDS);
            pack(folder(), destination, scope, period, request, System.currentTimeMillis(), systemIdentity);
        }

        static void pack(File dir, OutputStream destination, int scope, int period, long request, long now, String version) throws Exception {
            long since = now - new long[]{1800000, 7200000, 86400000}[period];
            StringBuilder inventory = new StringBuilder("条目\t记录数\n");
            File[] files = records(dir);
            inventory.append("保留源目录 desktop-diagnostic，发现文件 ").append(files.length)
                    .append("；合计目标最多10文件（含活动文件）、每文件100MiB、总上限1GiB、24小时淘汰，容量可能先淘汰。\n");
            int rejected = 0, total = 0;
            long historyLost = 0, historyFailed = 0, historySampled = 0;
            try (ZipOutputStream zip = new ZipOutputStream(new BufferedOutputStream(destination))) {
                for (int group = 0; group < GROUPS.length; group++) {
                    if (scope != 0 && group > 0 && group < 4 && scope != group) continue;
                    String name = GROUPS[group] + ".jsonl";
                    zip.putNextEntry(new ZipEntry(name));
                    int count = 0;
                    for (int index = files.length - 1; index >= 0; index--) {
                        File file = files[index];
                        if (file.lastModified() < since - 2000) continue;
                        try (BufferedReader reader = new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8))) {
                            String line;
                            while ((line = reader.readLine()) != null) {
                                if (Thread.currentThread().isInterrupted()) throw new InterruptedIOException();
                                JSONObject entry;
                                try { entry = new JSONObject(line); }
                                catch (org.json.JSONException invalid) { if (group == 0) rejected++; continue; }
                                long stamp = entry.optLong("wall_ms", -1);
                                if (stamp < since || stamp > now) continue;
                                int kind = entry.optInt("group", -1);
                                if (scope != 0 && kind != scope && kind != 0) continue;
                                if (group == 4 ? !entry.optBoolean("setting") : group == 5 ? !entry.optBoolean("fault") : kind != group) continue;
                                if (group < 4) {
                                    historyLost += entry.optLong("lost", 0);
                                    historyFailed += entry.optLong("recovered_errors", 0);
                                    historySampled += entry.optLong("sampled", 0);
                                }
                                zip.write((line + "\n").getBytes(StandardCharsets.UTF_8));
                                count++;
                            }
                        }
                    }
                    inventory.append(name).append('\t').append(count).append('\n');
                    if (group < 4) total += count;
                }
                if (scope == 0 || scope == 1) {
                    zip.putNextEntry(new ZipEntry("DRIVE.jsonl"));
                    int[] rows = com.hozonauto.multiwindow.collection.NavLogStore.exportDrive(context, zip, period == 2 ? 0 : since, now);
                    inventory.append("DRIVE.jsonl\t").append(rows[0] + rows[1]).append(" 环境帧 ").append(rows[0])
                            .append(" 产点回调 ").append(rows[1]).append(" 跳过损坏行 ").append(rows[2]).append('\n');
                    inventory.append("DRIVE请求 ").append(request).append(' ')
                            .append(com.hozonauto.multiwindow.collection.NavLogStore.exportHealth()).append('\n');
                    total += rows[0] + rows[1];
                    rejected += rows[2];
                    ssLog("nav_collection", "request=" + request + " phase=drive_export count=" + (rows[0] + rows[1]) + " failures=" + rows[2]);
                }
                zip.putNextEntry(new ZipEntry("版本.txt"));
                zip.write(version.getBytes(StandardCharsets.UTF_8));
                zip.putNextEntry(new ZipEntry("清单.txt"));
                zip.write((inventory + "版本.txt\n诊断摘要.txt\n清单.txt\n").getBytes(StandardCharsets.UTF_8));
                zip.putNextEntry(new ZipEntry("诊断摘要.txt"));
                zip.write(("L EP32  导出请求 " + request + "\n" + version + "\n范围 " + (scope == 0 ? "全部功能" : GROUPS[scope])
                        + "  时间(ms) " + since + " 至 " + now + "\n记录 " + total + " 条，损坏行 " + rejected
                        + "，待报告丢弃 " + missed + "，写入失败 " + failed + "\n" + inventory
                        + "所选保留记录中的历史汇总：队列丢弃 " + historyLost + "，写失败 " + historyFailed + "，采样抑制 " + historySampled
                        + "\n导出时未汇总余量：采样 " + sampled + "。余量为0不代表历史无丢弃。历史汇总可能跨筛选边界，已轮转/未产生/未进入记录器的事件不可恢复。"
                        + "\n本进程累计快照（非原子、全部功能）：" + counters()
                        + "\n上游入队累计：busy=" + DROP_BUSY + " full=" + DROP_FULL + " rate=" + DROP_RATE + " error=" + DROP_ERROR
                        + " truncated=" + TRUNCATED + "；logcat累计拒绝=" + SYSTEM_DROPPED + " 写失败=" + SYSTEM_FAILURES
                        + " 关键入队拒绝=" + CRITICAL_REJECTED + "（关键事件预留64条/秒、16队列槽和128KiB；仍可能因锁竞争、预算或队列满拒绝，不保证无损）"
                        + "\n当前模式 " + (remaining() > 0 ? "深度" : "普通") + "，深度剩余ms " + remaining()
                        + "，最近深度开始/截止wall_ms " + deepStartedWall + "/" + deepDeadlineWall
                        + "\n普通持续保留关键生命周期、终态、失败和状态变化；深度30分钟增加细节频率，可提前停止，进程重启恢复普通。两模式均有采样、队列和容量边界，不改变环境采集。"
                        + "\n本地单文件100MiB、目标最多10文件（含活动文件）、总上限1GiB、24小时筛选；logcat供实时关联，本地JSONL用diagnostic_seq关联logcat seq。"
                        + "\n零条表示当前范围无保留记录。设置与异常是分类记录的子集。draw 表示控件绘制，实际屏幕效果需现场确认。")
                        .getBytes(StandardCharsets.UTF_8));
            }
        }
    }

    public static long ssPerfCallback() {
        if (!perfEnabled) return 0;
        CALLBACKS.incrementAndGet();
        return android.os.SystemClock.elapsedRealtimeNanos();
    }

    public static void ssPerfCallbackEnd(long callbackNs) {
        if (callbackNs != 0) perfRecord(6, callbackNs, android.os.SystemClock.elapsedRealtimeNanos(), callbackNs);
    }

    /** Returns this invocation's stack depth; zero owns no context. Four timed levels per thread. */
    public static long ssPerfWorker(long callbackNs, long preparedNs) {
        try {
            long[] current = PERF_WORKER.get();
            if ((!perfEnabled || callbackNs == 0) && (current == null || current[0] == 0)) return 0;
            if (current == null) { current = new long[17]; PERF_WORKER.set(current); }
            long depth = current[0] + 1;
            if (depth > 4) {
                current[0] = depth; PERF_ERRORS.incrementAndGet(); return depth;
            }
            long now = android.os.SystemClock.elapsedRealtimeNanos();
            int base = 1 + ((int)depth - 1) * 4;
            current[base] = perfEnabled ? callbackNs : 0;
            current[base + 1] = now; current[base + 2] = 0;
            current[0] = depth;
            if (current[base] != 0) {
                WORKERS.incrementAndGet();
                perfRecord(1, callbackNs, preparedNs, callbackNs);
                perfRecord(2, preparedNs, now, callbackNs);
            }
            return depth;
        } catch (Throwable failure) { PERF_ERRORS.incrementAndGet(); }
        return 0;
    }

    public static void ssPerfWorkerEnd(long owner, boolean returned) {
        try {
            long[] current = PERF_WORKER.get();
            if (owner == 0) return;
            if (current == null || current[0] != owner) { PERF_ERRORS.incrementAndGet(); return; }
            if (owner <= 4) {
                int base = 1 + ((int)owner - 1) * 4;
                if (current[base] != 0) {
                    if (returned) WORKER_RETURNS.incrementAndGet();
                    perfRecord(3, current[base + 1], android.os.SystemClock.elapsedRealtimeNanos(), current[base]);
                }
                current[base] = 0; current[base + 2] = 0;
            }
            // Restore the caller's frame, including after exceptions or an unmeasured nested call.
            current[0] = owner - 1;
        } catch (Throwable failure) { PERF_ERRORS.incrementAndGet(); }
    }

    public static void ssPerfBridgeBegin() {
        if (!perfEnabled) return;
        try {
            long[] current = PERF_WORKER.get();
            if (current == null || current[0] == 0 || current[0] > 4) return;
            int base = 1 + ((int)current[0] - 1) * 4;
            if (current[base] != 0) current[base + 2] = android.os.SystemClock.elapsedRealtimeNanos();
        } catch (Throwable failure) { PERF_ERRORS.incrementAndGet(); }
    }

    public static void ssPerfBridgeEnd() {
        try {
            long[] current = PERF_WORKER.get();
            if (current == null || current[0] == 0 || current[0] > 4) return;
            int base = 1 + ((int)current[0] - 1) * 4;
            if (current[base] == 0 || current[base + 2] == 0) return;
            long now = android.os.SystemClock.elapsedRealtimeNanos();
            perfRecord(4, current[base + 2], now, current[base]);
            perfRecord(5, current[base], now, current[base]);
            current[base + 2] = 0;
        } catch (Throwable failure) { PERF_ERRORS.incrementAndGet(); }
    }

    private static void perfState(String source) {
        if (!perfEnabled) return;
        try {
            int index;
            if ("DrivingStatusHelper.updateNnpState.raw".equals(source)) index = 0;
            else if ("DrivingStatusHelper.updatePilotState.raw".equals(source)) index = 1;
            else if ("DrivingStatusHelper.updateNnpState.normalized".equals(source)) index = 2;
            else if ("DrivingStatusHelper.updatePilotState.normalized".equals(source)) index = 3;
            else return;
            long[] current = PERF_STATE.get();
            if (current == null) { current = new long[4]; PERF_STATE.set(current); }
            long now = android.os.SystemClock.elapsedRealtimeNanos();
            current[index] = now;
            if (index >= 2 && current[index - 2] != 0)
                perfRecord(7 + index - 2, current[index - 2], now, current[index - 2]);
        } catch (Throwable failure) { PERF_ERRORS.incrementAndGet(); }
    }

    /** 0=NNP, 1=pilot. Notification return is not a pixel or Unity acknowledgment. */
    public static void ssPerfStateNotify(int channel) {
        try {
            if (!perfEnabled || channel < 0 || channel > 1) return;
            long[] current = PERF_STATE.get();
            if (current != null && current[channel + 2] != 0) {
                perfRecord(9 + channel, current[channel + 2], android.os.SystemClock.elapsedRealtimeNanos(), current[channel]);
                current[channel] = 0; current[channel + 2] = 0;
            }
        } catch (Throwable failure) { PERF_ERRORS.incrementAndGet(); }
    }

    private static void perfRecord(int metric, long start, long end, long token) {
        if (!perfEnabled || start <= 0 || end < start) return;
        try {
            long duration = end - start;
            int base = metric * 9;
            PERF.incrementAndGet(base); PERF.addAndGet(base + 1, duration);
            for (int attempt = 0; attempt < 4; attempt++) {
                long previous = PERF.get(base + 2);
                if (previous >= duration || PERF.compareAndSet(base + 2, previous, duration)) break;
                if (attempt == 3) PERF_ERRORS.incrementAndGet();
            }
            int bucket = duration <= 100000L ? 3 : duration <= 1000000L ? 4 : duration <= 5000000L ? 5
                    : duration <= 20000000L ? 6 : duration <= 100000000L ? 7 : 8;
            PERF.incrementAndGet(base + bucket);
            if (duration < 20000000L) return;
            if (!SLOW_LOCK.tryLock()) { SLOW_DROPPED.incrementAndGet(); return; }
            try {
                if (slowSize == SLOW.length) { SLOW_DROPPED.incrementAndGet(); return; }
                long[] event = SLOW[(slowHead + slowSize++) % SLOW.length];
                event[0] = metric; event[1] = token; event[2] = start; event[3] = end;
                event[4] = android.os.Process.myTid();
            } finally { SLOW_LOCK.unlock(); }
        } catch (Throwable failure) { PERF_ERRORS.incrementAndGet(); }
    }

    /** Best-effort enqueue: no blocking offer, caller-run fallback, file access or encoding. */
    public static void ssLog(String tag, String msg) {
        long started = android.os.SystemClock.elapsedRealtimeNanos();
        long ordinal = OFFERS.incrementAndGet();
        boolean critical = criticalEvent(tag, msg);
        try {
            if (!writerReady) { DROP_ERROR.incrementAndGet(); if (critical) CRITICAL_REJECTED.incrementAndGet(); return; }
            if (!QUEUE_LOCK.tryLock()) { DROP_BUSY.incrementAndGet(); if (critical) CRITICAL_REJECTED.incrementAndGet(); return; }
            try {
                long now = android.os.SystemClock.elapsedRealtimeNanos();
                if (now - rateWindow >= 1000000000L) { rateWindow = now; rateCount = 0; criticalRateCount = 0; }
                if (critical ? criticalRateCount >= 64 : rateCount >= MAX_RECORDS_PER_SECOND - 64) {
                    DROP_RATE.incrementAndGet(); if (critical) CRITICAL_REJECTED.incrementAndGet(); return;
                }
                String safeTag = tag == null ? "unknown" : tag;
                String safeMsg = msg == null ? "unknown" : msg;
                boolean cut = safeTag.length() > 128 || safeMsg.length() > MAX_RECORD_CHARS;
                safeTag = safeTag.substring(0, Math.min(128, safeTag.length()));
                safeMsg = safeMsg.substring(0, Math.min(MAX_RECORD_CHARS - (cut ? 23 : 0), safeMsg.length()));
                if (cut) { safeMsg += " [truncated_at_enqueue]"; TRUNCATED.incrementAndGet(); }
                int charge = 2 * (safeTag.length() + safeMsg.length()) + 128;
                if (queueSize >= QUEUE_CAPACITY - (critical ? 0 : 16) || charge > QUEUE_MEMORY_BYTES - queueBytes - (critical ? 0 : 131072)) {
                    DROP_FULL.incrementAndGet(); if (critical) CRITICAL_REJECTED.incrementAndGet(); return;
                }
                int index = (queueHead + queueSize) % QUEUE_CAPACITY;
                QUEUE_TAGS[index] = safeTag; QUEUE_MESSAGES[index] = safeMsg;
                long[] meta = QUEUE_META[index];
                meta[0] = System.currentTimeMillis(); meta[1] = started; meta[2] = ordinal;
                meta[3] = android.os.Process.myTid(); meta[4] = Thread.currentThread().getId(); meta[5] = charge;
                queueSize++; queueBytes += charge; if (critical) criticalRateCount++; else rateCount++; ACCEPTED.incrementAndGet();
            } finally { QUEUE_LOCK.unlock(); }
            java.util.concurrent.locks.LockSupport.unpark(LOG_WRITER);
        } catch (Throwable failure) { DROP_ERROR.incrementAndGet(); }
        finally { perfRecord(0, started, android.os.SystemClock.elapsedRealtimeNanos(), ordinal); }
    }

    private static boolean criticalEvent(String tag, String message) {
        if (tag == null || message == null) return false;
        return tag.equals("diagnostic") || tag.equals("diagnostic_export") || tag.equals("switch") || tag.equals("naming")
                || message.contains("phase=gear_") || message.contains("terminal") || message.contains("result=failed")
                || message.contains("phase=start ") || message.contains("phase=cancel");
    }

    private static void writerLoop() {
        long nextHealth = 0;
        while (true) {
            readSystemIdentity();
            String tag = null, message = null;
            long wall = 0, mono = 0, ordinal = 0, tid = 0, javaId = 0;
            QUEUE_LOCK.lock();
            try {
                if (queueSize != 0) {
                    int index = queueHead;
                    tag = QUEUE_TAGS[index]; message = QUEUE_MESSAGES[index];
                    long[] meta = QUEUE_META[index];
                    wall = meta[0]; mono = meta[1]; ordinal = meta[2]; tid = meta[3]; javaId = meta[4];
                    queueBytes -= (int)meta[5]; queueSize--; queueHead = (queueHead + 1) % QUEUE_CAPACITY;
                    QUEUE_TAGS[index] = null; QUEUE_MESSAGES[index] = null;
                }
            } finally { QUEUE_LOCK.unlock(); }
            long now = android.os.SystemClock.elapsedRealtimeNanos();
            if (tag != null) {
                perfRecord(11, mono, now, ordinal);
                try { ssWrite(tag, message, wall, mono, ordinal, tid, javaId); }
                finally { dispatched.incrementAndGet(); }
            }
            if (now >= nextHealth) {
                nextHealth = now + 5000000000L;
                writeHealth();
            }
            long resourceNow = android.os.SystemClock.elapsedRealtimeNanos();
            if (resourceNow >= resourceNextNs) {
                resourceNextNs = resourceNow + RESOURCE_INTERVAL_NS;
                try { writeResourceHealth(); }
                catch (Throwable failure) { resourceUnexpectedFailures++; logFailure("resource_sample", failure); }
                finally { resourceNextNs = android.os.SystemClock.elapsedRealtimeNanos() + RESOURCE_INTERVAL_NS; }
            }
            if (tag == null) {
                java.util.concurrent.locks.LockSupport.parkNanos(100000000L);
                Thread.interrupted();
            }
        }
    }

    private static void writeHealth() {
        StringBuilder out = new StringBuilder(4096);
        out.append("schema=rt_perf_v1 revision=V2.0.30 sink=logcat file_io=false old_io_metrics_applicable=false pid=").append(PID).append(" session_ns=").append(SESSION_NS)
                .append(" writer_kernel_tid=").append(android.os.Process.myTid())
                .append(" writer_java_thread_id=").append(Thread.currentThread().getId())
                .append(" fine_enabled=").append(perfEnabled).append(" now_mono_ns=").append(android.os.SystemClock.elapsedRealtimeNanos())
                .append(" offers=").append(OFFERS.get()).append(" accepted=").append(ACCEPTED.get())
                .append(" written=").append(writtenRecords).append(" writer_attempts=").append(writerAttempts)
                .append(" drop_busy=").append(DROP_BUSY.get()).append(" drop_full=").append(DROP_FULL.get())
                .append(" drop_rate=").append(DROP_RATE.get()).append(" drop_error=").append(DROP_ERROR.get())
                .append(" truncated=").append(TRUNCATED.get()).append(" failures=").append(sLogFailures)
                .append(" file_lock_contentions=not_applicable")
                .append(" system_dropped_records=").append(SYSTEM_DROPPED.get())
                .append(" system_failures=").append(SYSTEM_FAILURES.get())
                .append(" callbacks=").append(CALLBACKS.get()).append(" workers=").append(WORKERS.get())
                .append(" worker_returns=").append(WORKER_RETURNS.get()).append(" metric_errors=").append(PERF_ERRORS.get())
                .append(" slow_dropped=").append(SLOW_DROPPED.get());
        QUEUE_LOCK.lock();
        try {
            out.append(" queue_records=").append(queueSize).append(" queue_charge_bytes=").append(queueBytes)
                    .append(" oldest_age_ns=").append(queueSize == 0 ? 0 : android.os.SystemClock.elapsedRealtimeNanos() - QUEUE_META[queueHead][1]);
        } finally { QUEUE_LOCK.unlock(); }
        // Atomics are sampled individually: summaries are cumulative, not an atomic cross-metric snapshot.
        out.append(" snapshot_atomic=false unit=ns hist=count,sum,max,b0_100us,b100us_1ms,b1_5ms,b5_20ms,b20_100ms,gt100ms");
        for (int metric = 0; metric < PERF_NAMES.length; metric++) {
            out.append(' ').append(PERF_NAMES[metric]).append('=');
            for (int column = 0; column < 9; column++) {
                if (column != 0) out.append(',');
                out.append(PERF.get(metric * 9 + column));
            }
        }
        // Drain at most eight numeric examples per summary, outside the producer queue.
        SLOW_LOCK.lock();
        try {
            for (int n = 0; n < 8 && slowSize > 0; n++) {
                long[] event = SLOW[slowHead];
                out.append(" slow=");
                for (int i = 0; i < 5; i++) { if (i != 0) out.append(','); out.append(event[i]); }
                slowHead = (slowHead + 1) % SLOW.length; slowSize--;
            }
        } finally { SLOW_LOCK.unlock(); }
        out.append(" prepared_boundary=wrapper_creation worker_boundary=wrapper_finally bridge_return_is_ack=false rendered=unknown");
        long now = android.os.SystemClock.elapsedRealtimeNanos();
        ssWrite("perf_health", out.toString(), System.currentTimeMillis(), now, 0,
                android.os.Process.myTid(), Thread.currentThread().getId());
    }

    // Numeric whitelist only. Missing, non-decimal and overflowing counters are unknown (-1).
    private static long resourceNumber(String value) {
        if (value == null || value.length() == 0 || value.length() > 19) return -1;
        long result = 0;
        for (int i = 0; i < value.length(); i++) {
            int digit = value.charAt(i) - '0';
            if (digit < 0 || digit > 9 || result > (Long.MAX_VALUE - digit) / 10) return -1;
            result = result * 10 + digit;
        }
        return result;
    }

    /** At most 16 KiB / 128 lines from self status, no cmdline or raw proc content in logs. */
    private static int resourceReadStatus() throws java.io.IOException {
        java.util.Arrays.fill(RESOURCE_STATUS, -1);
        int length = 0;
        try (java.io.FileInputStream in = new java.io.FileInputStream("/proc/self/status")) {
            while (length < RESOURCE_STATUS_BUFFER.length) {
                int read = in.read(RESOURCE_STATUS_BUFFER, length, RESOURCE_STATUS_BUFFER.length - length);
                if (read < 0) break;
                if (read == 0) throw new java.io.IOException("proc_zero_read");
                length += read;
            }
        }
        if (length == RESOURCE_STATUS_BUFFER.length) throw new java.io.IOException("proc_size_limit");
        int start = 0, lines = 0;
        while (start < length) {
            if (++lines > 128) throw new java.io.IOException("proc_line_limit");
            int end = start;
            while (end < length && RESOURCE_STATUS_BUFFER[end] != '\n') end++;
            for (int keyIndex = 0; keyIndex < RESOURCE_STATUS_KEYS.length; keyIndex++) {
                String key = RESOURCE_STATUS_KEYS[keyIndex];
                if (end - start <= key.length()) continue;
                int pos = 0;
                while (pos < key.length() && RESOURCE_STATUS_BUFFER[start + pos] == key.charAt(pos)) pos++;
                if (pos != key.length()) continue;
                pos += start;
                while (pos < end && (RESOURCE_STATUS_BUFFER[pos] == ' ' || RESOURCE_STATUS_BUFFER[pos] == '\t')) pos++;
                long value = 0;
                int digits = 0;
                while (pos < end && RESOURCE_STATUS_BUFFER[pos] >= '0' && RESOURCE_STATUS_BUFFER[pos] <= '9') {
                    int digit = RESOURCE_STATUS_BUFFER[pos++] - '0';
                    if (value > (Long.MAX_VALUE - digit) / 10) throw new java.io.IOException("proc_number_overflow");
                    value = value * 10 + digit; digits++;
                }
                while (pos < end && (RESOURCE_STATUS_BUFFER[pos] == ' ' || RESOURCE_STATUS_BUFFER[pos] == '\t')) pos++;
                boolean unitOk = keyIndex == 6 ? pos == end :
                        pos + 2 == end && RESOURCE_STATUS_BUFFER[pos] == 'k' && RESOURCE_STATUS_BUFFER[pos + 1] == 'B';
                if (digits != 0 && unitOk) RESOURCE_STATUS[keyIndex] = value;
                break;
            }
            start = end + 1;
        }
        return length;
    }

    /** The only caller is RoadLogWriter. Never forces GC or acquires RoadTestLog.class. */
    private static void writeResourceHealth() {
        long started = android.os.SystemClock.elapsedRealtimeNanos();
        long threadCpuStarted = android.os.Debug.threadCpuTimeNanos();
        long wallMs = System.currentTimeMillis();
        long elapsedMs = android.os.SystemClock.elapsedRealtime();
        long uptimeMs = android.os.SystemClock.uptimeMillis();
        long cpuMs = -1, cpuDelta = -1, uptimeDelta = -1, elapsedDelta = -1, cpuPermille = -1;
        try { cpuMs = android.os.Process.getElapsedCpuTime(); if (cpuMs < 0) RESOURCE_ERRORS[0]++; }
        catch (Throwable failure) { RESOURCE_ERRORS[0]++; }
        if (cpuMs >= 0 && resourcePreviousCpuMs >= 0 && cpuMs >= resourcePreviousCpuMs
                && uptimeMs > resourcePreviousUptimeMs && elapsedMs >= resourcePreviousElapsedMs) {
            cpuDelta = cpuMs - resourcePreviousCpuMs;
            uptimeDelta = uptimeMs - resourcePreviousUptimeMs;
            elapsedDelta = elapsedMs - resourcePreviousElapsedMs;
            cpuPermille = (long)((double)cpuDelta * 1000.0 / uptimeDelta);
        }
        resourcePreviousCpuMs = cpuMs; resourcePreviousUptimeMs = uptimeMs; resourcePreviousElapsedMs = elapsedMs;
        long javaUsed = -1, javaCommitted = -1, javaFree = -1, javaMax = -1;
        try {
            Runtime runtime = Runtime.getRuntime();
            javaCommitted = runtime.totalMemory(); javaFree = runtime.freeMemory(); javaMax = runtime.maxMemory();
            javaUsed = javaCommitted - javaFree;
        } catch (Throwable failure) { RESOURCE_ERRORS[1]++; }
        long nativeUsed = -1, nativeSize = -1, nativeFree = -1;
        try {
            nativeUsed = android.os.Debug.getNativeHeapAllocatedSize();
            nativeSize = android.os.Debug.getNativeHeapSize(); nativeFree = android.os.Debug.getNativeHeapFreeSize();
        } catch (Throwable failure) { RESOURCE_ERRORS[2]++; }
        int procBytes = -1;
        boolean procOk = false;
        try { procBytes = resourceReadStatus(); procOk = true; }
        catch (Throwable failure) { java.util.Arrays.fill(RESOURCE_STATUS, -1); RESOURCE_ERRORS[3]++; }
        long[] gc = new long[RESOURCE_GC_KEYS.length];
        java.util.Arrays.fill(gc, -1);
        boolean gcOk = false;
        try {
            Map<String, String> stats = android.os.Debug.getRuntimeStats();
            if (stats != null) {
                gcOk = true;
                for (int i = 0; i < gc.length; i++) {
                    gc[i] = resourceNumber(stats.get(RESOURCE_GC_KEYS[i]));
                    if (gc[i] < 0) gcOk = false;
                }
            }
            if (!gcOk) RESOURCE_ERRORS[4]++;
        } catch (Throwable failure) { RESOURCE_ERRORS[4]++; }
        boolean pssAttempted = started >= resourcePssNextNs;
        if (pssAttempted) {
            long pssStarted = android.os.SystemClock.elapsedRealtimeNanos();
            resourcePssAttemptNs = pssStarted; resourcePssLastOk = false;
            try {
                android.os.Debug.MemoryInfo info = new android.os.Debug.MemoryInfo();
                android.os.Debug.getMemoryInfo(info);
                // Commit cache only after the whole attempt returns. Unknown keys remain -1.
                long[] fresh = new long[RESOURCE_PSS.length];
                fresh[0] = info.getTotalPss(); fresh[1] = info.getTotalPrivateDirty();
                fresh[2] = info.getTotalPrivateClean();
                if (fresh[0] <= 0) throw new java.io.IOException("pss_empty");
                for (int i = 0; i < RESOURCE_PSS_KEYS.length; i++)
                    fresh[i + 3] = resourceNumber(info.getMemoryStat(RESOURCE_PSS_KEYS[i]));
                System.arraycopy(fresh, 0, RESOURCE_PSS, 0, fresh.length);
                resourcePssSuccessNs = android.os.SystemClock.elapsedRealtimeNanos();
                resourcePssLastOk = true;
            } catch (Throwable failure) { RESOURCE_ERRORS[5]++; }
            long ended = android.os.SystemClock.elapsedRealtimeNanos();
            resourcePssDurationNs = ended - pssStarted;
            resourcePssIntervalNs = !resourcePssLastOk || resourcePssDurationNs > 100000000L
                    ? PSS_BACKOFF_NS : PSS_INTERVAL_NS;
            resourcePssNextNs = ended + resourcePssIntervalNs;
        }
        long observed = android.os.SystemClock.elapsedRealtimeNanos();
        StringBuilder out = new StringBuilder(3072);
        out.append("schema=rt_resource_v1 scope=process revision=resource-candidate-20261121 sink=logcat file_io=false old_io_metrics_applicable=false pid=").append(PID)
                .append(" session_ns=").append(SESSION_NS).append(" seq=").append(++resourceSequence)
                .append(" sample_wall_ms=").append(wallMs).append(" sample_mono_ns=").append(started)
                .append(" elapsed_ms=").append(elapsedMs).append(" uptime_ms=").append(uptimeMs)
                .append(" cpu_total_ms=").append(cpuMs).append(" cpu_delta_ms=").append(cpuDelta)
                .append(" window_uptime_ms=").append(uptimeDelta).append(" window_elapsed_ms=").append(elapsedDelta)
                .append(" window_suspend_ms=").append(elapsedDelta < 0 ? -1 : Math.max(0, elapsedDelta - uptimeDelta))
                .append(" cpu_one_core_permille=").append(cpuPermille)
                .append(" java_used_bytes=").append(javaUsed).append(" java_committed_bytes=").append(javaCommitted)
                .append(" java_free_bytes=").append(javaFree).append(" java_max_bytes=").append(javaMax)
                .append(" native_allocated_bytes=").append(nativeUsed).append(" native_heap_bytes=").append(nativeSize)
                .append(" native_free_bytes=").append(nativeFree).append(" proc_ok=").append(procOk)
                .append(" proc_read_bytes=").append(procBytes).append(" gc_ok=").append(gcOk);
        for (int i = 0; i < RESOURCE_STATUS.length; i++) out.append(' ').append(RESOURCE_STATUS_NAMES[i]).append('=').append(RESOURCE_STATUS[i]);
        for (int i = 0; i < gc.length; i++) out.append(' ').append(RESOURCE_GC_NAMES[i]).append('=').append(gc[i]);
        boolean pssValid = resourcePssSuccessNs != 0;
        out.append(" pss_attempted=").append(pssAttempted).append(" pss_last_attempt_ok=").append(resourcePssLastOk)
                .append(" pss_valid=").append(pssValid).append(" pss_sample_mono_ns=").append(pssValid ? resourcePssSuccessNs : -1)
                .append(" pss_age_ns=").append(pssValid ? observed - resourcePssSuccessNs : -1)
                .append(" pss_last_attempt_mono_ns=").append(resourcePssAttemptNs == 0 ? -1 : resourcePssAttemptNs)
                .append(" pss_last_duration_ns=").append(resourcePssDurationNs).append(" pss_interval_ns=").append(resourcePssIntervalNs);
        for (int i = 0; i < RESOURCE_PSS.length; i++) out.append(' ').append(RESOURCE_PSS_NAMES[i]).append('=').append(pssValid ? RESOURCE_PSS[i] : -1);
        out.append(" process_append_bytes=not_applicable managed_files=not_applicable managed_bytes=not_applicable"
                + " managed_limit_files=not_applicable managed_volume_limit_bytes=not_applicable"
                + " managed_observed_mono_ns=not_applicable managed_age_ns=not_applicable rotations=not_applicable"
                + " errors_cpu_java_native_proc_gc_pss=");
        for (int i = 0; i < RESOURCE_ERRORS.length; i++) { if (i != 0) out.append(','); out.append(RESOURCE_ERRORS[i]); }
        long collectionNs = android.os.SystemClock.elapsedRealtimeNanos() - started;
        long threadCpuEnded = android.os.Debug.threadCpuTimeNanos();
        long collectionCpuNs = threadCpuStarted < 0 || threadCpuEnded < threadCpuStarted ? -1 : threadCpuEnded - threadCpuStarted;
        out.append(" unexpected_failures=").append(resourceUnexpectedFailures).append(" collect_wall_ns=").append(collectionNs)
                .append(" collect_thread_cpu_ns=").append(collectionCpuNs)
                .append(" collect_excludes=encode_write snapshot_atomic=false graphics_scope=self_visible graphics_complete=unknown");
        long now = android.os.SystemClock.elapsedRealtimeNanos();
        ssWrite("resource_health", out.toString(), wallMs, now, 0, android.os.Process.myTid(), Thread.currentThread().getId());
    }

    private static final class StateObservation {
        StateObservation() { }
        Integer value;
        String source = "unknown";
        long observedAtMs;
        long loggedAtNs;

        String snapshot(String name, boolean includeTime) {
            return " " + name + "=" + (value == null ? "unknown" : value)
                    + " " + name + "_source=" + source
                    + (includeTime ? " " + name + "_observed_at_ms="
                            + (value == null ? "unknown" : observedAtMs) : "");
        }
    }

    public static synchronized boolean ssTick(String domain) {
        long now = System.nanoTime();
        Long last = sTicks.get(domain);
        if (last != null && now - last.longValue() < 1000000000L) return false;
        sTicks.put(domain, Long.valueOf(now));
        return true;
    }

    public static synchronized void ssState(String source, int value) {
        perfState(source);
        try {
            StateObservation observation;
            String channel;
            if ("DrivingStatusHelper.updatePilotState.raw".equals(source)) {
                observation = sPilotRaw; channel = "pilot_raw";
            } else if ("DrivingStatusHelper.updatePilotState.normalized".equals(source)) {
                observation = sPilotNormalized; channel = "pilot_normalized";
            } else if ("DrivingStatusHelper.updateNnpState.raw".equals(source)) {
                observation = sNnpRaw; channel = "nnp_raw";
            } else if ("DrivingStatusHelper.updateNnpState.normalized".equals(source)) {
                observation = sNnpNormalized; channel = "nnp_normalized";
            } else {
                return;
            }
            long now = System.nanoTime();
            boolean changed = observation.value == null || observation.value.intValue() != value
                    || !source.equals(observation.source);
            observation.value = Integer.valueOf(value);
            observation.source = source;
            observation.observedAtMs = System.currentTimeMillis();
            if (!changed && now - observation.loggedAtNs < 1000000000L) return;
            observation.loggedAtNs = now;
            ssLog("state", "channel=" + channel + " source=" + source + " value=" + value
                    + " observed_at_ms=" + observation.observedAtMs
                    + " result=observation_recorded vehicle_truth=unknown" + snapshot());
        } catch (Throwable t) {
        }
    }

    private static synchronized String snapshot() {
        return snapshot(true);
    }

    private static synchronized String snapshot(boolean includeTime) {
        return " snapshot_source=RoadTestReceiver.static_cache snapshot_atomic=false vehicle_truth=unknown"
                + " state_domain=normalized state_authority=DrivingStatusHelper"
                + " normalized_enum=DrivingStatusHelper_0..4 active=2 paused=3"
                + " pilot=" + RoadTestReceiver.sPilotState + " nnp=" + RoadTestReceiver.sNnpState
                + sPilotRaw.snapshot("pilot_raw", includeTime)
                + sPilotNormalized.snapshot("pilot_normalized", includeTime)
                + sNnpRaw.snapshot("nnp_raw", includeTime)
                + sNnpNormalized.snapshot("nnp_normalized", includeTime)
                + " lcc=" + RoadTestReceiver.sLccBandOn + " nnpIcon=" + RoadTestReceiver.sNnpIconOn
                + " adas=" + RoadTestReceiver.sAdasAlwaysOn + " srlog=" + RoadTestReceiver.sSrFileLogOn
                + " naming=" + RoadTestReceiver.sNamingMode + " swap=" + RoadTestReceiver.sSwapSide;
    }

    // Existing async writer. Counts describe logcat dispatch, never durable storage.
    private static void ssWrite(String tag, String msg, long eventWallMs, long eventMonoNs,
            long ordinal, long kernelTid, long javaThreadId) {
        long started = android.os.SystemClock.elapsedRealtimeNanos();
        writerAttempts++;
        try {
            if (systemWrite(android.util.Log.INFO, systemModule(tag), tag, msg, eventWallMs, eventMonoNs,
                    ordinal, kernelTid, javaThreadId) && ordinal != 0) writtenRecords++;
        } catch (Throwable failure) { logFailure("system_dispatch", failure); }
        finally { perfRecord(12, started, android.os.SystemClock.elapsedRealtimeNanos(), ordinal); }
    }

    private static void logFailure(String reason, Throwable error) {
        sLogFailures++; sLogLastFailure = reason;
        try {
            long now = android.os.SystemClock.elapsedRealtimeNanos();
            if (sLogFallbackAttempted && now - sLogFallbackAtNs < 1000000000L) return;
            sLogFallbackAttempted = true; sLogFallbackAtNs = now;
            ssSystemLog(android.util.Log.WARN, "core", "RoadTestLog",
                    "reason=" + reason + " failures=" + sLogFailures + " sink=logcat", error);
        } catch (Throwable ignored) { }
    }

    static byte[] boundedLine(String ts, String tag, String msg, int budget) {
        String safeTag = tag == null ? "unknown" : tag;
        String safeMsg = msg == null ? "unknown" : msg;
        // Bound the copy before UTF-8 encoding. Do not allocate a second full input.
        boolean cut = safeTag.length() > 128 || safeMsg.length() > budget;
        safeTag = safeTag.substring(0, Math.min(128, safeTag.length()));
        safeMsg = safeMsg.substring(0, Math.min(budget, safeMsg.length()));
        String prefix = ts + " | " + safeTag.replace('\n', ' ').replace('\r', ' ') + " | ";
        String suffix = " [truncated]\n";
        String text = prefix + safeMsg.replace('\n', ' ').replace('\r', ' ');
        byte[] bytes = (text + (cut ? suffix : "\n")).getBytes(StandardCharsets.UTF_8);
        if (bytes.length <= budget) return bytes;
        int available = budget - suffix.getBytes(StandardCharsets.UTF_8).length;
        int end = Math.max(0, available);
        // Do not split an encoded code point.
        while (end > 0 && (bytes[end] & 0xc0) == 0x80) end--;
        byte[] tail = suffix.getBytes(StandardCharsets.UTF_8);
        byte[] result = new byte[end + tail.length];
        System.arraycopy(bytes, 0, result, 0, end);
        System.arraycopy(tail, 0, result, end, tail.length);
        return result;
    }

    public static void ssLogSwitch(String name, boolean v) {
        ssLog("switch", "key=" + name + " requested=" + v + " source=SharedPreferences.Editor.apply result=returned disk_persisted=unknown band_update=next_valid_SR_frame immediate_display=false rendered=unknown" + snapshot());
    }

    public static void ssLogSwitchInt(String name, int v) {
        ssLog("switch", "key=" + name + " requested=" + v + " source=SharedPreferences.Editor.apply result=returned disk_persisted=unknown band_update=next_valid_SR_frame immediate_display=false rendered=unknown" + snapshot());
    }

    public static void ssLogBroadcast(String cmd) {
        ssLog("bc", "cmd=" + (cmd == null ? "unknown" : cmd)
                + " source=RoadTestReceiver.onReceive phase=received result=pending" + snapshot());
    }

    public static void ssLogBroadcastResult(String cmd) {
        boolean known = "swap".equals(cmd) || "adas_off".equals(cmd) || "adas_on".equals(cmd)
                || "lcc_off".equals(cmd) || "lcc_on".equals(cmd) || "srlog_off".equals(cmd)
                || "srlog_on".equals(cmd) || "naming_next".equals(cmd);
        ssLog("bc", "cmd=" + (cmd == null ? "unknown" : cmd)
                + " source=RoadTestReceiver.onReceive phase=return_reached result="
                + (cmd == null ? "ignored_missing_command" : known ? "handler_returned" : "ignored_unknown_command")
                + " effect_applied=unknown rendered=unknown" + snapshot());
    }

    public static void ssLogSwap(boolean side) {
        ssLog("swap", "side=" + side + " source=ssApplySwap action=hozon.intent.action.setBounds level=3 result=sendBroadcast_returned bounds_applied=unknown" + snapshot());
    }

    public static void ssLogNaming(int mode) {
        ssLog("naming", "mode=" + mode + " name=" + RoadTestReceiver.ssModeName(mode)
                + " source=ssNextNamingMode result=ssRefresh_returned rendered=unknown" + snapshot());
    }

    public static void ssLogIcons(boolean on) {
        ssLog("icons", "requested_adas=" + on + " hide7types_requested=" + !on
                + " phase=refresh_returned visible_actual=unknown consumer=unknown" + snapshot());
    }

    /** 状态或输出变化即时记录；时间刷新不算变化，相同状态按单调时钟1Hz采样。 */
    public static synchronized void ssLogGate(String out) {
        if (out == null) {
            return;
        }
        try {
            String observed = out + snapshot(false);
            boolean chg = !observed.equals(sGateLast);
            long now = System.nanoTime();
            if (!chg && now - sGateLoggedAtNs < 1000000000L) return;
            sGateLast = observed;
            sGateLoggedAtNs = now;
            int nnp = RoadTestReceiver.sNnpState;
            int pilot = RoadTestReceiver.sPilotState;
            boolean lcc = RoadTestReceiver.sLccBandOn;
            boolean icon = RoadTestReceiver.sNnpIconOn;
            String rule;
            if (nnp == 2) {
                rule = "r1";
            } else if (pilot == 2 && lcc) {
                rule = "r2";
            } else if (nnp == 3 && icon) {
                rule = "r3";
            } else if (pilot == 3 && lcc && icon) {
                rule = "r4";
            } else {
                rule = "none";
            }
            ssLog("gate", "pilot=" + pilot + " lcc=" + lcc + " nnp=" + nnp + " nnpIcon=" + icon
                    + " -> " + rule + " override=" + out + " phase=pre_send consumer=unknown" + snapshot());
        } catch (Throwable t) {
        }
    }

    /** Volume changes are events; unchanged volume size uses monotonic 1Hz sampling. */
    public static void ssLogSR(String path, long bytes) {
        if (path == null) {
            return;
        }
        try {
            if (!path.equals(sSrLastPath)) {
                sSrLastPath = path;
                ssLog("srfile", "volume path=" + path + " bytes=" + bytes);
                return;
            }
            if (ssTick("srfile")) {
                ssLog("srfile", "path=" + path + " bytes=" + bytes
                        + " gate=" + RoadTestReceiver.sSrFileLogOn);
            }
        } catch (Throwable t) {
        }
    }
}
