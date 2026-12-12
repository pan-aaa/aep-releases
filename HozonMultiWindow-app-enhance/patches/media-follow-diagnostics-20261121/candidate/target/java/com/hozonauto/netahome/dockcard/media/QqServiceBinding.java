package com.hozonauto.netahome.dockcard.media;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ServiceInfo;
import android.content.pm.Signature;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.os.Handler;
import android.os.Binder;
import android.os.IBinder;
import android.os.Looper;
import android.os.RemoteException;
import android.os.Process;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** Lawful service connection only. A bound Binder proves neither QQ API authorization nor a song instance. */
public final class QqServiceBinding implements ServiceConnection, IBinder.DeathRecipient {
    public static final int REASON_NONE = 0, REASON_MISSING_OWNER = 1, REASON_SELECTION_REVOKED = 2,
            REASON_HOST_IDENTITY = 3, REASON_CONTROLLER = 4, REASON_COMPONENT = 5,
            REASON_SIGNER = 6, REASON_PERMISSION = 7, REASON_UNAVAILABLE = 8,
            REASON_SESSION_DESTROYED = 9, REASON_TIMEOUT = 10, REASON_BINDER_DIED = 11,
            REASON_DISCONNECTED = 12, REASON_NULL_BINDING = 13, REASON_DESCRIPTOR = 14,
            REASON_BIND_REJECTED = 15, REASON_CLOSED_BY_OWNER = 16, REASON_LEASE_USED = 17;
    public static final String PACKAGE = "com.tencent.qqmusiccar";
    public static final String SERVICE = "com.tencent.qqmusiccar.third.api.QQMusicApiService";
    public static final String SIGNER = "bf3db8c6cbbf11104eb62fc20e9dfb27b37445d84bdb529241ed498b0044fa1e";
    private static final String DESCRIPTOR = "com.tencent.qqmusic.third.api.contract.IQQMusicApi";
    private static final ComponentName COMPONENT = new ComponentName(PACKAGE, SERVICE);
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final long CONNECT_TIMEOUT_MS = 5000L;
    // A stalled Binder descriptor transaction can occupy at most one daemon thread.
    // No queued probes accumulate; the UI timeout closes the local connection independently.
    private static final ThreadPoolExecutor DESCRIPTORS = new ThreadPoolExecutor(0, 1, 30L, TimeUnit.SECONDS,
            new SynchronousQueue<Runnable>(), new ThreadFactory() {
                @Override public Thread newThread(Runnable task) {
                    Thread thread = new Thread(task, "qq-service-descriptor");
                    thread.setDaemon(true);
                    return thread;
                }
            });

    /** Actual host selection policy; package matching or active-session ordering is insufficient. */
    public interface SelectionGuard {
        boolean isCurrent(int userId, long selectionGeneration, MediaSession.Token selectedToken);
    }

    /** Optional bounded diagnostics. No token, account, lyric or credential data is exposed. */
    public interface DiagnosticListener extends Listener {
        void onRejected(int reason, int selectionReason);
    }

    public static final class Rejected extends SecurityException {
        public final int reason;
        private Rejected(int value) { super("QQ binding rejected: " + value); reason = value; }
    }

    public interface Listener {
        /** Raw connection only. The receiver must separately establish normal QQ API authorization. */
        void onBound(Endpoint endpoint);
        void onClosed();
    }

    /** No lyric request, normal-authorization assertion, Identity, Snapshot or Sampler is created here. */
    public final class Endpoint {
        public final int userId, serviceUid;
        public final long selectionGeneration, connectionGeneration;
        public final String sourceKey;
        public final MediaSession.Token sessionToken;
        private Endpoint() {
            userId = selectedUser; serviceUid = uid; selectionGeneration = generation; sessionToken = token;
            connectionGeneration = guard.connectionGeneration(); sourceKey = guard.sourceKey();
        }
        /** Revalidate selection/package/component before handing out the already-bound capability. */
        public IBinder binder() {
            LyricProtocol.requireLocalMain();
            if (!current()) { close(rejection); return null; }
            if (remote == null || !remote.isBinderAlive()) { close(REASON_BINDER_DIED); return null; }
            return remote;
        }
    }

    private final Context context;
    private final MediaController controller;
    private final QqSelectionGuard guard;
    private final MediaSession.Token token;
    private final int selectedUser, uid;
    private final long generation;
    private Listener listener;
    private IBinder remote;
    private boolean binding, linked, closed, probing;
    private int rejection = REASON_NONE;
    private final Runnable selectionRevoked = new Runnable() {
        @Override public void run() { close(REASON_SELECTION_REVOKED); }
    };
    private final Runnable timeout = new Runnable() {
        @Override public void run() { close(REASON_TIMEOUT); }
    };
    private final Runnable death = new Runnable() {
        @Override public void run() { close(REASON_BINDER_DIED); }
    };
    private final MediaController.Callback sessionCallback = new MediaController.Callback() {
        @Override public void onSessionDestroyed() { close(REASON_SESSION_DESTROYED); }
    };
    private boolean sessionRegistered;

    /** Invoked explicitly by a lawful host selection; this method never discovers or selects sessions. */
    public static QqServiceBinding open(Context selectedUserContext, int userId, long selectionGeneration,
                                        MediaController selectedController, SelectionGuard currentSelection,
                                        Listener observer) throws PackageManager.NameNotFoundException {
        LyricProtocol.requireLocalMain();
        QqServiceBinding connection = new QqServiceBinding(selectedUserContext, userId, selectionGeneration,
                selectedController, currentSelection, observer);
        connection.bind();
        return connection;
    }

    private QqServiceBinding(Context selectedUserContext, int userId, long selectionGeneration,
                              MediaController selectedController, SelectionGuard currentSelection,
                              Listener observer) throws PackageManager.NameNotFoundException {
        if (selectedUserContext == null || (userId != 0 && userId != 10) || selectionGeneration <= 0
                || selectedController == null || currentSelection == null || observer == null
                || !PACKAGE.equals(selectedController.getPackageName()) || selectedController.getSessionToken() == null)
            throw new IllegalArgumentException("Explicit QQ user/session/observer required");
        if (!(currentSelection instanceof QqSelectionGuard)) {
            diagnose(observer, REASON_MISSING_OWNER, QqSelectionGuard.MISSING_OWNER);
            throw new Rejected(REASON_MISSING_OWNER);
        }
        context = selectedUserContext; selectedUser = userId; generation = selectionGeneration;
        controller = selectedController; token = selectedController.getSessionToken();
        guard = (QqSelectionGuard) currentSelection; listener = observer;
        uid = context.getPackageManager().getApplicationInfo(PACKAGE, 0).uid;
        if (!current()) {
            diagnose(observer, rejection, guard.rejectionReason());
            throw new Rejected(rejection);
        }
    }

    private boolean current() {
        if (closed) return false;
        try {
            PackageManager pm = context.getPackageManager();
            ApplicationInfo host = pm.getApplicationInfo(context.getPackageName(), 0);
            int processUid = Process.myUid();
            ApplicationInfo contextHost = context.getApplicationInfo();
            if (Binder.getCallingUid() != processUid || host.uid != processUid
                    || contextHost == null || contextHost.uid != processUid
                    || !context.getPackageName().equals(host.packageName)
                    || !context.getPackageName().equals(contextHost.packageName)
                    || processUid / 100000 != selectedUser)
                return reject(REASON_HOST_IDENTITY);
            if (!guard.permitsValidation(selectionRevoked))
                return reject(guard.rejectionReason() == QqSelectionGuard.VALID
                        ? REASON_LEASE_USED : REASON_SELECTION_REVOKED);
            if (!guard.isCurrent(selectedUser, generation, token)) return reject(REASON_SELECTION_REVOKED);
            if (closed) return false;
            if (!PACKAGE.equals(controller.getPackageName()) || !token.equals(controller.getSessionToken()))
                return reject(REASON_CONTROLLER);
            ApplicationInfo app = pm.getApplicationInfo(PACKAGE, 0);
            ServiceInfo service = pm.getServiceInfo(COMPONENT, 0);
            int appSetting = pm.getApplicationEnabledSetting(PACKAGE);
            int componentSetting = pm.getComponentEnabledSetting(COMPONENT);
            if (uid / 100000 != selectedUser || app.uid != uid || !app.enabled
                    || disabled(appSetting) || disabled(componentSetting) || !service.enabled || !service.exported
                    || !PACKAGE.equals(service.packageName) || !SERVICE.equals(service.name)
                    || service.applicationInfo == null || service.applicationInfo.uid != uid)
                return reject(REASON_COMPONENT);
            if (!signedByExaminedPlayer(pm)) return reject(REASON_SIGNER);
            if (service.permission != null && service.permission.length() != 0
                    && context.checkPermission(service.permission, Process.myPid(), processUid) != PackageManager.PERMISSION_GRANTED)
                return reject(REASON_PERMISSION);
            return !closed;
        } catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { return reject(REASON_UNAVAILABLE); }
    }

    private boolean reject(int reason) { rejection = reason; return false; }

    private static void diagnose(Listener observer, int reason, int selectionReason) {
        if (observer instanceof DiagnosticListener) {
            try { ((DiagnosticListener) observer).onRejected(reason, selectionReason); }
            catch (RuntimeException unavailable) { /* Diagnostics cannot retain a failed connection. */ }
        }
    }

    private static boolean disabled(int setting) {
        return setting != PackageManager.COMPONENT_ENABLED_STATE_DEFAULT
                && setting != PackageManager.COMPONENT_ENABLED_STATE_ENABLED;
    }

    private static boolean signedByExaminedPlayer(PackageManager pm) throws PackageManager.NameNotFoundException {
        PackageInfo info = pm.getPackageInfo(PACKAGE, PackageManager.GET_SIGNING_CERTIFICATES);
        if (info.signingInfo == null) return false;
        Signature[] signers = info.signingInfo.getApkContentsSigners();
        if (signers == null || signers.length != 1) return false;
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(signers[0].toByteArray());
            StringBuilder hex = new StringBuilder(64);
            for (byte value : digest) {
                int b = value & 255;
                hex.append(Character.forDigit(b >>> 4, 16)).append(Character.forDigit(b & 15, 16));
            }
            return SIGNER.equals(hex.toString());
        } catch (NoSuchAlgorithmException unavailable) { return false; }
    }

    private void bind() {
        try {
            if (!guard.start(selectionRevoked)) { close(REASON_LEASE_USED); return; }
            if (closed) return;
            sessionRegistered = true;
            controller.registerCallback(sessionCallback, MAIN);
            if (!current()) { close(rejection); return; }
            if (!MAIN.postDelayed(timeout, CONNECT_TIMEOUT_MS)) { close(REASON_UNAVAILABLE); return; }
            // Arm cleanup before entering the framework. A failed attempt may retain a dispatcher;
            // never overwrite a close triggered while the bind call is in progress.
            binding = true;
            boolean accepted = context.bindService(new Intent(SERVICE).setComponent(COMPONENT), this, Context.BIND_AUTO_CREATE);
            if (!accepted) close(REASON_BIND_REJECTED);
        } catch (RuntimeException unavailable) { close(REASON_UNAVAILABLE); }
    }

    @Override public void onServiceConnected(ComponentName name, final IBinder service) {
        LyricProtocol.requireLocalMain();
        if (closed) return;
        if (probing || remote != null || !COMPONENT.equals(name) || service == null) { close(REASON_COMPONENT); return; }
        if (!current()) { close(rejection); return; }
        probing = true;
        try {
            DESCRIPTORS.execute(new Runnable() {
                @Override public void run() {
                    boolean matches;
                    try { matches = DESCRIPTOR.equals(service.getInterfaceDescriptor()); }
                    catch (RemoteException | RuntimeException unavailable) { matches = false; }
                    final boolean accepted = matches;
                    MAIN.post(new Runnable() {
                        @Override public void run() { finishDescriptor(service, accepted); }
                    });
                }
            });
        } catch (RuntimeException unavailable) { close(REASON_UNAVAILABLE); }
    }

    private void finishDescriptor(IBinder service, boolean accepted) {
        LyricProtocol.requireLocalMain();
        if (closed) return;
        probing = false;
        if (!accepted || remote != null) { close(REASON_DESCRIPTOR); return; }
        if (!service.isBinderAlive()) { close(REASON_BINDER_DIED); return; }
        if (!current()) { close(rejection); return; }
        try {
            remote = service;
            service.linkToDeath(this, 0); linked = true;
            if (!service.isBinderAlive()) { close(REASON_BINDER_DIED); return; }
            if (!current()) { close(rejection); return; }
            MAIN.removeCallbacks(timeout);
            listener.onBound(new Endpoint());
        } catch (RemoteException | RuntimeException unavailable) { close(REASON_UNAVAILABLE); }
    }

    @Override public void onServiceDisconnected(ComponentName name) { close(REASON_DISCONNECTED); }
    @Override public void onBindingDied(ComponentName name) { close(REASON_DISCONNECTED); }
    @Override public void onNullBinding(ComponentName name) { close(REASON_NULL_BINDING); }
    @Override public void binderDied() { MAIN.post(death); }

    /** Host selection replacement/revocation calls close; no automatic reconnect or API retry. */
    public void close() {
        close(REASON_CLOSED_BY_OWNER);
    }

    private void close(int reason) {
        LyricProtocol.requireLocalMain();
        if (closed) return;
        closed = true;
        rejection = reason;
        probing = false;
        guard.release(selectionRevoked);
        MAIN.removeCallbacks(timeout); MAIN.removeCallbacks(death);
        IBinder oldRemote = remote; remote = null;
        if (linked) {
            linked = false;
            try { oldRemote.unlinkToDeath(this, 0); } catch (RuntimeException alreadyDead) { /* Already removed. */ }
        }
        if (sessionRegistered) {
            sessionRegistered = false;
            try { controller.unregisterCallback(sessionCallback); } catch (RuntimeException unavailable) { /* Closed locally. */ }
        }
        if (binding) {
            binding = false;
            try { context.unbindService(this); } catch (RuntimeException unavailable) { /* Closed locally. */ }
        }
        Listener observer = listener; listener = null;
        if (observer != null) {
            diagnose(observer, reason, guard.rejectionReason());
            observer.onClosed();
        }
    }
}
