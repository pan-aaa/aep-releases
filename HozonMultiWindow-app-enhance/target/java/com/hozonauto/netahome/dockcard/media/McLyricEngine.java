package com.hozonauto.netahome.dockcard.media;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import com.hozonauto.netahome.dockcard.media.sources.SelectionGuard;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;

/** Main-thread state machine; native windows and timed provider documents never overwrite each other. */
public final class McLyricEngine {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final long NATIVE_LEASE_MS = 30000L;
    private static volatile LyricHost host;
    private static volatile LyricProtocol.Track track;
    private static long generation, progressMs, positionAtMs, nativeAtMs, nativeLineAtMs;
    private static long nativeDurationMs = 8000L, lastDiagnosticMs;
    private static boolean playing;
    private static boolean explicitPlayback, metadataFallback = true;
    private static final AtomicLong INGRESS = new AtomicLong();
    private static LyricDocument nativeWindow, providerDocument;
    private static int nativeIndex = -1;
    private static long nativeLineProgressMs;
    private static LyricProtocol.Session session;
    private static long trackIngress = -1, historicalObservation, historicalAttempt = -1;
    private static long historicalProgressReceiptMs = -1;
    private static boolean historicalAwaitProgress;
    private static HistoricalLyricProvider.Sample historicalSample;
    // This registration belongs only to the existing historical implementation.
    private static final HistoricalLyricProvider HISTORICAL = new HistoricalLyricProvider(
            new HistoricalLyricProvider.PlaybackReader() {
                @Override public HistoricalLyricProvider.Sample read(LyricProtocol.Track captured) {
                    return host != null && host.root.isAttachedToWindow() && captured == track
                            && trackIngress == INGRESS.get() ? historicalSample : null;
                }
            });
    private static final Runnable INVALIDATE = new Runnable() {
        @Override public void run() {
            if (track != null && trackIngress != INGRESS.get()) clearTrack(1);
            render();
        }
    };
    private static PendingState pendingState;
    private static PendingNative pendingNative;
    private static final Runnable APPLY_NATIVE = new Runnable() {
        @Override public void run() {
            PendingNative update;
            synchronized (McLyricEngine.class) { update = pendingNative; pendingNative = null; }
            if (update == null) return;
            if (update.revision != INGRESS.get() || !SelectionGuard.accepts(update.selection)
                    || !SelectionGuard.permitsAnonymousOem()
                    || SystemClock.elapsedRealtime() - update.receivedMs > 5000L) {
                LyricDiagnostics.record(LyricDiagnostics.NATIVE_REJECTED, update.diagnosticTrace); return;
            }
            try {
                if (host == null) {
                    if (update.identity == null) LyricHost.deliverNative(update.document == null ? -1 : update.index,
                            update.document == null ? null : update.document.lines());
                    return;
                }
                refreshTrack();
                if (update.identity == null || update.identity != track) {
                    LyricDiagnostics.record(LyricDiagnostics.NATIVE_REJECTED, update.diagnosticTrace); return;
                }
                acceptNative(update.document, update.index);
                LyricDiagnostics.record(LyricDiagnostics.NATIVE_ACCEPTED, update.diagnosticTrace);
                LyricHost.deliverNative(update.document == null ? -1 : update.index,
                        update.document == null ? null : update.document.lines());
            } catch (ReflectiveOperationException | RuntimeException error) {
                diagnostic("native_delivery", error);
            }
        }
    };
    private static final Runnable EXPIRY = new Runnable() {
        @Override public void run() { render(); }
    };
    private static final Runnable APPLY_STATE = new Runnable() {
        @Override public void run() {
            PendingState update;
            synchronized (McLyricEngine.class) { update = pendingState; pendingState = null; }
            if (update == null || update.revision != INGRESS.get()
                    || !SelectionGuard.accepts(update.selection) || !SelectionGuard.permitsAnonymousOem()) return;
            try { if (host != null) refreshTrack(); }
            catch (ReflectiveOperationException | RuntimeException error) {
                clearTrack(9); diagnostic("playback_track", error); return;
            }
            if (update != null && update.identity == track && track != null && update.source == track.source) {
                explicitPlayback = true;
                long age = Math.max(0L, SystemClock.elapsedRealtime() - update.receivedMs);
                setPosition(update.positionMs + (update.playing ? age : 0L), update.playing);
                captureHistorical(update.receivedMs, update.positionMs, update.playing); render();
            }
        }
    };
    private McLyricEngine() { }

    /** Called after all holder fields have been initialized. Never throws into OEM playback. */
    public static void bind(Object owner) {
        if (!mainThread() || owner == null) return;
        LyricHealth.startup();
        try {
            if (host != null && host.holder.get() != owner) release(host);
            if (host == null) host = new LyricHost(owner);
            refreshTrack(); render();
        } catch (ReflectiveOperationException | RuntimeException error) {
            if (host != null) release(host);
            LyricHealth.failed();
            diagnostic("bind", error);
        }
    }

    /** Restore temporary native visibility before an OEM update computes its own state. */
    public static void beforeHostUpdate(Object owner) {
        if (mainThread() && host != null && host.holder.get() == owner) host.restore();
    }

    public static void afterHostUpdate(Object owner) {
        if (!mainThread()) return;
        try { if (host == null && !LyricHost.attached(owner)) { LyricHealth.unattached();return; } }
        catch (ReflectiveOperationException | RuntimeException error) { diagnostic("host_attach", error); return; }
        bind(owner);
    }

    /** Source selection signal invalidates immediately; metadata is accepted only from the current source. */
    public static void onSourceChanged(int source) {
        if (!mainThread()) return;
        if (track != null && track.source != source) { historicalAwaitProgress = false; clearTrack(3); }
        render();
    }

    /** Capture identity and bounded immutable text before the OEM Binder-to-main queue. */
    public static void queueNativeLyric(int index, List<?> lines) {
        final OfflineMusicDiagnostics.Trace diagnosticTrace=OfflineMusicDiagnostics.current();
        try {
            LyricDiagnostics.record(LyricDiagnostics.NATIVE_RECEIVED, diagnosticTrace);
            if (!SelectionGuard.permitsAnonymousOem()) {
                LyricDiagnostics.record(LyricDiagnostics.NATIVE_REJECTED, diagnosticTrace); return;
            }
            LyricProtocol.Track identity = track;
            long revision = INGRESS.get();
            LyricDocument document = LyricDocument.window(lines, index);
            // Empty/malformed anonymous windows are not an identified CLEAR event.
            if (document == null) { LyricDiagnostics.record(LyricDiagnostics.NATIVE_REJECTED, diagnosticTrace); return; }
            synchronized (McLyricEngine.class) {
                pendingNative = new PendingNative(identity, revision, document, index);
                MAIN.removeCallbacks(APPLY_NATIVE);
                MAIN.post(APPLY_NATIVE);
            }
        } catch (RuntimeException error) { diagnostic("native_input", error); }
    }

    /** Metadata/source ingress invalidates queued timestamp-free events before OEM cache mutation. */
    public static synchronized void onNativeIngress() {
        INGRESS.incrementAndGet();
        HISTORICAL.cancelPending();
        MAIN.removeCallbacks(INVALIDATE); MAIN.post(INVALIDATE);
    }

    /** Protect the OEM progress runnable with the same enqueue-time identity fence. */
    public static Runnable guardProgressTask(final Runnable original) {
        final LyricProtocol.Track identity = track;
        final long revision = INGRESS.get();
        final long receivedMs = SystemClock.elapsedRealtime();
        return new Runnable() {
            @Override public void run() {
                try {
                    if (revision != INGRESS.get()) return;
                    if (host == null) { if (identity == null) original.run(); return; }
                    refreshTrack();
                    // Missing lyric metadata must not disable the OEM progress
                    // display. Null-to-null keeps the original task; onProgress
                    // still requires a real track before capturing provider data.
                    if (identity == track && revision == INGRESS.get()) {
                        historicalProgressReceiptMs = receivedMs;
                        try { original.run(); } finally { historicalProgressReceiptMs = -1; }
                    }
                } catch (ReflectiveOperationException | RuntimeException error) { diagnostic("progress_delivery", error); }
            }
        };
    }

    public static void onMetadataChanged(int source) {
        if (!mainThread() || host == null) return;
        try {
            if (source == LyricHost.source()) { refreshTrack(); render(); }
        } catch (ReflectiveOperationException | RuntimeException error) {
            clearTrack(9); diagnostic("metadata", error);
        }
    }

    public static void onMetadataRemoved(int source) {
        if (mainThread() && track != null && track.source == source) { clearTrack(4); render(); }
    }

    /** Explicit OEM seek handles even sub-five-second jumps; no playback command is sent here. */
    public static void onSeek(int source, int positionMs) {
        if (!mainThread() || track == null || track.source != source || positionMs < 0) return;
        INGRESS.incrementAndGet(); HISTORICAL.cancelPending();
        boolean active = playing;
        historicalAwaitProgress = true;
        clearTrack(5);
        try { refreshTrack(); }
        catch (ReflectiveOperationException | RuntimeException error) { diagnostic("historical_seek", error); }
        // The target is not an observed completion. Do not feed it to the provider.
        setPosition(positionMs, active); render();
    }

    private static void acceptNative(LyricDocument next, int index) {
        if (next == null) {
            // Invalid anonymous input cannot clear a valid full document.
            render(); return;
        }
        long now = SystemClock.elapsedRealtime();
        String before = nativeWindow == null ? "" : nativeWindow.lines().get(nativeIndex);
        String after = next.lines().get(index);
        if (nativeIndex != index || !before.equals(after)) {
            if (nativeLineAtMs > 0) nativeDurationMs = Math.max(2500L, Math.min(30000L, now - nativeLineAtMs));
            nativeLineAtMs = now;
            nativeLineProgressMs = positionNow();
        }
        nativeWindow = next; nativeIndex = index; nativeAtMs = now;
        metadataFallback = false;
        render();
    }

    public static void onProgress(int positionMs) {
        if (!mainThread() || host == null || positionMs < 0) return;
        try {
            refreshTrack();
            if (track == null) return;
            // Native windows have no timestamps: discard them on a backwards seek or a large jump.
            long expected = positionNow();
            if (positionMs < progressMs || Math.abs(positionMs - expected) > 5000L) {
                nativeWindow = null; nativeIndex = -1;
                metadataFallback = true;
            }
            long receivedMs = historicalProgressReceiptMs >= 0
                    ? historicalProgressReceiptMs : SystemClock.elapsedRealtime();
            long age = Math.max(0L, SystemClock.elapsedRealtime() - receivedMs);
            historicalAwaitProgress = false;
            setPosition(positionMs + (playing ? age : 0L), playing);
            captureHistorical(receivedMs, positionMs, playing); render();
        } catch (ReflectiveOperationException | RuntimeException error) { diagnostic("progress", error); }
    }

    /** Binder callback captures identity before posting; only one pending state event is retained. */
    public static void onPlaybackState(int source, boolean active) {
        OfflineMusicDiagnostics.record(26,0,OfflineMusicDiagnostics.source(source));
        LyricProtocol.Track identity = track;
        if (identity == null || identity.source != source) return;
        synchronized (McLyricEngine.class) {
            pendingState = new PendingState(identity, source, active);
            MAIN.removeCallbacks(APPLY_STATE);
            MAIN.post(APPLY_STATE);
        }
    }

    private static void refreshTrack() throws ReflectiveOperationException {
        if (SelectionGuard.externalSelected()) { if (track != null) clearTrack(8); return; }
        long revision = INGRESS.get();
        int source = LyricHost.source();
        Object info = LyricHost.media(source);
        LyricProtocol.Track next = info == null ? null : LyricHost.track(source, info, generation + 1);
        if (revision != INGRESS.get()) return;
        if (next == null) { if (track != null) clearTrack(6); return; }
        if (!next.sameSong(track) || trackIngress != revision) {
            clearTrack(7);
            long receivedMs = SystemClock.elapsedRealtime();
            long position = ((Integer) LyricHost.call(info, "getProgress")).longValue();
            boolean active = ((Boolean) LyricHost.call(info, "isPlaying")).booleanValue();
            synchronized (McLyricEngine.class) {
                if (revision != INGRESS.get()) return;
                track = new LyricProtocol.Track(source, next.id, next.title, next.artist, next.album,
                        next.durationMs, generation);
                trackIngress = revision;
                healthChanged();
            }
            setPosition(position, active);
            // Historical receipt of OEM metadata, not a source-atomic sample for strict admission.
            if (!historicalAwaitProgress) captureHistorical(receivedMs, position, active);
        } else if (!explicitPlayback && session == null) {
            boolean active = ((Boolean) LyricHost.call(info, "isPlaying")).booleanValue();
            if (active != playing) setPosition(positionNow(), active);
        }
    }

    private static void clearTrack(int diagnosticReason) {
        if(host!=null) { host.health.lastClear=diagnosticReason;host.health.display=LyricHealth.CLEARED; }
        if (track != null) OfflineMusicDiagnostics.record(23,0,OfflineMusicDiagnostics.track(track));
        generation++;
        track = null; trackIngress = -1; historicalSample = null; historicalAttempt = -1;
        nativeWindow = null; providerDocument = null; nativeIndex = -1;
        progressMs = 0; positionAtMs = 0; nativeAtMs = 0; nativeLineAtMs = 0;
        nativeLineProgressMs = 0; nativeDurationMs = 8000L; playing = false;
        explicitPlayback = false; metadataFallback = true;
        if (session != null) session.closed = true;
        session = null;
        HISTORICAL.stop();
        MAIN.removeCallbacks(EXPIRY);
        synchronized (McLyricEngine.class) {
            pendingState = null; pendingNative = null;
            MAIN.removeCallbacks(APPLY_STATE); MAIN.removeCallbacks(APPLY_NATIVE);
        }
        if (host != null) { host.restore(); host.view.clear(); }
    }

    private static long positionNow() {
        long value = progressMs;
        if (playing) value += Math.max(0L, SystemClock.elapsedRealtime() - positionAtMs);
        LyricProtocol.Track current = track;
        return current != null && current.durationMs > 0 ? Math.min(value, current.durationMs) : value;
    }

    private static void setPosition(long value, boolean active) {
        progressMs = Math.max(0L, value); playing = active; positionAtMs = SystemClock.elapsedRealtime();
    }

    static LyricProtocol.Session connect(String provider) {
        try { if (host != null) refreshTrack(); }
        catch (ReflectiveOperationException error) { throw new IllegalStateException("Unavailable host track", error); }
        if (host == null || !host.root.isAttachedToWindow() || track == null)
            throw new IllegalStateException("No attached current track");
        synchronized (McLyricEngine.class) {
            if (trackIngress != INGRESS.get()) throw new IllegalStateException("Ingress changed");
            if (session != null) { session.closed = true; providerDocument = null; }
            session = new LyricProtocol.Session(provider, track, trackIngress);
        }
        scheduleExpiry();
        return session;
    }

    static boolean submit(LyricProtocol.Session sender, long sequence, int kind, int state,
                          long position, String lrc) {
        try { if (host != null) refreshTrack(); }
        catch (ReflectiveOperationException | RuntimeException error) {
            clearTrack(9); diagnostic("provider_track", error); return false;
        }
        if (host == null || !host.root.isAttachedToWindow() || sender != session || sender.closed
                || sender.track != track || sender.ingress != INGRESS.get()) return false;
        if (SystemClock.elapsedRealtime() - sender.lastReceivedMs >= LyricProtocol.LEASE_MS) {
            disconnect(sender); return false;
        }
        LyricDocument document = null;
        if (kind == LyricProtocol.DOCUMENT) {
            document = LyricDocument.parse(lrc);
            if (document == null) return false;
        }
        synchronized (McLyricEngine.class) {
            long now = SystemClock.elapsedRealtime();
            if (sender != session || sender.closed || sender.track != track || sender.ingress != INGRESS.get()
                    || now - sender.lastReceivedMs >= LyricProtocol.LEASE_MS) return false;
            sender.lastSequence = sequence; sender.lastReceivedMs = now;
            if (kind != LyricProtocol.DISCONNECT) {
                if (kind == LyricProtocol.DOCUMENT) providerDocument = document;
                else if (kind == LyricProtocol.CLEAR) providerDocument = null;
                if (position < progressMs || Math.abs(position - positionNow()) > 5000L) {
                    nativeWindow = null; nativeIndex = -1; metadataFallback = true;
                }
                setPosition(position, state == LyricProtocol.PLAYING);
                if (state == LyricProtocol.STOPPED) {
                    providerDocument = null; nativeWindow = null; nativeIndex = -1; metadataFallback = true;
                }
            }
        }
        if (kind == LyricProtocol.DISCONNECT) { disconnect(sender); return true; }
        render(); return true;
    }

    static void disconnect(LyricProtocol.Session sender) {
        sender.closed = true;
        if (sender == session) { session = null; providerDocument = null; restorePlayback(); render(); }
    }

    private static void restorePlayback() {
        try { if (host != null) refreshTrack(); }
        catch (ReflectiveOperationException | RuntimeException error) { clearTrack(9); diagnostic("playback_restore", error); }
    }

    /** Main-thread cached health only. Never refreshes metadata, samples a source or controls playback. */
    static void healthChanged() { if(host!=null) host.health.changed(); }
    static void healthState(LyricHealth.State s) {
        long[] facts=com.hozonauto.netahome.dockcard.media.sources.SourceCapabilities.diagnosticState(SelectionGuard.current());
        s.capabilityState=(int)facts[0];s.factsGeneration=facts[1];s.statusGeneration=facts[2];
        if(SelectionGuard.externalSelected()) { ExternalLyrics.healthState(s);return; }
        s.route=SelectionGuard.current().uiId==0?0:1;
        LyricProtocol.Track current=track;
        s.trace=current==null?OfflineMusicDiagnostics.current():OfflineMusicDiagnostics.track(current);
        s.metadata=LyricHealth.readiness(current);
        s.playback=current==null?1:playing?3:2;
        s.sampleAge=historicalAwaitProgress?6:historicalSample==null?0:
                LyricHealth.age(historicalSample.observedElapsedMs,SystemClock.elapsedRealtime());
        HISTORICAL.healthState(s);
        LyricDocument doc=nativeWindow!=null?nativeWindow:providerDocument;
        if(doc!=null) { s.document=doc==nativeWindow?1:2;s.rows=LyricHealth.bucket(doc.lines().size()); }
    }
    static void render() {
        if (!mainThread() || host == null) return;
        if (SelectionGuard.externalSelected()) {
            if (track != null) clearTrack(8);
            ExternalLyrics.present(host);
            LyricDiagnostics.record(LyricDiagnostics.EXTERNAL_ROUTE);
            return;
        }
        ExternalLyrics.stop();
        if (track != null && trackIngress != INGRESS.get()) clearTrack(1);
        ensureHistoricalProvider();
        long now = SystemClock.elapsedRealtime();
        if (session != null && now - session.lastReceivedMs >= LyricProtocol.LEASE_MS) {
            session.closed = true; session = null; providerDocument = null;
            restorePlayback();
        }
        if (nativeWindow != null && now - nativeAtMs >= NATIVE_LEASE_MS) {
            nativeWindow = null; nativeIndex = -1; metadataFallback = true;
        }
        LyricDocument selected = nativeWindow != null ? nativeWindow : providerDocument;
        long lyricPosition = documentPositionNow();
        int index = selected == null ? -1 : selected == nativeWindow ? nativeIndex : selected.indexAt(lyricPosition);
        long duration = selected == nativeWindow ? nativeDurationMs
                : selected == null ? 8000L : selected.lineDuration(index, track == null ? 0 : track.durationMs);
        long elapsed = selected == nativeWindow ? Math.max(0, positionNow() - nativeLineProgressMs)
                : selected == null ? 0 : selected.elapsedInLine(index, lyricPosition);
        synchronized (McLyricEngine.class) {
            boolean current = track != null && trackIngress == INGRESS.get();
            host.present(current ? selected : null, current ? index : -1, duration, elapsed, playing,
                    generation, metadataFallback || !current, track);
        }
        scheduleExpiry();
    }

    /** Explicit selected external adapter; anonymous OEM ingress stays unchanged. */
    public static void refreshExternal() { if (mainThread()) render(); }

    private static void scheduleExpiry() {
        MAIN.removeCallbacks(EXPIRY);
        long now = SystemClock.elapsedRealtime(), deadline = Long.MAX_VALUE;
        if (session != null) deadline = Math.min(deadline, session.lastReceivedMs + LyricProtocol.LEASE_MS);
        if (nativeWindow != null) deadline = Math.min(deadline, nativeAtMs + NATIVE_LEASE_MS);
        if (playing && nativeWindow == null && providerDocument != null) {
            long delay = providerDocument.nextChangeDelay(documentPositionNow());
            if (delay != Long.MAX_VALUE) deadline = Math.min(deadline, now + delay);
        }
        if (host != null && deadline != Long.MAX_VALUE) MAIN.postDelayed(EXPIRY, Math.max(1L, deadline - now));
    }

    private static void captureHistorical(long observed, long position, boolean active) {
        if (track == null || trackIngress != INGRESS.get() || historicalObservation == Long.MAX_VALUE
                || observed < 0 || position < 0 || position > Integer.MAX_VALUE
                || (track.durationMs > 0 && position > track.durationMs)) return;
        historicalSample = new HistoricalLyricProvider.Sample(track, ++historicalObservation, observed,
                active ? LyricProtocol.PLAYING : LyricProtocol.PAUSED, position);
    }

    private static void ensureHistoricalProvider() {
        if (host == null || !host.root.isAttachedToWindow() || track == null || historicalAwaitProgress
                || trackIngress != INGRESS.get() || historicalSample == null
                || HISTORICAL.runningFor(track) || (session != null && !session.closed)
                || historicalAttempt == historicalSample.sequence) return;
        historicalAttempt = historicalSample.sequence;
        HISTORICAL.start(host.root.getContext().getApplicationContext(), track);
    }

    private static long documentPositionNow() {
        long value = positionNow();
        // Original empirical +500ms is applied only here, never to playback or incoming timestamps.
        if (session != null && "historical.metadata.search".equals(session.provider)) value += 500L;
        return track != null && track.durationMs > 0 ? Math.min(value, track.durationMs) : value;
    }

    static void release(LyricHost target) {
        release(target, false);
    }

    static void release(LyricHost target, boolean reattach) {
        if (host != target) return;
        ExternalLyrics.stop();
        clearTrack(10); host = null; target.dispose(reattach);
    }

    private static boolean mainThread() { return Looper.myLooper() == Looper.getMainLooper(); }

    static void diagnostic(String code, Throwable error) {
        long now = SystemClock.elapsedRealtime();
        if (now - lastDiagnosticMs < 5000L) return;
        lastDiagnosticMs = now;
        // No lyric text, metadata, external file or exception-handler replacement.
        Log.w("McLyricEngine", code + ":" + error.getClass().getSimpleName());
    }

    private static final class PendingState {
        final SelectionGuard.Stamp selection = SelectionGuard.current();
        final LyricProtocol.Track identity;
        final int source;
        final boolean playing;
        final long revision, receivedMs, positionMs;
        PendingState(LyricProtocol.Track key, int src, boolean active) {
            identity = key; source = src; playing = active; revision = INGRESS.get();
            receivedMs = SystemClock.elapsedRealtime(); positionMs = positionNow();
        }
    }

    private static final class PendingNative {
        final SelectionGuard.Stamp selection = SelectionGuard.current();
        final OfflineMusicDiagnostics.Trace diagnosticTrace=OfflineMusicDiagnostics.capture(selection);
        final LyricProtocol.Track identity;
        final long revision, receivedMs;
        final LyricDocument document;
        final int index;
        PendingNative(LyricProtocol.Track key, long version, LyricDocument text, int row) {
            identity = key; revision = version; document = text; index = row;
            receivedMs = SystemClock.elapsedRealtime();
        }
    }
}
