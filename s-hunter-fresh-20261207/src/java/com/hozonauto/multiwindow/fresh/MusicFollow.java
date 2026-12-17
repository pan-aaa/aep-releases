package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.content.pm.PackageManager;
import android.media.AudioAttributes;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.lang.ref.WeakReference;
import java.util.LinkedHashMap;
import java.util.List;
import static com.hozonauto.multiwindow.fresh.Diagnostic.*;

public final class MusicFollow implements MediaSessionManager.OnActiveSessionsChangedListener, Runnable {
    private static WeakReference<MusicFollow> active = new WeakReference<>(null);
    private final MusicDirectory.ManageButton owner;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final LinkedHashMap<MediaSession.Token, MediaController> watching = new LinkedHashMap<>();
    private MediaSessionManager manager;
    private MediaSession.Token applied, suppressed;
    private boolean started, waiting, oemPending, scheduled;
    private int oemPlaying;
    private long operation, lastSelectionAt, lastSkipAt;
    private MediaSession.Token lastSelectionToken;
    private int selectionAttempts;
    private final MediaController.Callback changes = new MediaController.Callback() {
        @Override public void onPlaybackStateChanged(PlaybackState state) { schedule(); }
        @Override public void onSessionDestroyed() { schedule(); }
    };

    MusicFollow(MusicDirectory.ManageButton owner) { this.owner = owner; }

    static boolean external(String name) {
        return !"of.mediaserver.hz".equals(name) && !"com.android.bluetooth".equals(name)
                && !"com.android.car.radio".equals(name) && !"com.android.server.telecom".equals(name);
    }

    void start() {
        if (started) {
            if (waiting && owner.ready()) schedule();
            return;
        }
        started = true;
        Context context = owner.getContext();
        active = new WeakReference<>(this);
        if (context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL") != PackageManager.PERMISSION_GRANTED) {
            music(Event.follow_gate, Result.unsupported, Reason.permission_denied, 0, 0, ++operation);
            return;
        }
        try {
            manager = (MediaSessionManager) context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            manager.addOnActiveSessionsChangedListener(this, null, main);
            music(Event.follow_gate, Result.observed, Reason.none, 1, 0, ++operation);
            schedule();
        } catch (RuntimeException unavailable) {
            manager = null;
            music(Event.follow_gate, Result.failed, Reason.component_unavailable, 0, 0, ++operation);
        }
    }

    void stop() {
        if (!started) return;
        started = false;
        if (active.get() == this) active.clear();
        main.removeCallbacks(this);
        if (manager != null) try { manager.removeOnActiveSessionsChangedListener(this); }
        catch (RuntimeException unavailable) { music(Event.follow_gate, Result.failed, Reason.remote_disconnected, 0, 0, ++operation); }
        for (MediaController controller : watching.values()) unwatch(controller);
        watching.clear();
        manager = null;
        applied = suppressed = null;
        oemPending = waiting = scheduled = false;
        oemPlaying = 0;
        lastSelectionToken = null;
        selectionAttempts = 0;
        lastSelectionAt = lastSkipAt = 0;
    }

    private void unwatch(MediaController controller) {
        try { controller.unregisterCallback(changes); }
        catch (RuntimeException unavailable) { music(Event.follow_gate, Result.failed, Reason.remote_disconnected, 0, 0, ++operation); }
    }

    @Override public void onActiveSessionsChanged(List<MediaController> sessions) { schedule(); }

    private void schedule() {
        if (started && !scheduled) scheduled = main.postDelayed(this, 120);
    }

    void resume() { if (waiting) schedule(); }

    static void manualOem() {
        MusicFollow follow = active.get();
        if (follow != null) follow.manual();
    }

    void manual() {
        oemPending = false;
        applied = null;
        if (manager == null) return;
        try {
            List<MediaController> sessions = manager.getActiveSessions(null);
            MediaController current = mediaKeyPlaying(sessions);
            if (current == null) current = playing(sessions);
            suppressed = current == null ? null : current.getSessionToken();
            music(Event.follow_gate, Result.observed, Reason.none, suppressed == null ? 0 : 1,
                    0, ++operation);
        } catch (RuntimeException unavailable) {
            music(Event.follow_gate, Result.failed, Reason.remote_exception, 0, 0, ++operation);
        }
    }

    public static void oemState(int source, boolean playing) {
        MusicFollow follow = active.get();
        if (follow == null || source <= 0) return;
        if (!playing) {
            if (follow.oemPlaying == source) {
                follow.oemPlaying = 0;
                follow.oemPending = false;
                music(Event.follow_oem, Result.observed, Reason.unchanged, 0, 0, ++follow.operation);
            }
        } else if (source != follow.oemPlaying) {
            follow.oemPlaying = source;
            follow.oemPending = true;
            music(Event.follow_oem, Result.observed, Reason.none, source, 0, ++follow.operation);
            follow.schedule();
        }
    }

    private boolean factory(String name) {
        return !"com.android.server.telecom".equals(name) && !external(name);
    }

    private boolean isPlaying(MediaController controller) {
        if (controller == null) return false;
        MediaController.PlaybackInfo info = controller.getPlaybackInfo();
        if (info != null && info.getAudioAttributes() != null) {
            int usage = info.getAudioAttributes().getUsage();
            if (usage != AudioAttributes.USAGE_MEDIA && usage != AudioAttributes.USAGE_UNKNOWN) return false;
        }
        PlaybackState state = controller.getPlaybackState();
        return state != null && state.getState() == PlaybackState.STATE_PLAYING;
    }

    private boolean eligible(MediaController controller) {
        if (!isPlaying(controller)) return false;
        String name = controller.getPackageName();
        return factory(name) || MusicDirectory.savedSource(name) != null;
    }

    private MediaController mediaKeyPlaying(List<MediaController> sessions) {
        if (Build.VERSION.SDK_INT < 33 || manager == null) return null;
        MediaSession.Token target = manager.getMediaKeyEventSession();
        if (target == null) return null;
        for (MediaController controller : sessions) {
            if (target.equals(controller.getSessionToken()) && eligible(controller)) return controller;
        }
        return null;
    }

    private MediaController playing(List<MediaController> sessions) {
        MediaController only = null;
        int count = 0;
        for (MediaController controller : sessions) {
            if (!eligible(controller)) continue;
            only = controller;
            count++;
        }
        return count == 1 ? only : null;
    }

    private int playingCount(List<MediaController> sessions) {
        int count = 0;
        for (MediaController controller : sessions) if (eligible(controller)) count++;
        return count;
    }

    private boolean stillPlaying(List<MediaController> sessions, MediaSession.Token token) {
        if (token == null) return false;
        for (MediaController controller : sessions) {
            if (token.equals(controller.getSessionToken()) && isPlaying(controller)) return true;
        }
        return false;
    }

    private int skipCode = -1;

    private void skip(Reason reason, int count) {
        int code = reason.ordinal();
        long now = SystemClock.elapsedRealtime();
        if (code == skipCode && now - lastSkipAt < 1500) return;
        skipCode = code;
        lastSkipAt = now;
        music(Event.follow_session, Result.skipped, reason, count, 0, ++operation);
    }

    private void returnToOem(int count) {
        oemPending = false;
        applied = null;
        if (!MusicCardPanel.hasSelection()) {
            music(Event.follow_oem, Result.observed, Reason.none, count, 0, ++operation);
            return;
        }
        long attempt = ++operation;
        music(Event.follow_oem, Result.requested, Reason.submitted_unobserved, count, 0, attempt);
        MusicCardPanel.oemSelected();
        if (!MusicCardPanel.hasSelection())
            music(Event.follow_oem, Result.observed, Reason.none, count, 0, attempt);
        else music(Event.follow_oem, Result.unknown, Reason.submitted_unobserved, count, 0, attempt);
    }

    private void select(MediaController controller, MusicDiscovery.Candidate candidate, int count) {
        MediaSession.Token token = controller.getSessionToken();
        if (token.equals(suppressed)) return;
        if (token.equals(applied) && MusicCardPanel.isSelected(candidate.key())) return;
        long now = SystemClock.elapsedRealtime();
        if (!token.equals(lastSelectionToken)) {
            lastSelectionToken = token;
            selectionAttempts = 0;
        }
        if (selectionAttempts >= 2 || now - lastSelectionAt < 1600) {
            skip(Reason.rate_limit, count);
            return;
        }
        lastSelectionAt = now;
        selectionAttempts++;
        applied = token;
        long attempt = ++operation;
        music(Event.follow_session, Result.requested, Reason.submitted_unobserved, count, 0, attempt);
        owner.select(candidate);
        if (MusicCardPanel.isSelected(candidate.key()))
            music(Event.follow_session, Result.observed, Reason.none, count, 0, attempt);
        else music(Event.follow_session, Result.unknown, Reason.submitted_unobserved, count, 0, attempt);
    }

    private List<MediaController> observeSessions() {
        if (manager == null) return java.util.Collections.emptyList();
        List<MediaController> sessions = manager.getActiveSessions(null);
        LinkedHashMap<MediaSession.Token, MediaController> live = new LinkedHashMap<>();
        for (MediaController controller : sessions) {
            MediaSession.Token token = controller.getSessionToken();
            live.put(token, controller);
            if (!watching.containsKey(token)) {
                controller.registerCallback(changes, main);
                watching.put(token, controller);
            }
        }
        for (MediaSession.Token token : new java.util.ArrayList<>(watching.keySet())) {
            if (!live.containsKey(token)) unwatch(watching.remove(token));
        }
        return sessions;
    }

    @Override public void run() {
        scheduled = false;
        if (!started || active.get() != this) return;
        waiting = !owner.ready();
        if (waiting) return;
        try {
            List<MediaController> sessions = observeSessions();
            MediaController target = mediaKeyPlaying(sessions);
            if (target != null) {
                MediaSession.Token token = target.getSessionToken();
                if (token.equals(suppressed)) return;
                suppressed = null;
                String name = target.getPackageName();
                if (factory(name)) {
                    returnToOem(1);
                    return;
                }
                MusicDiscovery.Candidate candidate = MusicDirectory.savedSource(name);
                if (candidate != null) {
                    select(target, candidate, 1);
                    oemPending = false;
                    return;
                }
            }
            if (oemPending) {
                returnToOem(oemPlaying);
                return;
            }
            if (suppressed != null) {
                if (stillPlaying(sessions, suppressed)) return;
                suppressed = null;
            }
            int count = playingCount(sessions);
            MediaController controller = playing(sessions);
            if (controller == null) {
                if (count > 1) skip(Reason.ambiguous_input, count);
                else if (!sessions.isEmpty()) skip(Reason.no_candidates, 0);
                return;
            }
            String name = controller.getPackageName();
            if (factory(name)) {
                returnToOem(count);
                return;
            }
            MusicDiscovery.Candidate candidate = MusicDirectory.savedSource(name);
            if (candidate != null) select(controller, candidate, count);
        } catch (RuntimeException unavailable) {
            music(Event.follow_session, Result.failed, Reason.remote_exception, 0, 0, ++operation);
        }
    }
}
