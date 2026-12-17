package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import java.lang.reflect.Method;
import static com.hozonauto.multiwindow.fresh.Diagnostic.*;

/** Route A playback bridge. It only calls OEM classes already present in the APK. */
public final class MusicPlayback {
    public interface Observer { void changed(Snapshot snapshot); }

    public static final class Snapshot {
        public android.graphics.Bitmap artwork;
        public String album = "", lyrics = "", mediaId = "";
        boolean qishui;
        String qishuiTrack = "";
        String playerPackage = "", lyricArtist = "";
        int lyricInput;
        public int oemSource = -1;
        MusicActions actions;
        public final String state, title, artist;
        public final boolean connected, playing, playPause, previous, next, seek;
        public final long position, duration;

        Snapshot(String state, String title, String artist, boolean connected, boolean playing,
                boolean playPause, boolean previous, boolean next, boolean seek,
                long position, long duration) {
            this.state = state; this.title = title; this.artist = artist;
            this.connected = connected; this.playing = playing; this.playPause = playPause;
            this.previous = previous; this.next = next; this.seek = seek;
            this.position = position; this.duration = duration;
        }
    }

    private static final String MANAGER = "com.hozonauto.netahome.dockcard.media.MediaManager";
    private static final String STATUS = "com.hozonauto.netahome.dockcard.media.MediaStatusManager";
    private static final String INFO = "com.hozonauto.netahome.dockcard.media.CardMediaInfo";
    private final Observer observer;
    private final Context context;
    private MusicFrameworkSession framework;
    private final Handler main = new Handler(Looper.getMainLooper());
    private long generation, operation;
    private String selected;
    private int source = -1;
    private int pendingAction = -1;
    private long requestedPosition;
    private boolean requestedPlaying;
    private String previousTrack = "";
    private Runnable observationTimeout;
    private final Runnable tick = new Runnable() {
        public void run() {
            if (selected == null) return;
            publish();
            main.postDelayed(this, 1000);
        }
    };

    public MusicPlayback(Context context, Observer observer) {
        this.observer = observer;
        this.context = context;
        Diagnostic.initialize(context);
    }

    public boolean selected(String key) { return key != null && key.equals(selected); }

    public void connect(MusicDiscovery.Candidate expected) {
        release();
        final long attempt = ++generation;
        selected = expected.key();
        if (expected.origin == MusicDiscovery.Origin.legacy || expected.origin == MusicDiscovery.Origin.system) {
            framework = new MusicFrameworkSession(context, expected, observer, attempt);
            framework.connect();
            return;
        }
        try {
            if (expected.origin != MusicDiscovery.Origin.oem
                    || expected.availability != MusicDiscovery.Availability.visible) {
                fail("原厂音源不可用", Reason.component_unavailable); return;
            }
            source = MusicDiscovery.source(expected);
            if (source < 0) {
                fail("原厂音源模式不可读", Reason.remote_not_ready); return;
            }
            Object manager = manager();
            int before = number(invoke(manager, "getCurrentMode"), -1);
            observer.changed(empty("正在切换原厂已登记音源"));
            log(Event.remote_request, Result.requested, Reason.none, source);
            invoke(manager, "setCurrentMode", int.class, source, boolean.class, true);
            if (before != source) invoke(manager, "pauseAndPlaySource", int.class, before, int.class, source);
            if (number(invoke(manager, "getCurrentMode"), -1) != source) {
                fail("音源切换尚未确认", Reason.submitted_unobserved); return;
            }
            log(Event.remote_result, Result.observed, Reason.submitted_unobserved, source);
            tick.run();
        } catch (Throwable failure) {
            if (attempt == generation) fail("原厂音源读取失败", Reason.remote_exception);
        }
    }

    private static Snapshot empty(String state) {
        return new Snapshot(state, "", "", false, false, false, false, false, false, 0, 0);
    }

    private static String text(Object value) {
        if (value == null) return "";
        String result = String.valueOf(value);
        return result.length() > 256 ? result.substring(0, 256) : result;
    }

    private void publish() {
        if (selected == null || source < 0) return;
        try {
            if (number(invoke(manager(), "getCurrentMode"), -1) != source) {
                fail("已切换到其他原厂音源", Reason.remote_disconnected); return;
            }
            Object info = invoke(manager(), "getMediaInfo", int.class, source);
            if (info == null || !INFO.equals(info.getClass().getName())) {
                observer.changed(empty("原厂音源暂无媒体信息")); return;
            }
            long duration = Math.max(0, number(invoke(info, "getDuration"), 0));
            long position = Math.max(0, number(invoke(info, "getProgress"), 0));
            boolean playing = bool(invoke(info, "isPlaying"));
            String title = text(invoke(info, "getTitle"));
            String artist = text(invoke(info, "getArtist"));
            Snapshot snapshot = new Snapshot("原厂音源状态已读取（播放结果待观察）", title,
                    artist, true, playing, true, true, true,
                    duration > 0, position, duration);
            snapshot.oemSource = source;
            try { snapshot.album = text(invoke(info, "getAlbum")); }
            catch (Exception ignored) { }
            observer.changed(snapshot);
            if (pendingAction != -1) observe(position, playing, title + "\n" + artist);
        } catch (Throwable failure) {
            fail("原厂媒体状态读取失败", Reason.remote_exception);
        }
    }

    void extra(MusicActions expected, MusicActions.Choice choice) {
        if (framework != null) framework.extra(expected, choice);
    }

    public void command(int action, long position) {
        if (framework != null) { framework.command(action, position); return; }
        if (selected == null || source < 0) return;
        if (pendingAction != -1) {
            log(Event.remote_result, Result.skipped, Reason.worker_busy, action); return;
        }
        operation++;
        try {
            Object info = invoke(manager(), "getMediaInfo", int.class, source);
            boolean playing = info != null && bool(invoke(info, "isPlaying"));
            requestedPlaying = !playing;
            previousTrack = info == null ? "" : text(invoke(info, "getTitle")) + "\n" + text(invoke(info, "getArtist"));
            Object status = invokeStatic(STATUS, "getInstance");
            if (action == 0) invoke(status, playing ? "controlMediaPause" : "controlMediaPlay", int.class, source);
            else if (action == 1) invoke(status, "controlMediaPrev", int.class, source);
            else if (action == 2) invoke(status, "controlMediaNext", int.class, source);
            else if (action == 3) {
                long bounded = Math.max(0, Math.min(position, info == null ? position
                        : (long) number(invoke(info, "getDuration"), (int) Math.min(Integer.MAX_VALUE, position))));
                requestedPosition = bounded;
                invoke(status, "controlMediaPosition", int.class, source, int.class, (int) bounded);
            } else return;
            pendingAction = action;
            log(Event.remote_request, Result.requested, Reason.submitted_unobserved, action);
            final long attempt = generation;
            observationTimeout = new Runnable() {
                public void run() {
                    if (attempt == generation && pendingAction != -1) {
                        log(Event.remote_result, Result.unknown, Reason.submitted_unobserved, pendingAction);
                        pendingAction = -1;
                    }
                }
            };
            main.postDelayed(observationTimeout, 3000);
            publish();
        } catch (Throwable failure) {
            fail("原厂媒体控制失败", Reason.remote_exception);
        }
    }

    private void observe(long position, boolean playing, String track) {
        boolean done = pendingAction == 0 && playing == requestedPlaying
                || (pendingAction == 1 || pendingAction == 2) && !track.equals(previousTrack)
                || (pendingAction == 3 && Math.abs(position - requestedPosition) < 1500);
        if (!done) return;
        log(Event.remote_observation, Result.observed, Reason.none, pendingAction);
        pendingAction = -1;
        if (observationTimeout != null) main.removeCallbacks(observationTimeout);
    }

    private void log(Event event, Result result, Reason reason, int count) {
        Diagnostic.music(event, result, reason, count, generation, operation);
    }

    private void fail(String message, Reason reason) {
        log(Event.remote_result, Result.failed, reason, source < 0 ? 0 : source);
        release(); observer.changed(empty(message));
    }

    public void release() {
        if (framework != null) { framework.close(); framework = null; }
        generation++;
        main.removeCallbacks(tick);
        if (observationTimeout != null) main.removeCallbacks(observationTimeout);
        observationTimeout = null; pendingAction = -1; selected = null; source = -1;
    }

    private static Object manager() throws Exception { return invokeStatic(MANAGER, "getInstance"); }

    private static Object invokeStatic(String className, String name, Object... args) throws Exception {
        return invoke(Class.forName(className), name, args);
    }

    private static Object invoke(Object target, String name, Object... args) throws Exception {
        Class<?> type = target instanceof Class ? (Class<?>) target : target.getClass();
        Object receiver = target instanceof Class ? null : target;
        Class<?>[] types = new Class<?>[args.length / 2];
        Object[] values = new Object[args.length / 2];
        for (int i = 0; i < values.length; i++) {
            types[i] = (Class<?>) args[i * 2]; values[i] = args[i * 2 + 1];
        }
        Method method = type.getMethod(name, types);
        return method.invoke(receiver, values);
    }

    private static int number(Object value, int fallback) {
        return value instanceof Number ? ((Number) value).intValue() : fallback;
    }

    private static boolean bool(Object value) { return Boolean.TRUE.equals(value); }
}
