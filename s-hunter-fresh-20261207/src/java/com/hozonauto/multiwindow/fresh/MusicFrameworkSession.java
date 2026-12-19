package com.hozonauto.multiwindow.fresh;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.media.MediaMetadata;
import android.media.browse.MediaBrowser;
import android.media.session.MediaController;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.os.Handler;
import android.os.Looper;
import java.util.List;
import static com.hozonauto.multiwindow.fresh.Diagnostic.*;

public final class MusicFrameworkSession {
    private final Context context;
    private final MusicDiscovery.Candidate candidate;
    private final MusicPlayback.Observer observer;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final long generation;
    private MediaBrowser browser;
    private MediaController controller;
    private boolean closed, publicSession;
    private int uid;
    private long updated, installed, operation, requestedPosition;
    private int pending = -1;
    private boolean requestedPlaying;
    private String previousTrack = "";
    private final Runnable timeout = new Runnable() {
        public void run() { if (!closed && controller == null) fallback(); }
    };
    private final Runnable pendingTimeout = new Runnable() {
        public void run() {
            if (!closed && pending >= 0) {
                log(Event.remote_result, Result.unknown, Reason.submitted_unobserved, pending);
                pending = -1;
            }
        }
    };
    private final Runnable tick = new Runnable() {
        public void run() {
            if (closed) return;
            publish();
            if (!closed) main.postDelayed(this, 1000);
        }
    };
    private final MediaController.Callback callback = new MediaController.Callback() {
        @Override public void onMetadataChanged(MediaMetadata metadata) { if (!closed) publish(); }
        @Override public void onExtrasChanged(android.os.Bundle extras) { if (!closed) publish(); }
        @Override public void onPlaybackStateChanged(PlaybackState state) { if (!closed) publish(); }
        @Override public void onSessionDestroyed() { if (!closed) fail("播放会话已关闭，请重新连接", Reason.remote_disconnected); }
    };

    public MusicFrameworkSession(Context context, MusicDiscovery.Candidate candidate,
            MusicPlayback.Observer observer, long generation) {
        this.context = context; this.candidate = candidate; this.observer = observer; this.generation = generation;
    }

    public void connect() {
        try {
            MusicDiscovery.Candidate current = MusicDiscovery.inspect(context, candidate.packageName, candidate.service, candidate.origin);
            if (current.availability != MusicDiscovery.Availability.visible || !candidate.signers.equals(current.signers)) {
                fail("应用身份或媒体服务已变化，请刷新重选", Reason.identity_changed); return;
            }
            PackageInfo info = context.getPackageManager().getPackageInfo(candidate.packageName, 0);
            uid = info.applicationInfo.uid; updated = info.lastUpdateTime; installed = info.firstInstallTime;
            log(Event.remote_request, Result.requested, Reason.none, 0);
            observer.changed(empty("正在连接所选应用的媒体服务"));
            if (candidate.origin == MusicDiscovery.Origin.system) { fallback(); return; }
            if (context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL") == PackageManager.PERMISSION_GRANTED) {
                MediaController active = null;
                try { active = unique(); }
                catch (RuntimeException unavailable) { log(Event.follow_gate, Result.failed, Reason.remote_exception, 0); }
                if (active != null) {
                    publicSession = true;
                    attach(active);
                    return;
                }
            }
            browser = new MediaBrowser(context, new ComponentName(candidate.packageName, candidate.service),
                    new MediaBrowser.ConnectionCallback() {
                        @Override public void onConnected() {
                            if (closed || browser == null || publicSession) return;
                            try {
                                if (!new ComponentName(candidate.packageName, candidate.service).equals(browser.getServiceComponent())) {
                                    fail("媒体服务身份不符", Reason.identity_changed); return;
                                }
                                attach(new MediaController(MusicFrameworkSession.this.context, browser.getSessionToken()));
                            } catch (RuntimeException failure) { fallback(); }
                        }
                        @Override public void onConnectionFailed() { if (!closed && !publicSession) fallback(); }
                        @Override public void onConnectionSuspended() {
                            if (!closed && !publicSession) fail("媒体服务连接中断，请重新连接", Reason.remote_disconnected);
                        }
                    }, null);
            browser.connect(); main.postDelayed(timeout, 10000);
        } catch (SecurityException denied) { fail("媒体服务访问被拒绝", Reason.permission_denied); }
        catch (Exception failure) { fail("媒体服务连接失败", Reason.remote_exception); }
    }

    private boolean identity() {
        try {
            PackageInfo info = context.getPackageManager().getPackageInfo(candidate.packageName, 0);
            return info.applicationInfo.enabled && info.applicationInfo.uid == uid && info.lastUpdateTime == updated
                    && info.firstInstallTime == installed && candidate.signers.equals(MusicDiscovery.signers(context, candidate.packageName));
        } catch (Exception unavailable) { return false; }
    }

    private MediaController unique() {
        MediaSessionManager manager = (MediaSessionManager) context.getSystemService(Context.MEDIA_SESSION_SERVICE);
        if (manager == null) return null;
        List<MediaController> values = manager.getActiveSessions(null);
        MediaController found = null;
        for (MediaController value : values) if (candidate.packageName.equals(value.getPackageName())) {
            if (found != null && !found.getSessionToken().equals(value.getSessionToken())) return null;
            found = value;
        }
        return found;
    }

    private void fallback() {
        if (closed || publicSession) return;
        main.removeCallbacks(timeout);
        if (browser != null) { MediaBrowser old = browser; browser = null; old.disconnect(); }
        if (context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL") != PackageManager.PERMISSION_GRANTED) {
            fail("媒体服务未连接，且当前没有系统会话读取授权；可先打开音乐应用后重试", Reason.permission_denied); return;
        }
        try {
            publicSession = true;
            MediaController selected = unique();
            if (selected == null) { fail("所选应用没有唯一可读播放会话，请先打开应用播放后重试", Reason.remote_not_ready); return; }
            attach(selected);
        } catch (RuntimeException denied) { fail("系统播放会话不可读取", Reason.permission_denied); }
    }

    private void attach(MediaController selected) {
        if (closed) return;
        if (!identity() || !candidate.packageName.equals(selected.getPackageName())) {
            fail("播放会话身份不符", Reason.identity_changed); return;
        }
        if (controller != null) controller.unregisterCallback(callback);
        controller = selected; controller.registerCallback(callback, main);
        main.removeCallbacks(timeout); main.removeCallbacks(tick);
        log(Event.remote_result, Result.observed, Reason.none, publicSession ? 2 : 1);
        tick.run();
    }

    private void publish() {
        if (closed || controller == null) return;
        try {
            if (!identity()) { fail("应用已更新或身份变化，请重新选择", Reason.identity_changed); return; }
            if (publicSession) {
                MediaController selected = unique();
                if (selected == null || !selected.getSessionToken().equals(controller.getSessionToken())) {
                    fail("所选应用播放会话已变化，请重新连接", Reason.remote_disconnected); return;
                }
            }
            MediaMetadata metadata = controller.getMetadata();
            PlaybackState state = controller.getPlaybackState();
            long actions = state == null ? 0 : state.getActions();
            boolean playing = state != null && state.getState() == PlaybackState.STATE_PLAYING;
            String title = metadata == null ? "" : text(metadata.getString(MediaMetadata.METADATA_KEY_TITLE));
            String artist = metadata == null ? "" : text(metadata.getString(MediaMetadata.METADATA_KEY_ARTIST));
            String id = metadata == null ? "" : text(metadata.getString(MediaMetadata.METADATA_KEY_MEDIA_ID));
            long duration = metadata == null ? 0 : Math.max(0, metadata.getLong(MediaMetadata.METADATA_KEY_DURATION));
            long position = state == null ? 0 : Math.max(0, state.getPosition());
            if (playing && state.getPosition() >= 0 && state.getLastPositionUpdateTime() > 0) {
                long elapsed = android.os.SystemClock.elapsedRealtime() - state.getLastPositionUpdateTime();
                float speed = state.getPlaybackSpeed();
                if (elapsed > 0 && speed > 0 && speed <= 8) position += (long) (speed * elapsed);
            }
            if (duration > 0) position = Math.min(position, duration);
            MusicPlayback.Snapshot snapshot = new MusicPlayback.Snapshot(state == null ? "会话已连接，等待播放状态" : "已连接所选应用媒体会话",
                    title, artist, true, playing, supported(actions, playing ? PlaybackState.ACTION_PAUSE : PlaybackState.ACTION_PLAY)
                    || supported(actions, PlaybackState.ACTION_PLAY_PAUSE), supported(actions, PlaybackState.ACTION_SKIP_TO_PREVIOUS),
                    supported(actions, PlaybackState.ACTION_SKIP_TO_NEXT), duration > 0 && supported(actions, PlaybackState.ACTION_SEEK_TO),
                    position, duration);
            if (metadata != null) {
                snapshot.album = text(metadata.getString(MediaMetadata.METADATA_KEY_ALBUM));
                snapshot.mediaId = id;
                snapshot.playerPackage = candidate.packageName;
                snapshot.qishui = "com.luna.music.car".equals(candidate.packageName)
                        || "com.luna.music".equals(candidate.packageName);
                snapshot.lyrics = lyrics(metadata);
                if (!snapshot.lyrics.isEmpty()) snapshot.lyricInput = 1;
                try {
                    if (metadata.getLong("android.media.metadata.IS_LIVE") == 1 || "1".equals(metadata.getString("live"))) {
                        snapshot.lyricInput |= 128;
                    }
                } catch (RuntimeException unavailable) { snapshot.lyricInput |= 64; }
                if (snapshot.qishui) {
                    readSodaIdentity(metadata, snapshot);
                } else if ("io.neta.music".equals(candidate.packageName)) {
                    readSessionLyrics(snapshot);
                }
                snapshot.actions = MusicActions.available(controller, state, metadata);
                snapshot.artwork = metadata.getBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART);
                if (snapshot.artwork == null) snapshot.artwork = metadata.getBitmap(MediaMetadata.METADATA_KEY_ART);
            }
            observer.changed(snapshot);
            if (extraAction != null && snapshot.actions != null && extraTrack.equals(snapshot.actions.track)
                    && snapshot.actions.collect != null && extraIsCollect
                    && snapshot.actions.collect.heart != extraAction.heart) {
                logExtra(Result.observed, Reason.none);
                extraAction = null;
                main.removeCallbacks(extraTimeout);
            }
            String track = id + "\n" + title + "\n" + artist;
            if (pending >= 0 && (pending == 0 && state != null
                    && (requestedPlaying ? state.getState() == PlaybackState.STATE_PLAYING : state.getState() == PlaybackState.STATE_PAUSED)
                    || (pending == 1 || pending == 2) && !track.equals(previousTrack)
                    || pending == 3 && state != null && Math.abs(state.getPosition() - requestedPosition) < 1500)) {
                log(Event.remote_observation, Result.observed, Reason.none, pending);
                pending = -1; main.removeCallbacks(pendingTimeout);
            }
        } catch (RuntimeException failure) { fail("媒体状态读取失败", Reason.remote_exception); }
    }

    private MusicActions.Choice extraAction;
    private String extraTrack;
    private boolean extraIsCollect;
    private long extraOperation;
    private final Runnable extraTimeout = new Runnable() {
        public void run() {
            if (extraAction != null) logExtra(Result.unknown, Reason.submitted_unobserved);
            extraAction = null;
        }
    };

    private void logExtra(Result result, Reason reason) {
        Diagnostic.music(result == Result.requested ? Event.remote_request : Event.remote_observation,
                result, reason, extraIsCollect ? 4 : 5, generation, extraOperation);
    }

    void extra(MusicActions expected, MusicActions.Choice choice) {
        if (closed || controller == null || extraAction != null) return;
        try {
            MediaController current = publicSession ? unique() : controller;
            if (current == null || !identity() || !expected.session.equals(current.getSessionToken())
                    || !controller.getSessionToken().equals(current.getSessionToken())) {
                log(Event.remote_result, Result.skipped, Reason.identity_changed, 4); return;
            }
            MusicActions available = MusicActions.available(current, current.getPlaybackState(), current.getMetadata());
            if (available == null || !expected.track.equals(available.track) || !available.supports(choice)) {
                log(Event.remote_result, Result.skipped, Reason.stale_card, 4); return;
            }
            extraAction = choice; extraTrack = expected.track; extraIsCollect = choice == expected.collect;
            extraOperation = ++extraSequence;
            logExtra(Result.requested, Reason.submitted_unobserved);
            if (choice.action.isEmpty()) current.getTransportControls().setRating(android.media.Rating.newHeartRating(choice.heart));
            else current.getTransportControls().sendCustomAction(choice.action, null);
            main.postDelayed(extraTimeout, 5000);
        } catch (RuntimeException failed) {
            if (extraAction != null) logExtra(Result.failed, Reason.remote_exception);
            extraAction = null;
        }
    }

    private long extraSequence = 1000000;

    public void command(int action, long position) {
        if (closed || controller == null) return;
        if (pending >= 0) { log(Event.remote_result, Result.skipped, Reason.worker_busy, action); return; }
        try {
            if (!identity()) { fail("应用身份已变化", Reason.identity_changed); return; }
            if (publicSession) {
                MediaController selected = unique();
                if (selected == null || !selected.getSessionToken().equals(controller.getSessionToken())) {
                    fail("播放会话已变化", Reason.remote_disconnected); return;
                }
            }
            PlaybackState state = controller.getPlaybackState();
            long actions = state == null ? 0 : state.getActions();
            boolean playing = state != null && state.getState() == PlaybackState.STATE_PLAYING;
            long needed = action == 0 ? (playing ? PlaybackState.ACTION_PAUSE : PlaybackState.ACTION_PLAY)
                    : action == 1 ? PlaybackState.ACTION_SKIP_TO_PREVIOUS : action == 2 ? PlaybackState.ACTION_SKIP_TO_NEXT
                    : action == 3 ? PlaybackState.ACTION_SEEK_TO : 0;
            if (needed == 0 || !supported(actions, needed) && !(action == 0 && supported(actions, PlaybackState.ACTION_PLAY_PAUSE))) {
                log(Event.remote_result, Result.unsupported, Reason.contract_pending, action); return;
            }
            MediaMetadata metadata = controller.getMetadata();
            previousTrack = metadata == null ? "\n\n" : text(metadata.getString(MediaMetadata.METADATA_KEY_MEDIA_ID)) + "\n"
                    + text(metadata.getString(MediaMetadata.METADATA_KEY_TITLE)) + "\n" + text(metadata.getString(MediaMetadata.METADATA_KEY_ARTIST));
            requestedPlaying = !playing;
            long duration = metadata == null ? 0 : metadata.getLong(MediaMetadata.METADATA_KEY_DURATION);
            if (action == 3 && duration <= 0) return;
            requestedPosition = Math.max(0, Math.min(position, duration));
            pending = action; operation++;
            log(Event.remote_request, Result.requested, Reason.submitted_unobserved, action);
            MediaController.TransportControls controls = controller.getTransportControls();
            if (action == 0) { if (playing) controls.pause(); else controls.play(); }
            else if (action == 1) controls.skipToPrevious();
            else if (action == 2) controls.skipToNext();
            else controls.seekTo(requestedPosition);
            main.postDelayed(pendingTimeout, 5000);
        } catch (RuntimeException failure) { fail("媒体控制请求失败", Reason.remote_exception); }
    }

    private static void readSodaIdentity(MediaMetadata metadata, MusicPlayback.Snapshot snapshot) {
        try {
            String uri = "";
            if (metadata.containsKey(MediaMetadata.METADATA_KEY_MEDIA_URI)) {
                try { uri = LyricSearch.shareId(metadata.getString(MediaMetadata.METADATA_KEY_MEDIA_URI)); }
                catch (RuntimeException invalidType) { snapshot.lyricInput |= 64; }
            }
            String shared = LyricSearch.shareId(snapshot.mediaId);
            String track = null;
            if (metadata.containsKey("track_id")) {
                try { track = metadata.getString("track_id"); } catch (RuntimeException invalidType) { }
                if (track == null) {
                    try {
                        long numeric = metadata.getLong("track_id");
                        if (numeric > 0) track = Long.toString(numeric);
                        else snapshot.lyricInput |= 256;
                    } catch (RuntimeException unavailable) { snapshot.lyricInput |= 64; }
                } else if (!track.matches("[0-9]{6,24}")) snapshot.lyricInput |= 256;
            }
            String hint = track != null && track.matches("[0-9]{6,24}") ? track : "";
            String selected = uri.isEmpty() ? shared : uri;
            if ((!uri.isEmpty() && !shared.isEmpty() && !uri.equals(shared))
                    || (!hint.isEmpty() && !selected.isEmpty() && !hint.equals(selected))) {
                snapshot.lyricInput |= 16;
                return;
            }
            if ((snapshot.lyricInput & 64) != 0 && selected.isEmpty() && hint.isEmpty()) return;
            snapshot.qishuiTrack = selected.isEmpty() ? hint : selected;
            if (!selected.isEmpty()) snapshot.lyricInput |= 4;
            else if (!hint.isEmpty()) snapshot.lyricInput |= 8;
            else if (snapshot.mediaId.matches("[0-9]{19}")) snapshot.lyricInput |= 32;
        } catch (RuntimeException unavailable) { snapshot.lyricInput |= 64; }
    }

    private void readSessionLyrics(MusicPlayback.Snapshot snapshot) {
        try {
            android.os.Bundle extras = controller.getExtras();
            String prefix = "io.neta.music.lyrics.";
            if (extras == null || extras.getLong(prefix + "VERSION", 0L) != 1L
                    || snapshot.mediaId.isEmpty() || !snapshot.mediaId.equals(extras.getString(prefix + "MEDIA_ID"))) return;
            String artist = extras.getString(prefix + "ARTIST");
            if (artist != null && !artist.trim().isEmpty() && artist.length() <= 256) snapshot.lyricArtist = artist;
            if (!"ready".equals(extras.getString(prefix + "STATE"))) return;
            String supplied = extras.getString("android.media.metadata.LYRIC");
            if (supplied != null && supplied.length() <= 65536 && (LyricSearch.hasTimedLyrics(supplied)
                    || !LyricSearch.hasTimedLyrics(snapshot.lyrics) && !LyricSearch.isPlaceholder(supplied))) {
                snapshot.lyrics = supplied;
                snapshot.lyricInput |= 2;
            }
        } catch (RuntimeException unavailable) { snapshot.lyricInput |= 64; }
    }

    private static final String[] LYRIC_KEYS = { "android.media.metadata.LYRICS", "android.media.metadata.LYRIC", "lyrics", "lyric", "lrc" };
    private static String lyrics(MediaMetadata metadata) {
        String fallback = "";
        for (String key : LYRIC_KEYS) {
            if (!metadata.containsKey(key)) continue;
            try {
                CharSequence value = metadata.getText(key);
                if (value == null || value.length() == 0 || value.length() > 65536) continue;
                String text = value.toString();
                if (text.indexOf('[') >= 0 && LyricSearch.hasTimedLyrics(text)) return text;
                if (fallback.isEmpty() && !LyricSearch.isPlaceholder(text)) fallback = text;
            } catch (RuntimeException ignored) { }
        }
        return fallback;
    }

    private static boolean supported(long actions, long flag) { return (actions & flag) != 0; }
    private static String text(String value) { return value == null ? "" : value.length() > 256 ? value.substring(0, 256) : value; }
    private static MusicPlayback.Snapshot empty(String message) {
        return new MusicPlayback.Snapshot(message, "", "", false, false, false, false, false, false, 0, 0);
    }
    private void log(Event event, Result result, Reason reason, int count) {
        Diagnostic.music(event, result, reason, count, generation, operation);
    }
    private void fail(String message, Reason reason) {
        if (closed) return;
        log(Event.remote_result, Result.failed, reason, 0);
        close(); observer.changed(empty(message));
    }
    public void close() {
        main.removeCallbacks(extraTimeout);
        if (extraAction != null) logExtra(Result.skipped, Reason.superseded);
        extraAction = null;
        closed = true; pending = -1;
        main.removeCallbacks(timeout); main.removeCallbacks(tick); main.removeCallbacks(pendingTimeout);
        if (controller != null) { try { controller.unregisterCallback(callback); } catch (RuntimeException ignored) {} controller = null; }
        if (browser != null) { MediaBrowser old = browser; browser = null; try { old.disconnect(); } catch (RuntimeException ignored) {} }
    }
}
