package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.content.pm.PackageManager;
import android.media.MediaMetadata;
import android.media.browse.MediaBrowser;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import com.hozonauto.netahome.dockcard.media.ExternalLyrics;
import com.hozonauto.netahome.dockcard.media.PlaybackFollowDiagnostics;
import com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics;
import java.util.List;

/** Explicit Browser first; public system sessions require an existing grant and one selected-package token. */
final class BrowserSession {
    interface Sink { void changed(SelectionGuard.Stamp stamp, MediaMetadata metadata, PlaybackState state, String status, PlaybackFollowDiagnostics.Link link); }
    private final Context context;
    private final SourceCatalog.Entry entry;
    private final SelectionGuard.Stamp stamp;
    private final Sink sink;
    private final int expectedUid;
    private final long expectedUpdated, expectedInstalled;
    private final Handler main = new Handler(Looper.getMainLooper());
    private MediaBrowser browser;
    private MediaController controller;
    private NetaControls netaControls;
    private MediaMetadata metadata;
    private PlaybackState state;
    private MediaSessionManager sessions;
    private boolean closed, publicRoute, listening, observedRoute;
    private boolean restoredDisplay, publicationDeferred;
    private RestoredTrack restoredTrack;
    private boolean restoredTrackRead;
    private long restoredTrackEpoch, sinkTrackEpoch=-1;
    /** Bounded raw-track identity: no bitmap, lyric projection or Binder metadata object identity. */
    private static final class RestoredTrack {
        final String id,title,artist,album;
        final long duration;
        RestoredTrack(MediaMetadata value) {
            id=delegateText(value,MediaMetadata.METADATA_KEY_MEDIA_ID);
            title=delegateText(value,MediaMetadata.METADATA_KEY_TITLE);
            artist=delegateText(value,MediaMetadata.METADATA_KEY_ARTIST);
            album=delegateText(value,MediaMetadata.METADATA_KEY_ALBUM);
            duration=value.getLong(MediaMetadata.METADATA_KEY_DURATION);
        }
        private static boolean equal(String a,String b) { return a==null?b==null:a.equals(b); }
        boolean same(RestoredTrack other) {
            return other!=null && duration==other.duration && equal(id,other.id) && equal(title,other.title)
                    && equal(artist,other.artist) && equal(album,other.album);
        }
    }
    private void observeDisplayTrack(MediaMetadata actual) {
        RestoredTrack next=actual==null?null:new RestoredTrack(actual);
        if(!restoredTrackRead || (restoredTrack==null?next!=null:!restoredTrack.same(next))) {
            restoredTrack=next; restoredTrackRead=true; restoredTrackEpoch++;
        }
    }
    long currentDisplayTrackEpoch() {
        try {
            if(!displayCurrent()) return -1L;
            observeDisplayTrack(controller.getMetadata());
            return restoredTrackEpoch;
        } catch(RuntimeException unavailable) { fail("曲目信息不可读取"); return -1L; }
    }
    boolean restoredTrackChangedForSink() {
        long actual=currentDisplayTrackEpoch();
        boolean changed=actual<0 || actual!=sinkTrackEpoch;
        sinkTrackEpoch=actual; return changed;
    }
    boolean restoredDisplay() { return restoredDisplay; }
    SelectedObservationOwner.Proof displayProof() { return restoredDisplay?continuation:null; }
    boolean displayCurrent() {
        return restoredDisplay && valid() && controller!=null && continuation!=null
                && continuation.issuer.valid(continuation,controller);
    }
    int liveToggleCommand() {
        try {
            if(!displayCurrent()) return 0;
            PlaybackState actual=controller.getPlaybackState();
            return SelectedObservationOwner.displayState(actual)?(actual.getState()==PlaybackState.STATE_PLAYING?SourceRuntime.PAUSE:SourceRuntime.PLAY):0;
        } catch(RuntimeException unavailable) { fail("播放状态不可读取"); return 0; }
    }
    void activateRestoredDisplay() {
        SelectionGuard.main();
        if(!restoredDisplay || !publicationDeferred || !displayCurrent()) return;
        publicationDeferred=false; publish();
    }
    private String browserFailure;
    private SelectedObservationOwner.Proof continuation;
    private boolean destroyedToken;
    private long strictAttempt;
    private boolean recoveredSelection;
    private final OfflineMusicDiagnostics.Trace diagnosticTrace;
    private final PlaybackFollowDiagnostics.Lane followLane=PlaybackFollowDiagnostics.lane();
    private long diagnosticInput, diagnosticTrack;
    private int diagnosticSource, diagnosticValidReason;
    private PlaybackFollowDiagnostics.Link diagnosticLink(long input,long publication,int source) {
        return PlaybackFollowDiagnostics.link(followLane,input,publication,observedRoute?3:publicRoute?2:1,source,diagnosticTrack);
    }
    private void follow(int phase,PlaybackFollowDiagnostics.Link link,long sample,PlaybackState value,int gate,int flags) {
        try {
            SourceRuntime.CardLease lease=SourceRuntime.currentCardLease();
            SelectedObservationOwner owner=SourceRuntime.observationOwner();
            PlaybackFollowDiagnostics.record(followLane,diagnosticTrace,phase,link,sample,value,-1,0,0,gate,flags,
                    lease==null?0:lease.desktopEpoch,lease==null?0:lease.epoch,
                    owner==null?0:owner.diagnosticObservationEpoch(),owner==null?0:owner.diagnosticIntentOrigin());
        } catch(Throwable ignored) { }
    }
    private void log(int stage, int reason) { OfflineMusicDiagnostics.record(stage, reason, diagnosticTrace); }
    private String route() { return publicRoute ? "系统会话已连接；Browser：" + browserFailure : "Browser已连接"; }
    private final Runnable timeout = new Runnable() {
        @Override public void run() {
            if (!closed && controller == null) {
                if (publicRoute) { log(28, 2); fail(browserFailure + "；等待系统会话超时，可打开应用后重试"); }
                else compatible("媒体连接超时，可打开应用后重试");
            }
        }
    };
    private final MediaController.Callback callback = new MediaController.Callback() {
        @Override public void onMetadataChanged(MediaMetadata value) {
            if (valid()) { metadata = value; recoverNetaControls(); log(25, value == null ? 11 : 1); publish(); }
        }
        @Override public void onPlaybackStateChanged(PlaybackState value) {
            boolean accepted=valid();
            long input=PlaybackFollowDiagnostics.next();
            follow(PlaybackFollowDiagnostics.CALLBACK,diagnosticLink(input,0,1),input,value,accepted?0:diagnosticValidReason,0);
            if (accepted) { state = value; diagnosticInput=input;diagnosticSource=1; recoverNetaControls(); log(26, value == null ? 11 : 1); publish(); }
        }
        @Override public void onExtrasChanged(Bundle ignored) {
            if (valid()) publish(false);
        }
        @Override public void onSessionDestroyed() { destroyedToken=true; fail("播放会话已关闭，可打开应用后重试"); }
    };
    private final MediaSessionManager.OnActiveSessionsChangedListener sessionListener =
            new MediaSessionManager.OnActiveSessionsChangedListener() {
        @Override public void onActiveSessionsChanged(List<MediaController> values) {
            if (closed || !publicRoute || !SelectionGuard.accepts(stamp)) return;
            try {
                MediaController only = unique(values);
                if (controller == null) {
                    if (only != null && valid()) attach(only);
                    return;
                }
                if (only == null || !only.getSessionToken().equals(controller.getSessionToken()))
                    fail("系统播放会话已变化，请重新选择音源");
            } catch (RuntimeException unavailable) { fail("系统播放会话不可读取"); }
        }
    };
    BrowserSession(Context context, SourceCatalog.Entry entry, SelectionGuard.Stamp stamp, Sink sink) {
        this.context = context; this.entry = entry; this.stamp = stamp; this.sink = sink;
        diagnosticTrace = OfflineMusicDiagnostics.capture(stamp);
        expectedUid = SourceAvailability.inspect(context, entry).uid; expectedUpdated = packageUpdated(); expectedInstalled = packageInstalled();
    }
    void connect() {
        SelectionGuard.main(); log(20, 0); SourceCapabilities.begin(stamp);
        String identity = SourceAvailability.identityRejection(context, entry, expectedUid);
        if (identity != null) { fail(identity); return; }
        String rejection = SourceAvailability.browserRejection(context, entry, expectedUid);
        if (rejection != null) { compatible(rejection); return; }
        try {
            browser = new MediaBrowser(context, entry.browserComponent(), new MediaBrowser.ConnectionCallback() {
                @Override public void onConnected() {
                    if (publicRoute || browser == null || !valid()) return;
                    try {
                        if (!entry.browserComponent().equals(browser.getServiceComponent())) { fail("媒体服务身份不符"); return; }
                        MediaController next = new MediaController(context, browser.getSessionToken());
                        if (!entry.packageName.equals(next.getPackageName())) { fail("播放会话包名不符"); return; }
                        attach(next);
                    } catch (RuntimeException error) { compatible("会话不可读取"); }
                }
                @Override public void onConnectionFailed() { if (!publicRoute) compatible("媒体服务拒绝连接"); }
                @Override public void onConnectionSuspended() { if (!publicRoute) compatible("媒体服务连接中断"); }
            }, null);
            browser.connect(); main.postDelayed(timeout, 10000L);
        } catch (RuntimeException error) { compatible("媒体服务不可连接"); }
    }
    /** Bind exactly the observed public token; never connect a Browser or launch an app. */
    void connectObserved(MediaController actual) {
        SelectionGuard.main(); observedRoute = true; publicRoute = true; browserFailure = "实际播放自动跟随";
        SourceCapabilities.begin(stamp);
        if (!SourceRuntime.followTokenValid(actual)) { fail("自动跟随会话不再唯一或身份变化"); return; }
        try {
            sessions = (MediaSessionManager) context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            if (sessions == null || !entry.packageName.equals(actual.getPackageName())) { fail("系统会话不可读取"); return; }
            sessions.addOnActiveSessionsChangedListener(sessionListener, null, main); listening = true;
            attach(actual);
        } catch (RuntimeException unavailable) { fail("系统播放会话授权或身份已变化"); }
    }
    private long packageUpdated() {
        try { return context.getPackageManager().getPackageInfo(entry.packageName, 0).lastUpdateTime; }
        catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { return -1L; }
    }
    private long packageInstalled() {
        try { return context.getPackageManager().getPackageInfo(entry.packageName, 0).firstInstallTime; }
        catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { return -1L; }
    }
    BrowserSession(Context context, SourceCatalog.Entry entry, SelectionGuard.Stamp stamp, Sink sink,
                   int previousUid, long previousUpdated, long previousInstalled) {
        this.context = context; this.entry = entry; this.stamp = stamp; this.sink = sink;
        diagnosticTrace = OfflineMusicDiagnostics.capture(stamp);
        expectedUid = previousUid; expectedUpdated = previousUpdated; expectedInstalled = previousInstalled; recoveredSelection = true;
    }
    int expectedUid() { return expectedUid; }
    long expectedUpdated() { return expectedUpdated; }
    long expectedInstalled() { return expectedInstalled; }
    boolean recoverableSelection() {
        return closed && publicRoute && !observedRoute && !restoredDisplay && SelectionGuard.accepts(stamp)
                && expectedUid >= 0 && expectedUpdated >= 0 && packageUpdated() == expectedUpdated
                && expectedInstalled >= 0 && packageInstalled() == expectedInstalled
                && SourceAvailability.identityRejection(context, entry, expectedUid) == null;
    }
    /** Passive continuation of an explicit selection. Never opens a MediaBrowser or starts playback. */
    void connectSelectedObserved(MediaController actual) {
        SelectionGuard.main(); publicRoute = true; browserFailure = "选中音源会话自动恢复";
        SourceCapabilities.begin(stamp);
        if (!recoveredSelection || expectedUid < 0 || expectedUpdated < 0 || !valid()) { fail("应用身份或版本已变化"); return; }
        try {
            if (actual == null || !entry.packageName.equals(actual.getPackageName())) { fail("播放会话包名不符"); return; }
            PlaybackState playback = actual.getPlaybackState();
            if (playback == null || playback.getState() != PlaybackState.STATE_PLAYING) { fail("选中音源尚未确认播放"); return; }
            sessions = (MediaSessionManager) context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            if (sessions == null) { fail("系统会话不可读取"); return; }
            sessions.addOnActiveSessionsChangedListener(sessionListener, null, main); listening = true;
            attach(actual);
        } catch (RuntimeException unavailable) { fail("选中音源会话恢复未确认"); }
    }
    /** Passive UI acceptance. Proof is re-read before/after registration and on every publication. */
    void connectContinuedObserved(SelectedObservationOwner.Proof proof) {
        SelectionGuard.main(); continuation=proof; publicRoute=true;
        restoredDisplay=proof!=null && proof.scope==SelectedObservationOwner.RESTORED_DISPLAY;
        publicationDeferred=restoredDisplay;
        observedRoute=proof!=null && !proof.explicitPublic && !restoredDisplay; browserFailure="已选音源观察交还";
        SourceCapabilities.begin(stamp);
        if(proof==null || !proof.issuer.valid(proof,proof.controller) || !SelectionGuard.accepts(stamp)
                || expectedUid!=proof.uid || expectedUpdated!=proof.updated || expectedInstalled!=proof.installed) { fail("观察交还凭据已失效"); return; }
        try {
            sessions=(MediaSessionManager)context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            if(sessions==null) { fail("系统会话不可读取"); return; }
            sessions.addOnActiveSessionsChangedListener(sessionListener,null,main); listening=true;
            attach(proof.controller);
            if(!closed && !proof.issuer.valid(proof,proof.controller)) fail("观察交还凭据已失效");
        } catch(RuntimeException unavailable) { fail("观察交还尚未确认"); }
    }
    SelectedObservationOwner.Seed continuationSeed() {
        if(!SelectionGuard.accepts(stamp)) return null;
        if(closed) return recoverableSelection()?new SelectedObservationOwner.Seed(null,stamp,expectedUid,expectedUpdated,expectedInstalled,true):null;
        if(destroyedToken || controller==null) return null;
        try {
            if(context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL")!=PackageManager.PERMISSION_GRANTED
                    || SourceAvailability.identityRejection(context,entry,expectedUid)!=null || packageUpdated()!=expectedUpdated
                    || expectedInstalled<0 || packageInstalled()!=expectedInstalled) return null;
            MediaSessionManager manager=(MediaSessionManager)context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            List<MediaController> values=manager==null?null:manager.getActiveSessions(null);
            if(values==null || values.size()>64) return null;
            MediaController only=unique(values);
            if(only==null || !only.getSessionToken().equals(controller.getSessionToken())) return null;
            return new SelectedObservationOwner.Seed(controller,stamp,expectedUid,expectedUpdated,expectedInstalled,publicRoute && !observedRoute && !restoredDisplay);
        } catch(RuntimeException unavailable) { return null; }
    }
    // Delegate outcomes: unchanged, refreshed, connecting, unknown, missing, replaced, ambiguous,
    // identity rejected, public permission rejected, stale. High bits only mark snapshot changes.
    private int delegateResult=-1,delegateConfirmed;
    private long delegateAt;
    private java.util.ArrayList<MediaSession.Token> delegateCandidates;
    private SourceRuntime.CardLease delegateLease;
    int delegateConfirmation() { return delegateConfirmed; }
    private int delegateReset(int result) {
        delegateResult=-1;delegateConfirmed=0;delegateAt=0;delegateCandidates=null;delegateLease=null;
        return result;
    }
    private int delegateConfirm(int result,java.util.ArrayList<MediaSession.Token> candidates,SourceRuntime.CardLease lease) {
        long now=android.os.SystemClock.elapsedRealtime();
        boolean same=delegateResult==result && delegateLease==lease && delegateCandidates!=null
                && delegateCandidates.size()==candidates.size() && delegateCandidates.containsAll(candidates);
        if(!same) { delegateResult=result;delegateCandidates=candidates;delegateLease=lease;delegateAt=now;delegateConfirmed=1; }
        else if(now>=delegateAt && now-delegateAt>=1500L) delegateConfirmed=2;
        return result;
    }
    private boolean delegateIdentity() throws Exception {
        android.content.pm.PackageManager pm=context.getPackageManager();
        android.content.pm.ApplicationInfo app=pm.getApplicationInfo(entry.packageName,0);
        android.content.pm.PackageInfo info=pm.getPackageInfo(entry.packageName,PackageManager.GET_SIGNING_CERTIFICATES);
        int setting=pm.getApplicationEnabledSetting(entry.packageName);
        if(!app.enabled || (app.flags&android.content.pm.ApplicationInfo.FLAG_SUSPENDED)!=0
                || setting==PackageManager.COMPONENT_ENABLED_STATE_DISABLED
                || setting==PackageManager.COMPONENT_ENABLED_STATE_DISABLED_USER
                || setting==PackageManager.COMPONENT_ENABLED_STATE_DISABLED_UNTIL_USED
                || expectedUid<0 || expectedUpdated<0 || expectedInstalled<0 || app.uid!=expectedUid
                || info.firstInstallTime!=expectedInstalled || info.lastUpdateTime!=expectedUpdated) return false;
        if(info.signingInfo==null) throw new IllegalStateException("delegate_signer_unknown");
        if(info.signingInfo.hasMultipleSigners()) return false;
        android.content.pm.Signature[] signatures=info.signingInfo.getApkContentsSigners();
        if(signatures==null || signatures.length==0 || signatures[0]==null)
            throw new IllegalStateException("delegate_signer_unknown");
        if(signatures.length!=1) return false;
        byte[] digest=java.security.MessageDigest.getInstance("SHA-256").digest(signatures[0].toByteArray());
        StringBuilder hex=new StringBuilder(64);
        for(byte value:digest) hex.append(Character.forDigit((value>>>4)&15,16)).append(Character.forDigit(value&15,16));
        return entry.signerSha256.equals(hex.toString());
    }
    private static String delegateText(MediaMetadata value,String key) {
        CharSequence text=value.getText(key);
        if(text==null) return null;
        if(text.length()>512) throw new IllegalArgumentException("delegate_metadata_bound");
        return text.toString();
    }
    private static boolean delegateSameText(MediaMetadata a,MediaMetadata b,String key) {
        String x=delegateText(a,key),y=delegateText(b,key);return x==null?y==null:x.equals(y);
    }
    private static boolean delegateSameMetadata(MediaMetadata a,MediaMetadata b) {
        if(a==null || b==null) return a==b;
        // Non-short-circuit comparisons validate every bounded field, even when an earlier one differs.
        return delegateSameText(a,b,MediaMetadata.METADATA_KEY_MEDIA_ID)
                & delegateSameText(a,b,MediaMetadata.METADATA_KEY_TITLE)
                & delegateSameText(a,b,MediaMetadata.METADATA_KEY_ARTIST)
                & delegateSameText(a,b,MediaMetadata.METADATA_KEY_ALBUM)
                & a.getLong(MediaMetadata.METADATA_KEY_DURATION)==b.getLong(MediaMetadata.METADATA_KEY_DURATION);
    }
    private static boolean delegateSamePlayback(PlaybackState a,PlaybackState b) {
        return a!=null && b!=null && a.getState()==b.getState() && a.getPosition()==b.getPosition()
                && a.getLastPositionUpdateTime()==b.getLastPositionUpdateTime()
                && Float.floatToIntBits(a.getPlaybackSpeed())==Float.floatToIntBits(b.getPlaybackSpeed())
                && a.getActions()==b.getActions();
    }
    int reconcileDelegated(SelectedObservationOwner owner,SourceRuntime.CardLease lease) {
        SelectionGuard.main();
        if(!SourceRuntime.delegateCurrent(owner,this,stamp,lease)) return delegateReset(9);
        if(restoredDisplay && !displayCurrent()) return delegateReset(9);
        if(controller==null) return delegateReset(2);
        try {
            if(context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL")!=PackageManager.PERMISSION_GRANTED)
                return delegateReset(publicRoute?8:3);
            if(!delegateIdentity()) return delegateReset(7);
            MediaSessionManager manager=(MediaSessionManager)context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            List<MediaController> raw=manager==null?null:manager.getActiveSessions(null);
            if(raw==null || raw.size()>64) return delegateReset(3);
            MediaController only=null;
            java.util.ArrayList<MediaController> seen=new java.util.ArrayList<MediaController>();
            java.util.ArrayList<MediaSession.Token> selected=new java.util.ArrayList<MediaSession.Token>();
            for(MediaController actual:raw) {
                if(actual==null || actual.getSessionToken()==null || actual.getPackageName()==null) return delegateReset(3);
                boolean duplicate=false;
                for(MediaController prior:seen) if(prior.getSessionToken().equals(actual.getSessionToken())) {
                    if(!prior.getPackageName().equals(actual.getPackageName())) return delegateReset(7);
                    duplicate=true;break;
                }
                if(duplicate) continue;
                seen.add(actual);
                if(entry.packageName.equals(actual.getPackageName())) { selected.add(actual.getSessionToken());only=actual; }
            }
            if(!SourceRuntime.delegateCurrent(owner,this,stamp,lease)) return delegateReset(9);
            // A complete readable list is required before declaring absence or ambiguity.
            if(selected.size()>1) return delegateConfirm(6,selected,lease);
            if(only==null) return delegateConfirm(4,selected,lease);
            if(!controller.getSessionToken().equals(only.getSessionToken())) return delegateConfirm(5,selected,lease);
            delegateReset(0);
            MediaMetadata first=only.getMetadata(); PlaybackState nextState=only.getPlaybackState(); MediaMetadata next=only.getMetadata();
            if(restoredDisplay && !SelectedObservationOwner.displayState(nextState)) { fail("选中音源尚未就绪"); return delegateReset(3); }
            if((!restoredDisplay && (first==null || next==null)) || nextState==null || !delegateSameMetadata(first,next)) return delegateReset(3);
            boolean metadataChanged=!delegateSameMetadata(metadata,next),playbackChanged=!delegateSamePlayback(state,nextState);
            if(!delegateIdentity()) return delegateReset(7);
            if(!SourceRuntime.delegateCurrent(owner,this,stamp,lease)) return delegateReset(9);
            long input=PlaybackFollowDiagnostics.next();
            follow(PlaybackFollowDiagnostics.RECONCILE,diagnosticLink(input,0,3),input,nextState,0,
                    (metadataChanged?1:0)|(playbackChanged?2:0));
            if(!metadataChanged && !playbackChanged) return 0;
            if(!valid()) return delegateReset(9);
            if(metadataChanged) metadata=next;
            state=nextState;diagnosticInput=input;diagnosticSource=3;
            // No attach, callback registration, route ticket or transport command. Existing publication gates remain.
            publish();
            // publish rechecks continuation/follower authority and can close/return this route.
            if(!SourceRuntime.delegateCurrent(owner,this,stamp,lease)) return delegateReset(9);
            return 1|(metadataChanged?256:0)|(playbackChanged?512:0);
        } catch(Exception unavailable) { return delegateReset(3); }
    }
    boolean matchesToken(MediaSession.Token expected) {
        return !closed && controller != null && controller.getSessionToken().equals(expected) && valid();
    }
    private void attach(MediaController next) {
        strictAttempt=restoredDisplay?0:SourceRuntime.beginStrictAppRoute(this);
        if (netaControls != null) { netaControls.close(); netaControls = null; }
        if (controller != null) controller.unregisterCallback(callback);
        controller = next; controller.registerCallback(callback, main);
        metadata = controller.getMetadata(); state = controller.getPlaybackState();
        diagnosticInput=PlaybackFollowDiagnostics.next();diagnosticSource=2;
        follow(PlaybackFollowDiagnostics.INITIAL,diagnosticLink(diagnosticInput,0,2),diagnosticInput,state,0,0);
        if (publicRoute && !uniqueToken(controller.getSessionToken())) { fail("该应用存在多个或变化中的系统会话"); return; }
        main.removeCallbacks(timeout); log(publicRoute ? 28 : 20, 1); log(25, metadata == null ? 11 : 1); log(26, state == null ? 11 : 1);
        if (NetaControls.PACKAGE.equals(entry.packageName)) {
            netaControls = new NetaControls(context, entry, stamp, controller, expectedUid, expectedUpdated);
            netaControls.start();
        }
        publish();
        if(continuation==null) {
            publishStrictOwner();
            SourceRuntime.browserRouteAttached(this,stamp);
        }
    }
    // Only real controller callbacks retry controls. Passive reconciliation stays read-only.
    private void recoverNetaControls() {
        if (netaControls == null || !netaControls.retryable() || controller == null) return;
        netaControls = new NetaControls(context, entry, stamp, controller, expectedUid, expectedUpdated);
        netaControls.start();
    }
    boolean strictMembershipSensitive() { return continuation!=null; }
    void publishStrictOwner() {
        if(restoredDisplay) { StrictAppSelectionOwner.revokeRoute(this); return; }
        if(valid() && controller!=null) SourceRuntime.commitStrictAppRoute(strictAttempt,this,context,entry,stamp,controller,expectedUid,expectedUpdated);
        else StrictAppSelectionOwner.rejected(StrictAppSelectionOwner.RUNTIME_ROUTE,strictAttempt,this,stamp,null);
    }
    /** No permission request, manifest mutation, alternate client package or notification-access flow. */
    private void compatible(String reason) {
        if (closed || publicRoute || !SelectionGuard.accepts(stamp)) return;
        log(20, diagnosticReason(reason)); browserFailure = reason;
        if (SourceAvailability.identityRejection(context, entry, expectedUid) != null) { fail("应用身份已变化"); return; }
        if (context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL") != PackageManager.PERMISSION_GRANTED) {
            log(28, 3);
            fail(reason + "；当前没有系统会话读取授权"); return;
        }
        log(28, 0);
        StrictAppSelectionOwner.revokeRoute(this);
        publicRoute = true; main.removeCallbacks(timeout);
        if (browser != null) { MediaBrowser old = browser; browser = null; old.disconnect(); }
        ExternalLyrics.close(stamp);
        if (controller != null) { controller.unregisterCallback(callback); controller = null; }
        metadata = null; state = null;
        try {
            sessions = (MediaSessionManager) context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            if (sessions == null) { fail(reason + "；系统会话服务不可用"); return; }
            sessions.addOnActiveSessionsChangedListener(sessionListener, null, main); listening = true;
            MediaController next = unique(sessions.getActiveSessions(null));
            if (next == null) {
                log(28, 25);
                String waiting = reason + "；等待该应用建立唯一系统会话";
                SourceCapabilities.failed(stamp, waiting); sink.changed(stamp, null, null, waiting, diagnosticLink(0,PlaybackFollowDiagnostics.next(),0));
                main.postDelayed(timeout, 10000L); return;
            }
            attach(next);
            if (!closed && !uniqueToken(next.getSessionToken())) fail("系统播放会话已变化，请重新选择音源");
        } catch (SecurityException denied) { fail(reason + "；系统未授权读取播放会话"); }
        catch (RuntimeException unavailable) { fail(reason + "；系统播放会话不可读取"); }
    }
    private MediaController unique(List<MediaController> values) {
        MediaController found = null;
        if (values == null) return null;
        for (MediaController value : values) {
            if (value == null || !entry.packageName.equals(value.getPackageName())) continue;
            if (found != null && !found.getSessionToken().equals(value.getSessionToken())) return null;
            found = value;
        }
        return found;
    }
    private boolean uniqueToken(MediaSession.Token token) {
        MediaController only = unique(sessions.getActiveSessions(null));
        return only != null && only.getSessionToken().equals(token);
    }
    private boolean valid() {
        if (closed || !SelectionGuard.accepts(stamp)) { diagnosticValidReason=1; log(22, 10); return false; }
        String rejected = publicRoute ? SourceAvailability.identityRejection(context, entry, expectedUid)
                : SourceAvailability.browserRejection(context, entry, expectedUid);
        if (rejected != null) { fail(rejected); diagnosticValidReason=2; return false; }
        if (expectedInstalled < 0 || packageInstalled() != expectedInstalled
                || recoveredSelection && (expectedUpdated < 0 || packageUpdated() != expectedUpdated)) {
            fail("应用版本已变化"); diagnosticValidReason=3; return false;
        }
        if (continuation!=null && controller!=null && !continuation.issuer.valid(continuation,controller)) {
            fail("观察交还凭据已失效"); diagnosticValidReason=4; return false;
        }
        if (observedRoute && controller != null && !SourceRuntime.followTokenValid(controller)) {
            fail("自动跟随会话不再明确，媒体信息已清空"); diagnosticValidReason=5; return false;
        }
        if (publicRoute && context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL") != PackageManager.PERMISSION_GRANTED) {
            fail("系统播放会话授权已失效"); diagnosticValidReason=6; return false;
        }
        diagnosticValidReason=0;return true;
    }
    private void publish() { publish(true); }
    private void publish(boolean search) {
        boolean accepted=valid();
        long publication=PlaybackFollowDiagnostics.next();
        PlaybackFollowDiagnostics.Link entered=diagnosticLink(diagnosticInput,publication,diagnosticSource);
        int gate=!accepted?diagnosticValidReason:controller==null?7:0;
        follow(PlaybackFollowDiagnostics.PUBLICATION_ENTER,entered,0,state,gate,search?1:0);
        if (!accepted || controller == null || publicationDeferred) return;
        if(restoredDisplay) {
            try {
                // Track identity is taken from raw metadata before any lyric projection.
                state=controller.getPlaybackState(); metadata=controller.getMetadata();
                if(!SelectedObservationOwner.displayState(state) || !valid()) { fail("选中音源尚未就绪"); return; }
                observeDisplayTrack(metadata);
            } catch(RuntimeException unavailable) { fail("曲目信息不可读取"); return; }
        }
        boolean returned=false,invoked=false;
        PlaybackState delivered=state;
        PlaybackFollowDiagnostics.Link deliveredLink=entered;
        try {
            if (search) ExternalLyrics.observe(context, stamp, controller,entered);
            else ExternalLyrics.extrasChanged(context, stamp, controller,entered);
            diagnosticTrack=ExternalLyrics.diagnosticTrackEpoch(stamp);
            MediaMetadata output = ExternalLyrics.metadata(stamp, controller, metadata);
            SourceCapabilities.connected(stamp, route(), output, state);
            delivered=state;deliveredLink=diagnosticLink(diagnosticInput,publication,diagnosticSource);invoked=true;
            sink.changed(stamp, output, delivered, route(),deliveredLink);
            returned=true;
        } finally {
            follow(PlaybackFollowDiagnostics.PUBLICATION_RETURN,deliveredLink,0,delivered,returned?0:8,(search?1:0)|(invoked?2:0));
        }
    }
    private void fail(String reason) {
        if (closed) { log(22, 10); return; }
        log(20, diagnosticReason(reason)); close();
        SourceRuntime.browserRouteFailed(this,continuation,stamp,destroyedToken);
        if (SelectionGuard.accepts(stamp)) {
            SourceCapabilities.failed(stamp, reason); sink.changed(stamp, null, null, reason, diagnosticLink(0,PlaybackFollowDiagnostics.next(),0));
        }
    }
    /** Only the exact live UI route may return authority before follower-driven retirement. */
    void returnObservationBeforeRetirement() {
        SelectionGuard.main();
        if(!closed) SourceRuntime.browserRouteFailed(this,continuation,stamp,false);
    }
    boolean command(int command, long position) { return command(command,position,null); }
    boolean command(int command, long position,SourceRuntime.UiControlProof proof) {
        SelectionGuard.main();
        if (!valid() || controller == null || restoredDisplay && !SourceRuntime.uiControlCurrent(proof,this,command,position)) return false;
        try {
            if (publicRoute && !uniqueToken(controller.getSessionToken())) { fail("系统播放会话已变化，请重新选择音源"); return false; }
            PlaybackState live = controller.getPlaybackState();
            long actions = live == null ? 0 : live.getActions();
            long required = command == SourceRuntime.PLAY ? PlaybackState.ACTION_PLAY
                    : command == SourceRuntime.PAUSE ? PlaybackState.ACTION_PAUSE
                    : command == SourceRuntime.NEXT ? PlaybackState.ACTION_SKIP_TO_NEXT
                    : command == SourceRuntime.PREVIOUS ? PlaybackState.ACTION_SKIP_TO_PREVIOUS
                    : command == SourceRuntime.SEEK ? PlaybackState.ACTION_SEEK_TO : 0;
            if (required == 0 || (actions & required) == 0 || (command == SourceRuntime.SEEK && position < 0)) return false;
            ExternalLyrics.beforeCommand(stamp, command);
            if(restoredDisplay) {
                // Lyric preparation can synchronously render/reenter. It is before the final gate.
                if(!valid() || controller==null || !uniqueToken(controller.getSessionToken())
                        || !SourceRuntime.uiControlCurrent(proof,this,command,position)) return false;
                PlaybackState latest=controller.getPlaybackState();
                if(latest==null || (latest.getActions()&required)==0) return false;
            }
            MediaController.TransportControls controls = controller.getTransportControls();
            if(controls==null || restoredDisplay && !SourceRuntime.consumeUiControl(proof,this,command,position)) return false;
            if (command == SourceRuntime.PLAY) controls.play();
            else if (command == SourceRuntime.PAUSE) controls.pause();
            else if (command == SourceRuntime.NEXT) controls.skipToNext();
            else if (command == SourceRuntime.PREVIOUS) controls.skipToPrevious();
            else if (command == SourceRuntime.SEEK) controls.seekTo(position);
            else return false;
            return true; // Dispatched only. A declared ACTION is not a playback acknowledgement.
        } catch (RuntimeException error) { fail("控制已断开"); return false; }
    }
    void close() {
        SelectionGuard.main(); if (!closed) log(21, 0); closed = true; StrictAppSelectionOwner.revokeRoute(this); main.removeCallbacks(timeout);
        if (netaControls != null) { netaControls.close(); netaControls = null; }
        ExternalLyrics.close(stamp); SourceCapabilities.failed(stamp, "连接已关闭");
        if (controller != null) { try { controller.unregisterCallback(callback); } catch (RuntimeException ignored) { } controller = null; }
        if (listening && sessions != null) { try { sessions.removeOnActiveSessionsChangedListener(sessionListener); } catch (RuntimeException ignored) { } }
        listening = false; sessions = null;
        if (browser != null) { MediaBrowser old = browser; browser = null; try { old.disconnect(); } catch (RuntimeException ignored) { } }
        metadata = null; state = null;
    }
    private static int diagnosticReason(String reason) {
        if ("媒体连接超时，可打开应用后重试".equals(reason)) return 2;
        if ("未获媒体服务权限".equals(reason)) return 3;
        if ("应用身份已变化".equals(reason) || "媒体服务身份不符".equals(reason) || "播放会话包名不符".equals(reason)) return 4;
        if ("应用签名与已核对版本不同".equals(reason)) return 5;
        if ("媒体服务不可用".equals(reason) || "媒体服务不可访问".equals(reason)) return 6;
        if ("此音源未提供可访问的媒体服务，可打开应用播放".equals(reason)) return 11;
        if ("媒体服务拒绝连接".equals(reason)) return 7;
        if ("媒体服务连接中断".equals(reason)) return 8;
        if ("播放会话已关闭，可打开应用后重试".equals(reason)) return 9;
        return 15;
    }
    boolean closed() { return closed; }

    boolean netaClick(boolean favorite) { return netaClick(favorite,null); }
    boolean netaClick(boolean favorite,SourceRuntime.UiControlProof proof) {
        SelectionGuard.main();
        int command=favorite?SourceRuntime.UI_FAVORITE:SourceRuntime.UI_MODE;
        return valid() && netaControls!=null
                && (!restoredDisplay || SourceRuntime.uiControlCurrent(proof,this,command,0))
                && netaControls.click(favorite,this,proof);
    }
    boolean authorizeNetaWrite(SourceRuntime.UiControlProof proof,int code) {
        return valid() && (!restoredDisplay || SourceRuntime.consumeUiControl(proof,this,
                code==3?SourceRuntime.UI_FAVORITE:SourceRuntime.UI_MODE,0));
    }

    NetaControlState netaState() { return netaControls == null ? NetaControlState.UNKNOWN : netaControls.snapshot(metadata); }
}
