package com.hozonauto.netahome.dockcard.media.sources;

import android.os.Handler;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** Source-scoped display metadata only. Neither a playback instance nor a strict lyric clock. */
final class OemMetadataSnapshot {
    private static final long DEADLINE_MS = 3000L;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Object LOCK = new Object();
    private static final Object[] REVISIONS = new Object[11];
    private static Request active;
    private static Result pendingResult;
    private static Packet pendingNative;
    private static boolean resultPosted, nativePosted;
    // Only the main thread reads these; replay traverses the original OEM callback exactly once.
    private static Object replayValue, replayCallback;
    private static final ThreadPoolExecutor WORKER = new ThreadPoolExecutor(1, 1, 30L, TimeUnit.SECONDS,
            new ArrayBlockingQueue<Runnable>(1), new ThreadFactory() {
                @Override public Thread newThread(Runnable task) {
                    Thread thread = new Thread(task, "MusicFollowOemSnapshot"); thread.setDaemon(true); return thread;
                }
            }, new ThreadPoolExecutor.AbortPolicy());
    static { WORKER.allowCoreThreadTimeOut(true); }
    private static final Runnable RESULT_DELIVERY = new Runnable() {
        @Override public void run() {
            final Result result;
            synchronized (LOCK) { result = pendingResult; pendingResult = null; resultPosted = false; }
            if (result != null) result.request.deliver(result.value, result.failed);
        }
    };
    private static final Runnable NATIVE_DELIVERY = new Runnable() {
        @Override public void run() {
            final Packet packet;
            synchronized (LOCK) { packet = pendingNative; pendingNative = null; nativePosted = false; }
            deliverNative(packet);
        }
    };
    private OemMetadataSnapshot() { }
    private static int source(Object value) throws ReflectiveOperationException {
        return ((Integer) SourceDirectory.invoke(value, "getSourceType", new Class<?>[0])).intValue();
    }
    /** Marshal real metadata before its legacy gate/cache writes, closing clear-vs-Binder mutation races. */
    static boolean dispatchNative(Object callback, Object value) {
        if (value == null) return false; // Original null diagnostic remains authoritative.
        final boolean main = Looper.myLooper() == Looper.getMainLooper();
        if (main && replayCallback == callback && replayValue == value) return false;
        final int id;
        try { id = source(value); }
        catch (ReflectiveOperationException | RuntimeException invalid) { return false; }
        if (!SourceCatalog.isOem(id)) return false;
        final Packet packet;
        synchronized (LOCK) {
            Object revision = new Object(); REVISIONS[id] = revision;
            if (!SourceRuntime.allowOemMetadata(id)) return true;
            packet = new Packet(callback, value, id, SelectionGuard.current(), revision);
            if (!main) {
                pendingNative = packet;
                if (!nativePosted) { nativePosted = true; MAIN.post(NATIVE_DELIVERY); }
                return true;
            }
        }
        // Synchronous delivery uses the same replay guard, so the original body still runs exactly once.
        deliverNative(packet);
        return true;
    }
    private static void deliverNative(Packet packet) {
        if (packet == null || !SelectionGuard.accepts(packet.stamp) || !SourceRuntime.allowOemMetadata(packet.id)) return;
        long age = SystemClock.elapsedRealtime() - packet.at;
        if (age < 0 || age > DEADLINE_MS) return;
        synchronized (LOCK) { if (REVISIONS[packet.id] != packet.revision) return; }
        if (!invokeCallback(packet.callback, packet.value)) return;
        synchronized (LOCK) {
            if (REVISIONS[packet.id] != packet.revision) return;
            com.hozonauto.netahome.dockcard.media.McLyricEngine.acceptNativeMetadataPause(packet.pause);
        }
    }
    static void cancel() {
        SelectionGuard.main();
        synchronized (LOCK) {
            if (active != null) { active.expired = true; MAIN.removeCallbacks(active.timeout); }
            active = null; WORKER.getQueue().clear(); pendingResult = null;
            pendingNative = null; resultPosted = false; nativePosted = false;
            MAIN.removeCallbacks(RESULT_DELIVERY); MAIN.removeCallbacks(NATIVE_DELIVERY);
        }
    }
    static void request(SourceRuntime.OemNotice notice, SelectionGuard.Stamp stamp, PlaybackSourceFollower follower,
                        Object owner, View root, Object directory) {
        SelectionGuard.main();
        if (!SourceRuntime.snapshotCurrent(notice, stamp, follower, owner, root, directory)) return;
        final Request request;
        try { request = new Request(notice, stamp, follower, owner, root, directory); }
        catch (ReflectiveOperationException | RuntimeException unavailable) {
            FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, notice.id, 0, 0, 0); return;
        }
        synchronized (LOCK) {
            if (active != null) { active.expired = true; MAIN.removeCallbacks(active.timeout); }
            WORKER.getQueue().clear(); active = request;
            request.revision = REVISIONS[notice.id];
            MAIN.postDelayed(request.timeout, DEADLINE_MS);
            try { WORKER.execute(request); }
            catch (RuntimeException busy) {
                request.expired = true; active = null; MAIN.removeCallbacks(request.timeout);
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, notice.id, 0, 0, 0); return;
            }
        }
        FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_REQUEST, notice.id, 0, 0, 0);
    }
    private static boolean invokeCallback(Object callback, Object value) {
        SelectionGuard.main();
        try {
            Class<?> info = Class.forName("of.mediaserver.hz.HzMediaInfo");
            Method ingress = Class.forName("of.mediaserver.hz.IAudioSourceInfoCallbackInterface").getMethod("onMediaInfoChanged", info);
            replayValue = value; replayCallback = callback;
            ingress.invoke(callback, value);
            return true;
        } catch (ReflectiveOperationException | RuntimeException failure) {
            FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, SelectionGuard.current().uiId, 0, 0, 0);
            return false;
        } finally { replayValue = null; replayCallback = null; }
    }
    private static final class Packet {
        final Object callback, value, revision; final int id; final SelectionGuard.Stamp stamp;
        final long at = SystemClock.elapsedRealtime();
        final com.hozonauto.netahome.dockcard.media.McLyricEngine.NativeMetadataPause pause;
        Packet(Object sink, Object info, int source, SelectionGuard.Stamp captured, Object sequence) {
            callback = sink; value = info; id = source; stamp = captured; revision = sequence;
            pause = com.hozonauto.netahome.dockcard.media.McLyricEngine.captureNativeMetadataPause(info, at, stamp);
        }
    }
    private static final class Result {
        final Request request; final Object value; final boolean failed;
        Result(Request origin, Object info, boolean error) { request = origin; value = info; failed = error; }
    }
    private static final class Request implements Runnable {
        final SourceRuntime.OemNotice notice; final SelectionGuard.Stamp stamp;
        final WeakReference<PlaybackSourceFollower> follower;
        final WeakReference<Object> owner, directory, manager, callback;
        final WeakReference<View> root;
        final Object remote; final IBinder binder; final Method getter;
        final long at = SystemClock.elapsedRealtime();
        volatile boolean expired; Object revision;
        final Runnable timeout = new Runnable() {
            @Override public void run() {
                synchronized (LOCK) {
                    if (active != Request.this) return;
                    expired = true; active = null; WORKER.getQueue().clear();
                }
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_TIMEOUT, notice.id, 0, 0, 0);
            }
        };
        Request(SourceRuntime.OemNotice proof, SelectionGuard.Stamp selected, PlaybackSourceFollower observer,
                Object card, View view, Object helper) throws ReflectiveOperationException {
            notice = proof; stamp = selected; follower = new WeakReference<PlaybackSourceFollower>(observer);
            owner = new WeakReference<Object>(card); root = new WeakReference<View>(view); directory = new WeakReference<Object>(helper);
            manager = proof.manager; callback = proof.callback;
            Object controller = manager.get(); Object sink = callback.get();
            if (controller == null || sink == null || SourceDirectory.field(controller, "mIAudioSourceCallback") != sink
                    || !((Boolean) SourceDirectory.field(controller, "mediaConnected")).booleanValue()) throw new IllegalStateException();
            remote = SourceDirectory.field(controller, "mIMediaSourceCommonCMDAidlInterface");
            binder = ((IInterface) remote).asBinder();
            if (binder == null || !binder.isBinderAlive()) throw new IllegalStateException();
            getter = Class.forName("of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface").getMethod("getMediaInfo", int.class, int.class);
        }
        @Override public void run() {
            if (expired || !SelectionGuard.accepts(stamp) || !SourceRuntime.latestOem(notice)
                    || SystemClock.elapsedRealtime() - at >= DEADLINE_MS) return;
            Object value = null; boolean failed = false;
            try { value = getter.invoke(remote, Integer.valueOf(0), Integer.valueOf(notice.id)); }
            catch (ReflectiveOperationException | RuntimeException unavailable) { failed = true; }
            synchronized (LOCK) {
                if (expired || active != this) return;
                pendingResult = new Result(this, value, failed);
                if (!resultPosted) { resultPosted = true; MAIN.post(RESULT_DELIVERY); }
            }
        }
        void deliver(Object value, boolean failed) {
            SelectionGuard.main();
            boolean fresh;
            synchronized (LOCK) {
                fresh = active == this && !expired && revision == REVISIONS[notice.id];
                if (active == this) active = null;
                expired = true; MAIN.removeCallbacks(timeout);
            }
            if (!fresh || SystemClock.elapsedRealtime() - at >= DEADLINE_MS
                    || !SourceRuntime.snapshotCurrent(notice, stamp, follower.get(), owner.get(), root.get(), directory.get())) {
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
            }
            try {
                Object controller = manager.get(); Object sink = callback.get();
                if (controller == null || sink == null || SourceDirectory.field(controller, "mIAudioSourceCallback") != sink
                        || SourceDirectory.field(controller, "mIMediaSourceCommonCMDAidlInterface") != remote
                        || !((Boolean) SourceDirectory.field(controller, "mediaConnected")).booleanValue() || !binder.isBinderAlive()) {
                    FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
                }
                if (failed || value == null) {
                    FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, notice.id, 0, 0, 0); return;
                }
                if (source(value) != notice.id) {
                    FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
                }
                // Keep the revision lock through ingress; a later native arrival wins instead of being overwritten.
                synchronized (LOCK) {
                    if (revision != REVISIONS[notice.id] || !SourceRuntime.latestOem(notice)) {
                        FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
                    }
                    if (!invokeCallback(sink, value)) return;
                }
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_ACCEPTED, notice.id, 0, 0, 0);
            } catch (ReflectiveOperationException | RuntimeException unavailable) {
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, notice.id, 0, 0, 0);
            }
        }
    }
}
