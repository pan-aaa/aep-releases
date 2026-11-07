package com.hozonauto.netahome.dockcard.media;

import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.SystemClock;
import java.util.concurrent.atomic.AtomicLong;

/** Conditional native adapter. Selection and Sampler are trusted, still-unwired host seams. */
public final class QqNativeLyricAdapter implements QqLyricWire.Listener {
    public static final String PACKAGE = "com.tencent.qqmusiccar";
    private static final long SAMPLE_MS = 4000L, MAX_AGE_MS = 5000L, REQUEST_MS = 12000L;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final AtomicLong INGRESS = new AtomicLong();
    private static volatile QqNativeLyricAdapter installed;

    /**
     * Supplied only after lawful binding for this exact user, explicit session selection and
     * confirmation of this caller's QQ authorization. A descriptor is not authorization.
     * Neither a package-name search nor the first active MediaSession is a selection policy.
     */
    public static final class Selection {
        public final int userId, serviceUid;
        public final long selectionGeneration;
        public final MediaSession.Token sessionToken;
        final IBinder service;
        public Selection(int user, int uid, long selectedGeneration,
                         MediaController selectedController, IBinder authorizedService) {
            LyricProtocol.requireLocalMain();
            if ((user != 0 && user != 10) || uid < 0 || uid / 100000 != user
                    || selectedGeneration <= 0 || selectedController == null
                    || !PACKAGE.equals(selectedController.getPackageName())
                    || selectedController.getSessionToken() == null || authorizedService == null)
                throw new IllegalArgumentException("Explicit QQ user/session/endpoint required");
            userId = user; serviceUid = uid; selectionGeneration = selectedGeneration;
            sessionToken = selectedController.getSessionToken(); service = authorizedService;
        }
    }

    /** Created once per confirmed upstream playback instance, even for identical metadata. */
    public static final class Identity {
        public final Selection selection;
        public final LyricProtocol.Track track;
        public final String fullSongId;
        public final long playbackGeneration, generation;
        final long ingress;
        Identity(Selection selected, LyricProtocol.Track captured, String songId,
                 long playback, long epoch, long fence) {
            selection = selected; track = captured; fullSongId = songId;
            playbackGeneration = playback; generation = epoch; ingress = fence;
        }
    }

    /** Producer captures Identity before observation/enqueue, with an increasing producer sequence. */
    public static final class Snapshot {
        public final Identity identity;
        public final long observationSequence, observedElapsedMs, positionMs;
        public final int state;
        public Snapshot(Identity captured, long observation, long elapsed, int playbackState, long position) {
            identity = captured; observationSequence = observation; observedElapsedMs = elapsed;
            state = playbackState; positionMs = position;
        }
    }

    /**
     * Return null unless user/token, full ID, playback generation and host selection still match.
     * Must read an identified upstream snapshot in milliseconds, including while paused.
     * Cannot stamp the supplied Identity onto anonymous state or cached data on arrival.
     * Platform MEDIA_ID alone is insufficient (the examined base path publishes audioSessionId).
     */
    public interface Sampler { Snapshot sample(Identity expected); }

    /** Exact request-time immutable identity; results have no authority to construct another one. */
    public static final class Request {
        public final Identity identity;
        public final int userId, source;
        public final MediaSession.Token sessionToken;
        public final LyricProtocol.Track track;
        public final long generation, requestId, sentElapsedMs;
        public final String fullSongId;
        Request(Identity captured, long id) {
            identity = captured; userId = captured.selection.userId;
            sessionToken = captured.selection.sessionToken; source = captured.track.source;
            track = captured.track; generation = captured.generation; requestId = id;
            fullSongId = captured.fullSongId; sentElapsedMs = SystemClock.elapsedRealtime();
        }
    }

    private final Selection selection;
    private final Sampler sampler;
    private final QqLyricWire wire;
    private Identity identity;
    private LyricProtocol.Session protocol;
    private Request latest;
    private long lastPlayback = -1, generation, requestNumber, sequence, observedSequence = -1;
    private boolean closed;
    private final Runnable sampleTask = new Runnable() {
        @Override public void run() {
            if (identity == null || closed) return;
            if (sampleCurrent()) MAIN.postDelayed(this, SAMPLE_MS);
        }
    };
    private final Runnable timeout = new Runnable() {
        @Override public void run() { if (latest != null) end(true); }
    };
    private static final Runnable FENCE_CHANGED = new Runnable() {
        @Override public void run() {
            QqNativeLyricAdapter a = installed;
            if (a != null && a.identity != null && a.identity.ingress != INGRESS.get()) a.end(true);
        }
    };

    public QqNativeLyricAdapter(Selection explicitSelection, Sampler verifiedSampler) throws android.os.RemoteException {
        LyricProtocol.requireLocalMain();
        if (explicitSelection == null || verifiedSampler == null) throw new IllegalArgumentException("Missing QQ seams");
        if (installed != null) installed.close();
        selection = explicitSelection; sampler = verifiedSampler;
        wire = new QqLyricWire(selection.service, selection.serviceUid, this);
        installed = this;
    }

    /** Call after host metadata was applied, at the confirmed upstream new-instance boundary. */
    public Identity begin(String fullSongId, long upstreamPlaybackGeneration) {
        LyricProtocol.requireLocalMain();
        if (closed) throw new IllegalStateException("QQ endpoint closed");
        end(true);
        if (fullSongId == null || fullSongId.length() == 0 || fullSongId.length() > 512
                || upstreamPlaybackGeneration < 0 || upstreamPlaybackGeneration <= lastPlayback
                || generation == Long.MAX_VALUE) return null;
        long fence = INGRESS.get();
        LyricProtocol.Session next = LyricProtocol.connect(LyricProtocol.VERSION, "qq.native.strict");
        LyricProtocol.Track captured = next.track();
        if (captured.source != 5 || !fullSongId.equals(captured.id) || fence != INGRESS.get()) {
            next.close(); return null;
        }
        protocol = next; lastPlayback = upstreamPlaybackGeneration;
        identity = new Identity(selection, captured, fullSongId, upstreamPlaybackGeneration, ++generation, fence);
        sequence = 0; observedSequence = -1;
        MAIN.postDelayed(sampleTask, SAMPLE_MS);
        return identity;
    }

    /** A second request supersedes the first at issuance, including for the same full song ID. */
    public boolean requestLyrics(Identity expected) {
        LyricProtocol.requireLocalMain();
        if (!live(expected)) return false;
        if (!sampleCurrent() || requestNumber == Long.MAX_VALUE) { end(true); return false; }
        // Clear an earlier same-instance document before issuing a refresh that may fail.
        if (!send(LyricProtocol.CLEAR, null, lastSnapshot)) return false;
        Request request = new Request(expected, ++requestNumber);
        latest = request;
        MAIN.removeCallbacks(timeout);
        MAIN.postDelayed(timeout, REQUEST_MS);
        if (!wire.getLyric(request)) { end(true); return false; }
        return true;
    }

    private Snapshot lastSnapshot;

    public boolean onPlayback(Snapshot observed) {
        LyricProtocol.requireLocalMain();
        if (observed == null || !live(observed.identity)) return false;
        long now = SystemClock.elapsedRealtime();
        LyricProtocol.Track captured = observed.identity.track;
        if (observed.observationSequence < 0 || observed.observationSequence <= observedSequence
                || observed.observedElapsedMs < 0 || observed.observedElapsedMs > now
                || now - observed.observedElapsedMs > MAX_AGE_MS
                || (lastSnapshot != null && observed.observedElapsedMs < lastSnapshot.observedElapsedMs)
                || observed.state < LyricProtocol.PLAYING || observed.state > LyricProtocol.STOPPED
                || observed.positionMs < 0 || observed.positionMs > Integer.MAX_VALUE
                || (captured.durationMs > 0 && observed.positionMs > captured.durationMs)) return false;
        observedSequence = observed.observationSequence; lastSnapshot = observed;
        if (!send(LyricProtocol.POSITION, null, observed)) return false;
        if (observed.state == LyricProtocol.STOPPED) { end(true); return false; }
        return true;
    }

    private boolean sampleCurrent() {
        Identity captured = identity;
        if (!live(captured)) { end(true); return false; }
        Snapshot observed;
        try { observed = sampler.sample(captured); }
        catch (RuntimeException unavailable) { end(true); return false; }
        if (!live(captured) || observed == null || observed.identity != captured) { end(true); return false; }
        if (!onPlayback(observed)) { end(true); return false; }
        return true;
    }

    private boolean live(Identity expected) {
        return !closed && installed == this && expected != null && expected == identity
                && expected.selection == selection && expected.ingress == INGRESS.get()
                && protocol != null && !protocol.closed && protocol.track == expected.track;
    }

    private boolean send(int kind, String lrc, Snapshot observed) {
        Identity captured = identity;
        if (!live(captured) || observed == null || observed.identity != captured || sequence == Long.MAX_VALUE) {
            end(true); return false;
        }
        long now = SystemClock.elapsedRealtime();
        if (now < observed.observedElapsedMs || now - observed.observedElapsedMs > MAX_AGE_MS) {
            end(true); return false;
        }
        long position = observed.positionMs;
        if (observed.state == LyricProtocol.PLAYING) position += now - observed.observedElapsedMs;
        if (captured.track.durationMs > 0) position = Math.min(position, captured.track.durationMs);
        if (position > Integer.MAX_VALUE || !protocol.submit(LyricProtocol.VERSION, captured.track,
                ++sequence, now, LyricProtocol.TIME_UNIT, kind, observed.state, position, lrc)) {
            end(true); return false;
        }
        return true;
    }

    @Override public void result(Request request, int code, String lrc) {
        LyricProtocol.requireLocalMain();
        if (request == null || request != latest || !live(request.identity)
                || request.track != identity.track || request.generation != identity.generation
                || request.userId != selection.userId || request.sessionToken != selection.sessionToken
                || request.source != 5 || !request.fullSongId.equals(identity.fullSongId)) return;
        long age = SystemClock.elapsedRealtime() - request.sentElapsedMs;
        if (age < 0 || age >= REQUEST_MS) { end(true); return; }
        latest = null; MAIN.removeCallbacks(timeout);
        // Re-read position for the captured instance. Never connect/read a new Track here.
        if (!sampleCurrent()) return;
        if (!live(request.identity) || request.requestId != requestNumber) return;
        if (code != 0 || lrc == null || lrc.length() > LyricDocument.MAX_CHARS || lrc.trim().length() == 0
                || LyricDocument.parse(lrc) == null) {
            send(LyricProtocol.CLEAR, null, lastSnapshot); return;
        }
        send(LyricProtocol.DOCUMENT, lrc, lastSnapshot);
    }

    @Override public void disconnected() { close(); }

    /** Called on any native metadata/source ingress before the old host cache can be used. */
    public static synchronized void nativeIngress() {
        INGRESS.incrementAndGet();
        MAIN.removeCallbacks(FENCE_CHANGED); MAIN.post(FENCE_CHANGED);
    }

    /** clearTrack hook; the engine itself closes its protocol session after this returns. */
    public static void hostInvalidated() {
        QqNativeLyricAdapter a = installed;
        if (a != null) a.end(false);
    }

    private void end(boolean closeProtocol) {
        LyricProtocol.Session old = protocol;
        identity = null; protocol = null; latest = null; lastSnapshot = null; observedSequence = -1;
        MAIN.removeCallbacks(sampleTask); MAIN.removeCallbacks(timeout);
        if (closeProtocol && old != null) old.close();
    }

    public void close() {
        LyricProtocol.requireLocalMain();
        if (closed) return;
        closed = true; end(true); wire.close();
        if (installed == this) installed = null;
    }
}
