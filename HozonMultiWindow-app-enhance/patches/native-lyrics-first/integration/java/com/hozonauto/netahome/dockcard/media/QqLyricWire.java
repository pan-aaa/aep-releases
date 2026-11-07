package com.hozonauto.netahome.dockcard.media;

import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import java.lang.ref.WeakReference;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/** Verified base-DEX AIDL wire, with no bind/hi/verify/authentication/credential implementation. */
final class QqLyricWire implements IBinder.DeathRecipient {
    static final String API = "com.tencent.qqmusic.third.api.contract.IQQMusicApi";
    static final String CALLBACK = "com.tencent.qqmusic.third.api.contract.IQQMusicApiCallback";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    interface Listener {
        void result(QqNativeLyricAdapter.Request request, int code, String lrc);
        void disconnected();
    }
    private final IBinder remote;
    private final int serviceUid;
    private final WeakReference<Listener> listener;
    private final AtomicInteger inFlight = new AtomicInteger();
    private volatile boolean closed;

    QqLyricWire(IBinder authorizedEndpoint, int uid, Listener callback) throws RemoteException {
        remote = authorizedEndpoint; serviceUid = uid; listener = new WeakReference<Listener>(callback);
        if (!API.equals(remote.getInterfaceDescriptor())) throw new RemoteException("Unexpected QQ ABI");
        remote.linkToDeath(this, 0);
    }

    boolean getLyric(QqNativeLyricAdapter.Request captured) {
        LyricProtocol.requireLocalMain();
        // No retry after a timeout frees a slot. The ABI has no cancel; unresolved calls stay counted.
        if (closed || inFlight.get() >= 2) return false;
        inFlight.incrementAndGet();
        Reply reply = new Reply(this, captured);
        Parcel data = Parcel.obtain();
        try {
            Bundle params = new Bundle(); params.putString("songId", captured.fullSongId);
            data.writeInterfaceToken(API); data.writeString("getLyricWithId");
            data.writeInt(1); params.writeToParcel(data, 0); data.writeStrongBinder(reply);
            // QQ's executeAsync transaction=2 and FLAG_ONEWAY=1; no synchronous reply parcel.
            if (!remote.transact(2, data, null, IBinder.FLAG_ONEWAY)) {
                reply.finish(-1, null); return false;
            }
            return true;
        } catch (RemoteException | RuntimeException failure) {
            reply.finish(-1, null); return false;
        } finally { data.recycle(); }
    }

    @Override public void binderDied() {
        if (closed) return;
        closed = true;
        MAIN.post(new Runnable() {
            @Override public void run() { Listener target = listener.get(); if (target != null) target.disconnected(); }
        });
    }

    void close() {
        if (!closed) { closed = true; remote.unlinkToDeath(this, 0); }
        listener.clear();
    }

    private static final class Reply extends Binder implements IInterface {
        private final WeakReference<QqLyricWire> owner;
        private final QqNativeLyricAdapter.Request request;
        private final AtomicBoolean finished = new AtomicBoolean();
        Reply(QqLyricWire wire, QqNativeLyricAdapter.Request captured) {
            owner = new WeakReference<QqLyricWire>(wire); request = captured;
            attachInterface(this, CALLBACK);
        }
        @Override public IBinder asBinder() { return this; }
        @Override protected boolean onTransact(int code, Parcel data, Parcel reply, int flags) throws RemoteException {
            if (code == IBinder.INTERFACE_TRANSACTION) {
                if (reply != null) reply.writeString(CALLBACK); return true;
            }
            if (code != 1) return super.onTransact(code, data, reply, flags);
            QqLyricWire wire = owner.get();
            if (wire == null || wire.closed) return true;
            if (Binder.getCallingUid() != wire.serviceUid) throw new SecurityException("QQ callback UID mismatch");
            data.enforceInterface(CALLBACK);
            if (finished.get()) return true;
            // Bound even malformed parcels before lazy Bundle unparcelling; never retain the Bundle.
            if (data.dataAvail() > 262144) { finish(-1, null); return true; }
            try {
                Bundle result = data.readInt() == 0 ? null : Bundle.CREATOR.createFromParcel(data);
                if (result == null || !result.containsKey("code")) { finish(-1, null); return true; }
                int status = result.getInt("code", -1);
                String lrc = status == 0 ? result.getString("data") : null;
                if (lrc != null && lrc.length() > LyricDocument.MAX_CHARS) finish(-1, null);
                else finish(status, lrc);
            } catch (RuntimeException malformed) { finish(-1, null); }
            return true;
        }
        void finish(final int code, final String lrc) {
            if (!finished.compareAndSet(false, true)) return;
            final QqLyricWire wire = owner.get();
            if (wire == null) return;
            wire.inFlight.decrementAndGet();
            if (wire.closed) return;
            MAIN.post(new Runnable() {
                @Override public void run() {
                    Listener target = wire.listener.get();
                    if (!wire.closed && target != null) target.result(request, code, lrc);
                }
            });
        }
    }
}
