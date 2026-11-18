package com.hozonauto.netahome.dockcard.media;

import android.os.Binder;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;

/** V1 protocol core. No exported Android component/receiver or IPC transport is registered. */
public final class LyricProtocol {
    public static final int VERSION = 1;
    public static final String TIME_UNIT = "ms";
    public static final int PLAYING = 1, PAUSED = 2, STOPPED = 3;
    public static final int DOCUMENT = 1, POSITION = 2, CLEAR = 3, DISCONNECT = 4;
    public static final long LEASE_MS = 15000L;
    private LyricProtocol() { }

    /** Unforgeable within this API; the host supplies identities and generations. */
    public static final class Track {
        public final int source;
        public final String id, title, artist, album;
        public final long durationMs, generation;
        Track(int src, String key, String name, String singer, String record, long duration, long epoch) {
            source = src; id = key; title = name; artist = singer; album = record;
            durationMs = duration; generation = epoch;
        }
        boolean sameSong(Track other) {
            return other != null && source == other.source && id.equals(other.id)
                    && title.equals(other.title) && artist.equals(other.artist)
                    && album.equals(other.album) && durationMs == other.durationMs;
        }
    }

    /** Must be called on the UI thread by a trusted in-process adapter only. */
    public static Session connect(int version, String provider) {
        requireLocalMain();
        if (version != VERSION || provider == null || !provider.matches("[A-Za-z0-9_.-]{1,128}"))
            throw new IllegalArgumentException("Unsupported lyric protocol/provider");
        return McLyricEngine.connect(provider);
    }

    public static final class Session {
        public final String provider;
        final Track track;
        final long ingress;
        long lastSequence = -1, lastReceivedMs;
        boolean closed;
        Session(String name, Track identity, long revision) {
            provider = name; track = identity; ingress = revision; lastReceivedMs = SystemClock.elapsedRealtime();
        }
        public Track track() { requireLocalMain(); return track; }

        /** Every event carries version, identity, strictly increasing sequence and sender clock. */
        public boolean submit(int version, Track identity, long sequence, long sentElapsedMs,
                              String timeUnit, int kind, int state, long positionMs, String lrc) {
            requireLocalMain();
            long age = SystemClock.elapsedRealtime() - sentElapsedMs;
            if (closed || version != VERSION || identity != track || sequence < 0
                    || sequence <= lastSequence || !TIME_UNIT.equals(timeUnit) || age < 0 || age > 5000L
                    || state < PLAYING || state > STOPPED || kind < DOCUMENT || kind > DISCONNECT
                    || positionMs < 0 || positionMs > Integer.MAX_VALUE
                    || (track.durationMs > 0 && positionMs > track.durationMs)) return false;
            if (lrc != null && lrc.length() > LyricDocument.MAX_CHARS) return false;
            if (kind != DOCUMENT && lrc != null) return false;
            return McLyricEngine.submit(this, sequence, kind, state, positionMs, lrc);
        }
        public void close() {
            requireLocalMain();
            McLyricEngine.disconnect(this);
        }
    }

    static void requireLocalMain() {
        if (Binder.getCallingUid() != Process.myUid()) throw new SecurityException("Local adapter only");
        if (Looper.myLooper() != Looper.getMainLooper()) throw new IllegalStateException("UI thread required");
    }
}
