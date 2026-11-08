package com.hozonauto.multiwindow.collection;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import java.util.ArrayDeque;
import java.util.UUID;

/** App-scoped intent, four-state health and one bounded writer. No background service or wake lock. */
public final class NavCollector {
    private static final Object LOCK = new Object();
    private static final ThreadLocal<NavSnapshot> CURRENT = new ThreadLocal<NavSnapshot>();
    private static final ArrayDeque<Pending> QUEUE = new ArrayDeque<Pending>();
    private static final String SESSION = UUID.randomUUID().toString().replace("-", "");
    private static final NavLogStore STORE = new NavLogStore(SESSION);
    private static SharedPreferences preferences;
    private static Thread writer;
    private static Context context;
    private static boolean loaded, intent, accepting, savePending;
    private static boolean entryReady;
    private static boolean disableSaveFailed;
    private static boolean latestGate;
    private static long gateEpoch;
    private static Pending health;
    private static long lastHealth, callbackCount, workerCount, lastReceiptSequence, lastReceiptStart;
    private static long generation, sequence, lastCapture, lastValidSample, lastWrite, retryAt, dropped, failures;
    private static Long lastSource;
    private static int outstandingCaptures;
    private static int activeCopies;
    private static int activeWorkers;
    private static long overlapEpoch;
    private static String error, detail = "读取设置";
    private static final Integer[] stateValues = new Integer[4];
    private static final long[] stateTimes = new long[4];

    private static final class Pending {
        final String record;
        final long generation, callbackMs;
        final long sequence;
        final long gateEpoch;
        final boolean valid, healthOnly;
        Pending(NavSnapshot snapshot, String text) {
            record = text; generation = snapshot.generation; callbackMs = snapshot.callbackMs; valid = snapshot.valid();
            sequence = snapshot.sequence; healthOnly = false;
            gateEpoch = snapshot.gateEpoch;
        }
        Pending(String text, long gen, long now) {
            record = text; generation = gen; callbackMs = now; valid = false; sequence = 0; healthOnly = true;
            gateEpoch = -1;
        }
    }

    private NavCollector() { }

    public static void initialize(Context app) {
        try {
            synchronized (LOCK) {
                if (context == null) context = app.getApplicationContext();
                ensureWriter();
            }
        } catch (Throwable failure) { fail("采集初始化失败"); }
    }

    private static void ensureWriter() {
        if (writer != null && writer.isAlive()) return;
        writer = new Thread(new Runnable() {
            public void run() {
                try { writerLoop(); }
                catch (Throwable failure) { fail("采集线程停止"); }
            }
        }, "NavCollectionWriter");
        writer.setDaemon(true);
        writer.start();
    }

    private static void fail(String reason) {
        synchronized (LOCK) { accepting = false; error = reason; failures++; QUEUE.clear(); health = null; }
    }

    /** UI calls this only from its explicit click. Intent changes immediately; commit is serialized with writes. */
    public static void toggle() {
        synchronized (LOCK) {
            if (context == null || !loaded) return;
            // A failed false commit is retried as false; a click must not silently turn collection back on.
            if (intent || !disableSaveFailed) intent = !intent;
            generation++;
            gateEpoch++;
            latestGate = false;
            accepting = false;
            savePending = true;
            QUEUE.clear();
            health = null;
            lastValidSample = 0;
            lastSource = null;
            error = null;
            detail = intent ? "正在保存选择" : "正在停止";
            ensureWriter();
            LOCK.notifyAll();
        }
    }

    static void entryAvailable(boolean available) {
        synchronized (LOCK) {
            if (entryReady && !available) gateEpoch++;
            entryReady = available;
            if (!available) { QUEUE.clear(); health = null; lastValidSample = 0; }
        }
    }

    static String[] status() {
        synchronized (LOCK) {
            String state;
            if (error != null) state = "异常";
            else if (!loaded || savePending || (!intent && activeCopies != 0)) state = "等待";
            else if (!intent) state = "关闭";
            else if (entryReady && latestGate && lastValidSample != 0 && SystemClock.elapsedRealtime() - lastValidSample <= 3000
                    && SystemClock.elapsedRealtime() - lastWrite <= 3000) state = "进行中";
            else state = "等待";
            String reason = error != null ? error : detail;
            if (!intent && activeCopies != 0) reason = "正在停止";
            if ("等待".equals(state) && accepting && lastValidSample != 0) reason = "数据未更新";
            if ("等待".equals(state) && accepting && !entryReady) reason = "等待采集入口恢复";
            return new String[]{state, reason, "已写入时间(ms): " + lastWrite + "\n丢弃: " + dropped
                + "，失败: " + failures + "\n" + NavLogStore.DIR + "\n仅驻车时操作"};
        }
    }

    private static void writerLoop() throws InterruptedException {
        if (!loaded) {
            boolean saved = false;
            String loadError = null;
            try {
                preferences = context.getSharedPreferences("nav_collection_v1", Context.MODE_PRIVATE);
                saved = preferences.getBoolean("enabled_intent", false);
            } catch (Throwable failure) { loadError = "设置读取失败，采集已停止"; }
            synchronized (LOCK) {
                loaded = true; intent = saved; accepting = saved && loadError == null;
                error = loadError; detail = saved ? "等候SR数据" : "采集已关闭";
            }
        }
        while (true) {
            Pending pending = null;
            long controlGeneration = -1;
            boolean requested = false;
            synchronized (LOCK) {
                while (!savePending && QUEUE.isEmpty() && health == null) LOCK.wait();
                if (savePending) { controlGeneration = generation; requested = intent; }
                else if (!QUEUE.isEmpty()) pending = QUEUE.removeFirst();
                else { pending = health; health = null; }
            }
            if (controlGeneration >= 0) {
                boolean committed = false;
                try {
                    if (preferences == null) preferences = context.getSharedPreferences("nav_collection_v1", Context.MODE_PRIVATE);
                    committed = preferences.edit().putBoolean("enabled_intent", requested).commit();
                } catch (Throwable failure) { /* Shown as failed persistence below; never treated as success. */ }
                synchronized (LOCK) {
                    if (generation != controlGeneration) continue;
                    savePending = false;
                    accepting = requested && committed;
                    disableSaveFailed = !requested && !committed;
                    retryAt = 0;
                    if (!committed) {
                        failures++;
                        error = requested ? "选择未保存，采集已停止" : "已停止，本次关闭未保存";
                    } else {
                        error = null; detail = requested ? "等候SR数据" : "采集已关闭";
                    }
                }
                continue;
            }
            synchronized (LOCK) {
                if (pending.generation != generation || !accepting || !entryReady || savePending) continue;
                if (SystemClock.elapsedRealtime() < retryAt) { dropped++; continue; }
            }
            long completed;
            long started = SystemClock.elapsedRealtime();
            String failureReason = null;
            try { STORE.append(pending.record); }
            catch (Throwable failure) {
                failureReason = "low_space".equals(failure.getMessage()) ? "空间不足，采集暂停" : "无法写入，等待重试";
            }
            completed = SystemClock.elapsedRealtime();
            synchronized (LOCK) {
                // Even a successful old-generation write cannot turn a stopped/new session green.
                if (pending.generation != generation || !accepting || !entryReady || savePending) continue;
                if (failureReason != null) {
                    failures++; error = failureReason; lastValidSample = 0;
                    retryAt = completed + 30000; QUEUE.clear(); health = null;
                } else {
                    error = null; retryAt = 0;
                    if (pending.healthOnly) continue;
                    lastWrite = completed; lastReceiptSequence = pending.sequence; lastReceiptStart = started;
                    if (pending.valid && latestGate && pending.gateEpoch == gateEpoch && completed - pending.callbackMs <= 3000) {
                        lastValidSample = pending.callbackMs; detail = "采集中";
                    } else { lastValidSample = 0; detail = "数据质量不足或已过期"; }
                }
            }
        }
    }

    /** Called at the existing executor submission boundary. Original runnable and exception behavior are preserved. */
    public static Runnable wrap(final Runnable original, final Object raw, final long callbackGateEpoch) {
        boolean reserved = false;
        boolean copying = false;
        try {
            final long gen, seq, sampleGateEpoch;
            final boolean advanced;
            synchronized (LOCK) {
                long now = SystemClock.elapsedRealtime();
                if (!accepting || !entryReady || savePending || !latestGate || callbackGateEpoch < 0
                        || callbackGateEpoch != gateEpoch || now < retryAt
                        || (lastCapture != 0 && now - lastCapture < 1000)) return monitored(original, null, null);
                if (outstandingCaptures >= 4) { dropped++; return monitored(original, null, null); }
                outstandingCaptures++; reserved = true;
                activeCopies++; copying = true;
                lastCapture = now; gen = generation; seq = ++sequence; sampleGateEpoch = callbackGateEpoch;
            }
            Long source = NavSnapshot.sourceTime(raw);
            synchronized (LOCK) {
                advanced = source != null && (lastSource == null || source.longValue() > lastSource.longValue());
                if (generation == gen && accepting) lastSource = source;
            }
            final NavSnapshot snapshot = new NavSnapshot(raw, gen, seq, advanced);
            snapshot.gateEpoch = sampleGateEpoch;
            if (source == null || !source.equals(snapshot.sourceTime)) snapshot.inputValid = false;
            return monitored(original, raw, snapshot);
        } catch (Throwable failure) {
            if (reserved) synchronized (LOCK) { outstandingCaptures--; }
            captureFailure(); return monitored(original, null, null);
        } finally {
            if (copying) endCopy();
        }
    }

    private static Runnable monitored(final Runnable original, final Object raw, final NavSnapshot snapshot) {
        return new Runnable() {
                public void run() {
                    boolean active;
                    long epoch;
                    synchronized (LOCK) {
                        activeWorkers++;
                        if (accepting && entryReady && !savePending) workerCount++;
                        if (activeWorkers > 1) overlapEpoch++;
                        epoch = overlapEpoch;
                        active = snapshot != null && accepting && entryReady && !savePending && generation == snapshot.generation;
                        if (active) snapshot.workerOverlap = activeWorkers > 1;
                    }
                    try {
                        if (active) {
                            snapshot.workerMs = SystemClock.elapsedRealtime();
                            verifyInput(snapshot, raw);
                            CURRENT.set(snapshot);
                        }
                        original.run();
                        if (active) {
                            snapshot.workerReturned = true;
                            verifyInput(snapshot, raw);
                        }
                    }
                    finally {
                        CURRENT.remove();
                        synchronized (LOCK) {
                            if (active) snapshot.workerOverlap |= activeWorkers > 1 || overlapEpoch != epoch;
                            activeWorkers--;
                        }
                        try {
                            if (active) complete(snapshot);
                        } finally {
                            // Keep the reservation through encoding, enqueue, discard and failure handling.
                            if (snapshot != null) synchronized (LOCK) { outstandingCaptures--; }
                        }
                    }
                }
            };
    }

    public static void captureOutput(Object output) {
        NavSnapshot sample = CURRENT.get();
        if (!beginCopy(sample)) return;
        try { sample.output(output); }
        catch (Throwable failure) { sample.outputValid = false; captureFailure(); }
        finally { endCopy(); }
    }

    private static boolean beginCopy(NavSnapshot sample) {
        synchronized (LOCK) {
            if (sample == null || !accepting || !entryReady || savePending || sample.generation != generation) return false;
            activeCopies++; return true;
        }
    }

    private static void endCopy() {
        synchronized (LOCK) { activeCopies--; }
    }

    private static void verifyInput(NavSnapshot sample, Object raw) {
        if (!beginCopy(sample)) { sample.inputValid = false; return; }
        try { sample.verifyWorkerInput(raw); }
        catch (Throwable failure) { sample.inputValid = false; captureFailure(); }
        finally { endCopy(); }
    }

    public static void sendReturned() {
        try {
            NavSnapshot sample = CURRENT.get();
            synchronized (LOCK) {
                if (sample != null && accepting && !savePending && sample.generation == generation) {
                    sample.sendReturned = true; sample.sendMs = SystemClock.elapsedRealtime();
                }
            }
        } catch (Throwable failure) { captureFailure(); }
    }

    public static void overrideReturned(String value) {
        try {
            NavSnapshot sample = CURRENT.get();
            synchronized (LOCK) {
                if (sample != null && accepting && !savePending && sample.generation == generation
                        && ("0".equals(value) || "2".equals(value))) sample.override = "\"" + value + "\"";
            }
        } catch (Throwable failure) { captureFailure(); }
    }

    private static void complete(NavSnapshot sample) {
        try {
            sample.finishMs = SystemClock.elapsedRealtime();
            synchronized (LOCK) {
                if (!accepting || !entryReady || savePending || sample.generation != generation) return;
                String encoded = sample.encode(SESSION, dropped, failures, lastReceiptSequence, lastReceiptStart, lastWrite, sample.finishMs);
                if (QUEUE.size() == 4) { QUEUE.removeFirst(); dropped++; }
                QUEUE.addLast(new Pending(sample, encoded));
                LOCK.notifyAll();
            }
        } catch (Throwable failure) { captureFailure(); }
    }

    private static void captureFailure() {
        synchronized (LOCK) { failures++; lastValidSample = 0; detail = "数据快照失败"; }
    }

    /** Existing callbacks only; these observations never write or enable collection. */
    public static void observeState(String source, int value) {
        try {
            int index;
            if ("DrivingStatusHelper.updatePilotState.raw".equals(source)) index = 0;
            else if ("DrivingStatusHelper.updatePilotState.normalized".equals(source)) index = 1;
            else if ("DrivingStatusHelper.updateNnpState.raw".equals(source)) index = 2;
            else if ("DrivingStatusHelper.updateNnpState.normalized".equals(source)) index = 3;
            else return;
            synchronized (LOCK) {
                if (!accepting || !entryReady || savePending) return;
                stateValues[index] = value; stateTimes[index] = SystemClock.elapsedRealtime();
            }
        } catch (Throwable failure) { captureFailure(); }
    }

    static String stateSnapshot() {
        synchronized (LOCK) {
            StringBuilder out = new StringBuilder("[");
            for (int i = 0; i < 4; i++) {
                if (i != 0) out.append(',');
                out.append('[').append(stateValues[i]).append(',').append(stateTimes[i]).append(']');
            }
            return out.append(']').toString();
        }
    }

    /** Returns this callback's permit epoch; -1 cannot authorize a sample. Diagnostics remain bounded. */
    public static long observeGate(Object helper, boolean allowed) {
        try {
            synchronized (LOCK) {
                long now = SystemClock.elapsedRealtime();
                if (!accepting || !entryReady || savePending) return -1;
                callbackCount++;
                if (!allowed && latestGate) gateEpoch++;
                latestGate = allowed;
                if (!allowed) { lastValidSample = 0; detail = "SR暂未发送，等候恢复"; }
                long permitEpoch = allowed ? gateEpoch : -1;
                if (now < retryAt || (lastHealth != 0 && now - lastHealth < 1000)) return permitEpoch;
                lastHealth = now;
                String init = helperBoolean(helper, "isUnityInitFinished");
                String paused = helperBoolean(helper, "mIsUnityPaused");
                String current = helperBoolean(helper, "mCurrSrStatus");
                String record = "{\"schema_version\":1,\"kind\":\"health\",\"session\":\"" + SESSION
                    + "\",\"generation\":" + generation + ",\"elapsed_ms\":" + now + ",\"callback_count\":"
                    + callbackCount + ",\"worker_count\":" + workerCount + ",\"gate\":" + allowed
                    + ",\"initialized\":" + init + ",\"paused\":" + paused + ",\"current_sr\":" + current
                    + ",\"failures\":" + failures + ",\"dropped\":" + dropped + "}\n";
                if (record.length() > 512) { failures++; return -1; }
                health = new Pending(record, generation, now);
                if (!allowed) { lastValidSample = 0; detail = "SR暂未发送，等候恢复"; }
                LOCK.notifyAll();
                return permitEpoch;
            }
        } catch (Throwable failure) { captureFailure(); }
        return -1;
    }

    private static String helperBoolean(Object helper, String name) {
        try {
            java.lang.reflect.Field field = helper.getClass().getDeclaredField(name);
            field.setAccessible(true);
            return Boolean.toString(field.getBoolean(helper));
        } catch (Exception failure) { return "null"; }
    }
}
