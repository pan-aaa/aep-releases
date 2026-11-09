package com.hozonauto.netahome.dockcard.media.sources;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.MediaMetadata;
import android.media.session.PlaybackState;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.SeekBar;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.Set;

/** Host hooks and selected explicit browser routing. No OEM command accepts an external UI handle. */
public final class SourceRuntime {
    public static final int PLAY = 1, PAUSE = 2, NEXT = 3, PREVIOUS = 4, SEEK = 5;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static WeakReference<Object> holder = new WeakReference<Object>(null);
    private static WeakReference<Object> helper = new WeakReference<Object>(null);
    private static Context context;
    private static SourceCard card;
    private static BrowserSession browser;
    private static volatile PlaybackSourceFollower follower;
    private static android.media.session.MediaSession.Token followedToken;
    private static boolean followedBinding;
    private static WeakReference<View> directoryRoot = new WeakReference<View>(null);
    private static MediaMetadata metadata;
    private static PlaybackState state;
    private static String status = "媒体信息未连接";
    private static boolean receiverRegistered;
    private static View.OnAttachStateChangeListener attachListener;
    private static WeakReference<View> boundRoot = new WeakReference<View>(null);
    private static SelectionGuard.Stamp seekOrigin;
    private static final BroadcastReceiver PACKAGES = new BroadcastReceiver() {
        @Override public void onReceive(Context c, Intent event) {
            if (event.getData() == null) return;
            String pkg = event.getData().getSchemeSpecificPart();
            SourceCatalog.Entry selected = SourceCatalog.byUi(SelectionGuard.current().uiId);
            boolean ours = false;
            for (SourceCatalog.Entry entry : SourceCatalog.entries()) if (entry.external() && entry.packageName.equals(pkg)) { ours = true; com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(27, 0, com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.source(entry.uiId)); }
            if (!ours) { SourcePicker.packagesChanged(); PlaybackSourceFollower live = follower; if (live != null) live.packagesChanged(pkg); return; }
            if (selected != null && selected.packageName.equals(pkg)) {
                closeBrowser(); SelectionGuard.reconnect(); clear("应用已变化，媒体信息已清空");
            }
            refreshDirectory();
            SourcePicker.packagesChanged();
            PlaybackSourceFollower live = follower; if (live != null) live.packagesChanged(pkg);
        }
    };
    private SourceRuntime() { }
    public static void init(Object directoryHelper) {
        SelectionGuard.main(); if (helper.get() != directoryHelper) stopFollower(); helper = new WeakReference<Object>(directoryHelper);
        try {
            context = ((Context) SourceDirectory.field(directoryHelper, "mContext")).getApplicationContext();
            Object binding = SourceDirectory.field(directoryHelper, "mDockCardItemMediaBinding");
            directoryRoot = new WeakReference<View>((View) SourceDirectory.invoke(binding, "getRoot", new Class<?>[0]));
            startFollower();
        }
        catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
    public static void bind(Object owner) {
        SelectionGuard.main();
        if (holder.get() == owner && card != null) { startFollower(); return; }
        View oldRoot = boundRoot.get();
        if (oldRoot != null && attachListener != null) oldRoot.removeOnAttachStateChangeListener(attachListener);
        stopFollower(); unregisterPackages(); closeBrowser();
        SelectionGuard.reconnect(); cancelSeek();
        holder = new WeakReference<Object>(owner);
        final SourceCard nextCard;
        try { nextCard = new SourceCard(owner); }
        catch (ReflectiveOperationException error) { throw new IllegalStateException("Source card ABI mismatch", error); }
        final WeakReference<Object> weakOwner = new WeakReference<Object>(owner);
        boundRoot = new WeakReference<View>(nextCard.root);
        card = nextCard.root.isAttachedToWindow() ? nextCard : null;
        attachListener = new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) {
                Object live = weakOwner.get();
                if (boundRoot.get() != view || live == null) return;
                try { card = new SourceCard(live); }
                catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
                holder = new WeakReference<Object>(live);
                registerPackages(); refreshDirectory();
                if (SelectionGuard.externalSelected()) reconnect();
                startFollower();
            }
            @Override public void onViewDetachedFromWindow(View view) {
                if (boundRoot.get() != view) return;
                stopFollower(); closeBrowser(); SelectionGuard.reconnect(); clear("卡片已断开"); unregisterPackages();
                SourcePicker.dismissFor(view);
                cancelSeek(); card = null; holder.clear();
            }
        };
        nextCard.root.addOnAttachStateChangeListener(attachListener);
        if (card != null) { registerPackages(); if (SelectionGuard.externalSelected()) reconnect(); startFollower(); }
    }
    static void directoryChanged(SourceCatalog.Entry fallback, Set<String> keys) {
        SelectionGuard.main(); SourceCatalog.Entry current = SourceCatalog.byUi(SelectionGuard.current().uiId);
        if (fallback == null) {
            if (!SelectionGuard.emptySelected()) beforeSelect(0);
            return;
        }
        if ((current == null && SelectionGuard.emptySelected()) || (current != null && !keys.contains(current.key))) {
            Object h = helper.get();
            try {
                beforeSelect(fallback.uiId);
                // Managing the first member is not a user request to launch or play it.
                if (current == null && fallback.external()) reconnect();
                if (h != null) {
                    Object listener = SourceDirectory.field(h, "mOnAudioSourceSelect");
                    if (current != null && listener != null) SourceDirectory.invoke(listener, "onPageSelect", new Class<?>[]{int.class, int.class}, current.uiId, fallback.uiId);
                }
            }
            catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
        }
    }
    private static void refreshDirectory() {
        Object h = helper.get(); if (h == null) return;
        SourceDirectory.merge(h);
        SourceDirectory.refreshView(h);
    }

    public static void beforeSelect(int nextId) {
        SelectionGuard.main(); PlaybackSourceFollower live = follower; if (live != null) live.manualSelection();
        followedBinding = false; followedToken = null; SourceCatalog.Entry entry = SourceCatalog.byUi(nextId);
        if (entry == null && nextId != 0) throw new IllegalArgumentException("Unknown source handle");
        SourceCatalog.Entry previous = SourceCatalog.byUi(SelectionGuard.current().uiId);
        if (nextId != 0 && previous != null && previous.external() && browser != null) browser.command(PAUSE, 0);
        closeBrowser(); cancelSeek();
        try { SelectionGuard.select(entry); }
        finally { clear(entry==null?"请选择音源":"媒体信息未连接"); } // Clear even when an integration Invalidator rejects its ABI.
        com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(18, 1, com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.current());
        if (entry != null && entry.external()) com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(24, 0, com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.current());
        if (entry != null && !entry.external() && card != null) card.prepareOem();
        invalidateLyrics(previous, entry);
        Object h = helper.get(); if (h != null) SourceDirectory.persist(h, nextId);
        if (entry == null) return;
        // Remove cache for the target; the next OEM/media snapshot must supply its own metadata.
        try {
            Object manager = manager();
            SourceDirectory.invoke(manager, "removeMediaInfo", new Class<?>[]{int.class}, nextId);
        } catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
    private static void startFollower() {
        if (follower == null && context != null && card != null && card.root.isAttachedToWindow() && directoryRoot.get() == card.root) {
            follower = new PlaybackSourceFollower(context); follower.start();
        }
    }
    private static void stopFollower() {
        PlaybackSourceFollower old = follower; follower = null;
        if (old != null) old.close(); followedToken = null; followedBinding = false;
    }
    static boolean followerActive(PlaybackSourceFollower value) {
        return follower == value && card != null && card.root.isAttachedToWindow() && directoryRoot.get() == card.root && holder.get() != null;
    }
    static boolean followJoined(SourceCatalog.Entry entry) {
        Object h = helper.get(); return entry != null && h != null && SourceDirectory.joined(h, entry);
    }
    /** Called only by the real OEM source notification, before its old selection-only filter. */
    public static void onOemSourceChanged(int id) {
        PlaybackSourceFollower live = follower;
        if (live != null) live.offerOem(id);
        else FollowDiagnostics.record(FollowDiagnostics.DETACHED, id, 0, 0, 0);
    }
    static boolean followTokenValid(android.media.session.MediaController actual) {
        PlaybackSourceFollower live = follower;
        return live != null && followerActive(live) && live.permits(actual);
    }
    static void followUnavailable(PlaybackSourceFollower caller) {
        if (!followerActive(caller) || !followedBinding || followedToken == null) return;
        com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
        closeBrowser(); SelectionGuard.reconnect(); cancelSeek(); followedToken = null;
        clear("自动跟随等待明确播放会话");
    }
    /** Passive path: deliberately never delegates to beforeSelect/onPageSelect/setCurrentMode. */
    private static void followSelection(SourceCatalog.Entry entry) throws ReflectiveOperationException {
        SourceCatalog.Entry previous = SourceCatalog.byUi(SelectionGuard.current().uiId);
        com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
        closeBrowser(); cancelSeek(); followedToken = null;
        SelectionGuard.select(entry); followedBinding = true;
        com.hozonauto.netahome.dockcard.media.McLyricEngine.onNativeIngress();
        invalidateLyrics(previous, entry);
        clear("等待新音源的实际媒体信息");
        Object h = helper.get(); SourceDirectory.persist(h, entry.uiId); SourceDirectory.refreshView(h);
        if (!entry.external()) {
            Object manager = manager();
            SourceDirectory.set(manager, "mCurrentMode", Integer.valueOf(entry.uiId));
            SourceDirectory.invoke(manager, "removeMediaInfo", new Class<?>[]{int.class}, entry.uiId);
            card.prepareOem();
        }
        SourceBar.refreshOwner();
    }
    static boolean followPublic(PlaybackSourceFollower caller, SourceCatalog.Entry entry,
                                android.media.session.MediaController actual) {
        SelectionGuard.main();
        if (!followerActive(caller) || !followJoined(entry) || !caller.permits(actual)) return false;
        if (followedToken != null && followedToken.equals(actual.getSessionToken()) && browser != null && !browser.closed()) return true;
        // A manually selected, already connected identical source keeps its explicit route.
        if (!followedBinding && SelectionGuard.current().uiId == entry.uiId && browser != null && !browser.closed()) return true;
        try {
            followSelection(entry);
            followedToken = actual.getSessionToken();
            SelectionGuard.Stamp stamp = SelectionGuard.current();
            browser = new BrowserSession(context, entry, stamp, new BrowserSession.Sink() {
                @Override public void changed(SelectionGuard.Stamp observed, MediaMetadata value, PlaybackState playback, String reason) {
                    if (!SelectionGuard.accepts(observed)) return;
                    if (metadata != value) cancelSeek(); metadata = value; state = playback; status = reason; render();
                }
            });
            browser.connectObserved(actual); render(); return !browser.closed();
        } catch (ReflectiveOperationException | RuntimeException error) {
            followUnavailable(caller); FollowDiagnostics.record(FollowDiagnostics.HOST, entry.uiId, 0, 0, 0); return false;
        }
    }
    static boolean followOem(PlaybackSourceFollower caller, int id) {
        SelectionGuard.main(); SourceCatalog.Entry entry = SourceCatalog.byUi(id);
        if (!followerActive(caller) || entry == null || entry.external() || !followJoined(entry)) return false;
        if (SelectionGuard.current().uiId == id) return true;
        try { followSelection(entry); return true; }
        catch (ReflectiveOperationException | RuntimeException error) {
            FollowDiagnostics.record(FollowDiagnostics.HOST, id, 0, 0, 0); return false;
        }
    }
    public static int selectedExternalId() { return SelectionGuard.externalSelected() ? SelectionGuard.current().uiId : 0; }
    /** Called from the holder selection callback. Returns true when external routing consumed it. */
    public static boolean selectExternal(Object owner, int previous, int next) {
        bind(owner);
        if (next == 0) {
            if (!SelectionGuard.emptySelected()) beforeSelect(0);
            render(); return true;
        }
        SourceCatalog.Entry entry = SourceCatalog.byUi(next);
        if (entry == null || !entry.external()) return false;
        if (SelectionGuard.current().uiId != next) beforeSelect(next);
        if (SourceCatalog.isOem(previous) && previous != next) {
            try {
                Object control = Class.forName("com.hozonauto.netahome.dockcard.media.MediaStatusManager").getMethod("getInstance").invoke(null);
                SourceDirectory.invoke(control, "controlMediaPause", new Class<?>[]{int.class}, previous);
            } catch (ReflectiveOperationException error) { status = "旧音源暂停未确认"; }
        }
        reconnect(); open(next); return true;
    }
    private static void invalidateLyrics(SourceCatalog.Entry previous, SourceCatalog.Entry next) {
        // Existing common Lyrics implementation stays unchanged. Mainline may additionally register Invalidator.
        try {
            Class<?> engine = Class.forName("com.hozonauto.netahome.dockcard.media.McLyricEngine");
            if (previous != null) engine.getMethod("onMetadataRemoved", int.class).invoke(null, previous.uiId);
            engine.getMethod("onSourceChanged", int.class).invoke(null, next==null?0:next.uiId);
        } catch (ClassNotFoundException absent) { /* Baseline has no enhanced lyric engine. */ }
        catch (ReflectiveOperationException error) { throw new IllegalStateException("Lyrics invalidation ABI changed", error); }
    }
    private static void reconnect() {
        SelectionGuard.main(); closeBrowser();
        SourceCatalog.Entry entry = SourceCatalog.byUi(SelectionGuard.current().uiId);
        if (entry == null || !entry.external() || context == null || card == null || !card.root.isAttachedToWindow()) return;
        SelectionGuard.Stamp stamp = SelectionGuard.reconnect(); clear("正在连接媒体服务");
        browser = new BrowserSession(context, entry, stamp, new BrowserSession.Sink() {
            @Override public void changed(SelectionGuard.Stamp observed, MediaMetadata value, PlaybackState playback, String reason) {
                if (!SelectionGuard.accepts(observed)) { com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(22, 10, com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.capture(observed)); return; }
                if (metadata != value) cancelSeek();
                metadata = value; state = playback; status = reason; render();
            }
        });
        browser.connect(); render();
    }
    private static void closeBrowser() { if (browser != null) { browser.close(); browser = null; } }
    private static void clear(String reason) {
        metadata = null; state = null; status = reason;
        if (card != null) card.clear();
        render();
        SourceBar.refreshOwner();
    }
    private static void render() {
        SourceCatalog.Entry entry = SourceCatalog.byUi(SelectionGuard.current().uiId);
        if (card != null && SelectionGuard.emptySelected()) {
            com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
            card.clear();
        }
        if (card != null && entry != null && entry.external()) {
            com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
            card.external(entry, metadata, state, status);
            com.hozonauto.netahome.dockcard.media.McLyricEngine.refreshExternal();
        }
        SourcePicker.refreshStatus();
    }
    static String capabilitySummary(SourceCatalog.Entry entry) {
        return context == null ? "启动／媒体／控制／歌词：等待初始化" : SourceCapabilities.describe(context, entry);
    }
    /** Main-thread lyric status changes refresh metadata fallback and an open picker. */
    public static void refreshExternalStatus() { SelectionGuard.main(); if (SelectionGuard.externalSelected()) render(); }
    public static boolean renderExternal(Object owner) {
        if (!SelectionGuard.externalSelected() && !SelectionGuard.emptySelected()) return false;
        if (holder.get() != owner) bind(owner); render(); return true;
    }
    public static boolean handleClick(Object owner, View view) {
        if (!SelectionGuard.externalSelected() && !SelectionGuard.emptySelected()) return false;
        if (holder.get() != owner) bind(owner);
        if (card == null || SelectionGuard.emptySelected()) return true;
        if (card.isRootOrCover(view)) open(SelectionGuard.current().uiId);
        else if (card.is(view, "dock_card_btn_play_pause")) control(SelectionGuard.current().uiId,
                state != null && state.getState() == PlaybackState.STATE_PLAYING ? PAUSE : PLAY, 0);
        else if (card.is(view, "dock_card_btn_next")) control(SelectionGuard.current().uiId, NEXT, 0);
        else if (card.is(view, "dock_card_btn_previous")) control(SelectionGuard.current().uiId, PREVIOUS, 0);
        return true;
    }
    public static void beginSeek() { SelectionGuard.main(); seekOrigin = SelectionGuard.current(); }
    static boolean dragging() { return seekOrigin != null && SelectionGuard.accepts(seekOrigin); }
    private static void cancelSeek() {
        seekOrigin = null;
        Object owner = holder.get();
        try { if (owner != null) SourceDirectory.set(owner, "isDragSeekBar", false); }
        catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
    public static boolean finishSeek(SeekBar seek) {
        SelectionGuard.main(); SelectionGuard.Stamp origin = seekOrigin; seekOrigin = null;
        boolean consumed = origin == null || !SelectionGuard.accepts(origin) || origin.external();
        if (consumed) {
            Object owner = holder.get();
            try { if (owner != null) SourceDirectory.set(owner, "isDragSeekBar", false); }
            catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
            if (origin != null && SelectionGuard.accepts(origin) && origin.external()) control(origin.uiId, SEEK, seek.getProgress());
        }
        return consumed;
    }
    public static void refreshSelected() { if (SelectionGuard.externalSelected() || SelectionGuard.emptySelected()) render(); }
    public static boolean open(int id) {
        SourceCatalog.Entry entry = SourceCatalog.byUi(id);
        if (entry == null || !entry.external() || context == null || id != SelectionGuard.current().uiId) return false;
        SourceAvailability available = SourceAvailability.inspect(context, entry);
        Intent launch = available.launchIntent();
        if (launch == null) { clear(available.reason); return false; }
        try { context.startActivity(launch); if (browser == null || browser.closed()) reconnect(); return true; }
        catch (RuntimeException error) { clear("无法打开应用"); return false; }
    }
    public static void control(final int id, final int command, final int position) {
        final SelectionGuard.Stamp captured = SelectionGuard.current();
        Runnable event = new Runnable() { @Override public void run() {
            if (SelectionGuard.accepts(captured) && captured.uiId == id && captured.external() && browser != null)
                browser.command(command, position);
        }};
        if (Looper.myLooper() == Looper.getMainLooper()) event.run(); else MAIN.post(event);
    }
    /** Prevent malformed handles reaching an OEM AIDL, including stale saved third-party integers. */
    public static boolean oem(int id) { return SourceCatalog.isOem(id); }
    public static boolean allowOemMetadata(int id) {
        return SelectionGuard.permitsAnonymousOem() && SourceCatalog.isOem(id)
                && (SelectionGuard.current().uiId == 0 || SelectionGuard.current().uiId == id);
    }
    public static boolean allowOemSource(int id) {
        SourceCatalog.Entry entry=SourceCatalog.byUi(id);Object live=helper.get();
        return SourceCatalog.isOem(id) && SelectionGuard.permitsAnonymousOem()
                && (live==null || SourceDirectory.joined(live,entry));
    }
    public static boolean allowOemInfo(Object info) {
        if (info == null) { com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(25,11,com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.current()); return false; }
        if (SelectionGuard.externalSelected()) return false;
        try {
            int id=((Integer) SourceDirectory.invoke(info, "getSourceType", new Class<?>[0])).intValue();
            boolean allowed=allowOemMetadata(id);
            com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(25,allowed?1:10,com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.source(id));
            return allowed;
        }
        catch (ReflectiveOperationException error) { return false; }
    }
    private static Object manager() throws ReflectiveOperationException {
        return Class.forName("com.hozonauto.netahome.dockcard.media.MediaManager").getMethod("getInstance").invoke(null);
    }
    private static void registerPackages() {
        if (context == null || receiverRegistered) return;
        IntentFilter filter = new IntentFilter();
        filter.addAction(Intent.ACTION_PACKAGE_ADDED); filter.addAction(Intent.ACTION_PACKAGE_REMOVED);
        filter.addAction(Intent.ACTION_PACKAGE_REPLACED); filter.addAction(Intent.ACTION_PACKAGE_CHANGED); filter.addDataScheme("package");
        if (Build.VERSION.SDK_INT >= 33) context.registerReceiver(PACKAGES, filter, Context.RECEIVER_NOT_EXPORTED);
        else context.registerReceiver(PACKAGES, filter);
        receiverRegistered = true;
    }
    private static void unregisterPackages() {
        if (receiverRegistered) { context.unregisterReceiver(PACKAGES); receiverRegistered = false; }
    }
}
