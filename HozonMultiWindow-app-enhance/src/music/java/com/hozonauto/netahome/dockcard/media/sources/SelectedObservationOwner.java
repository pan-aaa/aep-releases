package com.hozonauto.netahome.dockcard.media.sources;

import android.app.Activity;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.PackageInfo;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/** Activity-owned selected-source responsibility. No UI, player control, Browser or lyric request. */
final class SelectedObservationOwner implements Runnable {
    static final int NONE=0, EXPLICIT=1, AUTOMATIC=2, RESTORED=3;
    static final int GLOBAL_FOLLOW=0, EXPLICIT_PUBLIC=1, RESTORED_DISPLAY=2;
    private boolean restoredDisplay() { return origin==RESTORED && !explicitPublic; }
    private boolean globalRequired() { return !explicitPublic && !restoredDisplay(); }
    static boolean displayState(PlaybackState state) {
        return state!=null && (state.getState()==PlaybackState.STATE_PLAYING || state.getState()==PlaybackState.STATE_PAUSED);
    }
    private SourceRuntime.CardLease pendingLease;
    private long pendingMembership=-1, pendingObservation=-1, pendingSelection=-1;
    private SelectionGuard.Stamp pendingConnection;
    private final WeakReference<Activity> desktop;
    private final Context context;
    final long desktopEpoch;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ArrayList<Identity> identities = new ArrayList<Identity>();
    private final Set<String> members = new LinkedHashSet<String>();
    private MediaSessionManager sessions;
    private boolean closed, delegated, listening, running, explicitPublic;
    private long selection=-1, observationEpoch, trackEpoch, memberEpoch, scheduledAt, pendingAt;
    private int origin, expectedUid=-1;
    private long expectedUpdated=-1, expectedInstalled=-1;
    private boolean packageRecheck, initialAnchorPending;
    private int initialCandidateUid=-1;
    private long initialCandidateUpdated=-1, initialCandidateInstalled=-1, initialCandidateAt;
    private long initialCandidateSelection=-1, initialCandidateMembership=-1, initialCandidateObservation=-1;
    private long packageCandidateUpdated=-1, packageCandidateAt;
    private SourceCatalog.Entry entry;
    private SelectionGuard.Stamp intentStamp;
    long diagnosticObservationEpoch() { return observationEpoch; }
    int diagnosticIntentOrigin() { return origin; }
    private MediaSession.Token verifiedToken, pendingToken;
    private Subscription subscription;
    private Descriptor descriptor;
    private final MediaSessionManager.OnActiveSessionsChangedListener changed =
            new MediaSessionManager.OnActiveSessionsChangedListener() {
        @Override public void onActiveSessionsChanged(List<MediaController> ignored) { request(150L); }
    };

    /** Proof carries observation authority only; its issuer and lease remain mandatory at every use. */
    static final class Proof {
        final SelectedObservationOwner issuer;
        final SourceRuntime.CardLease card;
        final MediaController controller;
        final MediaSession.Token token;
        final SourceCatalog.Entry entry;
        final long desktopEpoch, selection, observation, membership, updated, installed;
        final int origin, uid, scope;
        final boolean explicitPublic;
        private SelectionGuard.Stamp connection;
        Proof(SelectedObservationOwner owner, SourceRuntime.CardLease lease, MediaController actual) {
            issuer=owner; card=lease; controller=actual; token=actual.getSessionToken(); entry=owner.entry;
            desktopEpoch=owner.desktopEpoch; selection=owner.selection; observation=owner.observationEpoch;
            membership=owner.memberEpoch; updated=owner.expectedUpdated; installed=owner.expectedInstalled; origin=owner.origin;
            uid=owner.expectedUid; explicitPublic=owner.explicitPublic;
            scope=owner.restoredDisplay()?RESTORED_DISPLAY:explicitPublic?EXPLICIT_PUBLIC:GLOBAL_FOLLOW;
            connection=SelectionGuard.current();
        }
    }
    /** Only a current Browser may supply a seed before its callback/connection are closed. */
    static final class Seed {
        final MediaController controller;
        final SelectionGuard.Stamp stamp;
        final int uid;
        final long updated, installed;
        final boolean explicitPublic;
        Seed(MediaController value, SelectionGuard.Stamp selected, int expected, long version, long firstInstall, boolean qualified) {
            controller=value; stamp=selected; uid=expected; updated=version; installed=firstInstall; explicitPublic=qualified;
        }
    }
    SelectedObservationOwner(Activity activity, long epoch) {
        desktop=new WeakReference<Activity>(activity); context=activity.getApplicationContext(); desktopEpoch=epoch;
        log(41, 0);
    }
    boolean belongs(Activity activity) { return !closed && desktop.get()==activity; }
    boolean selectedIntent(SourceCatalog.Entry value) { return value!=null && current() && entry.key.equals(value.key); }
    boolean alive() { return !closed && desktop.get()!=null && SourceRuntime.observationOwner()==this; }
    private boolean current() {
        SelectionGuard.Stamp s=SelectionGuard.current();
        return alive() && entry!=null && s.selectionEpoch==selection && s.key.equals(entry.key) && members.contains(entry.key);
    }
    void membership(Set<String> keys) {
        SelectionGuard.main();
        if (!alive()) return;
        if (!members.equals(keys)) { StrictAppSelectionOwner.membershipChanged(keys); members.clear(); members.addAll(keys); memberEpoch++; }
        if (entry!=null && !members.contains(entry.key)) invalidate(16, true);
    }
    void selected(SourceCatalog.Entry next, int nextOrigin) {
        SelectionGuard.main();
        if (!alive()) return;
        SelectionGuard.Stamp stamp=SelectionGuard.current();
        if (next!=null && entry!=null && next.key.equals(entry.key) && selection==stamp.selectionEpoch) {
            if (nextOrigin==EXPLICIT && origin!=EXPLICIT) {
                StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.OBSERVATION_LIFECYCLE);
                releaseSubscriptions(); delegated=false; origin=EXPLICIT; explicitPublic=false; observationEpoch++; pendingToken=null;
                // An actual user action may establish fresh package anchors; a rebind may not.
                anchor(next);
                try { SourceRuntime.explicitObservationUpgraded(this); }
                finally { log(43,0); request(0L); }
            }
            if (!delegated) request(0L);
            return;
        }
        invalidate(10, true);
        if (next==null || !next.external()) return;
        entry=next; intentStamp=stamp; selection=stamp.selectionEpoch; origin=nextOrigin;
        explicitPublic=false; delegated=false; observationEpoch++;
        anchor(next); log(43, 0); request(0L);
    }
    private void anchor(SourceCatalog.Entry value) {
        expectedUid=-1; expectedUpdated=-1; expectedInstalled=-1;
        packageRecheck=false; packageCandidateUpdated=-1; packageCandidateAt=0;
        resetInitialCandidate();
        try {
            expectedUid=context.getPackageManager().getApplicationInfo(value.packageName,0).uid;
            PackageInfo info=context.getPackageManager().getPackageInfo(value.packageName,0);
            expectedUpdated=info.lastUpdateTime; expectedInstalled=info.firstInstallTime;
        } catch (PackageManager.NameNotFoundException | RuntimeException ignored) { }
        initialAnchorPending=expectedUid<0 || expectedUpdated<0 || expectedInstalled<0;
    }
    private void resetInitialCandidate() {
        initialCandidateUid=-1; initialCandidateUpdated=-1; initialCandidateInstalled=-1; initialCandidateAt=0;
        initialCandidateSelection=-1; initialCandidateMembership=-1; initialCandidateObservation=-1;
    }
    /** Complete a never-established intent anchor; never rotate an already complete identity. */
    private boolean completeInitialAnchor() {
        if (!initialAnchorPending) return true;
        if (!current() || delegated) { resetInitialCandidate(); return false; }
        int reason=15;
        try {
            SourceAvailability available=SourceAvailability.inspect(context,entry);
            ApplicationInfo app=context.getPackageManager().getApplicationInfo(entry.packageName,0);
            PackageInfo info=context.getPackageManager().getPackageInfo(entry.packageName,0);
            int uid=app.uid; long updated=info.lastUpdateTime, installed=info.firstInstallTime;
            if (!available.installed || !available.enabled || !app.enabled || uid<0 || updated<0 || installed<0) reason=15;
            else if (available.uid!=uid || expectedUid>=0 && expectedUid!=uid
                    || expectedUpdated>=0 && expectedUpdated!=updated
                    || expectedInstalled>=0 && expectedInstalled!=installed) reason=4;
            else if (!SourceAvailability.knownSigner(context,entry)) reason=5;
            else if (!current() || delegated || !permission()) reason=15;
            else {
                long now=SystemClock.elapsedRealtime();
                if (initialCandidateUid!=uid || initialCandidateUpdated!=updated || initialCandidateInstalled!=installed
                        || initialCandidateSelection!=selection || initialCandidateMembership!=memberEpoch
                        || initialCandidateObservation!=observationEpoch) {
                    initialCandidateUid=uid; initialCandidateUpdated=updated; initialCandidateInstalled=installed;
                    initialCandidateSelection=selection; initialCandidateMembership=memberEpoch;
                    initialCandidateObservation=observationEpoch; initialCandidateAt=now;
                    log(43,0); request(150L); return false;
                }
                if (now-initialCandidateAt<150L) { request(150L); return false; }
                // Both real reads passed availability, known signer and every previously known field.
                expectedUid=uid; expectedUpdated=updated; expectedInstalled=installed;
                initialAnchorPending=false; resetInitialCandidate(); log(43,1); return true;
            }
        } catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { reason=15; }
        resetInitialCandidate(); log(43,reason); return false;
    }
    void cardDelegated(Seed seed) {
        SelectionGuard.main();
        if (!current()) return;
        if (packageRecheck || initialAnchorPending) { request(0L); return; }
        if (seed!=null && seed.stamp.selectionEpoch==selection && seed.stamp.key.equals(entry.key)
                && seed.uid==expectedUid && seed.updated==expectedUpdated && seed.installed==expectedInstalled) {
            if (origin==EXPLICIT && seed.explicitPublic) explicitPublic=true;
            if (seed.controller!=null) try {
                Scan facts=read(globalRequired(), seed.controller.getSessionToken());
                if (facts.controller!=null && facts.reason==1 && facts.controller.getSessionToken().equals(seed.controller.getSessionToken()))
                    verifiedToken=seed.controller.getSessionToken();
            } catch (RuntimeException ignored) { verifiedToken=null; }
        }
        delegated=true; releaseSubscriptions(); watchDesktop();
    }
    void detached(Seed seed) {
        SelectionGuard.main();
        if (!current()) return;
        StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.OBSERVATION_LIFECYCLE);
        releaseTarget();
        delegated=false; observationEpoch++; pendingToken=null;
        if (seed!=null && seed.stamp.selectionEpoch==selection && seed.stamp.key.equals(entry.key)
                && seed.uid==expectedUid && seed.updated==expectedUpdated && seed.installed==expectedInstalled) {
            if (origin==EXPLICIT && seed.explicitPublic) explicitPublic=true;
            if (seed.controller!=null) try {
                // This exact token already passed the live UI route. Pausing does not revoke it.
                Scan same=read(false, seed.controller.getSessionToken());
                if (same.reason==1 && same.controller!=null && same.controller.getSessionToken().equals(seed.controller.getSessionToken()))
                    subscribe(same.controller);
            } catch (RuntimeException ignored) { }
        }
        log(45,0); request(0L);
    }
    void cardWaiting() { if (current() && !delegated) { log(45,25); request(0L); } }
    void returned(Proof proof) {
        SelectionGuard.main();
        if (!proofKey(proof) || proof.observation!=observationEpoch) return;
        StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.OBSERVATION_LIFECYCLE);
        releaseTarget();
        delegated=false; observationEpoch++; pendingToken=null;
        log(44,10); log(43,0); request(0L);
    }
    void uiFailed(boolean destroyed) {
        if (!current()) return;
        StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.OBSERVATION_LIFECYCLE);
        releaseTarget();
        delegated=false; observationEpoch++; pendingToken=null;
        if (destroyed) { log(44,9); tokenDestroyed(verifiedToken); }
        log(43,destroyed?25:0); request(0L);
    }
    void tokenDestroyed(MediaSession.Token token) {
        StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.OBSERVATION_LIFECYCLE);
        if (token!=null) for (Identity identity:identities) if (identity.token.equals(token)) identity.replaced=true;
        releaseTarget(); verifiedToken=null; pendingToken=null; descriptor=null; trackEpoch++;
    }
    void packagesChanged(String pkg) {
        SelectionGuard.main();
        for (Identity identity:identities) if (identity.packageName.equals(pkg)) identity.replaced=true;
        if (entry==null || !entry.packageName.equals(pkg)) { if (!delegated) request(0L); return; }
        explicitPublic=false; invalidate(4,false); packageRecheck=true; delegated=false; request(0L);
    }
    /** Runs only after this selected package's change notification. Pure proof reads never rotate anchors. */
    private boolean recheckPackage() {
        if (!packageRecheck) return true;
        int uid=-1, signer=-1; long updated=-1, installed=-1;
        int kind=6;
        try {
            SourceAvailability available=SourceAvailability.inspect(context,entry);
            uid=available.uid;
            if (available.installed) {
                PackageInfo info=context.getPackageManager().getPackageInfo(entry.packageName,0);
                updated=info.lastUpdateTime; installed=info.firstInstallTime;
            }
            if (!current() || delegated || !available.installed || !available.enabled
                    || expectedUid<0 || expectedUpdated<0 || expectedInstalled<0) kind=6;
            else if (uid!=expectedUid) kind=3;
            else if ((signer=SourceAvailability.knownSigner(context,entry)?1:0)!=1) kind=4;
            else if (installed!=expectedInstalled || updated<expectedUpdated) kind=5;
            else if (updated==expectedUpdated) {
                identityLog(2,uid,updated,installed,signer);
                packageRecheck=false; packageCandidateUpdated=-1; packageCandidateAt=0;
                return true;
            } else {
                long now=SystemClock.elapsedRealtime();
                if (packageCandidateUpdated!=updated) {
                    packageCandidateUpdated=updated; packageCandidateAt=now;
                    identityLog(0,uid,updated,installed,signer); request(150L); return false;
                }
                if (now-packageCandidateAt<150L) { request(150L); return false; }
                // Retire every old observation/StrictApp proof before advancing only the version anchor.
                invalidate(4,false); explicitPublic=false;
                identityLog(1,uid,updated,installed,signer);
                expectedUpdated=updated; packageRecheck=false;
                return true;
            }
        } catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { kind=6; }
        packageCandidateUpdated=-1; packageCandidateAt=0;
        identityLog(kind,uid,updated,installed,signer); return false;
    }
    private void identityLog(int kind,int uid,long updated,long installed,int signer) {
        FollowDiagnostics.identity(kind,entry==null?0:entry.uiId,desktopEpoch,observationEpoch,
                expectedUid,uid,expectedUpdated,updated,expectedInstalled,installed,signer);
    }
    private void invalidate(int reason, boolean retire) {
        StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.OBSERVATION_LIFECYCLE);
        if (entry!=null) log(44,reason);
        releaseSubscriptions(); verifiedToken=null; pendingToken=null; descriptor=null; identities.clear();
        observationEpoch++; trackEpoch++; delegated=false; packageCandidateUpdated=-1; packageCandidateAt=0;
        resetInitialCandidate();
        if (retire) { initialAnchorPending=false; entry=null; intentStamp=null; selection=-1; origin=NONE; expectedUid=-1; expectedUpdated=-1; expectedInstalled=-1; packageRecheck=false; explicitPublic=false; }
    }
    private void request(long delay) {
        if (!alive() || delegated || entry==null) return;
        long due=SystemClock.elapsedRealtime()+delay;
        if (scheduledAt!=0 && scheduledAt<=due) return;
        main.removeCallbacks(this); scheduledAt=due==0 ? 1 : due; main.postDelayed(this,delay);
    }
    private void watchDesktop() {
        if(closed) return;
        main.removeCallbacks(this); scheduledAt=SystemClock.elapsedRealtime()+2000L; main.postDelayed(this,2000L);
    }
    @Override public void run() {
        scheduledAt=0;
        if (!alive()) { SourceRuntime.desktopLost(this); close(); return; }
        if (delegated) {
            SourceRuntime.reconcileDelegated(this);
            // A successful return already queued immediate observation; never replace it with this timer.
            if (delegated) watchDesktop();
            return;
        }
        if (!current()) return;
        if (running) { request(150L); return; }
        running=true;
        try {
            if (!permission()) { invalidate(3,false); log(43,3); return; }
            if (!completeInitialAnchor()) return;
            if (!recheckPackage()) return;
            if (sessions==null) sessions=(MediaSessionManager)context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            if (sessions==null) { log(43,15); return; }
            if (!listening) { sessions.addOnActiveSessionsChangedListener(changed,null,main); listening=true; }
            Scan selected=read(false,verifiedToken);
            if (restoredDisplay() && selected.controller!=null && !displayState(selected.controller.getPlaybackState()))
                selected=new Scan(25,null);
            if (selected.reason!=1 || selected.controller==null) {
                pendingToken=null;
                if (subscription!=null || verifiedToken!=null) {
                    log(44,selected.reason==25?9:selected.reason); releaseTarget(); verifiedToken=null; descriptor=null; observationEpoch++;
                }
                log(43,selected.reason); return;
            }
            MediaController actual=selected.controller;
            if (verifiedToken!=null && verifiedToken.equals(actual.getSessionToken())) {
                if (subscription==null) subscribe(actual);
                observe(actual); offer(actual); return;
            }
            if (verifiedToken!=null) {
                log(44,9); releaseTarget(); verifiedToken=null; descriptor=null; observationEpoch++; trackEpoch++;
            }
            Scan next=read(globalRequired(),null);
            if (next.reason!=1 || next.controller==null) { pendingToken=null; log(43,next.reason); return; }
            PlaybackState state=next.controller.getPlaybackState();
            if (restoredDisplay() ? !displayState(state) : state==null || state.getState()!=PlaybackState.STATE_PLAYING) { pendingToken=null; log(43,state==null?19:25); return; }
            long now=SystemClock.elapsedRealtime();
            MediaSession.Token token=next.controller.getSessionToken();
            SourceRuntime.CardLease lease=SourceRuntime.currentCardLease();
            if (!SourceRuntime.cardLeaseCurrent(lease,true)) { pendingToken=null; return; }
            if (pendingToken==null || !pendingToken.equals(token) || pendingLease!=lease
                    || pendingMembership!=memberEpoch || pendingObservation!=observationEpoch || pendingSelection!=selection
                    || !SelectionGuard.accepts(pendingConnection)) {
                pendingLease=lease; pendingMembership=memberEpoch; pendingObservation=observationEpoch; pendingSelection=selection;
                pendingConnection=SelectionGuard.current();
                pendingToken=token; pendingAt=now; log(43,0); request(150L); return;
            }
            if (now-pendingAt<150L) { request(150L); return; }
            Scan finalRead=read(globalRequired(),null);
            PlaybackState finalState=finalRead.controller==null?null:finalRead.controller.getPlaybackState();
            if (finalRead.reason!=1 || finalRead.controller==null || !token.equals(finalRead.controller.getSessionToken())
                    || (restoredDisplay() ? !displayState(finalState) : finalState==null || finalState.getState()!=PlaybackState.STATE_PLAYING)
                    || !current() || pendingLease!=SourceRuntime.currentCardLease() || pendingMembership!=memberEpoch
                    || pendingObservation!=observationEpoch || pendingSelection!=selection || !SelectionGuard.accepts(pendingConnection)) {
                pendingToken=null; log(43,finalRead.reason==1?10:finalRead.reason); return;
            }
            subscribe(finalRead.controller); pendingToken=null; observe(finalRead.controller); offer(finalRead.controller);
        } catch (SecurityException denied) { invalidate(3,false); log(43,3); }
        catch (RuntimeException unavailable) { pendingToken=null; releaseTarget(); log(43,15); }
        finally { running=false; request(2000L); }
    }
    private void subscribe(MediaController actual) {
        releaseTarget(); verifiedToken=actual.getSessionToken(); observationEpoch++;
        Subscription next=new Subscription(actual,observationEpoch); subscription=next;
        try {
            // Registration is not authority: read the same real identity/token again afterwards.
            actual.registerCallback(next.callback,main);
            Scan after=read(globalRequired(),verifiedToken);
            if (after.reason!=1 || after.controller==null || !verifiedToken.equals(after.controller.getSessionToken())
                    || restoredDisplay() && !displayState(after.controller.getPlaybackState())) {
                releaseTarget(); verifiedToken=null; observationEpoch++; throw new IllegalStateException("observation changed during registration");
            }
            log(43,1);
        }
        catch (RuntimeException unavailable) { releaseTarget(); verifiedToken=null; throw unavailable; }
    }
    private void observe(MediaController actual) {
        MediaMetadata metadata=actual.getMetadata(); PlaybackState state=actual.getPlaybackState();
        Descriptor next=metadata==null?null:new Descriptor(metadata);
        if (descriptor==null ? next!=null : !descriptor.same(next)) { descriptor=next; trackEpoch++; }
        if (metadata==null) log(43,18);
        if (state==null) log(43,19);
    }
    private void offer(MediaController actual) {
        SourceRuntime.CardLease lease=SourceRuntime.currentCardLease();
        if (!SourceRuntime.cardLeaseCurrent(lease,true)) return;
        Proof proof=new Proof(this,lease,actual);
        if (!valid(proof,actual)) { log(45,25); return; }
        if (SourceRuntime.acceptObservation(proof)) {
            // Browser callback registration, final proof and follower gates have already committed.
            delegated=true; releaseSubscriptions(); watchDesktop(); log(45,1);
        } else { log(45,25); }
    }
    private boolean proofKey(Proof proof) {
        return proof!=null && proof.issuer==this && current() && proof.desktopEpoch==desktopEpoch
                && proof.selection==selection && proof.entry==entry && proof.origin==origin
                && proof.uid==expectedUid && proof.updated==expectedUpdated && proof.installed==expectedInstalled;
    }
    boolean valid(Proof proof, MediaController actual) {
        SelectionGuard.main();
        if (!proofKey(proof) || !SelectionGuard.accepts(proof.connection) || proof.observation!=observationEpoch || proof.membership!=memberEpoch
                || verifiedToken==null || !verifiedToken.equals(proof.token) || actual==null
                || !actual.getSessionToken().equals(proof.token) || !SourceRuntime.cardLeaseCurrent(proof.card,true)) return false;
        try {
        Scan facts=read(globalRequired(),verifiedToken);
        return facts.reason==1 && facts.controller!=null && facts.controller.getSessionToken().equals(proof.token)
                && proof.scope==(restoredDisplay()?RESTORED_DISPLAY:explicitPublic?EXPLICIT_PUBLIC:GLOBAL_FOLLOW)
                && (proof.scope!=RESTORED_DISPLAY || displayState(facts.controller.getPlaybackState()));
        } catch(RuntimeException unavailable) { return false; }
    }
    boolean seedPermitted(Proof proof) { return valid(proof,proof==null?null:proof.controller); }
    /** The sole accepted reconnect: exact old stamp to the just-created same-selection UI connection. */
    boolean reconnectProof(Proof proof,SelectionGuard.Stamp before,SelectionGuard.Stamp connected) {
        SelectionGuard.main();
        if(!proofKey(proof) || proof.connection!=before || proof.observation!=observationEpoch || proof.membership!=memberEpoch
                || !SelectionGuard.accepts(connected) || connected.selectionEpoch!=before.selectionEpoch
                || !connected.key.equals(before.key) || connected.connectionEpoch!=before.connectionEpoch+1) return false;
        proof.connection=connected;
        return valid(proof,proof.controller);
    }
    private boolean permission() { return context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL")==PackageManager.PERMISSION_GRANTED; }
    private int selectedIdentity() {
        if (expectedUid<0 || expectedUpdated<0 || expectedInstalled<0 || packageRecheck) return 4;
        try {
            PackageInfo info=context.getPackageManager().getPackageInfo(entry.packageName,0);
            if (info.lastUpdateTime!=expectedUpdated || info.firstInstallTime!=expectedInstalled) return 4;
            String rejected=SourceAvailability.identityRejection(context,entry,expectedUid);
            return rejected==null?1:rejected.equals("应用签名与已核对版本不同")?5:4;
        } catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { return 4; }
    }
    private Scan read(boolean global, MediaSession.Token continuation) {
        if (!current()) return new Scan(10,null);
        if (!permission()) return new Scan(3,null);
        int identity=selectedIdentity(); if (identity!=1) return new Scan(identity,null);
        if (sessions==null) sessions=(MediaSessionManager)context.getSystemService(Context.MEDIA_SESSION_SERVICE);
        if (sessions==null) return new Scan(15,null);
        List<MediaController> raw=sessions.getActiveSessions(null);
        if (raw==null || raw.size()>64) return new Scan(15,null);
        ArrayList<MediaController> present=new ArrayList<MediaController>();
        for (MediaController value:raw) {
            if (value==null || value.getSessionToken()==null || value.getPackageName()==null) return new Scan(15,null);
            MediaController duplicate=null;
            for (MediaController prior:present) if (prior.getSessionToken().equals(value.getSessionToken())) { duplicate=prior; break; }
            if (duplicate!=null) { if (!duplicate.getPackageName().equals(value.getPackageName())) return new Scan(4,null); continue; }
            present.add(value);
        }
        for (int i=identities.size()-1;i>=0;i--) {
            Identity old=identities.get(i); boolean found=false;
            for (MediaController value:present) if (old.token.equals(value.getSessionToken())) { found=true; break; }
            if (!found) identities.remove(i);
        }
        MediaController selected=null, playingController=null;
        int tokens=0,playing=0,unknown=0;
        PlaybackState selectedPlayback=null;
        for (MediaController value:present) {
            Identity anchor=null;
            for (Identity known:identities) if (known.token.equals(value.getSessionToken())) { anchor=known; break; }
            if (anchor==null) {
                anchor=new Identity(value);
                // Do not make a transient first PM read failure permanent for this live token.
                if (!anchor.captureComplete()) {
                    if (global || entry.packageName.equals(value.getPackageName())) return new Scan(15,null);
                    continue; // A selected-only read never required an unrelated package identity.
                }
                identities.add(anchor);
            }
            if (!anchor.packageName.equals(value.getPackageName())) return new Scan(4,null);
            if (entry.packageName.equals(value.getPackageName())) {
                if (!anchor.valid()) return new Scan(4,null);
                tokens++; selected=value;
            }
            if (global) {
                if (!anchor.valid()) return new Scan(4,null);
                PlaybackState playback=value.getPlaybackState();
                if (entry.packageName.equals(value.getPackageName())) selectedPlayback=playback;
                if (playback==null) unknown++;
                else if (playback.getState()==PlaybackState.STATE_PLAYING) { playing++; playingController=value; }
            }
        }
        if (global && unknown>0) FollowDiagnostics.arbitration(3,present.size(),playing,unknown,
                tokens==1 && selectedPlayback!=null && playing==1 && selected.getSessionToken().equals(playingController.getSessionToken()) ? 2
                : tokens==1 && selectedPlayback!=null && playing==0 && continuation!=null && continuation.equals(selected.getSessionToken()) ? 3 : 0);
        if (tokens==0) return new Scan(25,null);
        if (tokens!=1) return new Scan(24,null);
        if (global && (playing>1 || playing==1 && !selected.getSessionToken().equals(playingController.getSessionToken()))) return new Scan(24,null);
        if (global && selectedPlayback==null) return new Scan(19,null);
        if (global && playing==0 && (continuation==null || !continuation.equals(selected.getSessionToken()))) return new Scan(25,null);
        if (!current() || selectedIdentity()!=1) return new Scan(4,null);
        return new Scan(1,selected);
    }
    private final class Identity {
        final MediaSession.Token token; final String packageName; final int uid; final long updated, installed;
        boolean replaced;
        Identity(MediaController actual) {
            token=actual.getSessionToken(); packageName=actual.getPackageName();
            int captured=-1; long version=-1, first=-1;
            try { captured=context.getPackageManager().getApplicationInfo(packageName,0).uid;
                PackageInfo info=context.getPackageManager().getPackageInfo(packageName,0);
                version=info.lastUpdateTime; first=info.firstInstallTime;
            } catch (PackageManager.NameNotFoundException | RuntimeException ignored) { }
            uid=captured; updated=version; installed=first;
        }
        boolean captureComplete() { return uid>=0 && updated>=0 && installed>=0; }
        boolean valid() {
            if (replaced || uid<0 || updated<0 || installed<0) return false;
            try { ApplicationInfo app=context.getPackageManager().getApplicationInfo(packageName,0);
                PackageInfo info=context.getPackageManager().getPackageInfo(packageName,0);
                return app.enabled && app.uid==uid && info.lastUpdateTime==updated && info.firstInstallTime==installed;
            } catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { return false; }
        }
    }
    private static final class Scan {
        final int reason; final MediaController controller;
        Scan(int value, MediaController actual) { reason=value; controller=actual; }
    }
    private final class Subscription {
        final MediaController controller; final MediaSession.Token token; final long generation;
        boolean destroyed;
        Subscription(MediaController value,long epoch) { controller=value; token=value.getSessionToken(); generation=epoch; }
        boolean valid() { return !destroyed && current() && !delegated && subscription==this && observationEpoch==generation; }
        final MediaController.Callback callback=new MediaController.Callback() {
            @Override public void onMetadataChanged(MediaMetadata ignored) { if (valid()) request(150L); }
            @Override public void onPlaybackStateChanged(PlaybackState ignored) { if (valid()) request(150L); }
            @Override public void onSessionDestroyed() {
                if (!valid()) return;
                destroyed=true; log(44,9); tokenDestroyed(token);
                observationEpoch++; trackEpoch++; request(0L);
            }
        };
    }
    /** At most four 512-char strings plus duration. No bitmap, Bundle or lyric document survives detach. */
    private static final class Descriptor {
        final String id,title,artist,album; final long duration;
        Descriptor(MediaMetadata data) {
            id=text(data,MediaMetadata.METADATA_KEY_MEDIA_ID); title=text(data,MediaMetadata.METADATA_KEY_TITLE);
            artist=text(data,MediaMetadata.METADATA_KEY_ARTIST); album=text(data,MediaMetadata.METADATA_KEY_ALBUM);
            duration=data.getLong(MediaMetadata.METADATA_KEY_DURATION);
        }
        static String text(MediaMetadata data,String key) { String value=data.getString(key); return value==null?"":value.substring(0,Math.min(512,value.length())); }
        boolean same(Descriptor other) { return other!=null && duration==other.duration && id.equals(other.id) && title.equals(other.title) && artist.equals(other.artist) && album.equals(other.album); }
    }
    private void releaseTarget() {
        Subscription old=subscription; subscription=null;
        if (old!=null) try { old.controller.unregisterCallback(old.callback); } catch (RuntimeException ignored) { }
    }
    private void releaseSubscriptions() {
        main.removeCallbacks(this); scheduledAt=0; releaseTarget();
        if (listening && sessions!=null) try { sessions.removeOnActiveSessionsChangedListener(changed); } catch (RuntimeException ignored) { }
        listening=false; sessions=null;
    }
    void close() {
        SelectionGuard.main(); if (closed) return;
        invalidate(16,true); closed=true; releaseSubscriptions(); members.clear(); desktop.clear(); log(42,9);
    }
    void delegateDiagnostic(int result,int metadataChanged,int playbackChanged,int confirmation) {
        FollowDiagnostics.delegate(result,desktopEpoch,SourceRuntime.cardEpoch(),observationEpoch,origin,
                metadataChanged,playbackChanged,confirmation);
    }
    void rejectedDestroy() { log(42,10); }
    private void log(int stage,int reason) {
        SelectionGuard.Stamp now=SelectionGuard.current();
        SelectionGuard.Stamp captured=intentStamp!=null && (now.selectionEpoch!=selection || entry==null || !now.key.equals(entry.key))?intentStamp:now;
        OfflineMusicDiagnostics.continuity(stage,reason,OfflineMusicDiagnostics.capture(captured),
                desktopEpoch,SourceRuntime.cardEpoch(),observationEpoch,trackEpoch,origin);
    }
}
