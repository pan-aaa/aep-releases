package com.hozonauto.netahome.dockcard.media;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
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
    private static long trackIngress = -1;
    private static volatile long seekBarrier = -1;
    private static volatile int lastSource = -1, expectedSource = -1;
    private static int seekSource = -1;
    private static LyricProtocol.Track qqMetadata, neteaseMetadata;
    private static NativeLyricAdapter qqAdapter, neteaseAdapter, activeAdapter;
    private static LyricProtocol.Track adapterTrack, adapterAttempt;
    private static boolean adapterStopping;
    private static final Runnable INVALIDATE = new Runnable() {
        @Override public void run() {
            if (track != null && trackIngress != INGRESS.get()) clearTrack();
            render();
        }
    };
    private static PendingState pendingState;
    private static PendingNative pendingNative;
    private static final Runnable APPLY_NATIVE = new Runnable() {
        @Override public void run() {
            PendingNative update;
            synchronized (McLyricEngine.class) { update = pendingNative; pendingNative = null; }
            if (update == null || update.revision != INGRESS.get()
                    || SystemClock.elapsedRealtime() - update.receivedMs > 5000L) return;
            try {
                // The legacy window has no song identity. Keep it out of native-first sources.
                if (nativeFirstSource(LyricHost.source())) return;
                if (host == null) {
                    if (update.identity == null) LyricHost.deliverNative(update.document == null ? -1 : update.index,
                            update.document == null ? null : update.document.lines());
                    return;
                }
                refreshTrack();
                if (update.identity == null || update.identity != track) return;
                acceptNative(update.document, update.index);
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
            if (update == null || update.revision != INGRESS.get()) return;
            try { if (host != null) refreshTrack(); }
            catch (ReflectiveOperationException | RuntimeException error) {
                clearTrack(); diagnostic("playback_track", error); return;
            }
            if (update != null && update.identity == track && track != null && update.source == track.source) {
                explicitPlayback = true;
                setPosition(positionNow(), update.playing); render();
            }
        }
    };
    private McLyricEngine() { }

    /** Called after all holder fields have been initialized. Never throws into OEM playback. */
    public static void bind(Object owner) {
        if (!mainThread() || owner == null) return;
        try {
            if (host != null && host.holder.get() != owner) release(host);
            if (host == null) host = new LyricHost(owner);
            refreshTrack(); render();
        } catch (ReflectiveOperationException | RuntimeException error) {
            if (host != null) release(host);
            diagnostic("bind", error);
        }
    }

    /** Restore temporary native visibility before an OEM update computes its own state. */
    public static void beforeHostUpdate(Object owner) {
        if (mainThread() && host != null && host.holder.get() == owner) host.restore();
    }

    public static void afterHostUpdate(Object owner) {
        if (!mainThread()) return;
        try { if (host == null && !LyricHost.attached(owner)) return; }
        catch (ReflectiveOperationException | RuntimeException error) { diagnostic("host_attach", error); return; }
        bind(owner);
    }

    /** Source selection signal invalidates immediately; metadata is accepted only from the current source. */
    public static void onSourceChanged(int source) {
        if (!mainThread()) return;
        synchronized (McLyricEngine.class) {
            if (seekSource >= 0 && seekSource != source) { seekSource = -1; seekBarrier = -1; }
        }
        if (track != null && track.source != source) clearTrack();
        render();
    }

    /** Capture identity and bounded immutable text before the OEM Binder-to-main queue. */
    public static void queueNativeLyric(int index, List<?> lines) {
        try {
            LyricProtocol.Track identity = track;
            long revision = INGRESS.get();
            LyricDocument document = LyricDocument.window(lines, index);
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
        QqNativeLyricAdapter.nativeIngress();
        MAIN.removeCallbacks(INVALIDATE); MAIN.post(INVALIDATE);
    }

    /** Snapshot the parcel's metadata at receipt; do not re-read the mutating OEM cache. */
    public static synchronized void onNativeMetadataIngress(Object info) {
        onNativeIngress();
        try {
            if (info == null) return;
            int source = ((Integer) LyricHost.call(info, "getSourceType")).intValue();
            if (!nativeFirstSource(source)) return;
            LyricProtocol.Track snapshot = LyricHost.track(source, info, 0L);
            if (source == 5) qqMetadata = snapshot; else neteaseMetadata = snapshot;
            if (source == seekSource) { seekSource = -1; seekBarrier = -1; }
        } catch (ReflectiveOperationException | RuntimeException error) {
            qqMetadata = null; neteaseMetadata = null;
            diagnostic("metadata_snapshot", error);
        }
    }

    public static synchronized void onNativeSourceIngress(int source) {
        expectedSource = source;
        onNativeIngress();
    }

    /** Called by an implemented, authorized native endpoint on the UI thread. */
    public static void installNativeAdapter(int source, NativeLyricAdapter adapter) {
        LyricProtocol.requireLocalMain();
        if (!nativeFirstSource(source)) throw new IllegalArgumentException("Unsupported native source");
        NativeLyricAdapter previous = source == 5 ? qqAdapter : neteaseAdapter;
        if (previous == adapter) return;
        if (previous == activeAdapter) stopNativeAdapter();
        if (source == 5) qqAdapter = adapter; else neteaseAdapter = adapter;
        adapterAttempt = null;
        startNativeAdapter();
    }

    private static void startNativeAdapter() {
        if (adapterStopping || activeAdapter != null || host == null || track == null || adapterAttempt == track
                || !host.root.isAttachedToWindow() || trackIngress != INGRESS.get()
                || seekBarrier >= 0) return;
        NativeLyricAdapter candidate = track.source == 5 ? qqAdapter : track.source == 8 ? neteaseAdapter : null;
        if (candidate == null) return;
        // Set before start: a synchronous connect/submit must not recursively start again.
        activeAdapter = candidate; adapterTrack = track; adapterAttempt = track;
        try { candidate.start(host.root.getContext().getApplicationContext(), adapterTrack); }
        catch (RuntimeException error) { stopNativeAdapter(); diagnostic("native_start", error); }
    }

    private static void stopNativeAdapter() {
        NativeLyricAdapter previous = activeAdapter;
        activeAdapter = null; adapterTrack = null;
        if (previous == null) return;
        adapterStopping = true;
        try { previous.stop(); }
        catch (RuntimeException error) { diagnostic("native_stop", error); }
        finally { adapterStopping = false; }
    }

    /** Protect the OEM progress runnable with the same enqueue-time identity fence. */
    public static Runnable guardProgressTask(final Runnable original) {
        final LyricProtocol.Track identity = track;
        final long revision = INGRESS.get();
        return new Runnable() {
            @Override public void run() {
                try {
                    if (revision != INGRESS.get()) return;
                    if (host == null) { if (identity == null) original.run(); return; }
                    refreshTrack();
                    if (identity != null && identity == track && revision == INGRESS.get()) original.run();
                } catch (ReflectiveOperationException | RuntimeException error) { diagnostic("progress_delivery", error); }
            }
        };
    }

    public static void onMetadataChanged(int source) {
        if (!mainThread() || host == null) return;
        try {
            if (source == LyricHost.source()) { refreshTrack(); render(); }
        } catch (ReflectiveOperationException | RuntimeException error) {
            clearTrack(); diagnostic("metadata", error);
        }
    }

    public static void onMetadataRemoved(int source) {
        if (!mainThread()) return;
        synchronized (McLyricEngine.class) {
            if (source == 5) qqMetadata = null;
            if (source == 8) neteaseMetadata = null;
            if (nativeFirstSource(source)) onNativeIngress();
        }
        if (track != null && track.source == source) { clearTrack(); render(); }
    }

    /** Explicit OEM seek handles even sub-five-second jumps; no playback command is sent here. */
    public static void onSeek(int source, int positionMs) {
        if (!mainThread() || track == null || track.source != source || positionMs < 0) return;
        synchronized (McLyricEngine.class) {
            INGRESS.incrementAndGet();
            if (nativeFirstSource(source)) { seekSource = source; seekBarrier = INGRESS.get(); }
        }
        if (nativeFirstSource(source)) {
            // No identified seek-completion transport exists yet. Stay silent until new metadata.
            clearTrack(); render(); return;
        }
        clearTrack();
        try { refreshTrack(); }
        catch (ReflectiveOperationException | RuntimeException error) { diagnostic("seek_track", error); }
        setPosition(positionMs, playing); render();
    }

    private static void acceptNative(LyricDocument next, int index) {
        if (next == null) {
            nativeWindow = null; nativeIndex = -1; metadataFallback = true; render(); return;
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
            if (track == null || nativeFirstSource(track.source)) return;
            // Native windows have no timestamps: discard them on a backwards seek or a large jump.
            long expected = positionNow();
            if (positionMs < progressMs || Math.abs(positionMs - expected) > 5000L) {
                nativeWindow = null; nativeIndex = -1;
                metadataFallback = true;
            }
            setPosition(positionMs, playing); render();
        } catch (ReflectiveOperationException | RuntimeException error) { diagnostic("progress", error); }
    }

    /** Binder callback captures identity before posting; only one pending state event is retained. */
    public static void onPlaybackState(int source, boolean active) {
        if (nativeFirstSource(source)) return; // Use identified adapter state for these sources.
        LyricProtocol.Track identity = track;
        if (identity == null || identity.source != source) return;
        synchronized (McLyricEngine.class) {
            pendingState = new PendingState(identity, source, active);
            MAIN.removeCallbacks(APPLY_STATE);
            MAIN.post(APPLY_STATE);
        }
    }

    private static void refreshTrack() throws ReflectiveOperationException {
        int source = LyricHost.source();
        long revision;
        LyricProtocol.Track next;
        Object info = null;
        synchronized (McLyricEngine.class) {
            revision = INGRESS.get();
            lastSource = source;
            if (nativeFirstSource(source)) {
                next = (expectedSource >= 0 && source != expectedSource) || seekBarrier >= 0
                        ? null : source == 5 ? qqMetadata : neteaseMetadata;
            } else {
                info = LyricHost.media(source);
                next = info == null ? null : LyricHost.track(source, info, generation + 1);
            }
        }
        if (next == null) { if (track != null) clearTrack(); return; }
        if (!next.sameSong(track) || trackIngress != revision) {
            clearTrack();
            synchronized (McLyricEngine.class) {
                if (revision != INGRESS.get()) return;
                track = new LyricProtocol.Track(source, next.id, next.title, next.artist, next.album,
                        next.durationMs, generation);
                trackIngress = revision;
            }
            if (!nativeFirstSource(source)) {
                setPosition(((Integer) LyricHost.call(info, "getProgress")).longValue(),
                        ((Boolean) LyricHost.call(info, "isPlaying")).booleanValue());
            }
        } else if (!nativeFirstSource(source) && !explicitPlayback && session == null) {
            boolean active = ((Boolean) LyricHost.call(info, "isPlaying")).booleanValue();
            if (active != playing) setPosition(positionNow(), active);
        }
    }

    private static void clearTrack() {
        QqNativeLyricAdapter.hostInvalidated();
        generation++;
        track = null; trackIngress = -1; adapterAttempt = null;
        nativeWindow = null; providerDocument = null; nativeIndex = -1;
        progressMs = 0; positionAtMs = 0; nativeAtMs = 0; nativeLineAtMs = 0;
        nativeLineProgressMs = 0; nativeDurationMs = 8000L; playing = false;
        explicitPlayback = false; metadataFallback = true;
        if (session != null) session.closed = true;
        session = null;
        stopNativeAdapter();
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
        if (adapterStopping || host == null || !host.root.isAttachedToWindow() || track == null)
            throw new IllegalStateException("No attached current track");
        synchronized (McLyricEngine.class) {
            if (trackIngress != INGRESS.get()) throw new IllegalStateException("Native ingress changed");
            if (session != null) { session.closed = true; providerDocument = null; }
            session = new LyricProtocol.Session(provider, track, trackIngress);
        }
        scheduleExpiry();
        return session;
    }

    static boolean submit(LyricProtocol.Session sender, long sequence, int kind, int state,
                          long position, String lrc) {
        if (sender.ingress != INGRESS.get()) return false;
        try { if (host != null) refreshTrack(); }
        catch (ReflectiveOperationException | RuntimeException error) {
            clearTrack(); diagnostic("provider_track", error); return false;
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
            // Parsing can race Binder ingress: validate again before committing any event.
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
        if (sender == session) {
            session = null; providerDocument = null;
            stopNativeAdapter(); restorePlayback(); render();
        }
    }

    private static void restorePlayback() {
        try { if (host != null) refreshTrack(); }
        catch (ReflectiveOperationException | RuntimeException error) { clearTrack(); diagnostic("playback_restore", error); }
    }

    static void render() {
        if (!mainThread() || host == null || adapterStopping) return;
        if (track != null && trackIngress != INGRESS.get()) clearTrack();
        startNativeAdapter();
        long now = SystemClock.elapsedRealtime();
        if (session != null && now - session.lastReceivedMs >= LyricProtocol.LEASE_MS) {
            session.closed = true; session = null; providerDocument = null;
            stopNativeAdapter();
            restorePlayback();
        }
        if (nativeWindow != null && now - nativeAtMs >= NATIVE_LEASE_MS) {
            nativeWindow = null; nativeIndex = -1; metadataFallback = true;
        }
        boolean strictNative = nativeFirstTrack();
        LyricDocument selected = strictNative ? providerDocument
                : nativeWindow != null ? nativeWindow : providerDocument;
        int index = selected == null ? -1 : selected == nativeWindow ? nativeIndex : selected.indexAt(positionNow());
        long duration = selected == nativeWindow ? nativeDurationMs
                : selected == null ? 8000L : selected.lineDuration(index, track == null ? 0 : track.durationMs);
        long elapsed = selected == nativeWindow ? Math.max(0, positionNow() - nativeLineProgressMs)
                : selected == null ? 0 : selected.elapsedInLine(index, positionNow());
        synchronized (McLyricEngine.class) {
            // Linearize the frame with ingress too; a parsed document is not a fresh identity.
            boolean current = track != null && trackIngress == INGRESS.get();
            host.present(current ? selected : null, current ? index : -1, duration, elapsed, playing, generation,
                    metadataFallback || strictNative || !current, track, strictNative);
        }
        scheduleExpiry();
    }

    private static void scheduleExpiry() {
        MAIN.removeCallbacks(EXPIRY);
        long now = SystemClock.elapsedRealtime(), deadline = Long.MAX_VALUE;
        if (session != null) deadline = Math.min(deadline, session.lastReceivedMs + LyricProtocol.LEASE_MS);
        if (nativeWindow != null) deadline = Math.min(deadline, nativeAtMs + NATIVE_LEASE_MS);
        if (playing && (nativeFirstTrack() || nativeWindow == null) && providerDocument != null) {
            long delay = providerDocument.nextChangeDelay(positionNow());
            if (delay != Long.MAX_VALUE) deadline = Math.min(deadline, now + delay);
        }
        if (host != null && deadline != Long.MAX_VALUE) MAIN.postDelayed(EXPIRY, Math.max(1L, deadline - now));
    }

    static void release(LyricHost target) {
        release(target, false);
    }

    static void release(LyricHost target, boolean reattach) {
        if (host != target) return;
        clearTrack(); host = null; target.dispose(reattach);
    }

    // Existing host source map: QQ=5, NetEase=8. This is routing, not proof of upstream identity.
    private static boolean nativeFirstSource(int source) { return source == 5 || source == 8; }

    private static boolean nativeFirstTrack() {
        LyricProtocol.Track current = track;
        return nativeFirstSource(current == null ? expectedSource >= 0 ? expectedSource : lastSource : current.source);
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
        final LyricProtocol.Track identity;
        final int source;
        final boolean playing;
        final long revision;
        PendingState(LyricProtocol.Track key, int src, boolean active) {
            identity = key; source = src; playing = active; revision = INGRESS.get();
        }
    }

    private static final class PendingNative {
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
