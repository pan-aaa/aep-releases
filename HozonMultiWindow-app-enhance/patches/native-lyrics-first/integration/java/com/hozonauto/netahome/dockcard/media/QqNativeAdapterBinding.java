package com.hozonauto.netahome.dockcard.media;

import android.content.Context;
import android.os.RemoteException;

/** Maps the common host lifecycle to the QQ core without inventing endpoint authority. */
public final class QqNativeAdapterBinding implements NativeLyricAdapter {
    /**
     * Supplied by a real QQ endpoint integration after authorization and source selection.
     * Return null if any user/token/full-song/playback-instance relationship is unproved.
     * This method must not stamp the expected Track onto anonymous playback callbacks.
     */
    public interface EndpointProvider {
        Endpoint acquire(Context application, LyricProtocol.Track expected);
    }

    public static final class Endpoint {
        public final QqNativeLyricAdapter.Selection selection;
        public final QqNativeLyricAdapter.Sampler sampler;
        public final String fullSongId;
        public final long playbackGeneration;

        public Endpoint(QqNativeLyricAdapter.Selection selected, QqNativeLyricAdapter.Sampler snapshots,
                        String songId, long upstreamGeneration) {
            if (selected == null || snapshots == null || songId == null || songId.length() == 0
                    || upstreamGeneration < 0) throw new IllegalArgumentException("Missing identified QQ endpoint");
            selection = selected; sampler = snapshots; fullSongId = songId;
            playbackGeneration = upstreamGeneration;
        }
    }

    private final EndpointProvider endpoints;
    private QqNativeLyricAdapter current;

    public QqNativeAdapterBinding(EndpointProvider provider) {
        if (provider == null) throw new IllegalArgumentException("QQ endpoint provider required");
        endpoints = provider;
    }

    @Override public void start(Context application, LyricProtocol.Track hostTrack) {
        LyricProtocol.requireLocalMain();
        stop();
        if (application == null || hostTrack == null || hostTrack.source != 5) return;
        Endpoint endpoint = endpoints.acquire(application, hostTrack);
        if (endpoint == null || !endpoint.fullSongId.equals(hostTrack.id)) return;
        try {
            current = new QqNativeLyricAdapter(endpoint.selection, endpoint.sampler);
            QqNativeLyricAdapter.Identity captured = current.begin(endpoint.fullSongId, endpoint.playbackGeneration);
            // begin may observe a newer host revision. It must never retag this start's request.
            if (captured == null || captured.track != hostTrack || !current.requestLyrics(captured)) stop();
        } catch (RemoteException | RuntimeException unavailable) {
            stop();
            McLyricEngine.diagnostic("qq_binding", unavailable);
        }
    }

    @Override public void stop() {
        LyricProtocol.requireLocalMain();
        QqNativeLyricAdapter previous = current;
        current = null;
        if (previous != null) previous.close();
    }
}
