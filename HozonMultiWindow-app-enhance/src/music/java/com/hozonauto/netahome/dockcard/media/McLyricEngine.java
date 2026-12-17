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
    private static final int BLUETOOTH = 1;
    private static BluetoothLyrics bluetooth;
    private static boolean bluetoothMissing;
    private static volatile LyricHost host;
    private static volatile LyricProtocol.Track track;
    private static long generation, progressMs, positionAtMs, nativeAtMs, nativeLineAtMs;
    private static long nativeDurationMs = 8000L, lastDiagnosticMs;
    private static boolean playing;
    private static boolean explicitPlayback, metadataFallback = true;
    private static final AtomicLong INGRESS = new AtomicLong();
    private static LyricDocument nativeWindow, providerDocument;
    private static boolean providerDocumentPresented;
    private static PausedDisplay pausedDisplay;
    private static int nativeIndex = -1;
    private static long nativeLineProgressMs;
    private static LyricProtocol.Session session;
    private static long trackIngress = -1, historicalObservation, historicalAttempt = -1;
    private static long historicalProgressReceiptMs = -1;
    private static boolean historicalAwaitProgress;
    private static HistoricalLyricProvider.Sample historicalSample;
    private static HistoricalLyricProvider.Sample confirmedPause;
    private static SelectionGuard.Stamp confirmedPauseSelection;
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
            if (bluetooth == null && track != null && trackIngress != INGRESS.get()) clearTrack(1);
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
                if (update.identity == null || update.identity != track || bluetooth != null) {
                    LyricDiagnostics.record(LyricDiagnostics.NATIVE_REJECTED, update.diagnosticTrace); return;
                }
                acceptNative(update.document, update.index);
                AnonymousOemDiagnostics.record(5, update.revision, track, update.index, -1L, positionNow(), update.receivedMs, false);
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
                long age = SystemClock.elapsedRealtime() - update.receivedMs;
                PausedDisplay held = retainedPause();
                // Reject a late duplicate before it can change either the display or captured sample.
                if (!update.playing && (age < 0 || age > 5000L)
                        && pausedDocumentAt(update.positionMs)) return;
                explicitPlayback = true;
                age = Math.max(0L, age);
                if (held == null || update.playing || update.positionMs != held.progressMs || age > 5000L)
                    invalidatePausedDisplay(16);
                confirmedPause = null; confirmedPauseSelection = null;
                setPosition(update.positionMs + (update.playing ? age : 0L), update.playing);
                if (bluetooth != null) bluetooth.playback();
                captureHistorical(update.receivedMs, update.positionMs, update.playing);
                // Metadata/progress getters alone cannot establish a real pause episode.
                if (!update.playing && age <= 5000L && historicalSample != null
                        && historicalSample.track == track && historicalSample.state == LyricProtocol.PAUSED
                        && historicalSample.observedElapsedMs == update.receivedMs) {
                    confirmedPause = historicalSample; confirmedPauseSelection = update.selection;
                }
                render();
            }
        }
    };
    private McLyricEngine() { }

    /** Called after all holder fields have been initialized. Never throws into OEM playback. */
    public static void bind(Object owner) {
        if (!mainThread() || owner == null || !com.hozonauto.netahome.dockcard.media.sources.SourceRuntime.holderLeaseCurrent(owner)) return;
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
            AnonymousOemDiagnostics.record(1, INGRESS.get(), track, index, -1L, -1L, SystemClock.elapsedRealtime(), false);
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

    /** Immutable evidence from one real OEM metadata arrival; never a cached/query playback sample. */
    public static final class NativeMetadataPause {
        private final LyricProtocol.Track song;
        private final LyricHost owner;
        private final SelectionGuard.Stamp selection;
        private final OfflineMusicDiagnostics.Trace diagnosticTrace;
        private final long receivedMs, positionMs, expectedIngress;
        private final int newPlayState;
        private NativeMetadataPause(LyricProtocol.Track value, LyricHost capturedHost, SelectionGuard.Stamp stamp,
                                    long received, long position, long revision, int capturedNewState) {
            song = value; owner = capturedHost; selection = stamp; receivedMs = received;
            positionMs = position; expectedIngress = revision;
            newPlayState = capturedNewState;
            diagnosticTrace = OfflineMusicDiagnostics.capture(stamp);
        }
    }

    /** Match the original holder: only these four sources use the newer state enum. */
    private static boolean nativeMetadataPaused(int source, boolean active, int newState) {
        return !active && (source != 5 && source != 6 && source != 9 && source != 10 || newState == 2);
    }

    /** Freeze real-notification fields at receipt, before its mutable payload enters the main queue. */
    public static NativeMetadataPause captureNativeMetadataPause(Object info, long receivedMs,
                                                                 SelectionGuard.Stamp selection) {
        final LyricHost capturedHost = host;
        final long expectedIngress = INGRESS.get() + 1L;
        if (capturedHost == null || info == null || !SelectionGuard.accepts(selection)
                || !SelectionGuard.permitsAnonymousOem()) return null;
        try {
            long age = SystemClock.elapsedRealtime() - receivedMs;
            int source = ((Integer) LyricHost.call(info, "getSourceType")).intValue();
            if (source == BLUETOOTH) return null;
            boolean active = ((Boolean) LyricHost.call(info, "isPlayState")).booleanValue();
            int newState = ((Integer) LyricHost.call(info, "getNewPlayState")).intValue();
            if (source < 1 || source > 10 || (selection.uiId != 0 && selection.uiId != source)
                    || age < 0 || age > 5000L
                    || !nativeMetadataPaused(source, active, newState)) return null;
            LyricProtocol.Track song = LyricHost.track(source, info, 0L);
            long position = ((Integer) LyricHost.call(info, "getProgress")).longValue();
            if (song == null || position < 0 || (song.durationMs > 0 && position >= song.durationMs)
                    || ((Integer) LyricHost.call(info, "getDuration")).longValue() < 0
                    || expectedIngress != INGRESS.get() + 1L) return null;
            OfflineMusicDiagnostics.repair(38, 0, OfflineMusicDiagnostics.capture(selection));
            return new NativeMetadataPause(song, capturedHost, selection, receivedMs, position, expectedIngress, newState);
        } catch (ReflectiveOperationException | RuntimeException error) {
            diagnostic("metadata_pause_capture", error); return null;
        }
    }

    /** Confirm only the new Track produced by that exact successfully applied native notification. */
    public static void acceptNativeMetadataPause(NativeMetadataPause observed) {
        if (!mainThread() || observed == null || host == null || host != observed.owner
                || !host.root.isAttachedToWindow()
                || !SelectionGuard.accepts(observed.selection) || !SelectionGuard.permitsAnonymousOem()
                || observed.expectedIngress != INGRESS.get() || historicalAwaitProgress) {
            if (observed != null) OfflineMusicDiagnostics.repair(38, 10, observed.diagnosticTrace);
            return;
        }
        try {
            long age = SystemClock.elapsedRealtime() - observed.receivedMs;
            if (age < 0 || age > 5000L || LyricHost.source() != observed.song.source) {
                OfflineMusicDiagnostics.repair(38, 10, observed.diagnosticTrace); return;
            }
            refreshTrack();
            Object info = LyricHost.media(observed.song.source);
            if (track == null || !observed.song.sameSong(track) || info == null
                    || !observed.song.sameSong(LyricHost.track(observed.song.source, info, 0L))
                    || ((Integer) LyricHost.call(info, "getProgress")).longValue() != observed.positionMs
                    || ((Integer) LyricHost.call(info, "getNewPlayState")).intValue() != observed.newPlayState
                    || !nativeMetadataPaused(observed.song.source,
                        ((Boolean) LyricHost.call(info, "isPlaying")).booleanValue(), observed.newPlayState)) {
                OfflineMusicDiagnostics.repair(38, 17, observed.diagnosticTrace); return;
            }
            synchronized (McLyricEngine.class) {
                if (trackIngress != observed.expectedIngress || trackIngress != INGRESS.get()
                        || host != observed.owner || !SelectionGuard.accepts(observed.selection)
                        || historicalAwaitProgress) {
                    OfflineMusicDiagnostics.repair(38, 10, observed.diagnosticTrace); return;
                }
                explicitPlayback = true;
                confirmedPause = null; confirmedPauseSelection = null;
                setPosition(observed.positionMs, false);
                captureHistorical(observed.receivedMs, observed.positionMs, false);
                if (historicalSample != null && historicalSample.track == track
                        && historicalSample.state == LyricProtocol.PAUSED
                        && historicalSample.observedElapsedMs == observed.receivedMs
                        && historicalSample.positionMs == observed.positionMs) {
                    confirmedPause = historicalSample; confirmedPauseSelection = observed.selection;
                    OfflineMusicDiagnostics.repair(38, 1, OfflineMusicDiagnostics.track(track));
                }
            }
            render();
        } catch (ReflectiveOperationException | RuntimeException error) {
            OfflineMusicDiagnostics.repair(38, 15, observed.diagnosticTrace);
            diagnostic("metadata_pause_apply", error);
        }
    }

    /** Protect the OEM progress runnable with the same enqueue-time identity fence. */
    public static Runnable guardProgressTask(final Runnable original) {
        final LyricProtocol.Track identity = track;
        final long revision = INGRESS.get();
        final long receivedMs = SystemClock.elapsedRealtime();
        AnonymousOemDiagnostics.record(2, revision, identity, -1, -1L, -1L, receivedMs, false);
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
        AnonymousOemDiagnostics.record(4, INGRESS.get(), track, -1, positionMs, positionNow(), SystemClock.elapsedRealtime(), true);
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
        OfflineMusicDiagnostics.lyrics(OfflineMusicDiagnostics.track(track),track==null?0:track.generation,
                0,7,19,OfflineMusicDiagnostics.OK,2,next.serial(),index,0);
        metadataFallback = false;
        render();
    }

    public static void onProgress(int positionMs) {
        if (!mainThread() || host == null || positionMs < 0) return;
        try {
            refreshTrack();
            if (track == null) return;
            long receivedMs = historicalProgressReceiptMs >= 0
                    ? historicalProgressReceiptMs : SystemClock.elapsedRealtime();
            long age = SystemClock.elapsedRealtime() - receivedMs;
            PausedDisplay held = retainedPause();
            if (!playing && (age < 0 || age > 5000L) && pausedDocumentAt(positionMs)) return;
            age = Math.max(0L, age);
            // Native windows have no timestamps: discard them on a backwards seek or a large jump.
            long normalized = positionMs + (playing ? age : 0L);
            long expected = positionNow();
            boolean clearsWindow = normalized < progressMs || Math.abs(normalized - expected) > 5000L;
            AnonymousOemDiagnostics.record(3, INGRESS.get(), track, -1, positionMs, expected, receivedMs, clearsWindow);
            if (clearsWindow) {
                nativeWindow = null; nativeIndex = -1;
                metadataFallback = true;
            }
            historicalAwaitProgress = false;
            if (held == null || playing || positionMs != held.progressMs || age > 5000L) invalidatePausedDisplay(16);
            setPosition(normalized, playing);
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
        if (source == BLUETOOTH) {
            refreshBluetooth(info, revision);
            return;
        }
        bluetoothMissing = false;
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

    private static void refreshBluetooth(Object info, long revision) throws ReflectiveOperationException {
        SelectionGuard.Stamp selected = SelectionGuard.current();
        OfflineMusicDiagnostics.lyricIdentity(host.root.getContext().getApplicationContext());
        if (!SelectionGuard.permitsAnonymousOem() || selected.uiId != 0 && selected.uiId != BLUETOOTH) {
            if (track != null) clearTrack(3);
            return;
        }
        String title = info == null ? "" : LyricHost.text(info, "getTitle").trim();
        String artist = info == null ? "" : LyricHost.text(info, "getArtist").trim();
        String album = info == null ? "" : LyricHost.text(info, "getAlbum").trim();
        int identityIssue = BluetoothLyrics.identityIssue(artist, album);
        boolean trusted = identityIssue == 0;
        String singer = trusted ? artist.substring(album.length() + 3).trim() : artist;
        boolean active = info != null && ((Boolean) LyricHost.call(info, "isPlaying")).booleanValue();
        long duration = info == null ? 0L : Math.max(0L, ((Integer) LyricHost.call(info, "getDuration")).longValue());
        long position = info == null ? 0L : ((Integer) LyricHost.call(info, "getProgress")).longValue();
        if (revision != INGRESS.get() || !SelectionGuard.accepts(selected)) return;
        boolean pausedSame = !active && trusted && bluetooth != null
                && bluetooth.trusted && bluetooth.selection == selected && track.title.equals(album) && track.artist.equals(singer);
        if (!BluetoothLyrics.known(title) && !(title.isEmpty() && pausedSame)) {
            if (track != null) clearTrack(6);
            if (!bluetoothMissing) OfflineMusicDiagnostics.lyrics(OfflineMusicDiagnostics.source(BLUETOOTH), generation,
                    0, OfflineMusicDiagnostics.BT_TITLE, 7, OfflineMusicDiagnostics.METADATA_MISSING,
                    0, active ? 1 : 0, 0, info == null ? 1 : title.isEmpty() ? 2 : 3);
            bluetoothMissing = true;
            return;
        }
        bluetoothMissing = false;
        if (pausedSame && duration == 0) duration = track.durationMs;
        LyricProtocol.Track next = new LyricProtocol.Track(BLUETOOTH, "", trusted ? album : title,
                singer, album, duration, generation + 1);
        synchronized (McLyricEngine.class) {
            if (revision != INGRESS.get() || !SelectionGuard.accepts(selected)) return;
            boolean changed = bluetooth == null || bluetooth.selection != selected || bluetooth.trusted != trusted
                    || !next.sameSong(track);
            if (changed) {
                clearTrack(7);
                track = next;
                bluetooth = new BluetoothLyrics(selected, trusted);
                healthChanged();
            }
            if (trackIngress != revision) {
                explicitPlayback = false;
                setPosition(position, active);
            } else if (!explicitPlayback && active != playing) setPosition(positionNow(), active);
            trackIngress = revision;
            bluetooth.observe(title, artist, identityIssue);
        }
    }

    static void bluetoothDrawn(LyricFrame frame, long revision) {
        if (bluetooth != null && frame != null && frame.track == track && frame.document == bluetooth.document
                && frame.trace == bluetooth.trace && !frame.retired && SelectionGuard.accepts(bluetooth.selection)
                && trackIngress == INGRESS.get()) bluetooth.drawn(revision);
    }

    private static final class BluetoothLyrics {
        static final int UNTRUSTED = 1, STATIC = 2, WAIT_CHANGE = 3, ROLLING = 4, PAUSED = 5, CLEARED = 6;
        final SelectionGuard.Stamp selection;
        final boolean trusted;
        OfflineMusicDiagnostics.Trace trace;
        LyricDocument document;
        String previous = "";
        int gate, attempt, display;
        long deadline, submittedRevision, drawnRevision;

        BluetoothLyrics(SelectionGuard.Stamp stamp, boolean merged) {
            selection = stamp;
            trusted = merged;
            trace = OfflineMusicDiagnostics.track(track);
            if (trace != null) trace.lyricProvider = OfflineMusicDiagnostics.BT_TITLE;
        }

        static boolean known(String value) {
            return !value.isEmpty() && !"unknow".equalsIgnoreCase(value) && !"unknown".equalsIgnoreCase(value)
                    && !"<unknown>".equalsIgnoreCase(value) && !"null".equalsIgnoreCase(value)
                    && !"未知".equals(value) && !"未知歌手".equals(value) && !"未知歌曲".equals(value)
                    && !"未知专辑".equals(value) && !"蓝牙音乐".equals(value) && !"蓝牙未连接".equals(value)
                    && !"蓝牙音乐未连接".equals(value) && !"未连接".equals(value);
        }

        static int identityIssue(String combined, String album) {
            if (!known(album)) return 1;
            if (!known(combined)) return 2;
            if (!combined.startsWith(album + " - ")) return 3;
            String singer = combined.substring(album.length() + 3).trim();
            if (!known(singer)) return 4;
            return singer.contains(" - ") ? 5 : 0;
        }

        void observe(String title, String combined, int identityIssue) {
            if (!trusted) { metadata(UNTRUSTED, OfflineMusicDiagnostics.IDENTITY, identityIssue); return; }
            if (!playing) { metadata(PAUSED, OfflineMusicDiagnostics.OBSERVED, 0); return; }
            if (!known(title) || title.equalsIgnoreCase(track.title) || title.equalsIgnoreCase(track.artist)
                    || title.equalsIgnoreCase(combined) || title.length() > LyricDocument.MAX_LINE_CHARS
                    || title.equals("暂无歌词") || title.equals("纯音乐")) {
                finish(OfflineMusicDiagnostics.CANCELLED, submittedRevision, STATIC);
                previous = "";
                document = null;
                metadata(STATIC, OfflineMusicDiagnostics.REFUSED, 0);
                return;
            }
            if (title.equalsIgnoreCase(previous)) { playback(); return; }
            boolean first = previous.isEmpty();
            previous = title;
            if (first) { metadata(WAIT_CHANGE, OfflineMusicDiagnostics.OBSERVED, 0); return; }
            LyricDocument next = LyricDocument.window(java.util.Collections.singletonList(title), 0);
            if (next == null) {
                finish(OfflineMusicDiagnostics.CANCELLED, submittedRevision, STATIC);
                document = null;
                previous = "";
                metadata(STATIC, OfflineMusicDiagnostics.LYRIC_FORMAT, 0);
                return;
            }
            finish(OfflineMusicDiagnostics.CANCELLED, submittedRevision, ROLLING);
            document = next;
            nativeLineProgressMs = positionNow();
            trace = OfflineMusicDiagnostics.request(track);
            if (attempt < Integer.MAX_VALUE) attempt++;
            if (trace != null) {
                trace.lyricProvider = OfflineMusicDiagnostics.BT_TITLE;
                trace.lyricAttempt = attempt;
            }
            display = 0;
            submittedRevision = drawnRevision = 0;
            deadline = SystemClock.elapsedRealtime() + 5000L;
            metadata(ROLLING, OfflineMusicDiagnostics.OK, 0);
            event(0, OfflineMusicDiagnostics.OBSERVED, document.serial(), title.length(), 0, 0);
        }

        void playback() {
            if (!trusted) return;
            if (!playing) metadata(PAUSED, OfflineMusicDiagnostics.OBSERVED, 0);
            else if (document != null) metadata(ROLLING, OfflineMusicDiagnostics.OK, 0);
            else if (!previous.isEmpty()) metadata(WAIT_CHANGE, OfflineMusicDiagnostics.OBSERVED, 0);
        }

        void metadata(int state, int reason, int detail) {
            if (state == gate) return;
            gate = state;
            event(7, reason, state, playing ? 1 : 0, document == null ? 0 : document.serial(), detail);
        }

        void presented(boolean accepted, int result, long revision) {
            if (document == null || display == result && (!accepted || submittedRevision == revision)) return;
            display = result;
            if (accepted) submittedRevision = revision;
            event(8, accepted ? OfflineMusicDiagnostics.OK : OfflineMusicDiagnostics.FAILED,
                    document.serial(), result, revision, accepted ? 1 : 0);
        }

        void drawn(long revision) {
            if (document == null || display != LyricHealth.SUBMITTED || revision != submittedRevision || revision == drawnRevision) return;
            drawnRevision = revision;
            if (deadline != 0 && SystemClock.elapsedRealtime() >= deadline) finish(OfflineMusicDiagnostics.TIMEOUT, revision, 0);
            if (deadline != 0) finish(OfflineMusicDiagnostics.OK, revision, 0);
            else event(9, OfflineMusicDiagnostics.OK, document.serial(), LyricFrame.DRAW, LyricFrame.DRAWN, revision);
        }

        void finish(int reason, long revision, int cause) {
            if (deadline == 0) return;
            deadline = 0;
            event(1, reason, document.serial(), display, revision, cause);
        }

        void close(int reason) {
            finish(OfflineMusicDiagnostics.CANCELLED, submittedRevision, CLEARED);
            metadata(CLEARED, OfflineMusicDiagnostics.CANCELLED, reason);
        }

        void event(int phase, int reason, long first, long second, long third, long fourth) {
            OfflineMusicDiagnostics.lyrics(trace, track.generation, attempt, OfflineMusicDiagnostics.BT_TITLE,
                    phase, reason, first, second, third, fourth);
        }
    }

    private static void clearTrack(int diagnosticReason) {
        if (bluetooth != null) {
            bluetooth.close(diagnosticReason);
            bluetooth = null;
        }
        if(host!=null) { host.health.lastClear=diagnosticReason;host.health.display=LyricHealth.CLEARED; }
        if (track != null) OfflineMusicDiagnostics.record(23,0,OfflineMusicDiagnostics.track(track));
        generation++;
        track = null; trackIngress = -1; historicalSample = null; historicalAttempt = -1;
        nativeWindow = null; providerDocument = null; nativeIndex = -1;
        providerDocumentPresented = false; invalidatePausedDisplay(17);
        confirmedPause = null; confirmedPauseSelection = null;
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
        if (active || Math.max(0L, value) != progressMs) {
            invalidatePausedDisplay(16);
        }
        if (active) { confirmedPause = null; confirmedPauseSelection = null; }
        progressMs = Math.max(0L, value); playing = active; positionAtMs = SystemClock.elapsedRealtime();
    }

    static LyricProtocol.Session connect(String provider) {
        try { if (host != null) refreshTrack(); }
        catch (ReflectiveOperationException error) { throw new IllegalStateException("Unavailable host track", error); }
        if (host == null || !host.root.isAttachedToWindow() || track == null || track.source == BLUETOOTH)
            throw new IllegalStateException("No attached current track");
        synchronized (McLyricEngine.class) {
            if (trackIngress != INGRESS.get()) throw new IllegalStateException("Ingress changed");
            invalidatePausedDisplay(16); providerDocumentPresented = false;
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
            document = "historical.metadata.search".equals(sender.provider)
                    ? LyricDocument.parseHistorical(lrc) : LyricDocument.parse(lrc);
            if (document == null) return false;
        }
        synchronized (McLyricEngine.class) {
            long now = SystemClock.elapsedRealtime();
            if (sender != session || sender.closed || sender.track != track || sender.ingress != INGRESS.get()
                    || now - sender.lastReceivedMs >= LyricProtocol.LEASE_MS) return false;
            sender.lastSequence = sequence; sender.lastReceivedMs = now;
            if (kind != LyricProtocol.DISCONNECT) {
                invalidatePausedDisplay(16);
                if (kind == LyricProtocol.DOCUMENT) { providerDocument = document; providerDocumentPresented = false; }
                else if (kind == LyricProtocol.CLEAR) { providerDocument = null; providerDocumentPresented = false; }
                if (position < progressMs || Math.abs(position - positionNow()) > 5000L) {
                    nativeWindow = null; nativeIndex = -1; metadataFallback = true;
                }
                setPosition(position, state == LyricProtocol.PLAYING);
                if (state == LyricProtocol.STOPPED) {
                    providerDocument = null; nativeWindow = null; nativeIndex = -1; metadataFallback = true;
                    providerDocumentPresented = false;
                }
            }
        }
        if (kind == LyricProtocol.DISCONNECT) { disconnect(sender); return true; }
        render(); return true;
    }

    static void disconnect(LyricProtocol.Session sender) {
        sender.closed = true;
        if (sender == session) {
            session = null; providerDocument = null; providerDocumentPresented = false; invalidatePausedDisplay(16);
            restorePlayback(); render();
        } else if (pausedDisplay != null && pausedDisplay.owner == sender) {
            invalidatePausedDisplay(16); restorePlayback(); render();
        }
    }

    /** Retire only the historical Run's already accepted stale paused sample, without renewing a lease. */
    static boolean retireHistoricalPause(LyricProtocol.Session sender, HistoricalLyricProvider.Sample sample) {
        LyricProtocol.requireLocalMain();
        synchronized (McLyricEngine.class) {
            long now = SystemClock.elapsedRealtime();
            int pauseCause = pauseRetirementRejection(sender, sample, now);
            OfflineMusicDiagnostics.pauseRetirementBoundary(sender == null ? track : sender.track, pauseCause);
            if (pauseCause != 0) {
                if (confirmedPauseSelection != null && sender != null && sender == session
                        && track != null && sender.track == track && sample == historicalSample)
                    OfflineMusicDiagnostics.repair(39, 7, OfflineMusicDiagnostics.capture(confirmedPauseSelection));
                return false;
            }
            pausedDisplay = new PausedDisplay(sender, sample, confirmedPauseSelection, documentPositionNow());
            OfflineMusicDiagnostics.repair(39, 1, OfflineMusicDiagnostics.track(track));
            sender.closed = true; session = null; providerDocument = null; providerDocumentPresented = false;
        }
        render();
        return true;
    }

    /** First failed original short-circuit group; never evaluates a later gate for logging. */
    private static int pauseRetirementRejection(LyricProtocol.Session sender, HistoricalLyricProvider.Sample sample, long now) {
        if (sender == null
                || sender != session
                || sender.closed
                || !"historical.metadata.search".equals(sender.provider)) return 1;
        if (host == null
                || !host.root.isAttachedToWindow()
                || track == null) return 2;
        if (sender.track != track) return 3;
        if (sender.ingress != trackIngress
                || trackIngress != INGRESS.get()) return 4;
        if (sample == null
                || sample != historicalSample
                || sample.track != track) return 5;
        if (sample.state != LyricProtocol.PAUSED) return 6;
        if (sample.positionMs != progressMs) return 7;
        if (now < sample.observedElapsedMs
                || now - sample.observedElapsedMs <= 5000L) return 8;
        if (now < sender.lastReceivedMs
                || now - sender.lastReceivedMs >= LyricProtocol.LEASE_MS) return 9;
        if (playing) return 10;
        if (!explicitPlayback) return 11;
        if (historicalAwaitProgress) return 12;
        if (confirmedPause == null
                || confirmedPause.track != track
                || confirmedPause.state != LyricProtocol.PAUSED) return 13;
        if (sample.sequence < confirmedPause.sequence
                || sample.observedElapsedMs < confirmedPause.observedElapsedMs) return 14;
        if (!SelectionGuard.accepts(confirmedPauseSelection)
                || !SelectionGuard.permitsAnonymousOem()) return 15;
        if (confirmedPause.positionMs != sample.positionMs) return 16;
        if (!pauseDocumentAvailable()) return 17;
        return 0;
    }

    /** Read-only duplicate rejection also covers the interval before the first Run retirement. */
    private static boolean pausedDocumentAt(long position) {
        PausedDisplay held = retainedPause();
        if (held != null) return position == held.progressMs;
        return host != null && host.root.isAttachedToWindow() && track != null
                && trackIngress == INGRESS.get() && !playing && explicitPlayback && !historicalAwaitProgress
                && position == progressMs && session != null && !session.closed
                && session.track == track && session.ingress == trackIngress
                && "historical.metadata.search".equals(session.provider)
                && pauseDocumentAvailable()
                && confirmedPause != null && confirmedPause.track == track
                && confirmedPause.state == LyricProtocol.PAUSED && confirmedPause.positionMs == position
                && SelectionGuard.accepts(confirmedPauseSelection) && SelectionGuard.permitsAnonymousOem()
                && historicalSample != null && historicalSample.track == track
                && historicalSample.state == LyricProtocol.PAUSED && historicalSample.positionMs == position
                && historicalSample.sequence >= confirmedPause.sequence
                && historicalSample.observedElapsedMs >= confirmedPause.observedElapsedMs;
    }

    /** Preserve submitted plain text separately from the existing timed/rest proof. */
    private static boolean pauseDocumentAvailable() {
        return providerDocument != null && (providerDocument.plain() && providerDocumentPresented
                || providerDocument.timed() && (providerDocumentPresented || nativeWindow != null
                    || session!=null && !session.closed && session.track==track && session.ingress==trackIngress
                    && host!=null && host.retainsRestDocument(providerDocument,session,track,documentPositionNow())));
    }

    private static void invalidatePausedDisplay(int reason) {
        PausedDisplay previous = pausedDisplay;
        if (previous != null) OfflineMusicDiagnostics.repair(40, reason, previous.diagnosticTrace);
        pausedDisplay = null;
    }

    private static PausedDisplay retainedPause() {
        PausedDisplay held = pausedDisplay;
        return held != null && held.host == host && host != null && host.root.isAttachedToWindow()
                && held.track == track && held.ingress == trackIngress && trackIngress == INGRESS.get()
                && historicalSample != null && historicalSample.track == track
                && historicalSample.state == LyricProtocol.PAUSED && historicalSample.positionMs == held.progressMs
                && historicalSample.sequence >= held.sample.sequence
                && historicalSample.observedElapsedMs >= held.sample.observedElapsedMs
                && !playing && held.progressMs == progressMs
                && !historicalAwaitProgress && SelectionGuard.accepts(held.selection)
                && SelectionGuard.permitsAnonymousOem() ? held : null;
    }

    private static LyricDocument displayDocument() {
        if (bluetooth != null) return bluetooth.document;
        PausedDisplay held = retainedPause();
        return nativeWindow != null ? nativeWindow : providerDocument != null ? providerDocument
                : held == null ? null : held.document;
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
        LyricDocument doc=displayDocument();
        if(doc!=null) { s.document=doc==nativeWindow || bluetooth!=null?1:2;s.rows=LyricHealth.bucket(doc.lines().size()); }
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
        if (bluetooth != null && !SelectionGuard.accepts(bluetooth.selection)) clearTrack(3);
        if (track != null && trackIngress != INGRESS.get()) {
            if (bluetooth == null) clearTrack(1);
            else {
                try { refreshTrack(); }
                catch (ReflectiveOperationException | RuntimeException error) {
                    clearTrack(9); diagnostic("bluetooth_refresh", error);
                }
            }
        }
        ensureHistoricalProvider();
        long now = SystemClock.elapsedRealtime();
        if (bluetooth != null && bluetooth.deadline != 0 && now >= bluetooth.deadline)
            bluetooth.finish(OfflineMusicDiagnostics.TIMEOUT, bluetooth.submittedRevision, 0);
        if (session != null && now - session.lastReceivedMs >= LyricProtocol.LEASE_MS) {
            session.closed = true; session = null; providerDocument = null;
            providerDocumentPresented = false;
            restorePlayback();
        }
        if (nativeWindow != null && now - nativeAtMs >= NATIVE_LEASE_MS) {
            nativeWindow = null; nativeIndex = -1; metadataFallback = true;
        }
        PausedDisplay held = retainedPause();
        if (held == null) {
            invalidatePausedDisplay(10);
        }
        LyricDocument selected = displayDocument();
        boolean window = bluetooth != null || selected == nativeWindow;
        boolean plain = selected != null && selected.plain();
        long lyricPosition = plain ? 0L : held != null && selected == held.document ? held.positionMs : documentPositionNow();
        int index = selected == null ? -1 : bluetooth != null ? 0 : window ? nativeIndex : plain ? 0 : selected.indexAt(lyricPosition);
        long duration = plain ? 0L : window ? nativeDurationMs
                : selected == null ? 8000L : selected.lineDuration(index, track == null ? 0 : track.durationMs);
        long elapsed = plain ? 0L : window ? Math.max(0, positionNow() - nativeLineProgressMs)
                : selected == null ? 0 : selected.elapsedInLine(index, lyricPosition);
        synchronized (McLyricEngine.class) {
            boolean current = track != null && trackIngress == INGRESS.get();
            LyricFrame frame=host.frame(current?selected:null,
                    window?selected:held!=null && selected==held.document?held:session,track);
            if (plain) frame.stopMotion();
            else {
                frame.clock(progressMs,lyricPosition,positionAtMs<=0?-1:now-positionAtMs,playing?1f:0f,playing);
                frame.event(LyricFrame.CLOCK,current?LyricFrame.READY:LyricFrame.INVALID_IDENTITY,
                        LyricFrame.NONE,host.view.healthRevision(),current?index:-1,false);
            }
            boolean presented = host.present(current ? selected : null, current ? index : -1, duration, elapsed, playing && !plain,
                    generation, metadataFallback || !current, track,frame);
            if (bluetooth != null && current) {
                bluetooth.presented(presented, host.health.display, host.view.healthRevision());
                if (host.health.display == LyricHealth.EMPTY_UI) clearTrack(4);
            }
            providerDocumentPresented = presented && current && selected != null && selected == providerDocument
                    && session != null && !session.closed;
        }
        scheduleExpiry();
    }

    /** Explicit selected external adapter; anonymous OEM ingress stays unchanged. */
    public static void refreshExternal() { if (mainThread()) render(); }

    private static void scheduleExpiry() {
        MAIN.removeCallbacks(EXPIRY);
        long now = SystemClock.elapsedRealtime(), deadline = Long.MAX_VALUE;
        if (bluetooth != null && bluetooth.deadline != 0) deadline = bluetooth.deadline;
        if (session != null) deadline = Math.min(deadline, session.lastReceivedMs + LyricProtocol.LEASE_MS);
        if (nativeWindow != null) deadline = Math.min(deadline, nativeAtMs + NATIVE_LEASE_MS);
        if (playing && nativeWindow == null && providerDocument != null && !providerDocument.plain()) {
            long delay = providerDocument.nextChangeDelay(documentPositionNow());
            if (delay != Long.MAX_VALUE) deadline = Math.min(deadline, now + delay);
        }
        if (host != null && deadline != Long.MAX_VALUE) MAIN.postDelayed(EXPIRY, Math.max(1L, deadline - now));
    }

    private static void captureHistorical(long observed, long position, boolean active) {
        if (track == null || track.source == BLUETOOTH || trackIngress != INGRESS.get() || historicalObservation == Long.MAX_VALUE
                || observed < 0 || position < 0 || position > Integer.MAX_VALUE
                || (track.durationMs > 0 && position > track.durationMs)) return;
        historicalSample = new HistoricalLyricProvider.Sample(track, ++historicalObservation, observed,
                active ? LyricProtocol.PLAYING : LyricProtocol.PAUSED, position);
    }

    private static void ensureHistoricalProvider() {
        if (host == null || !host.root.isAttachedToWindow() || track == null || track.source == BLUETOOTH || historicalAwaitProgress
                || trackIngress != INGRESS.get() || historicalSample == null
                || retainedPause() != null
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
        try { com.hozonauto.multiwindow.roadtest.RoadTestLog.ssSystemLog(Log.WARN, "music", "McLyricEngine", code + ":" + error.getClass().getSimpleName(), null); } catch (Throwable ignored) { }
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

    /** One display-only record; it cannot submit, fetch, advance playback or schedule work. */
    private static final class PausedDisplay {
        final LyricProtocol.Session owner;
        final LyricProtocol.Track track;
        final LyricHost host;
        final LyricDocument document;
        final HistoricalLyricProvider.Sample sample;
        final OfflineMusicDiagnostics.Trace diagnosticTrace;
        final SelectionGuard.Stamp selection;
        final long ingress, progressMs, positionMs;
        PausedDisplay(LyricProtocol.Session retired, HistoricalLyricProvider.Sample accepted,
                      SelectionGuard.Stamp selected, long position) {
            owner = retired; track = McLyricEngine.track; host = McLyricEngine.host;
            document = providerDocument; sample = accepted; selection = selected;
            diagnosticTrace = OfflineMusicDiagnostics.track(track);
            ingress = trackIngress; progressMs = McLyricEngine.progressMs; positionMs = position;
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
