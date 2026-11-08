package com.hozonauto.netahome.dockcard.media;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.ResultReceiver;
import android.os.SystemClock;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.UUID;

/** Identified request results only. This transport never supplies playback position or state. */
public final class NeteaseSessionWire {
    public static final String PACKAGE = "com.netease.cloudmusic.iot";
    public static final String EVENT = "com.netamade.lyrics.NETEASE_REQUEST_V1";
    public static final String INVALIDATED = "com.netamade.lyrics.NETEASE_INVALIDATED_V1";
    public static final String REPLAY = "com.netamade.lyrics.NETEASE_REPLAY_V1";
    public static final String EXAMINED_SIGNER = "54254d2be09daef48dedc2b4a4f497d153e14ed9d70814fc9c360ee9240827f7";
    private static final long MAX_AGE_MS = 5000L;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    /** Must prove the selected user/token/source, not merely find the first matching package. */
    public interface SelectionGuard { boolean isCurrent(Selection selected); }

    public static final class Selection {
        public final int userId, uid;
        public final long generation;
        public final MediaSession.Token token;
        private final Context context;
        private final MediaController controller;
        private final SelectionGuard guard;

        /** selectedUserContext and controller must come from a lawful, explicit host selection. */
        public Selection(Context selectedUserContext, int user, long epoch,
                         MediaController selectedController, SelectionGuard currentSelection)
                throws PackageManager.NameNotFoundException {
            LyricProtocol.requireLocalMain();
            if (selectedUserContext == null || (user != 0 && user != 10) || epoch <= 0
                    || selectedController == null || currentSelection == null
                    || !PACKAGE.equals(selectedController.getPackageName())
                    || selectedController.getSessionToken() == null)
                throw new IllegalArgumentException("Explicit NetEase user/session required");
            context = selectedUserContext; controller = selectedController; guard = currentSelection;
            userId = user; generation = epoch; token = controller.getSessionToken();
            PackageManager packages = context.getPackageManager();
            uid = packages.getApplicationInfo(PACKAGE, 0).uid;
            if (uid / 100000 != userId
                    || packages.getApplicationInfo(context.getPackageName(), 0).uid / 100000 != userId
                    || !signedByExaminedPlayer(packages) || !guard.isCurrent(this))
                throw new SecurityException("Unverified NetEase selection");
        }

        boolean current() {
            try {
                return guard.isCurrent(this) && token.equals(controller.getSessionToken())
                        && PACKAGE.equals(controller.getPackageName())
                        && context.getPackageManager().getApplicationInfo(PACKAGE, 0).uid == uid
                        && signedByExaminedPlayer(context.getPackageManager());
            } catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { return false; }
        }
    }

    private static boolean signedByExaminedPlayer(PackageManager packages)
            throws PackageManager.NameNotFoundException {
        PackageInfo info = packages.getPackageInfo(PACKAGE, PackageManager.GET_SIGNING_CERTIFICATES);
        if (info.signingInfo == null) return false;
        Signature[] signers = info.signingInfo.getApkContentsSigners();
        if (signers == null || signers.length != 1) return false;
        try {
            byte[] bytes = MessageDigest.getInstance("SHA-256").digest(signers[0].toByteArray());
            StringBuilder hex = new StringBuilder(64);
            for (byte value : bytes) {
                int b = value & 255;
                hex.append(Character.forDigit(b >>> 4, 16)).append(Character.forDigit(b & 15, 16));
            }
            return EXAMINED_SIGNER.equals(hex.toString());
        } catch (NoSuchAlgorithmException unavailable) { return false; }
    }

    /** Must originate in an identified playback boundary; a received lyric cannot create it. */
    public static final class Identity {
        public final Selection selection;
        public final LyricProtocol.Track track;
        public final String process, songId;
        public final long playbackGeneration, seekGeneration;
        public Identity(Selection selected, LyricProtocol.Track hostTrack, String processId,
                        String upstreamId, long playback, long seek) {
            LyricProtocol.requireLocalMain();
            if (selected == null || hostTrack == null || hostTrack.source != 8
                    || !uuid(processId) || upstreamId == null || upstreamId.length() == 0
                    || upstreamId.length() > 2048 || !upstreamId.equals(hostTrack.id)
                    || playback <= 0 || seek < 0)
                throw new IllegalArgumentException("Identified NetEase playback required");
            selection = selected; track = hostTrack; process = processId; songId = upstreamId;
            playbackGeneration = playback; seekGeneration = seek;
        }
    }

    public static final class Result {
        public final Identity identity;
        public final long requestGeneration, issuedElapsedMs, completedElapsedMs;
        public final int status;
        public final String lrc;
        public final boolean replayed;
        Result(Identity captured, long request, long issued, long completed, int code, String text, boolean replay) {
            identity = captured; requestGeneration = request; issuedElapsedMs = issued;
            completedElapsedMs = completed; status = code; lrc = text; replayed = replay;
        }
    }

    public interface Listener {
        void result(Result result);
        void disconnected();
    }

    private final Identity identity;
    private final Listener listener;
    private long lastRequest, lastIssued = -1;
    private boolean closed, registered;
    private String pendingNonce;
    private long replaySentMs;
    private final Runnable timeout = new Runnable() {
        @Override public void run() { if (pendingNonce != null) fail(); }
    };
    private final MediaController.Callback callback = new MediaController.Callback() {
        @Override public void onSessionEvent(String event, Bundle extras) {
            if (!live()) { fail(); return; }
            try {
                if (INVALIDATED.equals(event)) {
                    if (matches(extras)) fail();
                } else if (EVENT.equals(event)) accept(extras, false);
            } catch (RuntimeException malformed) { fail(); }
        }
        @Override public void onSessionDestroyed() { fail(); }
    };

    public NeteaseSessionWire(Identity expected, Listener sink) {
        LyricProtocol.requireLocalMain();
        if (expected == null || sink == null) throw new IllegalArgumentException("Missing wire identity/listener");
        identity = expected; listener = sink;
    }

    public boolean open() {
        LyricProtocol.requireLocalMain();
        if (closed || registered || !live()) return false;
        try {
            registered = true;
            identity.selection.controller.registerCallback(callback, MAIN);
            return true;
        } catch (RuntimeException unavailable) { close(); return false; }
    }

    /** Reads only the producer's bounded current-result cache; never starts playback or a network load. */
    public boolean requestReplay() {
        LyricProtocol.requireLocalMain();
        if (!registered || !live() || pendingNonce != null) return false;
        final String nonce = UUID.randomUUID().toString();
        pendingNonce = nonce; replaySentMs = SystemClock.elapsedRealtime();
        Bundle request = new Bundle();
        request.putInt("version", 1); request.putString("timeUnit", "ms");
        request.putString("process", identity.process); request.putString("songId", identity.songId);
        request.putLong("playbackGeneration", identity.playbackGeneration);
        request.putLong("requestFloor", lastRequest);
        request.putString("nonce", nonce); request.putLong("sentElapsedMs", replaySentMs);
        MAIN.postDelayed(timeout, MAX_AGE_MS);
        try {
            identity.selection.controller.sendCommand(REPLAY, request, new ResultReceiver(MAIN) {
                @Override protected void onReceiveResult(int code, Bundle data) {
                    if (closed || !nonce.equals(pendingNonce)) return;
                    try {
                        long now = SystemClock.elapsedRealtime();
                        if (!live() || now < replaySentMs || now - replaySentMs > MAX_AGE_MS
                                || data == null || !nonce.equals(string(data, "nonce"))) { fail(); return; }
                        long replied = number(data, "replyElapsedMs");
                        if (replied < replaySentMs || replied > now || now - replied > MAX_AGE_MS) { fail(); return; }
                        pendingNonce = null; MAIN.removeCallbacks(timeout);
                        if (code == 0) accept(data, true);
                        else if (code != 1) fail(); // 1 means no matching cached result; await a real event.
                    } catch (RuntimeException malformed) { fail(); }
                }
            });
            return true;
        } catch (RuntimeException unavailable) { fail(); return false; }
    }

    private boolean matches(Bundle data) {
        return data != null && integer(data, "version") == 1 && "ms".equals(string(data, "timeUnit"))
                && identity.process.equals(string(data, "process")) && identity.songId.equals(string(data, "songId"))
                && identity.playbackGeneration == number(data, "playbackGeneration");
    }

    private void accept(Bundle data, boolean replay) {
        if (!live() || data == null || data.size() > 16 || !matches(data)) return;
        long now = SystemClock.elapsedRealtime(), request = number(data, "requestGeneration");
        long issued = number(data, "issuedElapsedMs"), completed = number(data, "completedElapsedMs");
        int status = integer(data, "status");
        String lrc = data.containsKey("lrc") ? string(data, "lrc") : null;
        if (request <= lastRequest || issued < 0 || issued < lastIssued || completed < issued || completed > now
                || (!replay && now - completed > MAX_AGE_MS) || status < 0 || status > 2
                || (status == 0 && (lrc == null || lrc.length() == 0 || lrc.length() > LyricDocument.MAX_CHARS))
                || (status != 0 && lrc != null)) return;
        lastRequest = request; lastIssued = issued;
        pendingNonce = null; MAIN.removeCallbacks(timeout);
        listener.result(new Result(identity, request, issued, completed, status, lrc, replay));
    }

    private boolean live() { return !closed && identity.selection.current(); }
    private void fail() {
        if (closed) return;
        close(); listener.disconnected();
    }
    public void close() {
        LyricProtocol.requireLocalMain();
        if (closed) return;
        closed = true; pendingNonce = null; MAIN.removeCallbacks(timeout);
        if (registered) {
            registered = false;
            try { identity.selection.controller.unregisterCallback(callback); }
            catch (RuntimeException unavailable) { McLyricEngine.diagnostic("netease_unregister", unavailable); }
        }
    }

    private static int integer(Bundle data, String key) {
        Object value = data.get(key);
        if (!(value instanceof Integer)) throw new IllegalArgumentException("Invalid integer");
        return ((Integer) value).intValue();
    }
    private static long number(Bundle data, String key) {
        Object value = data.get(key);
        if (!(value instanceof Long)) throw new IllegalArgumentException("Invalid long");
        return ((Long) value).longValue();
    }
    private static String string(Bundle data, String key) {
        Object value = data.get(key);
        if (!(value instanceof String)) throw new IllegalArgumentException("Invalid text");
        return (String) value;
    }
    private static boolean uuid(String value) {
        return value != null && value.matches("[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}");
    }
}
