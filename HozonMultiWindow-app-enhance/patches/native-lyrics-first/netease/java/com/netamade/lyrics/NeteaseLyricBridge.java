package com.netamade.lyrics;

import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.ResultReceiver;
import android.os.SystemClock;
import android.support.v4.media.session.MediaSessionCompat;
import com.netease.cloudmusic.player.IAudioInfo;
import com.netease.cloudmusic.player.lyric.bean.LyricInfo;
import java.util.UUID;
import java.util.WeakHashMap;

/** Request identity preservation for the examined 6.2.81 player; no position/state claims. */
public final class NeteaseLyricBridge {
    public static final String EVENT = "com.netamade.lyrics.NETEASE_REQUEST_V1";
    public static final String INVALIDATED = "com.netamade.lyrics.NETEASE_INVALIDATED_V1";
    public static final String REPLAY = "com.netamade.lyrics.NETEASE_REPLAY_V1";
    private static final int MAX_LRC_CHARS = 65536;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final String PROCESS = UUID.randomUUID().toString();
    private static long playbackSequence, requestSequence;
    private static Playback current;
    // ui.a keeps weak listeners. Retain exactly the current wrapper until superseded/stopped.
    private static Request latest;
    private static final WeakHashMap<Object, Request> TASKS = new WeakHashMap<Object, Request>();
    private static Delivery pending;
    private static Delivery cached;

    private NeteaseLyricBridge() { }

    private static final class Playback {
        final Object owner;
        final String id;
        final long generation;
        Playback(Object player, String song, long number) { owner = player; id = song; generation = number; }
    }

    /** Insert at h0 entry, before it replaces the current IAudioInfo or creates a datasource. */
    public static synchronized void begin(Object player, IAudioInfo info) {
        invalidate(current);
        current = null; latest = null; cached = null; TASKS.clear(); clearPending();
        try {
            if (player == null || info == null || playbackSequence == Long.MAX_VALUE) return;
            String id = info.getAudioId();
            if (id == null || id.length() == 0 || id.length() > 2048) return;
            current = new Playback(player, id, ++playbackSequence);
        } catch (RuntimeException unavailable) {
            // Extra output fails closed; OEM playback is outside this bridge.
        }
    }

    /** Insert before stop/reset. The next identical song still needs another begin boundary. */
    public static synchronized void end(Object player) {
        if (current == null || current.owner != player) return;
        invalidate(current);
        current = null; latest = null; cached = null; TASKS.clear(); clearPending();
    }

    /** Called only where vc.j.t creates the loader subscription, never from a completion. */
    public static synchronized ui.c wrap(ui.c original, String requestedId) {
        clearPending(); cached = null; TASKS.clear();
        Playback captured = current;
        if (captured != null && !captured.id.equals(requestedId)) captured = null;
        if (requestSequence == Long.MAX_VALUE) captured = null;
        long number = requestSequence == Long.MAX_VALUE ? requestSequence : ++requestSequence;
        Request next = new Request(original, requestedId, captured, number, SystemClock.elapsedRealtime());
        latest = next;
        return next;
    }

    /** Bind the exact loader task returned to this request before calling task.a(). */
    public static synchronized void taskCreated(Object task, ui.c captured) {
        if (captured == latest && task != null) TASKS.put(task, latest);
    }

    /** Actual network-start or synchronous cache-hit branch; coalesced subscribers stay unproved. */
    public static synchronized void taskStarted(Object task) {
        Request request = TASKS.remove(task);
        if (request != null && request == latest && request.playback == current) request.originConfirmed = true;
    }

    private static final class Request implements ui.c {
        final ui.c original;
        final String id;
        final Playback playback;
        final long number, issuedMs;
        boolean completed, originConfirmed;
        Request(ui.c listener, String song, Playback captured, long request, long elapsed) {
            original = listener; id = song; playback = captured; number = request; issuedMs = elapsed;
        }
        @Override public void a(String song) {
            original.a(song);
            complete(this, song, null, 2);
        }
        @Override public void b(String song) { original.b(song); }
        @Override public void c(String song, LyricInfo info) {
            // Snapshot text before handing the mutable result to legacy code.
            String lrc = null;
            int status = 1;
            try {
                if (info != null && id != null && id.equals(info.getId()) && !info.getNoLyric()) lrc = info.getLyric();
                if (lrc != null && lrc.length() > 0 && lrc.length() <= MAX_LRC_CHARS) status = 0;
                else lrc = null;
            } catch (RuntimeException malformed) { lrc = null; status = 2; }
            original.c(song, info);
            complete(this, song, lrc, status);
        }
        // ui.a.d removes older subscriptions by listener equality. Preserve that behavior.
        @Override public boolean equals(Object other) {
            return other instanceof Request && ((Request) other).original == original;
        }
        @Override public int hashCode() { return System.identityHashCode(original); }
    }

    private static synchronized void complete(Request request, String song, String lrc, int status) {
        if (request != latest || request.completed || !request.originConfirmed || request.playback == null || request.playback != current
                || request.id == null || !request.id.equals(song)) return;
        request.completed = true;
        pending = new Delivery(request, lrc, status, SystemClock.elapsedRealtime());
        cached = pending;
        MAIN.removeCallbacks(PUBLISH); MAIN.post(PUBLISH);
    }

    private static final class Delivery {
        final Request request;
        final String lrc;
        final int status;
        final long completedMs;
        Delivery(Request captured, String text, int result, long elapsed) {
            request = captured; lrc = text; status = result; completedMs = elapsed;
        }
    }

    private static final Runnable PUBLISH = new Runnable() {
        @Override public void run() { publish(); }
    };

    private static synchronized void publish() {
        Delivery event = pending; pending = null;
        if (event == null || event.request != latest || event.request.playback != current) return;
        long age = SystemClock.elapsedRealtime() - event.completedMs;
        if (age < 0 || age > 5000L) return;
        try {
            MediaSessionCompat session = vc.g.d();
            if (session == null) return;
            // This is a request result only. No fabricated progress/state/lease heartbeat.
            session.sendSessionEvent(EVENT, resultBundle(event));
        } catch (RuntimeException unavailable) {
            // No new logs, files, receiver, permissions or OEM exception-handler replacement.
        }
    }

    private static Bundle identityBundle(Playback playback) {
        Bundle data = new Bundle();
        data.putInt("version", 1); data.putString("timeUnit", "ms");
        data.putString("process", PROCESS); data.putString("songId", playback.id);
        data.putLong("playbackGeneration", playback.generation);
        return data;
    }

    private static Bundle resultBundle(Delivery event) {
        Bundle data = identityBundle(event.request.playback);
        data.putLong("requestGeneration", event.request.number);
        data.putLong("issuedElapsedMs", event.request.issuedMs);
        data.putLong("completedElapsedMs", event.completedMs);
        data.putInt("status", event.status);
        if (event.lrc != null) data.putString("lrc", event.lrc);
        return data;
    }

    private static void invalidate(Playback playback) {
        if (playback == null) return;
        try {
            MediaSessionCompat session = vc.g.d();
            if (session != null) session.sendSessionEvent(INVALIDATED, identityBundle(playback));
        } catch (RuntimeException unavailable) {
            // Host ingress and identified state sampling remain independent invalidation fences.
        }
    }

    /**
     * Extra branch at the existing MediaSession callback entry. The platform controls access
     * to that selected session; this command grants no new permission and reveals no identity
     * unless it already matches the producer's current playback. Unknown commands fall through.
     */
    public static synchronized void onCommand(String command, Bundle request, ResultReceiver receiver) {
        if (!REPLAY.equals(command) || request == null || receiver == null) return;
        try {
            if (request.size() != 8 || !(request.get("version") instanceof Integer)
                    || ((Integer) request.get("version")).intValue() != 1
                    || !"ms".equals(request.get("timeUnit")) || !PROCESS.equals(request.get("process"))
                    || !(request.get("songId") instanceof String)
                    || !(request.get("playbackGeneration") instanceof Long)
                    || !(request.get("requestFloor") instanceof Long)
                    || !(request.get("sentElapsedMs") instanceof Long)
                    || !(request.get("nonce") instanceof String)) return;
            String nonce = (String) request.get("nonce");
            if (!nonce.matches("[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}")) return;
            long sent = ((Long) request.get("sentElapsedMs")).longValue();
            long floor = ((Long) request.get("requestFloor")).longValue();
            long playback = ((Long) request.get("playbackGeneration")).longValue();
            long now = SystemClock.elapsedRealtime();
            if (sent < 0 || sent > now || now - sent > 5000L || floor < 0 || current == null
                    || playback != current.generation || !current.id.equals(request.get("songId"))) return;
            Delivery result = cached;
            boolean available = result != null && result.request == latest && result.request.playback == current
                    && result.request.number > floor && result.request.originConfirmed && result.request.completed;
            Bundle reply = available ? resultBundle(result) : new Bundle();
            reply.putString("nonce", nonce); reply.putLong("replyElapsedMs", now);
            // Preserve the original request/completion clocks; reply time is not playback time.
            receiver.send(available ? 0 : 1, reply);
        } catch (RuntimeException unavailable) {
            // Malformed command or dead receiver must not affect the OEM command handler.
        }
    }

    private static void clearPending() { pending = null; MAIN.removeCallbacks(PUBLISH); }
}
