package com.netamade.lyrics.source;

/**
 * Candidate producer contract, not an implementation of native capture.
 * Construct only from one atomic observation of the active native source.
 * Constructor checks validate shape; they do not prove provenance or atomicity.
 * No host hook, controller, getter adapter or default reader is installed here.
 */
public final class NeteasePlaybackSnapshot {
    // Contract states, deliberately separate from undocumented native numeric states.
    public static final int UNKNOWN = 0;
    public static final int PREPARING = 1;
    public static final int READY = 2;
    public static final int PLAYING = 3;
    public static final int PAUSED = 4;
    public static final int BUFFERING = 5;
    public static final int SEEKING = 6;
    public static final int STOPPED = 7;
    public static final int ERROR = 8;

    /**
     * Identifies a committed source occurrence, including same-song repetitions.
     * playerInstance and sourceInstance must be non-reused producer tokens.
     * process and playbackGeneration must share the existing lyric request identity.
     */
    public static final class Identity {
        public final String process, songId;
        public final long playerInstance, sourceInstance, playbackGeneration, seekGeneration;

        public Identity(String capturedProcess, long capturedPlayer, long capturedSource,
                String capturedSong, long capturedPlayback, long capturedSeek) {
            if (capturedProcess == null || capturedProcess.length() == 0 || capturedProcess.length() > 128
                    || capturedSong == null || capturedSong.length() == 0 || capturedSong.length() > 2048
                    || capturedPlayer <= 0 || capturedSource <= 0 || capturedPlayback <= 0 || capturedSeek < 0) {
                throw new IllegalArgumentException("Invalid captured source identity");
            }
            process = capturedProcess;
            playerInstance = capturedPlayer;
            sourceInstance = capturedSource;
            songId = capturedSong;
            playbackGeneration = capturedPlayback;
            seekGeneration = capturedSeek;
        }
    }

    /**
     * External implementation required. No expected identity is supplied to read().
     * Return null while identity, seek completion, clock, position basis or state is
     * unproved. A cached observation keeps its original sequence and timestamp.
     * A native lock/serialized owner must cover ALL fields, including the identity.
     */
    public interface AtomicReader {
        NeteasePlaybackSnapshot read();
    }

    public final Identity identity;
    public final long observationSequence, observedElapsedMs, positionMs;
    public final int state;
    public final float playbackSpeed;

    /**
     * positionMs uses the lyric's full-track time base, with any audition offset
     * applied within the same observation. observedElapsedMs uses the device's
     * elapsed-realtime clock, not callback delivery time. Speed is the configured
     * media-time rate; PAUSED does not turn that rate into a playing observation.
     */
    public NeteasePlaybackSnapshot(Identity captured, long sequence, long elapsedMs,
            int capturedState, long capturedPositionMs, float capturedSpeed) {
        if (captured == null || sequence <= 0 || elapsedMs < 0
                || capturedState < UNKNOWN || capturedState > ERROR
                || capturedPositionMs < 0 || capturedPositionMs > Integer.MAX_VALUE
                || Float.isNaN(capturedSpeed) || Float.isInfinite(capturedSpeed) || capturedSpeed <= 0) {
            throw new IllegalArgumentException("Invalid captured playback observation");
        }
        identity = captured;
        observationSequence = sequence;
        observedElapsedMs = elapsedMs;
        state = capturedState;
        positionMs = capturedPositionMs;
        playbackSpeed = capturedSpeed;
    }
}
