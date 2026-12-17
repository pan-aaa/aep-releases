package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.util.ArrayList;
import java.util.List;

/** Reads public session facts only. No player command, Browser connect, discovery, or package mapping. */
final class PlaybackSourceFollower implements Runnable {
    private static final int LIMIT = 64;
    private final Context context;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ArrayList<Watch> watches = new ArrayList<Watch>();
    private MediaSessionManager sessions;
    private boolean closed, listening, running, oemConflict;
    private long scheduledAt, pendingAt, pendingAuthority=-1;
    private MediaSession.Token pendingToken, suppressed, boundToken;
    private SelectionGuard.Stamp pendingStamp;
    private Sample last;
    private MediaSession.Token recoveryToken;
    private SelectionGuard.Stamp recoveryStamp;
    private long recoveryAt;
    private boolean recoveryVisited;
    private SelectedObservationOwner.Proof continuationSeed;
    private MediaSession.Token beforeContinuationBound;
    private final ArrayList<Watch> continuationAdded = new ArrayList<Watch>();
    /** Reconcile public facts without recovery/selection. A proved same-token pause may continue. */
    boolean seedContinued(SelectedObservationOwner.Proof proof) {
        SelectionGuard.main();
        if(!active() || proof==null || !proof.issuer.seedPermitted(proof)
                || suppressed!=null && suppressed.equals(proof.token)) return false;
        if(continuationSeed!=null) clearContinued(continuationSeed);
        ArrayList<Watch> before=new ArrayList<Watch>(watches);
        MediaSession.Token oldBound=boundToken;
        continuationSeed=proof; beforeContinuationBound=oldBound;
        boolean accepted=false;
        try {
            read(true,false); // dedicated pure reconciliation: never recoverSelected/followPublic/followSelection
            Watch selected=watch(proof.token);
            if(selected==null || !selected.identity() || !selected.packageName.equals(proof.entry.packageName)
                    || selected.uid!=proof.uid || selected.updated!=proof.updated || selected.installed!=proof.installed || !proof.issuer.seedPermitted(proof)) return false;
            boundToken=proof.token;
            if(!permits(proof.controller) || !proof.issuer.seedPermitted(proof)) return false;
            accepted=true; return true;
        } finally {
            for(Watch value:watches) if(!before.contains(value)) continuationAdded.add(value);
            if(!accepted) clearContinued(proof);
        }
    }
    void commitContinued(SelectedObservationOwner.Proof proof) {
        if(continuationSeed==proof) { continuationSeed=null; beforeContinuationBound=null; continuationAdded.clear(); }
    }
    void clearContinued(SelectedObservationOwner.Proof proof) {
        if(continuationSeed!=proof) return;
        if(boundToken!=null && boundToken.equals(proof.token)) boundToken=beforeContinuationBound;
        for(Watch value:continuationAdded) if(watches.remove(value)) value.release();
        continuationAdded.clear(); continuationSeed=null; beforeContinuationBound=null;
    }
    private final MediaSessionManager.OnActiveSessionsChangedListener changed =
            new MediaSessionManager.OnActiveSessionsChangedListener() {
        @Override public void onActiveSessionsChanged(List<MediaController> ignored) { request(150L); }
    };
    PlaybackSourceFollower(Context application) { context = application.getApplicationContext(); }
    private boolean active() { return !closed && SourceRuntime.followerActive(this); }
    void start() { SelectionGuard.main(); request(0L); }
    private void request(long delay) {
        if (!active()) return;
        long due = SystemClock.elapsedRealtime() + delay;
        if (scheduledAt != 0 && scheduledAt <= due) return;
        main.removeCallbacks(this); scheduledAt = due == 0 ? 1 : due; main.postDelayed(this, delay);
    }
    void restoredDisplayCommitted() {
        SelectionGuard.main();
        pendingToken=null; pendingStamp=null; pendingAuthority=-1; clearRecovery(); request(150L);
    }
    @Override public void run() {
        scheduledAt = 0;
        if (!active()) { close(); return; }
        if (running) { request(150L); return; }
        running = true; recoveryVisited = false;
        try {
            long authority=SourceRuntime.routeAuthorityEpoch();
            SelectionGuard.Stamp scanSelection=SelectionGuard.current();
            Sample facts = read(true);
            // read() can reconcile/reenter runtime. Never promote facts captured before a new route.
            if(authority!=SourceRuntime.routeAuthorityEpoch() || !SelectionGuard.accepts(scanSelection)) {
                pendingToken=null; pendingStamp=null; request(150L); return;
            }
            last = facts;
            if (facts.playing == 0 && facts.reason == FollowDiagnostics.NO_PLAYING) { suppressed = null; oemConflict = false; }
            if (facts.reason != FollowDiagnostics.OK) { reject(facts); return; }
            if (suppressed != null && suppressed.equals(facts.only.token)) {
                pendingToken = null; log(FollowDiagnostics.MANUAL, facts.entry.uiId, facts); return;
            }
            SelectionGuard.Stamp stamp = SelectionGuard.current();
            long now = SystemClock.elapsedRealtime();
            if (pendingToken == null || !pendingToken.equals(facts.only.token) || pendingStamp != stamp || pendingAuthority!=authority) {
                pendingToken = facts.only.token; pendingStamp = stamp; pendingAt = now; pendingAuthority=authority;
                log(FollowDiagnostics.CONFIRMING, facts.entry.uiId, facts); request(150L); return;
            }
            if (now - pendingAt < 150L) { request(150L); return; }
            if (SourceRuntime.followPublic(this, facts.entry, facts.only.controller,authority,scanSelection)) {
                // Another confirmed binding retires the old manual veto. Merely observing A cannot do this.
                if (suppressed != null && !suppressed.equals(facts.only.token)) {
                    suppressed = null; repair(36, 1, SelectionGuard.current());
                }
                boundToken = facts.only.token;
                pendingStamp = SelectionGuard.current(); log(FollowDiagnostics.PUBLIC_BOUND, facts.entry.uiId, facts);
            }
        } catch (RuntimeException unavailable) {
            reject(new Sample(FollowDiagnostics.UNREADABLE, 0, 0, 0, null, null));
        } finally { if (!recoveryVisited) clearRecovery(); SourceRuntime.observeOemWait(this); running = false; request(2000L); }
    }
    private void reject(Sample facts) {
        pendingToken = null; pendingStamp = null;
        if (facts.reason != FollowDiagnostics.NO_PLAYING || facts.only == null) SourceRuntime.followUnavailable(this);
        log(facts.reason, facts.entry == null ? 0 : facts.entry.uiId, facts);
    }
    /** Also used synchronously before metadata publication and explicit control of an automatic binding. */
    boolean permits(MediaController actual) {
        SelectionGuard.main();
        if (!active() || actual == null) return false;
        Sample facts = read(false);
        boolean allowed = (facts.reason == FollowDiagnostics.OK || facts.reason == FollowDiagnostics.NO_PLAYING)
                && facts.only != null && facts.only.token.equals(actual.getSessionToken())
                && facts.only.packageName.equals(actual.getPackageName());
        if (!allowed) log(facts.reason, facts.entry == null ? 0 : facts.entry.uiId, facts);
        return allowed;
    }
    void manualSelection() {
        SelectionGuard.main(); pendingToken = null; pendingStamp = null; oemConflict = false; boundToken = null;
        clearRecovery(); suppressed = last != null && last.only != null ? last.only.token : null;
    }
    void packagesChanged(String pkg) {
        SelectionGuard.main();
        clearRecovery();
        for (Watch value : watches) if (value.packageName.equals(pkg)) value.replaced = true;
        pendingToken = null; SourceRuntime.followUnavailable(this); request(0L);
    }
    /** An actual OEM notification is an independent authority, not a third-party session capability. */
    boolean acceptsOem(int id, boolean externalSelected) { return acceptsOem(id,externalSelected,null); }
    boolean acceptsOem(int id, boolean externalSelected,SourceRuntime.OemNotice trace) {
        SelectionGuard.main(); if (!active()) { SourceRuntime.routeOemDecision(trace,id,0,-1,-1,externalSelected); return false; }
        int reason = FollowDiagnostics.OK, playing = 0, count = 0;
        try {
            if (context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL") != PackageManager.PERMISSION_GRANTED)
                reason = FollowDiagnostics.PERMISSION;
            else {
                MediaSessionManager manager = (MediaSessionManager) context.getSystemService(Context.MEDIA_SESSION_SERVICE);
                List<MediaController> values = manager == null ? null : manager.getActiveSessions(null);
                if (values == null) reason = FollowDiagnostics.UNREADABLE;
                else if ((count = values.size()) > LIMIT) reason = FollowDiagnostics.LIMIT;
                else for (MediaController value : values) {
                    // Continue after a missing state so a later definite PLAYING conflict is never hidden.
                    try {
                        PlaybackState state = value == null ? null : value.getPlaybackState();
                        if (state == null) reason = FollowDiagnostics.STATE_MISSING;
                        else if (state.getState() == PlaybackState.STATE_PLAYING) playing++;
                    } catch (RuntimeException unreadable) { reason = FollowDiagnostics.UNREADABLE; }
                }
            }
        } catch (SecurityException denied) { reason = FollowDiagnostics.PERMISSION; }
        catch (RuntimeException unreadable) { reason = FollowDiagnostics.UNREADABLE; }
        Sample facts = new Sample(reason, count, playing, 0, null, SourceCatalog.byUi(id), 2);
        if (playing > 0 || (oemConflict && reason != FollowDiagnostics.OK)) {
            // This notice has no OEM authority; independent public evidence remains intact.
            oemConflict = true;
            SourceRuntime.routeOemDecision(trace,id,32+reason,count,playing,externalSelected);
            log(FollowDiagnostics.OEM_CONFLICT, id, facts); return false;
        }
        if (externalSelected && reason != FollowDiagnostics.OK) {
            pendingToken = null;
            if (reason != FollowDiagnostics.STATE_MISSING) SourceRuntime.followUnavailable(this);
            SourceRuntime.routeOemDecision(trace,id,64+reason,count,playing,externalSelected); log(reason, id, facts); return false;
        }
        // OEM -> OEM remains usable without MEDIA_CONTENT_CONTROL or unrelated session state.
        // No known PLAYING contradiction may be ignored; existing conflicts need a complete all-paused observation.
        if (reason != FollowDiagnostics.OK) log(FollowDiagnostics.OEM_DIRECT, id, facts);
        oemConflict = false; pendingToken = null; boundToken = null; SourceRuntime.routeOemDecision(trace,id,96+reason,count,playing,externalSelected); return true;
    }
    private Watch watch(MediaSession.Token token) {
        for (Watch value : watches) if (value.token.equals(token)) return value;
        return null;
    }
    private Sample read(boolean reconcile) { return read(reconcile,true); }
    private Sample read(boolean reconcile,boolean allowRecovery) {
        if (context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL") != PackageManager.PERMISSION_GRANTED) {
            if (reconcile) unlisten();
            return new Sample(FollowDiagnostics.PERMISSION, 0, 0, 0, null, null);
        }
        try {
            if (sessions == null) sessions = (MediaSessionManager) context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            if (sessions == null) return new Sample(FollowDiagnostics.UNREADABLE, 0, 0, 0, null, null);
            if (reconcile && !listening) {
                sessions.addOnActiveSessionsChangedListener(changed, null, main); listening = true;
            }
            List<MediaController> raw = sessions.getActiveSessions(null);
            if (raw == null) return new Sample(FollowDiagnostics.UNREADABLE, 0, 0, 0, null, null);
            if (raw.size() > LIMIT) { if (reconcile) clearWatches(); return new Sample(FollowDiagnostics.LIMIT, raw.size(), 0, 0, null, null); }
            // Retire absent tokens before registering replacements, keeping the live callback bound at 64.
            if (reconcile) for (int i = watches.size() - 1; i >= 0; i--) {
                Watch old = watches.get(i); boolean found = false;
                for (MediaController actual : raw) if (actual != null && old.token.equals(actual.getSessionToken())) { found = true; break; }
                if (!found) { watches.remove(i); old.release(); }
            }
            ArrayList<Watch> present = new ArrayList<Watch>();
            for (MediaController actual : raw) {
                if (actual == null || actual.getSessionToken() == null || actual.getPackageName() == null)
                    return new Sample(FollowDiagnostics.UNREADABLE, raw.size(), 0, 0, null, null);
                Watch value = watch(actual.getSessionToken());
                if (value == null) {
                    if (!reconcile) return new Sample(FollowDiagnostics.CHANGED, raw.size(), 0, 0, null, null);
                    value = new Watch(actual);
                    // An incomplete first capture is not an identity anchor. Retry on a later real scan.
                    if (!value.captureComplete()) return new Sample(FollowDiagnostics.UNREADABLE, raw.size(), 0, 0, null, null);
                    watches.add(value); value.controller.registerCallback(value.callback, main);
                }
                if (!value.packageName.equals(actual.getPackageName())) return new Sample(FollowDiagnostics.IDENTITY, raw.size(), 0, 0, value, null);
                if (!present.contains(value)) present.add(value);
            }
            if (reconcile) {
                for (int i = watches.size() - 1; i >= 0; i--) if (!present.contains(watches.get(i))) {
                    Watch old = watches.remove(i); old.release();
                }
            }
            if (reconcile && allowRecovery) recoverSelected(present);
            int playing = 0, stateIndex = 0, unknown = 0, missingIndex = -1;
            Watch only = null, firstMissing = null, knownBound = null;
            for (Watch value : present) {
                if (!value.identity()) return new Sample(FollowDiagnostics.IDENTITY, present.size(), playing, 0, value, null);
                PlaybackState state = value.controller.getPlaybackState();
                if (state == null) {
                    unknown++;
                    if (firstMissing == null) { firstMissing = value; missingIndex = stateIndex; }
                } else {
                    if (value.token.equals(boundToken)) knownBound = value;
                    if (state.getState() == PlaybackState.STATE_PLAYING) { playing++; only = value; }
                }
                stateIndex++;
            }
            if (unknown > 0) FollowDiagnostics.arbitration(reconcile ? 1 : 2, present.size(), playing, unknown,
                    playing == 1 ? only.token.equals(boundToken) ? 2 : 1 : playing == 0 && knownBound != null ? 3 : 0);
            if (playing > 1) return new Sample(FollowDiagnostics.MULTI_PLAYING, present.size(), playing, 0, null, null);
            if (playing == 0) {
                only = knownBound;
                if (only == null && firstMissing != null)
                    return new Sample(FollowDiagnostics.STATE_MISSING, present.size(), 0, 0, firstMissing, null,
                            reconcile ? 1 : 2, missingIndex);
                if (only == null) return new Sample(FollowDiagnostics.NO_PLAYING, present.size(), 0, 0, null, null);
            }
            int tokens = 0; for (Watch value : present) if (only.packageName.equals(value.packageName)) tokens++;
            SourceCatalog.Entry entry = SourceCatalog.byPackage(only.packageName);
            if (tokens != 1) return new Sample(FollowDiagnostics.MULTI_TOKEN, present.size(), playing, tokens, only, entry);
            int catalog=entry==null?0:1, external=-1, joined=-1;
            if(entry!=null) {
                external=entry.external()?1:0;
                if(external==1) joined=SourceRuntime.followJoined(entry)?1:0;
            }
            if (catalog==0 || external==0 || joined==0)
                return new Sample(FollowDiagnostics.NOT_JOINED,present.size(),playing,tokens,only,entry,0,-1,catalog,external,joined);
            if (SourceAvailability.identityRejection(context, entry, only.uid) != null)
                return new Sample(FollowDiagnostics.IDENTITY, present.size(), playing, tokens, only, entry);
            return new Sample(playing == 0 ? FollowDiagnostics.NO_PLAYING : FollowDiagnostics.OK, present.size(), playing, tokens, only, entry);
        } catch (SecurityException denied) {
            if (reconcile) { clearRecovery(); unlisten(); }
            return new Sample(FollowDiagnostics.PERMISSION, 0, 0, 0, null, null);
        } catch (RuntimeException unavailable) {
            if (reconcile) { clearRecovery(); clearWatches(); }
            return new Sample(FollowDiagnostics.UNREADABLE, 0, 0, 0, null, null);
        }
    }
    private static void repair(int stage, int reason, SelectionGuard.Stamp stamp) {
        com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.repair(stage, reason,
                com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.capture(stamp));
    }
    private void clearRecovery() { recoveryToken = null; recoveryStamp = null; recoveryAt = 0L; }
    /** Extends only the original explicit selection; never arbitrates another source. */
    private void recoverSelected(List<Watch> present) {
        recoveryVisited = true;
        SelectionGuard.Stamp selected = SourceRuntime.selectedRecoveryStamp(this);
        SourceCatalog.Entry entry = selected == null ? null : SourceCatalog.byUi(selected.uiId);
        if (entry == null) { clearRecovery(); return; }
        Watch only = null;
        for (Watch value : present) if (entry.packageName.equals(value.packageName)) {
            if (only != null) { repair(37, 24, selected); clearRecovery(); return; }
            only = value;
        }
        if (only == null || !only.identity()) { repair(37, only == null ? 25 : 4, selected); clearRecovery(); return; }
        PlaybackState playback = only.controller.getPlaybackState();
        if (playback == null || playback.getState() != PlaybackState.STATE_PLAYING) { repair(37, playback == null ? 19 : 7, selected); clearRecovery(); return; }
        long now = SystemClock.elapsedRealtime();
        if (recoveryStamp != selected || recoveryToken == null || !recoveryToken.equals(only.token)) {
            recoveryStamp = selected; recoveryToken = only.token; recoveryAt = now;
            repair(37, 0, selected);
            request(150L); return;
        }
        if (now - recoveryAt < 150L) { request(150L); return; }
        SourceRuntime.recoverSelected(this, selected, only.controller);
        clearRecovery();
    }
    private final class Watch {
        final MediaController controller; final MediaSession.Token token;
        final String packageName; final int uid; final long updated, installed;
        boolean destroyed, replaced;
        final MediaController.Callback callback = new MediaController.Callback() {
            @Override public void onPlaybackStateChanged(PlaybackState ignored) {
                if (active() && watch(token) == Watch.this) request(150L);
            }
            @Override public void onSessionDestroyed() {
                if (!active() || watch(token) != Watch.this) return;
                destroyed = true; clearRecovery();
                if (token.equals(boundToken)) SourceRuntime.followUnavailable(PlaybackSourceFollower.this);
                request(0L);
            }
        };
        Watch(MediaController actual) {
            controller = actual; token = actual.getSessionToken(); packageName = actual.getPackageName();
            int identityUid = -1; long identityUpdated = -1, identityInstalled = -1;
            try {
                ApplicationInfo app = context.getPackageManager().getApplicationInfo(packageName, 0);
                PackageInfo pkg = context.getPackageManager().getPackageInfo(packageName, 0);
                identityUid = app.uid; identityUpdated = pkg.lastUpdateTime; identityInstalled = pkg.firstInstallTime;
            } catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { }
            uid = identityUid; updated = identityUpdated; installed = identityInstalled;
        }
        boolean captureComplete() { return uid >= 0 && updated >= 0 && installed >= 0; }
        boolean identity() {
            if (destroyed || replaced || uid < 0 || updated < 0 || installed < 0) return false;
            try {
                ApplicationInfo app = context.getPackageManager().getApplicationInfo(packageName, 0);
                PackageInfo pkg = context.getPackageManager().getPackageInfo(packageName, 0);
                return app.uid == uid && app.enabled && pkg.lastUpdateTime == updated && pkg.firstInstallTime == installed;
            } catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { return false; }
        }
        void release() { try { controller.unregisterCallback(callback); } catch (RuntimeException ignored) { } }
    }
    private static final class Sample {
        final int reason, count, playing, tokens; final Watch only; final SourceCatalog.Entry entry;
        // Diagnostic construction facts only; never read by a selection or playback predicate.
        final int candidateOrigin;
        final long candidateWallMs, candidateMonoMs;
        final SelectionGuard.Stamp candidateStamp;
        final long routeSequence, routeAt;
        final SelectionGuard.Stamp routeStamp;
        final int routeUid, routeCatalog, routeExternal, routeJoined;
        final int nullSource, nullIndex, nullOrigin, nullUid;
        final long nullMonoMs, nullUpdated;
        final SelectionGuard.Stamp nullSelection;
        Sample(int why, int size, int active, int packageTokens, Watch selected, SourceCatalog.Entry row) {
            this(why, size, active, packageTokens, selected, row, 0, -1);
        }
        Sample(int why, int size, int active, int packageTokens, Watch selected, SourceCatalog.Entry row,
               int origin, int index) {
            this(why,size,active,packageTokens,selected,row,origin,index,-1,-1,-1);
        }
        Sample(int why, int size, int active, int packageTokens, Watch selected, SourceCatalog.Entry row,
               int diagnosticOrigin) {
            this(why,size,active,packageTokens,selected,row,0,-1,-1,-1,-1,diagnosticOrigin,null);
        }
        Sample(int why,int size,int active,int packageTokens,Watch selected,SourceCatalog.Entry row,
               int origin,int index,int catalog,int external,int joined) {
            this(why,size,active,packageTokens,selected,row,origin,index,catalog,external,joined,1,null);
        }
        private Sample(int why,int size,int active,int packageTokens,Watch selected,SourceCatalog.Entry row,
               int origin,int index,int catalog,int external,int joined,int diagnosticOrigin,Sample captured) {
            int observedOrigin=diagnosticOrigin;long capturedWall=-1L,capturedMono=-1L;SelectionGuard.Stamp capturedStamp=null;
            if(captured!=null) {
                observedOrigin=captured.candidateOrigin;capturedWall=captured.candidateWallMs;
                capturedMono=captured.candidateMonoMs;capturedStamp=captured.candidateStamp;
            } else try {
                capturedWall=System.currentTimeMillis();capturedMono=SystemClock.elapsedRealtime();capturedStamp=SelectionGuard.current();
            } catch(Throwable unknown) { capturedWall=-1L;capturedMono=-1L;capturedStamp=null; }
            candidateOrigin=observedOrigin;candidateWallMs=capturedWall;candidateMonoMs=capturedMono;candidateStamp=capturedStamp;
            reason = why; count = size; playing = active; tokens = packageTokens; only = selected; entry = row;
            routeSequence=why==FollowDiagnostics.NOT_JOINED?FollowDiagnostics.nextRouteSequence():0;
            routeAt=why==FollowDiagnostics.NOT_JOINED?SystemClock.elapsedRealtime():-1;
            routeStamp=why==FollowDiagnostics.NOT_JOINED?SelectionGuard.current():null;
            routeUid=selected==null?-1:selected.uid; routeCatalog=catalog; routeExternal=external; routeJoined=joined;
            int capturedOrigin = origin, source = 0, uid = -1;
            long mono = 0L, updated = -1L; SelectionGuard.Stamp selectedAtNull = null;
            if (origin != 0) try {
                mono = SystemClock.elapsedRealtime(); selectedAtNull = SelectionGuard.current();
                uid = selected.uid; updated = selected.updated;
                SourceCatalog.Entry known = SourceCatalog.byPackage(selected.packageName);
                if (known != null && known.external()) source = known.uiId;
            } catch (Throwable ignored) { capturedOrigin = 0; }
            nullOrigin = capturedOrigin; nullSource = source; nullIndex = index;
            nullUid = uid; nullUpdated = updated; nullMonoMs = mono; nullSelection = selectedAtNull;
        }
        Sample withReason(int why) { return new Sample(why,count,playing,tokens,only,entry,0,-1,-1,-1,-1,candidateOrigin,this); }
    }
    private void log(int reason, int id, Sample facts) {
        try { if(facts!=null) OemPackageDiagnostics.candidate(
                facts.candidateOrigin,facts.reason,facts.count,facts.playing,facts.tokens,facts.only==null?null:facts.only.packageName,
                facts.only==null?-1:facts.only.uid,facts.only==null?-1L:facts.only.updated,facts.only==null?-1L:facts.only.installed,
                facts.candidateWallMs,facts.candidateMonoMs,facts.candidateStamp);
        } catch(Throwable ignored) { }
        if(reason==FollowDiagnostics.NOT_JOINED && facts!=null && facts.routeSequence!=0)
            SourceRuntime.routeTrace(3,facts.routeSequence,0,FollowDiagnostics.ROUTE_NOT_JOINED,0,
                    facts.entry==null?0:facts.entry.uiId,facts.routeStamp,-1,facts.routeAt,
                    facts.routeUid,facts.routeCatalog,facts.routeExternal,facts.routeJoined,
                    facts.count,facts.playing,-1,-1,-1,-1,-1);
        if (reason == FollowDiagnostics.STATE_MISSING && facts != null && facts.nullOrigin != 0) {
            FollowDiagnostics.missing(facts.count, facts.playing, facts.nullOrigin, facts.nullSource,
                    facts.nullIndex, facts.nullUid, facts.nullUpdated, facts.nullSelection, facts.nullMonoMs);
        } else FollowDiagnostics.record(reason, id, facts == null ? 0 : facts.count, facts == null ? 0 : facts.playing, facts == null ? 0 : facts.tokens);
    }
    private void clearWatches() { for (Watch value : watches) value.release(); watches.clear(); }
    private void unlisten() {
        if (listening && sessions != null) { try { sessions.removeOnActiveSessionsChangedListener(changed); } catch (RuntimeException ignored) { } }
        listening = false; clearWatches();
    }
    synchronized void close() {
        SelectionGuard.main(); if (closed) return; closed = true;
        main.removeCallbacks(this); clearRecovery();
        unlisten(); continuationSeed=null; beforeContinuationBound=null; continuationAdded.clear(); sessions = null; pendingToken = null; suppressed = null; boundToken = null; pendingStamp = null; last = null;
        log(FollowDiagnostics.DETACHED, 0, null);
    }
}
