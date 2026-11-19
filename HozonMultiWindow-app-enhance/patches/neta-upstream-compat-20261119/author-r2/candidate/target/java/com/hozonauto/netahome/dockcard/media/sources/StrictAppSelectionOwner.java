package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.MediaSessionManager;
import android.os.Binder;
import android.os.Process;
import com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics;
import com.hozonauto.netahome.dockcard.media.QqSelectionGuard;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

/** Isolated app-route authority candidate. No provider, binding, observer or player operation. */
final class StrictAppSelectionOwner implements QqSelectionGuard.Owner {
    static final StrictAppSelectionOwner INSTANCE = new StrictAppSelectionOwner();
    // Diagnostic-only fixed causes; no platform values, exception messages or arbitrary text.
    static final int ATTACH=0, NOTIFYING=1, EXHAUSTED=2, REENTERED=3, RUNTIME_ROUTE=4,
            RUNTIME_MEMBERSHIP=5, TICKET=6, ENTRY=7, EPOCH=8, HOLDER=9, LEASE=10,
            PROCESS_USER=11, HOST_IDENTITY=12, CONTROLLER_PACKAGE=13, APP_IDENTITY=14,
            APP_VERSION=15, PERMISSION=16, TOKEN_MISSING=17, GETTER_TYPE=18, GETTER_RESULT=19,
            TOKEN_USER=20, SYSTEM_UNAVAILABLE=21, SYSTEM_BOUND=22, SYSTEM_ROW=23,
            SYSTEM_PACKAGE=24, SYSTEM_MISSING=25, FINAL_TICKET=26, FINAL_STAMP=27,
            FINAL_LEASE=28, REFLECTION=29, PACKAGE_MISSING=30, READ_FAILED=31, LINKAGE=32,
            ISSUED=33, REVOKED=34, REPLACED=35, ROUTE_CLOSED=36, PACKAGE_RETIRED=37,
            PACKAGE_UNRELATED=38, MEMBER_REMOVED=39, MEMBER_PROOF=40, MEMBER_PRESERVED=41,
            SELECTION=42, RECONNECT=43, CONTEXT=45, EXTERNAL=46, STAMP=47,
            HOST_MISSING=48, SUBSCRIBER_FAILED=49, BEGIN_ROUTE=50, RUNTIME_LIFECYCLE=51,
            OBSERVATION_LIFECYCLE=52, DIRECTORY=53;

    static final class Record {
        final WeakReference<Object> holder;
        final SourceRuntime.CardLease card;
        final BrowserSession route;
        final SelectionGuard.Stamp stamp;
        final MediaSession.Token token;
        final String sourceKey;
        final int processUid, sessionUid, userId;
        final long revision;
        final QqSelectionGuard.Selection qq;
        private Record(Object owner, SourceRuntime.CardLease lease, BrowserSession browser,
                       SelectionGuard.Stamp selected, MediaSession.Token actual,
                       int process, int session, long issued) {
            holder=new WeakReference<Object>(owner); card=lease; route=browser; stamp=selected;
            token=actual; sourceKey=selected.key; processUid=process; sessionUid=session;
            userId=process/100000; revision=issued;
            qq=("app:com.tencent.qqmusiccar".equals(sourceKey))
                    ? new QqSelectionGuard.Selection(owner,sourceKey,userId,
                            selected.selectionEpoch,selected.connectionEpoch,actual) : null;
        }
    }

    private static final class Registration {
        final QqSelectionGuard.InvalidationListener listener;
        boolean active=true;
        Registration(QqSelectionGuard.InvalidationListener value) { listener=value; }
    }
    private final ArrayList<Registration> subscribers=new ArrayList<Registration>();
    private Record record;
    private BrowserSession pending;
    private SelectionGuard.Stamp pendingStamp;
    private SourceRuntime.CardLease pendingCard;
    private long revision;
    private int notifying;
    private boolean exhausted;
    private StrictAppSelectionOwner() { }

    /** Pure read of the committed local record; never queries, registers or reconnects. */
    @Override public QqSelectionGuard.Selection current() {
        localMain();
        Record value=record;
        return value==null || value.holder.get()==null ? null : value.qq;
    }

    @Override public void register(QqSelectionGuard.InvalidationListener listener) {
        localMain();
        if(listener==null) throw new IllegalArgumentException("Listener required");
        for(Registration item:subscribers) if(item.active && item.listener==listener) return;
        Registration item=new Registration(listener);
        subscribers.add(item);
        if(current()==null || notifying!=0) notifyOne(item);
    }
    @Override public void unregister(QqSelectionGuard.InvalidationListener listener) {
        localMain();
        for(int i=subscribers.size()-1;i>=0;i--) {
            Registration item=subscribers.get(i);
            if(item.listener==listener) { item.active=false; subscribers.remove(i); }
        }
    }

    /** Diagnostic failures never change the authority decision or escape into media code. */
    private static void log(int stage,int cause,long ticket,SelectionGuard.Stamp stamp,
                            SourceRuntime.CardLease card) {
        try {
            int route=stamp==null || stamp.uiId==0?0:"app:com.tencent.qqmusiccar".equals(stamp.key)?1:stamp.external()?2:3;
            OfflineMusicDiagnostics.strictOwner(stage,cause,stamp,card==null?0:card.desktopEpoch,
                    card==null?0:card.epoch,INSTANCE.revision,Math.max(0,ticket),route,
                    INSTANCE.record!=null,INSTANCE.pending!=null);
        } catch(Throwable ignored) { }
    }
    static void rejected(int cause,long ticket,BrowserSession route,SelectionGuard.Stamp stamp,
                         SourceRuntime.CardLease card) {
        log(OfflineMusicDiagnostics.STRICT_OWNER_REJECTED,cause,ticket,stamp,card);
    }
    static long beginRejected(BrowserSession route,SelectionGuard.Stamp stamp,SourceRuntime.CardLease card) {
        rejected(BEGIN_ROUTE,0,route,stamp,card); return 0;
    }
    static void revoke(int cause) { localMain(); INSTANCE.invalidate(cause); }
    private long invalidate(int cause) {
        Record before=record;
        SelectionGuard.Stamp stamp=before==null?pendingStamp:before.stamp;
        SourceRuntime.CardLease card=before==null?pendingCard:before.card;
        long retired=before==null?(pending==null?0:revision):before.revision;
        record=null; pending=null; pendingStamp=null; pendingCard=null;
        if(revision==Long.MAX_VALUE) exhausted=true; else revision++;
        final long ticket=revision;
        // Clear first and advance revision, then diagnose, then synchronously notify the original batch.
        log(OfflineMusicDiagnostics.STRICT_OWNER_RETIRED,cause,retired,
                stamp==null?SelectionGuard.current():stamp,card);
        ArrayList<Registration> batch=new ArrayList<Registration>(subscribers);
        notifying++;
        try { for(Registration item:batch) notifyOne(item); }
        finally { notifying--; }
        return ticket;
    }
    private void notifyOne(Registration item) {
        if(!item.active) return;
        item.active=false; subscribers.remove(item);
        try { item.listener.invalidated(); }
        catch(RuntimeException failedSubscriber) {
            log(OfflineMusicDiagnostics.STRICT_OWNER_BOUNDARY,SUBSCRIBER_FAILED,0,SelectionGuard.current(),null);
        }
    }
    static long begin(BrowserSession route,SelectionGuard.Stamp stamp,SourceRuntime.CardLease card) {
        localMain();
        long ticket=INSTANCE.invalidate(REPLACED);
        log(OfflineMusicDiagnostics.STRICT_OWNER_BEGIN,ATTACH,ticket,stamp,card);
        if(INSTANCE.exhausted) { rejected(EXHAUSTED,ticket,route,stamp,card); return 0; }
        if(INSTANCE.notifying!=0) { rejected(NOTIFYING,ticket,route,stamp,card); return 0; }
        if(ticket!=INSTANCE.revision) { rejected(REENTERED,ticket,route,stamp,card); return 0; }
        INSTANCE.pending=route; INSTANCE.pendingStamp=stamp; INSTANCE.pendingCard=card;
        return ticket;
    }
    static void revokeRoute(BrowserSession route) {
        localMain();
        Record value=INSTANCE.record;
        if(INSTANCE.pending==route || value!=null && value.route==route) INSTANCE.invalidate(ROUTE_CLOSED);
    }
    /** An unrelated package does not alter this route's token/user/package authority. */
    static void packageChanged(String pkg) {
        localMain();
        Record value=INSTANCE.record;
        SelectionGuard.Stamp stamp=value==null?INSTANCE.pendingStamp:value.stamp;
        SourceRuntime.CardLease card=value==null?INSTANCE.pendingCard:value.card;
        if(stamp==null) stamp=SelectionGuard.current();
        SourceCatalog.Entry selected=SourceCatalog.byKey(stamp.key);
        if(selected!=null && selected.external() && selected.packageName.equals(pkg)) INSTANCE.invalidate(PACKAGE_RETIRED);
        else log(OfflineMusicDiagnostics.STRICT_OWNER_BOUNDARY,PACKAGE_UNRELATED,0,stamp,card);
    }
    /** Full member changes invalidate continued Proofs; ordinary stable app routes need only their own membership. */
    static void membershipChanged(Set<String> keys) {
        localMain();
        Record value=INSTANCE.record;
        SelectionGuard.Stamp stamp=value==null?INSTANCE.pendingStamp:value.stamp;
        SourceRuntime.CardLease card=value==null?INSTANCE.pendingCard:value.card;
        BrowserSession route=value==null?INSTANCE.pending:value.route;
        if(stamp==null) stamp=SelectionGuard.current();
        if(!keys.contains(stamp.key)) INSTANCE.invalidate(MEMBER_REMOVED);
        else if(route!=null && route.strictMembershipSensitive()) INSTANCE.invalidate(MEMBER_PROOF);
        else log(OfflineMusicDiagnostics.STRICT_OWNER_BOUNDARY,MEMBER_PRESERVED,0,stamp,card);
    }

    /** Called only at the real Runtime/Browser commit; no public minting API or UI-id translation. */
    static void commit(long ticket, BrowserSession route, Context context, SourceCatalog.Entry entry,
                       SelectionGuard.Stamp stamp, MediaController controller,
                       int expectedUid, long expectedUpdated, SourceRuntime.CardLease lease, Object holder) {
        localMain();
        int rejected=precondition(ticket,route,context,entry,stamp,lease,holder);
        if(rejected>=0) { rejected(rejected,ticket,route,stamp,lease); return; }
        try {
            int process=Process.myUid();
            int user=process/100000;
            if(user!=0 && user!=10 || Binder.getCallingUid()!=process) { rejected(PROCESS_USER,ticket,route,stamp,lease); return; }
            ApplicationInfo contextHost=context.getApplicationInfo();
            ApplicationInfo queriedHost=context.getPackageManager().getApplicationInfo(context.getPackageName(),0);
            if(contextHost==null || queriedHost==null) { rejected(HOST_MISSING,ticket,route,stamp,lease); return; }
            if(queriedHost.uid!=process || contextHost.uid!=process
                    || !context.getPackageName().equals(queriedHost.packageName)
                    || !context.getPackageName().equals(contextHost.packageName)) { rejected(HOST_IDENTITY,ticket,route,stamp,lease); return; }
            if(controller==null || !entry.packageName.equals(controller.getPackageName())) { rejected(CONTROLLER_PACKAGE,ticket,route,stamp,lease); return; }
            if(SourceAvailability.identityRejection(context,entry,expectedUid)!=null) { rejected(APP_IDENTITY,ticket,route,stamp,lease); return; }
            if(context.getPackageManager().getPackageInfo(entry.packageName,0).lastUpdateTime!=expectedUpdated) { rejected(APP_VERSION,ticket,route,stamp,lease); return; }
            if(context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL")!=PackageManager.PERMISSION_GRANTED) { rejected(PERMISSION,ticket,route,stamp,lease); return; }
            MediaSession.Token token=controller.getSessionToken();
            if(token==null) { rejected(TOKEN_MISSING,ticket,route,stamp,lease); return; }
            // Public reflection only. Failure remains a refusal, never a package-UID substitute.
            Object result;
            try {
                Method uidMethod=MediaSession.Token.class.getMethod("getUid");
                if(uidMethod.getReturnType()!=Integer.TYPE) { rejected(GETTER_TYPE,ticket,route,stamp,lease); return; }
                result=uidMethod.invoke(token);
            } catch(ReflectiveOperationException | SecurityException unavailableGetter) {
                rejected(REFLECTION,ticket,route,stamp,lease); return;
            }
            if(!(result instanceof Integer)) { rejected(GETTER_RESULT,ticket,route,stamp,lease); return; }
            int session=((Integer)result).intValue();
            if(session<0 || session!=expectedUid || session/100000!=user) { rejected(TOKEN_USER,ticket,route,stamp,lease); return; }
            MediaSessionManager manager=(MediaSessionManager)context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            List<MediaController> values=manager==null?null:manager.getActiveSessions(null);
            if(values==null) { rejected(SYSTEM_UNAVAILABLE,ticket,route,stamp,lease); return; }
            if(values.size()>64) { rejected(SYSTEM_BOUND,ticket,route,stamp,lease); return; }
            boolean systemToken=false;
            for(MediaController value:values) {
                if(value==null || value.getSessionToken()==null) { rejected(SYSTEM_ROW,ticket,route,stamp,lease); return; }
                if(token.equals(value.getSessionToken())) {
                    if(!entry.packageName.equals(value.getPackageName())) { rejected(SYSTEM_PACKAGE,ticket,route,stamp,lease); return; }
                    systemToken=true;
                }
            }
            if(!systemToken) { rejected(SYSTEM_MISSING,ticket,route,stamp,lease); return; }
            if(!INSTANCE.canCommit(ticket,route)) { rejected(FINAL_TICKET,ticket,route,stamp,lease); return; }
            if(!SelectionGuard.accepts(stamp)) { rejected(FINAL_STAMP,ticket,route,stamp,lease); return; }
            if(!SourceRuntime.cardLeaseCurrent(lease,true) || lease.holder.get()!=holder) { rejected(FINAL_LEASE,ticket,route,stamp,lease); return; }
            INSTANCE.record=new Record(holder,lease,route,stamp,token,process,session,ticket);
            INSTANCE.pending=null; INSTANCE.pendingStamp=null; INSTANCE.pendingCard=null;
            log(OfflineMusicDiagnostics.STRICT_OWNER_ISSUED,ISSUED,ticket,stamp,lease);
        } catch(PackageManager.NameNotFoundException unavailablePackage) {
            rejected(PACKAGE_MISSING,ticket,route,stamp,lease);
        } catch(RuntimeException unavailable) {
            rejected(READ_FAILED,ticket,route,stamp,lease);
        } catch(LinkageError unavailablePlatformMember) {
            rejected(LINKAGE,ticket,route,stamp,lease);
        }
    }
    private static int precondition(long ticket,BrowserSession route,Context context,SourceCatalog.Entry entry,
                                    SelectionGuard.Stamp stamp,SourceRuntime.CardLease lease,Object holder) {
        if(!INSTANCE.canCommit(ticket,route)) return TICKET;
        if(context==null) return CONTEXT;
        if(entry==null) return ENTRY;
        if(!entry.external()) return EXTERNAL;
        if(stamp==null || !entry.key.equals(stamp.key) || !SelectionGuard.accepts(stamp)) return STAMP;
        if(stamp.selectionEpoch<=0 || stamp.connectionEpoch<=0) return EPOCH;
        if(holder==null) return HOLDER;
        if(!SourceRuntime.cardLeaseCurrent(lease,true) || lease.holder.get()!=holder) return LEASE;
        return -1;
    }
    private boolean canCommit(long ticket, BrowserSession route) {
        return ticket>0 && !exhausted && notifying==0 && revision==ticket && pending==route && record==null;
    }
    private static void localMain() {
        SelectionGuard.main();
        if(Binder.getCallingUid()!=Process.myUid()) throw new SecurityException("Local owner only");
    }
}
