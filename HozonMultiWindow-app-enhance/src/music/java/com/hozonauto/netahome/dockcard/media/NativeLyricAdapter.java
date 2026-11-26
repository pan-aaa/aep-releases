package com.hozonauto.netahome.dockcard.media;

import android.content.Context;

/** Implementations must acquire an authorized endpoint and preserve upstream event identities. */
public interface NativeLyricAdapter {
    /** UI thread; capture this exact Track. This call grants no upstream permission or identity. */
    void start(Context application, LyricProtocol.Track hostTrack);
    /** UI thread; idempotent, releases requests/listeners and closes the captured Session. */
    void stop();
}
