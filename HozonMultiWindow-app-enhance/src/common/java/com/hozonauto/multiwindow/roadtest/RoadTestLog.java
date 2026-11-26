package com.hozonauto.multiwindow.roadtest;

import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
import java.nio.channels.FileLock;
import java.util.HashMap;
import java.util.Map;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * F10 统一滚动日志接缝（spec 决策 11 / 工单 10）。
 * 单一公共实现：/storage/emulated/0/Download/zq-log/Mutwindown/ 最多三份新格式卷，单份上限 10,000,000 B。
 * 仅创建时按本地分钟命名，恢复续写最新未满卷；新建前淘汰最旧受管卷。
 * 旧 mutwindown_1/2.log 不纳入轮转、不重命名或删除，其留存额外占用空间。
 * 行格式 = 毫秒时间戳 | 功能域标签 | 消息。消息最多32KiB，超长明确截断。
 * 日志失败不抛给宿主；进程内累计失败/丢弃，以1Hz后备报告并在恢复写入时附带计数。
 * 状态变化即时尝试入队；相同状态按通道1Hz节流。
 * 文件操作仅在RoadLogWriter执行；队列/速率/内存上限导致的诊断丢失单独计数，不阻塞业务。
 */
public class RoadTestLog {
    private static final String DIR = "/storage/emulated/0/Download/zq-log/Mutwindown";
    private static final long MAX_BYTES = 10000000L;
    private static final int MAX_FILES = 3;
    private static final int MAX_CREATE_CONFLICTS = 32;
    private static final String HEADER =
            "# Mutwindown rolling log v1 | rotation=3 files | max_bytes=10000000 | line=timestamp | tag | params | output";

    private static final Map<String, Long> sTicks = new HashMap<String, Long>();
    private static String sGateLast;
    private static long sGateLoggedAtNs;
    private static String sSrLastPath = "";
    private static volatile long sLogFailures;
    private static volatile long sDiagnosticRotations;
    public static long[] ssDiagnosticCounters() {
        return new long[]{sLogFailures, sLogLockContentions, sDiagnosticRotations};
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
    private static long rateWindow;
    private static final java.util.concurrent.atomic.AtomicLong OFFERS = new java.util.concurrent.atomic.AtomicLong();
    private static final java.util.concurrent.atomic.AtomicLong ACCEPTED = new java.util.concurrent.atomic.AtomicLong();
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
    private static long resourceAppendBytes, resourceDiskFiles = -1, resourceDiskBytes = -1, resourceDiskObservedNs;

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
    static {
        try { LOG_WRITER.setDaemon(true); LOG_WRITER.start(); writerReady = true; }
        catch (Throwable failure) { DROP_ERROR.incrementAndGet(); }
    }

    /** Optional fine-grained metrics only; async log transport remains active. No new device command. */
    public static void ssPerfEnabled(boolean enabled) { perfEnabled = enabled; }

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
        try {
            if (!writerReady) { DROP_ERROR.incrementAndGet(); return; }
            if (!QUEUE_LOCK.tryLock()) { DROP_BUSY.incrementAndGet(); return; }
            try {
                long now = android.os.SystemClock.elapsedRealtimeNanos();
                if (now - rateWindow >= 1000000000L) { rateWindow = now; rateCount = 0; }
                if (rateCount >= MAX_RECORDS_PER_SECOND) { DROP_RATE.incrementAndGet(); return; }
                String safeTag = tag == null ? "unknown" : tag;
                String safeMsg = msg == null ? "unknown" : msg;
                boolean cut = safeTag.length() > 128 || safeMsg.length() > MAX_RECORD_CHARS;
                safeTag = safeTag.substring(0, Math.min(128, safeTag.length()));
                safeMsg = safeMsg.substring(0, Math.min(MAX_RECORD_CHARS, safeMsg.length()));
                if (cut) { safeMsg += " [truncated_at_enqueue]"; TRUNCATED.incrementAndGet(); }
                int charge = 2 * (safeTag.length() + safeMsg.length()) + 128;
                if (queueSize == QUEUE_CAPACITY || charge > QUEUE_MEMORY_BYTES - queueBytes) {
                    DROP_FULL.incrementAndGet(); return;
                }
                int index = (queueHead + queueSize) % QUEUE_CAPACITY;
                QUEUE_TAGS[index] = safeTag; QUEUE_MESSAGES[index] = safeMsg;
                long[] meta = QUEUE_META[index];
                meta[0] = System.currentTimeMillis(); meta[1] = started; meta[2] = ordinal;
                meta[3] = android.os.Process.myTid(); meta[4] = Thread.currentThread().getId(); meta[5] = charge;
                queueSize++; queueBytes += charge; rateCount++; ACCEPTED.incrementAndGet();
            } finally { QUEUE_LOCK.unlock(); }
            java.util.concurrent.locks.LockSupport.unpark(LOG_WRITER);
        } catch (Throwable failure) { DROP_ERROR.incrementAndGet(); }
        finally { perfRecord(0, started, android.os.SystemClock.elapsedRealtimeNanos(), ordinal); }
    }

    private static void writerLoop() {
        long nextHealth = 0;
        while (true) {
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
                ssWrite(tag, message, wall, mono, ordinal, tid, javaId);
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
        out.append("schema=rt_perf_v1 revision=V2.0.30 pid=").append(PID).append(" session_ns=").append(SESSION_NS)
                .append(" writer_kernel_tid=").append(android.os.Process.myTid())
                .append(" writer_java_thread_id=").append(Thread.currentThread().getId())
                .append(" fine_enabled=").append(perfEnabled).append(" now_mono_ns=").append(android.os.SystemClock.elapsedRealtimeNanos())
                .append(" offers=").append(OFFERS.get()).append(" accepted=").append(ACCEPTED.get())
                .append(" written=").append(writtenRecords).append(" writer_attempts=").append(writerAttempts)
                .append(" drop_busy=").append(DROP_BUSY.get()).append(" drop_full=").append(DROP_FULL.get())
                .append(" drop_rate=").append(DROP_RATE.get()).append(" drop_error=").append(DROP_ERROR.get())
                .append(" truncated=").append(TRUNCATED.get()).append(" failures=").append(sLogFailures)
                .append(" file_lock_contentions=").append(sLogLockContentions)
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
        out.append("schema=rt_resource_v1 scope=process revision=resource-candidate-20261121 pid=").append(PID)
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
        out.append(" process_append_bytes=").append(resourceAppendBytes).append(" managed_files=").append(resourceDiskFiles)
                .append(" managed_bytes=").append(resourceDiskBytes).append(" managed_limit_files=").append(MAX_FILES)
                .append(" managed_volume_limit_bytes=").append(MAX_BYTES)
                .append(" managed_observed_mono_ns=").append(resourceDiskObservedNs == 0 ? -1 : resourceDiskObservedNs)
                .append(" managed_age_ns=").append(resourceDiskObservedNs == 0 ? -1 : observed - resourceDiskObservedNs)
                .append(" rotations=").append(sDiagnosticRotations).append(" errors_cpu_java_native_proc_gc_pss=");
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

    // Called exclusively by RoadLogWriter. Never acquires RoadTestLog.class.
    private static void ssWrite(String tag, String msg, long eventWallMs, long eventMonoNs,
            long ordinal, long kernelTid, long javaThreadId) {
        long writerStarted = android.os.SystemClock.elapsedRealtimeNanos();
        long stageStarted = writerStarted;
        int metric = 13;
        writerAttempts++;
        String stage = "directory_create";
        try {
            // 仅配置根允许 Android 存储别名；所有操作固定使用解析后的根。
            // 后续路径检查不等于目录句柄锁定，不能消除检查与打开之间的替换竞态。
            File dir = new File(DIR).getCanonicalFile();
            if (!dir.isDirectory() && !dir.mkdirs()) {
                logFailure(stage, null);
                return;
            }
            stage = "lock_path_check";
            File lockPath = new File(dir, ".mutwindown.lock");
            if (!dir.getCanonicalFile().equals(dir)
                    || !lockPath.getCanonicalFile().equals(lockPath.getAbsoluteFile())
                    || !dir.equals(lockPath.getCanonicalFile().getParentFile())) {
                logFailure("lock_path_redirect", null);
                return;
            }
            stage = "lock_open";
            try (RandomAccessFile lockFile = new RandomAccessFile(lockPath, "rw")) {
            perfRecord(metric, stageStarted, android.os.SystemClock.elapsedRealtimeNanos(), ordinal);
            stageStarted = android.os.SystemClock.elapsedRealtimeNanos(); metric = 14;
            stage = "lock_acquire";
            try (FileLock lock = lockFile.getChannel().tryLock()) {
            if (lock == null) {
                logFailure("lock_contention", null);
                return;
            }
            perfRecord(metric, stageStarted, android.os.SystemClock.elapsedRealtimeNanos(), ordinal);
            stageStarted = android.os.SystemClock.elapsedRealtimeNanos(); metric = 15;
            stage = "log_path_check";
            checkPath(dir, lockPath);
            stage = "log_prepare";
            byte[] header = (HEADER + "\n").getBytes(StandardCharsets.UTF_8);
            String ts = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US).format(new Date(eventWallMs));
            int budget = (int)Math.min(32768L, MAX_BYTES - header.length);
            // Existing structured diagnostics have strict parsers. Keep their envelopes unchanged;
            // transport timing and loss are reported separately in perf_health.
            byte[] summary = (sLogFailures != sLogReportedFailures
                    ? " [ssLog_recovered failures=" + sLogFailures
                            + " lock_contentions=" + sLogLockContentions
                            + " last=" + sLogLastFailure + "]" : "").getBytes(StandardCharsets.UTF_8);
            byte[] line = boundedLine(ts, tag, msg, budget - summary.length);
            if (summary.length != 0) {
                // 为摘要预留预算，替换行尾换行，确保截断消息不会丢掉诊断。
                byte[] recovered = new byte[line.length + summary.length];
                System.arraycopy(line, 0, recovered, 0, line.length - 1);
                System.arraycopy(summary, 0, recovered, line.length - 1, summary.length);
                recovered[recovered.length - 1] = '\n';
                line = recovered;
            }
            perfRecord(metric, stageStarted, android.os.SystemClock.elapsedRealtimeNanos(), ordinal);
            stageStarted = android.os.SystemClock.elapsedRealtimeNanos(); metric = 16;
            stage = "log_rotate";
            File[] files = dir.listFiles();
            if (files == null) throw new java.io.IOException("list_failed");
            int count = 0;
            long managedBytes = 0;
            for (File file : files) {
                if (!owned(dir, file)) continue;
                long managedSize = file.length();
                if (managedSize > MAX_BYTES) {
                    deleteManaged(dir, file);
                } else {
                    files[count++] = file;
                    managedBytes += managedSize;
                }
            }
            // 原地手工排序，不引入匿名 Comparator 生成类。
            for (int i = 0; i < count; i++) {
                int oldest = i;
                for (int j = i + 1; j < count; j++) {
                    if (compareVolumes(files[j], files[oldest]) < 0) oldest = j;
                }
                File swap = files[i];
                files[i] = files[oldest];
                files[oldest] = swap;
            }
            int first = 0;
            while (count - first > MAX_FILES) {
                managedBytes -= files[first].length();
                deleteManaged(dir, files[first++]);
            }
            File cur = null;
            boolean createdVolume = false;
            for (int i = count - 1; i >= first; i--) {
                long size = files[i].length();
                if (size + line.length + (size == 0L ? header.length : 0L) <= MAX_BYTES) {
                    cur = files[i];
                    break;
                }
            }
            if (cur == null) {
                // 淘汰必须成功后才能创建，旧固定文件永远不属于 owned 白名单。
                while (count - first >= MAX_FILES) {
                    managedBytes -= files[first].length();
                    deleteManaged(dir, files[first++]);
                }
                int conflicts = 0;
                while (true) {
                    String createdAt = new SimpleDateFormat("yyyyMMdd-HHmm", Locale.US).format(new Date());
                    String suffix = conflicts == 0 ? "" : "-" + String.format(Locale.US, "%02d", conflicts);
                    cur = new File(dir, "mutwindown-" + createdAt + suffix + ".log");
                    checkPath(dir, cur);
                    if (cur.createNewFile()) { sDiagnosticRotations++; createdVolume = true; break; }
                    if (++conflicts >= MAX_CREATE_CONFLICTS)
                        throw new java.io.IOException("create_conflict_limit conflicts=" + conflicts);
                }
            }
            perfRecord(metric, stageStarted, android.os.SystemClock.elapsedRealtimeNanos(), ordinal);
            stageStarted = android.os.SystemClock.elapsedRealtimeNanos(); metric = 17;
            stage = "log_write";
            checkPath(dir, cur);
            if (!owned(dir, cur)) throw new java.io.IOException("unmanaged_append_rejected");
            boolean empty = cur.length() == 0L;
            try (FileOutputStream w = new FileOutputStream(cur, true)) {
                if (empty) w.write(header);
                w.write(line);
            }
            long appendedBytes = line.length + (empty ? header.length : 0);
            resourceAppendBytes += appendedBytes;
            resourceDiskFiles = count - first + (createdVolume ? 1 : 0);
            resourceDiskBytes = managedBytes + appendedBytes;
            resourceDiskObservedNs = android.os.SystemClock.elapsedRealtimeNanos();
            perfRecord(metric, stageStarted, android.os.SystemClock.elapsedRealtimeNanos(), ordinal);
            stageStarted = android.os.SystemClock.elapsedRealtimeNanos(); metric = 18;
            stage = "lock_release";
            }
            stage = "lock_close";
            }
            if (ordinal != 0) writtenRecords++;
            sLogReportedFailures = sLogFailures;
        } catch (Throwable t) {
            logFailure(t instanceof java.nio.channels.OverlappingFileLockException
                    ? "lock_contention" : stage, t);
        } finally {
            long completed = android.os.SystemClock.elapsedRealtimeNanos();
            perfRecord(metric, stageStarted, completed, ordinal);
            perfRecord(12, writerStarted, completed, ordinal);
        }
    }

    private static void checkPath(File dir, File file) throws java.io.IOException {
        File canonical = file.getCanonicalFile();
        if (!dir.getCanonicalFile().equals(dir)
                || !canonical.equals(file.getAbsoluteFile())
                || !dir.equals(canonical.getParentFile()))
            throw new java.io.IOException("log_path_redirect");
    }

    private static boolean owned(File dir, File file) throws java.io.IOException {
        if (!file.getName().matches("mutwindown-[0-9]{8}-[0-9]{4}(?:-(?:0[1-9]|[1-9][0-9]+))?\\.log"))
            return false;
        checkPath(dir, file);
        return file.isFile();
    }

    private static int compareVolumes(File a, File b) {
        int c = Long.compare(a.lastModified(), b.lastModified());
        return c == 0 ? a.getName().compareTo(b.getName()) : c;
    }

    private static void deleteManaged(File dir, File file) throws java.io.IOException {
        checkPath(dir, file);
        if (!owned(dir, file)) throw new java.io.IOException("unmanaged_delete_rejected");
        if (!file.delete()) throw new java.io.IOException("managed_delete_failed");
    }

    private static void logFailure(String reason, Throwable error) {
        sLogFailures++;
        if ("lock_contention".equals(reason)) sLogLockContentions++;
        sLogLastFailure = reason;
        try {
            long now = System.nanoTime();
            if (sLogFallbackAttempted && now - sLogFallbackAtNs < 1000000000L) return;
            sLogFallbackAttempted = true;
            sLogFallbackAtNs = now;
            String ts = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US).format(new Date());
            // 后备链只调用 Android 日志；即使后备失败，也绝不回调 ssLog。
            android.util.Log.w("RoadTestLog", ts + " | ssLog | reason=" + reason
                    + " failures=" + sLogFailures + " lock_contentions=" + sLogLockContentions
                    + " error=" + (error == null ? "none" : error.getClass().getName()));
        } catch (Throwable ignored) {
        }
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
