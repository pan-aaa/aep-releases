package com.hozonauto.multiwindow.collection;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import java.util.ArrayDeque;
import java.util.UUID;

/** App-scoped intent, four-state health and one bounded worker. System output is volatile, not durable storage. */
public final class NavCollector {
    private static final Object LOCK = new Object();
    private static final ThreadLocal<NavSnapshot> CURRENT = new ThreadLocal<NavSnapshot>();
    private static String previewRows;
    private static long previewTime;

    static String preview() {
        synchronized (LOCK) {
            return accepting && !savePending && SystemClock.elapsedRealtime() - previewTime <= 30000L ? previewRows : null;
        }
    }
    private static final ArrayDeque<Pending> QUEUE = new ArrayDeque<Pending>();
    private static final String SESSION = UUID.randomUUID().toString().replace("-", "");
    private static final NavLogStore STORE = new NavLogStore(SESSION);
    private static SharedPreferences preferences;
    private static Thread writer;
    private static Context context;
    private static boolean loaded, intent, accepting, savePending;
    private static boolean entryReady;
    private static boolean probePending;
    private static boolean disableSaveFailed;
    private static boolean latestGate;
    private static long gateEpoch;
    private static Pending health;
    private static long lastHealth, callbackCount, workerCount, lastReceiptSequence, lastReceiptStart;
    private static long generation, sequence, lastValidSample, lastWrite, retryAt, dropped, failures;
    private static Runnable probeWake;
    private static long probePendingGeneration = -1;
    private static Long lastEnvironmentSource;
    private static long environmentSequence, lastEnvironmentCapture, lastEnvironmentSample, lastEnvironmentWrite;
    private static long lastReservation, lastEnvironmentReceipt, environmentCallbacks, throttled, backoffSkipped, busySkipped;
    private static long controlLogFailures;
    private static NavSnapshot workerCandidate;
    private static java.lang.ref.WeakReference<Object> candidateSource;
    private static long candidateThread;
    private static int outstandingCaptures;
    private static int activeCopies;
    private static int activeWorkers;
    private static long overlapEpoch;
    // Diagnostic storage is fixed-size. It never authorizes a sample or stores a payload.
    private static final long[][] DIAG_EVENTS = new long[256][15];
    private static final long[][] DIAG_ACTIVE = new long[64][3];
    private static final long[] DIAG_WRITE = new long[16];
    private static long diagOrdinal, diagToken, diagOverwritten, diagSlotOverflow;
    private static long diagErrors, diagOmittedRecords, diagWriteBefore;
    private static int diagHead, diagSize;
    private static String error, detail = "读取设置";
    private static final Integer[] stateValues = new Integer[4];
    private static final long[] stateTimes = new long[4];

    private static final class Pending {
        final String record;
        final long generation, callbackMs;
        final long sequence;
        final long gateEpoch;
        final boolean valid, healthOnly, environmentOnly;
        Pending(NavSnapshot snapshot, String text) {
            this(snapshot, text, false);
        }
        Pending(NavSnapshot snapshot, String text, boolean environment) {
            record = text; generation = snapshot.generation; callbackMs = snapshot.callbackMs;
            valid = environment ? snapshot.environmentValid() : snapshot.valid();
            sequence = snapshot.sequence; healthOnly = false;
            gateEpoch = snapshot.gateEpoch;
            environmentOnly = environment;
        }
        Pending(String text, long gen, long now) {
            record = text; generation = gen; callbackMs = now; valid = false; sequence = 0; healthOnly = true;
            gateEpoch = -1;
            environmentOnly = false;
        }
    }

    private NavCollector() { }

    /** Probe lifecycle hook; callback only wakes this writer and never runs while holding its lock. */
    static void setWake(Runnable wake) { synchronized (LOCK) { probeWake = wake; } }
    static boolean pending(long gen) { synchronized (LOCK) { return accepting && !savePending && generation == gen && probePendingGeneration == gen; } }
    private static void wakeProbe() { Runnable wake; synchronized (LOCK) { wake = probeWake; } if (wake != null) try { wake.run(); } catch (Throwable ignored) {} }

    public static void initialize(Context app) {
        try {
            com.hozonauto.multiwindow.roadtest.RoadTestLog.ssInitializeIdentity(app);
            com.hozonauto.multiwindow.roadtest.TurnDiagnostics.observeSignals(app);
            synchronized (LOCK) {
                if (context == null) context = app.getApplicationContext();
                try { SteeringProbe.setWake(new Runnable() { public void run() { synchronized (LOCK) { probePending = true; LOCK.notifyAll(); } } }); } catch (Throwable ignored) {}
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
        synchronized (LOCK) { accepting = false; error = reason; failures++; workerCandidate = null; QUEUE.clear(); health = null; steeringControl(context, false, generation); }
    }

    /** UI calls this only from its explicit click. Intent changes immediately; commit is serialized with writes. */
    public static void toggle() {
        synchronized (LOCK) {
            if (context == null || !loaded) return;
            // A failed false commit is retried as false; a click must not silently turn collection back on.
            if (intent || !disableSaveFailed) intent = !intent;
            previewRows = null;
            generation++;
            gateEpoch++;
            latestGate = false;
            accepting = false;
            steeringControl(context, false, generation);
            savePending = true;
            dropped += QUEUE.size();
            QUEUE.clear();
            health = null;
            lastValidSample = 0;
            lastEnvironmentSample = 0;
            lastEnvironmentWrite = 0;
            lastEnvironmentReceipt = 0;
            lastEnvironmentCapture = 0;
            lastEnvironmentSource = null;
            environmentCallbacks = throttled = backoffSkipped = busySkipped = 0;
            workerCandidate = null;
            java.util.Arrays.fill(stateValues, null);
            java.util.Arrays.fill(stateTimes, 0L);
            error = null;
            detail = intent ? "正在保存选择" : "正在停止";
            diagnosticEvent(0, 21, 0, 0, 0, 0);
            ensureWriter();
            LOCK.notifyAll();
        }
    }

    static void entryAvailable(boolean available) {
        synchronized (LOCK) {
            if (entryReady && !available) gateEpoch++;
            boolean diagnosticChanged = entryReady != available;
            entryReady = available;
            steeringControl(context, accepting && available && !savePending, generation);
            if (!available) {
                workerCandidate = null;
                java.util.Iterator<Pending> pending = QUEUE.iterator();
                while (pending.hasNext()) if (!pending.next().environmentOnly) { pending.remove(); dropped++; }
                health = null; lastValidSample = 0;
            }
            if (diagnosticChanged) diagnosticEvent(0, 22, available ? 1 : 0, 0, 0, 0);
        }
    }

    static boolean collectionRequested() {
        synchronized (LOCK) { return intent; }
    }

    static String[] status() {
        synchronized (LOCK) {
            String state;
            if (error != null) state = "异常";
            else if (!loaded || savePending || (!intent && activeCopies != 0)) state = "等待";
            else if (!intent) state = "关闭";
            else if (lastEnvironmentSample != 0 && SystemClock.elapsedRealtime() - lastEnvironmentSample <= 3000
                    && SystemClock.elapsedRealtime() - lastEnvironmentWrite <= 3000) state = "进行中";
            else if (entryReady && latestGate && lastValidSample != 0 && SystemClock.elapsedRealtime() - lastValidSample <= 3000
                    && SystemClock.elapsedRealtime() - lastWrite <= 3000) state = "进行中";
            else state = "等待";
            String reason = error != null ? error : detail;
            if ("进行中".equals(state) && lastEnvironmentSample != 0
                    && SystemClock.elapsedRealtime() - lastEnvironmentSample <= 3000) reason = "环境采集中";
            if (!intent && activeCopies != 0) reason = "正在停止";
            if ("等待".equals(state) && accepting && lastValidSample != 0) reason = "数据未更新";
            if ("等待".equals(state) && accepting && !entryReady) reason = "等候环境数据";
            diagnosticEvent(0, 23, lastValidSample, lastWrite, activeCopies, outstandingCaptures);
            return new String[]{state, reason, "最近系统日志提交时间(ms): " + Math.max(lastWrite, lastEnvironmentWrite) + "\n丢弃: " + dropped
                + "，失败: " + failures + "\n" + NavLogStore.DIR + "\n仅驻车时操作"};
        }
    }

    private static void reportControl(String action, boolean ok, long gen, boolean requested) {
        try {
            String record;
            synchronized (LOCK) {
                record = "{\"schema_version\":1,\"kind\":\"collection_state\",\"session\":\"" + STORE.sessionId()
                    + "\",\"generation\":" + gen + ",\"elapsed_ms\":" + SystemClock.elapsedRealtime()
                    + ",\"action\":\"" + action + "\",\"ok\":" + ok + ",\"requested\":" + requested
                    + ",\"current_generation\":" + generation + ",\"loaded\":" + loaded + ",\"intent\":" + intent
                    + ",\"save_pending\":" + savePending + ",\"accepting\":" + accepting + ",\"entry_ready\":" + entryReady
                    + ",\"dropped\":" + dropped + ",\"failures\":" + failures + ",\"control_log_failures\":" + controlLogFailures + "}\n";
            }
            STORE.append(record);
        } catch (Throwable ignored) { synchronized (LOCK) { controlLogFailures++; } }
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
                steeringControl(context, accepting && entryReady, generation);
            }
            reportControl("load", loadError == null, 0, saved);
        }
        while (true) {
            Pending pending = null;
            long controlGeneration = -1;
            long probeGeneration = -1;
            boolean requested = false;
            synchronized (LOCK) {
                while (!savePending && QUEUE.isEmpty() && health == null && !probePending) LOCK.wait();
                // A genuine property wake is independent of an SR Pending/receipt.
                if (probePending && accepting && entryReady && !savePending) probeGeneration = generation;
                probePending = false;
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
                    if (generation == controlGeneration) {
                        savePending = false;
                        accepting = requested && committed;
                        disableSaveFailed = !requested && !committed;
                        steeringControl(context, accepting && entryReady, generation);
                        retryAt = 0;
                        if (!committed) {
                            failures++;
                            error = requested ? "选择未保存，采集已停止" : "已停止，本次关闭未保存";
                        } else {
                            error = null; detail = requested ? "等候SR数据" : "采集已关闭";
                        }
                    }
                }
                reportControl("save", committed, controlGeneration, requested);
                continue;
            }
            if (probeGeneration >= 0) appendSteering(probeGeneration);
            synchronized (LOCK) {
            if (pending == null) { synchronized (LOCK) { probePendingGeneration = -1; } continue; }
                if (QUEUE.isEmpty()) probePendingGeneration = -1;
                if (pending.generation != generation || !accepting || (!entryReady && !pending.environmentOnly) || savePending) {
                    diagnosticWrite(pending, 0, 0, 1); continue;
                }
                if (SystemClock.elapsedRealtime() < retryAt) { dropped++; diagnosticWrite(pending, 0, 0, 2); continue; }
            }
            long completed;
            long started = SystemClock.elapsedRealtime();
            String failureReason = null;
            try { STORE.append(pending.record); }
            catch (Throwable failure) {
                failureReason = "系统日志未接收，等待重试";
            }
            completed = SystemClock.elapsedRealtime();
            synchronized (LOCK) {
                // Even a successful old-generation write cannot turn a stopped/new session green.
                if (pending.generation != generation || !accepting || (!entryReady && !pending.environmentOnly) || savePending) {
                    diagnosticWrite(pending, started, completed, 3); continue;
                }
                diagnosticWriteBefore();
                if (failureReason != null) {
                    failures++; error = failureReason; lastValidSample = 0; lastEnvironmentSample = 0;
                    retryAt = completed + 30000; dropped += QUEUE.size(); QUEUE.clear(); health = null;
                    workerCandidate = null;
                    diagnosticWrite(pending, started, completed, 4);
                } else {
                    error = null; retryAt = 0;
                    if (pending.environmentOnly) {
                        lastEnvironmentWrite = completed;
                        lastEnvironmentReceipt = pending.sequence;
                        lastEnvironmentSample = pending.valid && completed - pending.callbackMs <= 3000 ? pending.callbackMs : 0;
                        detail = lastEnvironmentSample != 0 ? "环境采集中" : "环境输入不完整、未更新或已过期";
                        continue;
                    }
                    if (pending.healthOnly) { diagnosticWrite(pending, started, completed, 5); continue; }
                    lastWrite = completed; lastReceiptSequence = pending.sequence; lastReceiptStart = started;
                    if (pending.valid && latestGate && pending.gateEpoch == gateEpoch && completed - pending.callbackMs <= 3000) {
                        lastValidSample = pending.callbackMs; detail = "采集中";
                    } else { lastValidSample = 0; detail = "数据质量不足或已过期"; }
                    diagnosticWrite(pending, started, completed, 6);
                }
            }
        }
    }

    private static void steeringControl(Context app, boolean on, long gen) {
        try { SteeringProbe.collection(app, on, gen); }
        catch (Throwable ignored) { /* Includes probe linkage/initialization failures. */ }
    }

    /** Existing writer only; property-only records never claim an SR sample or alter its receipt/health.
     * Probe owns bounded emission/failed-write backoff and schedules its next wake on its event Looper. */
    private static void appendSteering(long probeGeneration) {
        SteeringProbe.Emission emission = null;
        boolean ok = false, attempted = false;
        try {
            synchronized (LOCK) {
                if (probeGeneration != generation || !accepting || !entryReady || savePending) return;
            }
            emission = SteeringProbe.record(STORE.sessionId(), probeGeneration, 0, 0);
            if (emission == null) return;
            synchronized (LOCK) {
                if (probeGeneration != generation || !accepting || !entryReady || savePending) return;
            }
            if (!SteeringProbe.currentEmission(emission)) return;
            attempted = true;
            STORE.append(emission.text);
            ok = true;
        } catch (Throwable ignored) { /* Telemetry cannot fail or change OEM execution. */ }
        finally {
            try { if (emission != null) SteeringProbe.written(emission, attempted, ok); }
            catch (Throwable ignored) { /* Instrumentation must not fail the original writer. */ }
        }
    }

    /** Called at the existing executor submission boundary. Original runnable and exception behavior are preserved. */
    public static Runnable wrap(final Runnable original, final Object raw, final long callbackGateEpoch) {
        return wrap(original, raw, callbackGateEpoch, 0);
    }

    public static void observeEnvironment(Object raw, boolean productionSendAllowed) {
        boolean reserved = false;
        try {
            final long gen, seq, capturedMs, droppedAtCapture, failuresAtCapture;
            final String capture;
            final Long previousSource;
            long thread = Thread.currentThread().getId();
            synchronized (LOCK) {
                if (candidateThread == thread) workerCandidate = null;
                if (!loaded || !intent || !accepting || savePending) return;
                capturedMs = SystemClock.elapsedRealtime();
                environmentCallbacks++;
                if (capturedMs < retryAt) { backoffSkipped++; return; }
                if (lastReservation != 0 && capturedMs - lastReservation < 1000) { throttled++; return; }
                if (outstandingCaptures >= 4) { busySkipped++; dropped++; return; }
                outstandingCaptures++; activeCopies++; reserved = true;
                gen = generation; seq = ++environmentSequence;
                previousSource = lastEnvironmentSource;
                droppedAtCapture = dropped; failuresAtCapture = failures;
                capture = "{\"loaded\":" + loaded + ",\"intent\":" + intent + ",\"accepting\":" + accepting
                    + ",\"save_pending\":" + savePending + ",\"entry_ready\":" + entryReady
                    + ",\"interval_ms\":" + (lastEnvironmentCapture == 0 ? "null" : Long.toString(capturedMs - lastEnvironmentCapture))
                    + ",\"callbacks\":" + environmentCallbacks + ",\"throttled\":" + throttled
                    + ",\"backoff_skipped\":" + backoffSkipped + ",\"busy_skipped\":" + busySkipped + ",\"control_log_failures\":" + controlLogFailures
                    + ",\"previous_write_seq\":" + lastEnvironmentReceipt + ",\"previous_write_ms\":" + lastEnvironmentWrite + "}";
                lastReservation = lastEnvironmentCapture = capturedMs;
            }
            Long source = NavSnapshot.sourceTime(raw);
            String status = source == null || source < 0 ? "missing" : previousSource == null ? "first"
                : source.equals(previousSource) ? "repeated" : source < previousSource ? "regressed" : "advanced";
            NavSnapshot snapshot = new NavSnapshot(raw, gen, seq, "advanced".equals(status), capturedMs);
            snapshot.verifyWorkerInput(raw);
            if (source == null || !source.equals(snapshot.sourceTime)) snapshot.inputValid = false;
            String encoded = snapshot.encodeEnvironment(STORE.sessionId(), productionSendAllowed, capture, status,
                droppedAtCapture, failuresAtCapture);
            synchronized (LOCK) {
                if (generation != gen || !accepting || savePending) return;
                if (seq != environmentSequence || SystemClock.elapsedRealtime() < retryAt) { dropped++; return; }
                if (source != null && source >= 0 && source.equals(snapshot.sourceTime) && snapshot.workerInputMatched)
                    lastEnvironmentSource = source;
                enqueue(new Pending(snapshot, encoded, true));
                if (productionSendAllowed && entryReady && raw != null) {
                    candidateThread = thread;
                    candidateSource = new java.lang.ref.WeakReference<Object>(raw);
                    workerCandidate = snapshot;
                }
            }
        } catch (Throwable failure) { captureFailure(); }
        finally {
            if (reserved) synchronized (LOCK) { outstandingCaptures--; activeCopies--; }
        }
    }

    public static Runnable wrap(final Runnable original, final Object raw, final long callbackGateEpoch,
            final long perfCallbackNs) {
        boolean reserved = false;
        try {
            final NavSnapshot snapshot;
            synchronized (LOCK) {
                if (workerCandidate == null || candidateThread != Thread.currentThread().getId())
                    return monitored(original, null, null, perfCallbackNs);
                NavSnapshot captured = workerCandidate;
                workerCandidate = null;
                if (!accepting || !entryReady || savePending || !latestGate || callbackGateEpoch < 0
                        || callbackGateEpoch != gateEpoch || SystemClock.elapsedRealtime() < retryAt
                        || generation != captured.generation || candidateSource.get() != raw)
                    return monitored(original, null, null, perfCallbackNs);
                if (outstandingCaptures >= 3) { dropped++; return monitored(original, null, null, perfCallbackNs); }
                outstandingCaptures++; reserved = true;
                snapshot = new NavSnapshot(captured, ++sequence, callbackGateEpoch);
                diagnosticEvent(0, 12, sequence, generation, callbackGateEpoch, captured.sequence);
                diagnosticEvent(0, 13, sequence, 0, 0, 0);
            }
            return monitored(original, raw, snapshot, perfCallbackNs);
        } catch (Throwable failure) {
            if (reserved) synchronized (LOCK) { outstandingCaptures--; }
            captureFailure(); return monitored(original, null, null, perfCallbackNs);
        }
    }

    private static Runnable monitored(final Runnable original, final Object raw, final NavSnapshot snapshot,
            final long perfCallbackNs) {
        final long perfPreparedNs = perfCallbackNs == 0 ? 0 : SystemClock.elapsedRealtimeNanos();
        return new Runnable() {
                public void run() {
                    long perfOwner = com.hozonauto.multiwindow.roadtest.RoadTestLog.ssPerfWorker(perfCallbackNs, perfPreparedNs);
                    boolean perfReturned = false;
                    try {
                        boolean active;
                        long epoch;
                        long diagnosticToken;
                        synchronized (LOCK) {
                            activeWorkers++;
                            if (accepting && entryReady && !savePending) workerCount++;
                            if (activeWorkers > 1) overlapEpoch++;
                            epoch = overlapEpoch;
                            active = snapshot != null && accepting && entryReady && !savePending && generation == snapshot.generation;
                            if (active) snapshot.workerOverlap = activeWorkers > 1;
                            diagnosticToken = diagnosticEnter(snapshot);
                            if (active) snapshot.diagnosticWorkerToken = diagnosticToken;
                        }
                        try {
                            if (active) {
                                snapshot.workerMs = SystemClock.elapsedRealtime();
                                diagnosticPhase(diagnosticToken, 2, 0, 0);
                                try { verifyInput(snapshot, raw); }
                                finally { diagnosticPhase(diagnosticToken, 3, snapshot.inputValid ? 1 : 0, snapshot.workerInputMatched ? 1 : 0); }
                                CURRENT.set(snapshot);
                            }
                            diagnosticPhase(diagnosticToken, 4, 0, 0);
                            boolean diagnosticReturned = false;
                            try { original.run(); diagnosticReturned = true; }
                            finally {
                                diagnosticPhase(diagnosticToken, 5, diagnosticReturned ? 1 : 0, 0);
                            }
                            if (active) {
                                snapshot.workerReturned = true;
                                diagnosticPhase(diagnosticToken, 6, 0, 0);
                                try { verifyInput(snapshot, raw); }
                                finally { diagnosticPhase(diagnosticToken, 7, snapshot.inputValid ? 1 : 0, snapshot.workerInputMatched ? 1 : 0); }
                            }
                        }
                        finally {
                            CURRENT.remove();
                            synchronized (LOCK) {
                                if (active) snapshot.workerOverlap |= activeWorkers > 1 || overlapEpoch != epoch;
                                activeWorkers--;
                                diagnosticExit(diagnosticToken, active && snapshot.workerOverlap);
                            }
                            try {
                                if (active) complete(snapshot);
                            } finally {
                                // Keep the reservation through encoding, enqueue, discard and failure handling.
                                if (snapshot != null) synchronized (LOCK) { outstandingCaptures--; }
                            }
                        }
                        perfReturned = true;
                    } finally {
                        com.hozonauto.multiwindow.roadtest.RoadTestLog.ssPerfWorkerEnd(perfOwner, perfReturned);
                    }
                }
            };
    }

    /** Diagnostic fields on the existing admitted sample only; never authorizes collection. */
    public static void observeDecisionBegin(Object environment) {
        try {
            NavSnapshot sample = CURRENT.get();
            long token = diagnosticCurrent();
            synchronized (LOCK) {
                if (sample == null || token == 0 || token != sample.diagnosticWorkerToken
                        || !accepting || !entryReady || savePending || sample.generation != generation) return;
                sample.decisionCalls = Math.min(2, sample.decisionCalls + 1);
                sample.decisionEnvironment = sample.decisionCalls == 1 ? environment : null;
            }
        } catch (Throwable ignored) { }
    }

    public static void observeDecisionSelection(Object environment, int slot, int rawState,
            float c0, int rawId, int idStatus) {
        try {
            NavSnapshot sample = CURRENT.get();
            long token = diagnosticCurrent();
            synchronized (LOCK) {
                if (sample == null || token == 0 || token != sample.diagnosticWorkerToken
                        || !accepting || !entryReady || savePending || sample.generation != generation
                        || sample.decisionCalls != 1 || sample.decisionEnvironment != environment) return;
                sample.decisionSelectionObserved = true;
                sample.decisionSlot = slot; sample.decisionState = rawState; sample.decisionC0 = c0;
                sample.decisionId = rawId; sample.decisionIdStatus = idStatus;
            }
        } catch (Throwable ignored) { }
    }

    public static void observeDecisionCoefficients(int laneCoefficients) {
        try {
            NavSnapshot sample = CURRENT.get();
            long token = diagnosticCurrent();
            synchronized (LOCK) {
                if (sample == null || token == 0 || token != sample.diagnosticWorkerToken
                        || !accepting || !entryReady || savePending || sample.generation != generation
                        || sample.decisionCalls != 1 || sample.decisionEnvironment == null) return;
                sample.decisionCoefficientPath = laneCoefficients == 1 ? "selected_lane" : "fallback_zero";
            }
        } catch (Throwable ignored) { }
    }

    public static void observeDecisionResult(Object environment, String result) {
        try {
            NavSnapshot sample = CURRENT.get();
            long token = diagnosticCurrent();
            synchronized (LOCK) {
                if (sample == null || token == 0 || token != sample.diagnosticWorkerToken
                        || !accepting || !entryReady || savePending || sample.generation != generation
                        || sample.decisionCalls != 1 || sample.decisionEnvironment != environment) return;
                if ("generated".equals(result) || "gate_off".equals(result)
                        || "laneEquationC0_null".equals(result) || "laneState_null".equals(result)
                        || "laneEquationC0_empty".equals(result)) sample.decisionResult = result;
                else sample.decisionResult = "other";
            }
        } catch (Throwable ignored) { }
    }

    /** Appends to the existing sr line after its original ssTick admission; never emits. */
    public static void appendDecisionSummary(StringBuilder out, Object environment) {
        try {
            NavSnapshot sample = CURRENT.get();
            long token = diagnosticCurrent();
            synchronized (LOCK) {
                if (sample == null || token == 0 || token != sample.diagnosticWorkerToken
                        || !accepting || !entryReady || savePending || sample.generation != generation
                        || sample.decisionCalls != 1 || sample.decisionEnvironment != environment) return;
                String selection = sample.decisionJson();
                if (selection.length() > 768) return;
                out.append(" collection_session=").append(STORE.sessionId())
                    .append(" collection_generation=").append(sample.generation)
                    .append(" collection_seq=").append(sample.sequence)
                    .append(" worker=").append(token).append(" selection=").append(selection);
            }
        } catch (Throwable ignored) { }
    }

    public static void captureOutput(Object output) {
        NavSnapshot sample = CURRENT.get();
        long token = diagnosticCurrent();
        diagnosticPhase(token, 10, 0, 0);
        if (!beginCopy(sample)) { diagnosticPhase(token, 11, 0, 0); return; }
        try {
            sample.decisionOutputObserved = true;
            sample.decisionOutputMatches = sample.decisionCalls == 1 && sample.decisionEnvironment == output;
            sample.output(output);
        }
        catch (Throwable failure) { sample.outputValid = false; captureFailure(); }
        finally { endCopy(); diagnosticPhase(token, 11, 1, 0); }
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
                    if (sample.outputValid && sample.decisionOutputMatches && sample.environmentValid()
                            && sample.outputMs >= previewTime && sample.gateEpoch == gateEpoch && latestGate) {
                        previewRows = sample.output;
                        previewTime = sample.outputMs;
                    }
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

    private static boolean enqueue(Pending pending) {
        if (QUEUE.size() == 4) {
            dropped++;
            java.util.Iterator<Pending> entries = QUEUE.iterator();
            while (entries.hasNext()) if (!entries.next().environmentOnly) { entries.remove(); break; }
            if (QUEUE.size() == 4) {
                if (!pending.environmentOnly) return false;
                QUEUE.removeFirst();
            }
        }
        QUEUE.addLast(pending);
        LOCK.notifyAll();
        return true;
    }

    private static void complete(NavSnapshot sample) {
        try {
            sample.finishMs = SystemClock.elapsedRealtime();
            synchronized (LOCK) {
                if (!accepting || !entryReady || savePending || sample.generation != generation) return;
                String encoded = sample.encode(STORE.sessionId(), dropped, failures, lastReceiptSequence, lastReceiptStart, lastWrite, sample.finishMs);
                if (!enqueue(new Pending(sample, encoded))) return;
                probePendingGeneration = generation;
            }
            wakeProbe();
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
                if (!accepting || savePending) return;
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
                boolean diagnosticGateChanged = latestGate != allowed;
                latestGate = allowed;
                if (diagnosticGateChanged) diagnosticEvent(0, 20, allowed ? 1 : 0, callbackCount, 0, 0);
                if (!allowed) { lastValidSample = 0; detail = "SR暂未发送，等候恢复"; }
                long permitEpoch = allowed ? gateEpoch : -1;
                if (now < retryAt || (lastHealth != 0 && now - lastHealth < 1000)) return permitEpoch;
                lastHealth = now;
                String init = helperBoolean(helper, "isUnityInitFinished");
                String paused = helperBoolean(helper, "mIsUnityPaused");
                String current = helperBoolean(helper, "mCurrSrStatus");
                String record = "{\"schema_version\":1,\"kind\":\"health\",\"session\":\"" + STORE.sessionId()
                    + "\",\"generation\":" + generation + ",\"elapsed_ms\":" + now + ",\"callback_count\":"
                    + callbackCount + ",\"worker_count\":" + workerCount + ",\"gate\":" + allowed
                    + ",\"initialized\":" + init + ",\"paused\":" + paused + ",\"current_sr\":" + current
                    + ",\"failures\":" + failures + ",\"dropped\":" + dropped + "}\n";
                if (record.length() > 512) { failures++; return -1; }
                record = appendDiagnostics(record, 512, 0, false);
                health = new Pending(record, generation, now);
                if (!allowed) { lastValidSample = 0; detail = "SR暂未发送，等候恢复"; }
                LOCK.notifyAll();
                return permitEpoch;
            }
        } catch (Throwable failure) { captureFailure(); }
        return -1;
    }


    // All diagnostics are best-effort and independent from failures/valid/health state.
    // Event columns: ordinal, elapsed, token, thread, depth, phase, activeWorkers,
    // overlapEpoch, generation, gateEpoch, stateBits, a, b, c, d.
    private static long diagnosticBits() {
        return (loaded ? 1 : 0) | (intent ? 2 : 0) | (accepting ? 4 : 0)
            | (entryReady ? 8 : 0) | (savePending ? 16 : 0) | (latestGate ? 32 : 0);
    }

    private static int diagnosticSlot(long token) {
        for (int i = 0; i < DIAG_ACTIVE.length; i++) if (DIAG_ACTIVE[i][0] == token && token != 0) return i;
        return -1;
    }

    // Caller already holds LOCK. Disabled/newly enabled peers not tracked are explicit in unknown_active.
    private static long diagnosticEnter(NavSnapshot sample) {
        try {
            if (!accepting || !entryReady || savePending) return 0;
            if (diagToken == Long.MAX_VALUE) { diagErrors++; return 0; }
            long token = ++diagToken, thread = Thread.currentThread().getId();
            int depth = 1, free = -1;
            for (int i = 0; i < DIAG_ACTIVE.length; i++) {
                if (DIAG_ACTIVE[i][0] == 0) { if (free < 0) free = i; }
                else if (DIAG_ACTIVE[i][1] == thread) depth = Math.max(depth, (int) DIAG_ACTIVE[i][2] + 1);
            }
            if (free < 0) diagSlotOverflow++;
            else { DIAG_ACTIVE[free][0] = token; DIAG_ACTIVE[free][1] = thread; DIAG_ACTIVE[free][2] = depth; }
            diagnosticEvent(token, 1, sample == null ? 0 : sample.sequence,
                sample == null ? -1 : sample.generation, sample == null ? -1 : sample.gateEpoch, free < 0 ? -1 : depth);
            return token;
        } catch (Throwable ignored) { diagErrors++; return 0; }
    }

    private static void diagnosticExit(long token, boolean overlap) {
        try {
            if (token == 0) return;
            diagnosticEvent(token, 8, overlap ? 1 : 0, 0, 0, 0);
            int slot = diagnosticSlot(token);
            if (slot >= 0) DIAG_ACTIVE[slot][0] = 0;
        } catch (Throwable ignored) { diagErrors++; }
    }

    private static long diagnosticCurrent() {
        try {
            synchronized (LOCK) {
                long thread = Thread.currentThread().getId(), token = 0, depth = 0;
                int tracked = 0;
                for (long[] slot : DIAG_ACTIVE) if (slot[0] != 0) {
                    tracked++;
                    if (slot[1] == thread && slot[2] > depth) { token = slot[0]; depth = slot[2]; }
                }
                // An untracked nested worker must never inherit its parent's output token.
                return activeWorkers > tracked ? 0 : token;
            }
        } catch (Throwable ignored) { synchronized (LOCK) { diagErrors++; } return 0; }
    }

    private static void diagnosticPhase(long token, int phase, long a, long b) {
        try { synchronized (LOCK) { if (token != 0) diagnosticEvent(token, phase, a, b, 0, 0); } }
        catch (Throwable ignored) { synchronized (LOCK) { diagErrors++; } }
    }

    private static void diagnosticEvent(long token, int phase, long a, long b, long c, long d) {
        try {
            // Called only under the existing controller LOCK; no file/extra thread/queue.
            if (token == 0 && (!accepting || !entryReady || savePending) && phase != 21 && phase != 22) return;
            if (diagOrdinal == Long.MAX_VALUE) { diagErrors++; return; }
            long[] event = DIAG_EVENTS[diagHead];
            int slot = diagnosticSlot(token);
            event[0] = ++diagOrdinal; event[1] = SystemClock.elapsedRealtime(); event[2] = token;
            event[3] = Thread.currentThread().getId(); event[4] = slot < 0 ? -1 : DIAG_ACTIVE[slot][2];
            event[5] = phase; event[6] = activeWorkers; event[7] = overlapEpoch;
            event[8] = generation; event[9] = gateEpoch; event[10] = diagnosticBits();
            event[11] = a; event[12] = b; event[13] = c; event[14] = d;
            diagHead = (diagHead + 1) % DIAG_EVENTS.length;
            if (diagSize < DIAG_EVENTS.length) diagSize++; else diagOverwritten++;
        } catch (Throwable ignored) { diagErrors++; }
    }

    private static void diagnosticWriteBefore() {
        try { diagWriteBefore = lastValidSample; }
        catch (Throwable ignored) { diagErrors++; }
    }

    private static void diagnosticWrite(Pending pending, long start, long end, int outcome) {
        try {
            if (pending.environmentOnly) return;
            long mask = (pending.valid ? 0 : 1) | (latestGate ? 0 : 2)
                | (pending.gateEpoch == gateEpoch ? 0 : 4) | (end - pending.callbackMs > 3000 ? 8 : 0);
            diagnosticEvent(0, 30, pending.sequence, outcome, lastValidSample, lastWrite);
            if (pending.healthOnly) return;
            DIAG_WRITE[0] = pending.sequence; DIAG_WRITE[1] = pending.generation; DIAG_WRITE[2] = pending.gateEpoch;
            DIAG_WRITE[3] = pending.valid ? 1 : 0; DIAG_WRITE[4] = start; DIAG_WRITE[5] = end;
            DIAG_WRITE[6] = outcome; DIAG_WRITE[7] = generation; DIAG_WRITE[8] = gateEpoch;
            DIAG_WRITE[9] = diagnosticBits();
            DIAG_WRITE[10] = outcome <= 3 ? lastValidSample : diagWriteBefore;
            DIAG_WRITE[11] = lastValidSample; DIAG_WRITE[12] = lastWrite;
            DIAG_WRITE[13] = pending.callbackMs; DIAG_WRITE[14] = mask; DIAG_WRITE[15] = diagOrdinal;
        } catch (Throwable ignored) { diagErrors++; }
    }

    // Preserve the original JSON verbatim if no diagnostic fits. Never sacrifice a sample/health record.
    static String appendDiagnostics(String record, int maximumBytes, long sampleToken, boolean events) {
        try {
            synchronized (LOCK) {
                int suffix = record.endsWith("}\n") ? 2 : -1;
                int room = Math.min(6144, maximumBytes - record.length());
                if (suffix < 0) { diagOmittedRecords++; return record; }
                if (!events) {
                    String summary = ",\"diagnostics\":{\"v\":1,\"last\":" + diagOrdinal
                        + ",\"lost\":" + diagOverwritten + ",\"slots\":" + diagSlotOverflow
                        + ",\"omit\":" + diagOmittedRecords + ",\"err\":" + diagErrors + "}";
                    if (summary.length() > room) { diagOmittedRecords++; return record; }
                    return record.substring(0, record.length() - suffix) + summary + "}\n";
                }
                if (room < 1200) { diagOmittedRecords++; return record; }
                int tracked = 0;
                for (long[] slot : DIAG_ACTIVE) if (slot[0] != 0) tracked++;
                StringBuilder active = new StringBuilder();
                int activeEmitted = 0;
                for (long[] slot : DIAG_ACTIVE) if (slot[0] != 0) {
                    String row = "[" + slot[0] + "," + slot[1] + "," + slot[2] + "]";
                    if (active.length() + row.length() > 1024) break;
                    if (activeEmitted++ != 0) active.append(','); active.append(row);
                }
                StringBuilder rows = new StringBuilder();
                int emitted = 0;
                if (events) for (int n = 0; n < diagSize; n++) {
                    int index = (diagHead - 1 - n + DIAG_EVENTS.length) % DIAG_EVENTS.length;
                    long[] row = DIAG_EVENTS[index];
                    StringBuilder cell = new StringBuilder("[");
                    for (int i = 0; i < row.length; i++) { if (i != 0) cell.append(','); cell.append(row[i]); }
                    cell.append(']');
                    // Reserve summary and write-receipt tail before accepting another entire row.
                    if (rows.length() + cell.length() + active.length() + 1024 > room) break;
                    if (emitted++ != 0) rows.append(','); rows.append(cell);
                }
                StringBuilder out = new StringBuilder(",\"diagnostics\":{\"v\":1,\"worker\":").append(sampleToken)
                    .append(",\"last\":").append(diagOrdinal).append(",\"retained\":").append(diagSize)
                    .append(",\"overwritten\":").append(diagOverwritten)
                    .append(",\"omitted\":").append(events ? diagSize - emitted : diagSize)
                    .append(",\"slot_overflow\":").append(diagSlotOverflow)
                    .append(",\"errors\":").append(diagErrors).append(",\"records_omitted\":").append(diagOmittedRecords)
                    .append(",\"unknown_active\":").append(Math.max(0, activeWorkers - tracked))
                    .append(",\"active_omitted\":").append(tracked - activeEmitted)
                    .append(",\"active\":[").append(active).append(']');
                if (events) {
                    out.append(",\"order\":\"newest_first\",\"events\":[").append(rows).append("],\"write\":[");
                    for (int i = 0; i < DIAG_WRITE.length; i++) { if (i != 0) out.append(','); out.append(DIAG_WRITE[i]); }
                    out.append(']');
                }
                out.append('}');
                if (out.length() > room) { diagOmittedRecords++; return record; }
                return record.substring(0, record.length() - suffix) + out + "}\n";
            }
        } catch (Throwable ignored) { synchronized (LOCK) { diagErrors++; diagOmittedRecords++; } return record; }
    }

    private static String helperBoolean(Object helper, String name) {
        try {
            java.lang.reflect.Field field = helper.getClass().getDeclaredField(name);
            field.setAccessible(true);
            return Boolean.toString(field.getBoolean(helper));
        } catch (Exception failure) { return "null"; }
    }
}




