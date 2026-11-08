package com.hozonauto.netahome.dockcard.media;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

/** Conditional adapter. No default provider: anonymous OEM progress cannot implement this seam. */
public final class NeteaseNativeAdapterBinding implements NativeLyricAdapter {
    public interface EndpointProvider {
        Endpoint acquire(Context application, LyricProtocol.Track expected);
    }
    public static final class Endpoint {
        public final NeteaseSessionWire.Identity identity;
        public final Sampler sampler;
        public Endpoint(NeteaseSessionWire.Identity captured, Sampler snapshots) {
            if (captured == null || snapshots == null) throw new IllegalArgumentException("Missing playback seam");
            identity = captured; sampler = snapshots;
        }
    }
    /** Capture identity and sequence at the producer; never label anonymous data on receipt. */
    public static final class Snapshot {
        public final NeteaseSessionWire.Identity identity;
        public final long sequence, observedElapsedMs, positionMs;
        public final int state;
        public Snapshot(NeteaseSessionWire.Identity captured, long observation, long elapsed, int playbackState, long position) {
            identity = captured; sequence = observation; observedElapsedMs = elapsed; state = playbackState; positionMs = position;
        }
    }
    /** Return null unless process, playback/seek generation, user/token and host revision still match. */
    public interface Sampler { Snapshot sample(NeteaseSessionWire.Identity expected); }
    private static final long SAMPLE_MS = 4000L, MAX_AGE_MS = 5000L;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private final EndpointProvider endpoints;
    private Run current;

    public NeteaseNativeAdapterBinding(EndpointProvider provider) {
        if (provider == null) throw new IllegalArgumentException("NetEase endpoint provider required");
        endpoints = provider;
    }

    @Override public void start(Context application, LyricProtocol.Track expected) {
        LyricProtocol.requireLocalMain(); stop();
        if (application == null || expected == null || expected.source != 8) return;
        Endpoint endpoint = endpoints.acquire(application, expected);
        if (endpoint == null || endpoint.identity.track != expected || !endpoint.identity.selection.current()) return;
        Run next = new Run(endpoint); current = next;
        try { next.start(); }
        catch (RuntimeException unavailable) { next.close(); McLyricEngine.diagnostic("netease_binding", unavailable); }
    }

    @Override public void stop() {
        LyricProtocol.requireLocalMain();
        Run old = current; current = null;
        if (old != null) old.close();
    }

    /** Each callback captures a Run, so a queued old-session event cannot address a new Session. */
    private final class Run implements NeteaseSessionWire.Listener, Runnable {
        final Endpoint endpoint;
        final NeteaseSessionWire wire;
        LyricProtocol.Session session;
        Snapshot last;
        long sequence, lastObservation = -1;
        boolean closed;
        Run(Endpoint selected) { endpoint = selected; wire = new NeteaseSessionWire(selected.identity, this); }
        void start() {
            session = LyricProtocol.connect(LyricProtocol.VERSION, "netease.native.strict");
            if (session.track() != endpoint.identity.track || !sample() || !wire.open() || !wire.requestReplay()) { close(); return; }
            MAIN.postDelayed(this, SAMPLE_MS);
        }
        boolean live() {
            return !closed && current == this && session != null && !session.closed
                    && session.track == endpoint.identity.track && endpoint.identity.selection.current();
        }
        boolean sample() {
            if (!live()) { close(); return false; }
            Snapshot observed;
            try { observed = endpoint.sampler.sample(endpoint.identity); }
            catch (RuntimeException unavailable) { close(); return false; }
            long now = SystemClock.elapsedRealtime();
            if (!live() || observed == null || observed.identity != endpoint.identity
                    || observed.sequence < 0 || observed.sequence <= lastObservation
                    || observed.observedElapsedMs < 0 || observed.observedElapsedMs > now
                    || now - observed.observedElapsedMs > MAX_AGE_MS
                    || (last != null && observed.observedElapsedMs < last.observedElapsedMs)
                    || observed.state < LyricProtocol.PLAYING || observed.state > LyricProtocol.STOPPED
                    || observed.positionMs < 0 || observed.positionMs > Integer.MAX_VALUE
                    || (endpoint.identity.track.durationMs > 0 && observed.positionMs > endpoint.identity.track.durationMs)) {
                close(); return false;
            }
            lastObservation = observed.sequence; last = observed;
            if (!send(LyricProtocol.POSITION, null)) return false;
            if (observed.state == LyricProtocol.STOPPED) { close(); return false; }
            return true;
        }
        boolean send(int kind, String lrc) {
            if (!live() || last == null || sequence == Long.MAX_VALUE) { close(); return false; }
            long now = SystemClock.elapsedRealtime();
            if (now < last.observedElapsedMs || now - last.observedElapsedMs > MAX_AGE_MS) { close(); return false; }
            long position = last.positionMs;
            if (last.state == LyricProtocol.PLAYING) position += now - last.observedElapsedMs;
            if (endpoint.identity.track.durationMs > 0) position = Math.min(position, endpoint.identity.track.durationMs);
            if (position > Integer.MAX_VALUE || !session.submit(LyricProtocol.VERSION, endpoint.identity.track,
                    ++sequence, now, LyricProtocol.TIME_UNIT, kind, last.state, position, lrc)) { close(); return false; }
            return true;
        }
        @Override public void run() {
            try {
                if (sample()) MAIN.postDelayed(this, SAMPLE_MS);
            } catch (RuntimeException unavailable) {
                close(); McLyricEngine.diagnostic("netease_sample", unavailable);
            }
        }
        @Override public void result(NeteaseSessionWire.Result result) {
            if (!live() || result.identity != endpoint.identity) { close(); return; }
            // A replayed lyric document is not a current playback sample.
            if (!sample()) return;
            if (result.status != 0 || LyricDocument.parse(result.lrc) == null) send(LyricProtocol.CLEAR, null);
            else send(LyricProtocol.DOCUMENT, result.lrc);
        }
        @Override public void disconnected() { close(); }
        void close() {
            if (closed) return;
            closed = true;
            if (current == this) current = null;
            MAIN.removeCallbacks(this); wire.close(); last = null;
            LyricProtocol.Session previous = session; session = null;
            if (previous != null) previous.close();
        }
    }
}
