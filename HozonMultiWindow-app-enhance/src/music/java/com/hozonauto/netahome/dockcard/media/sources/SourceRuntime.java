package com.hozonauto.netahome.dockcard.media.sources;

import android.app.Activity;
import android.content.ContextWrapper;
import android.content.ContentResolver;
import android.database.ContentObserver;
import android.net.Uri;
import android.view.ViewParent;
import java.util.ArrayList;
import java.util.WeakHashMap;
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
import com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics;
import com.hozonauto.netahome.dockcard.media.PlaybackFollowDiagnostics;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.Set;

/** Host hooks and selected explicit browser routing. No OEM command accepts an external UI handle. */
public final class SourceRuntime {
    public static final int PLAY = 1, PAUSE = 2, NEXT = 3, PREVIOUS = 4, SEEK = 5;
    static final int UI_MODE=6, UI_FAVORITE=7;
    private static long routeAuthorityEpoch;
    static long routeAuthorityEpoch() { return routeAuthorityEpoch; }
    private static RestoredFence restoredFence;
    private static final class RestoredFence {
        final BrowserSession route;
        final SelectedObservationOwner.Proof proof;
        final SelectionGuard.Stamp stamp;
        final CardLease lease;
        final Object audioEpoch;
        final long ingressOrder;
        RestoredFence(BrowserSession value,SelectedObservationOwner.Proof accepted,SelectionGuard.Stamp selected) {
            route=value; proof=accepted; stamp=selected; lease=cardLease;
            audioEpoch=oemAudioEpoch; ingressOrder=OEM_INGRESS_ORDER.get();
        }
    }
    private static boolean restoredFenceCurrent() {
        RestoredFence fence=restoredFence;
        return fence!=null && fence.route==browser && browser!=null && !browser.closed()
                && browser.restoredDisplay() && fence.lease==cardLease && SelectionGuard.accepts(fence.stamp);
    }
    /** Only current bound UI callbacks may construct this; downstream code may only validate/consume it. */
    static final class UiControlProof {
        final BrowserSession route;
        final SelectedObservationOwner.Proof observation;
        final SelectionGuard.Stamp stamp;
        final CardLease lease;
        final Object owner;
        final View view;
        final int command;
        final long argument,issued,trackEpoch;
        private boolean consumed;
        final int purpose,sourceIndex,sourceTarget;
        final Object sourceCallback,sourceHelper;
        private UiControlProof(BrowserSession value,Object holder,View input,int action,long target) {
            route=value; observation=value.displayProof(); stamp=SelectionGuard.current(); lease=cardLease;
            owner=holder; view=input; command=action; argument=target; issued=android.os.SystemClock.elapsedRealtime();
            trackEpoch=action==SEEK?value.currentDisplayTrackEpoch():-1L;
            purpose=0; sourceIndex=-1; sourceTarget=0; sourceCallback=null; sourceHelper=null;
        }
        private UiControlProof(BrowserSession value,Object holder,View input,int index,int target,Object callback) {
            route=value; observation=value.displayProof(); stamp=SelectionGuard.current(); lease=cardLease;
            owner=holder; view=input; command=PAUSE; argument=0; issued=android.os.SystemClock.elapsedRealtime(); trackEpoch=-1L;
            purpose=SOURCE_SELECTION_PAUSE; sourceIndex=index; sourceTarget=target; sourceCallback=callback; sourceHelper=helper.get();
        }
    }
    private static final int SOURCE_SELECTION_PAUSE=8;
    static boolean uiControlCurrent(UiControlProof proof,BrowserSession route,int command,long argument) {
        SelectionGuard.main();
        long age=proof==null?-1:android.os.SystemClock.elapsedRealtime()-proof.issued;
        return proof!=null && !proof.consumed && age>=0 && age<=1000L && proof.command==command && proof.argument==argument
                && route==browser && proof.route==route && route!=null && route.restoredDisplay()
                && proof.observation==route.displayProof() && SelectionGuard.accepts(proof.stamp)
                && proof.lease==cardLease && cardLeaseCurrent(proof.lease,true) && holder.get()==proof.owner
                && holderLeaseCurrent(proof.owner) && viewOriginCurrent(proof.view) && card!=null
                && (proof.purpose==SOURCE_SELECTION_PAUSE
                    ? command==PAUSE && argument==0 && proof.sourceHelper==helper.get()
                        && sourceSelectionCurrent(proof.view,proof.sourceIndex,proof.sourceTarget,proof.sourceCallback)
                    : proof.purpose==0 && uiCommandView(proof.view,command))
                && (command!=SEEK || proof.view instanceof SeekBar && argument>=0 && argument<=((SeekBar)proof.view).getMax()
                    && argument==((SeekBar)proof.view).getProgress() && proof.trackEpoch>=0
                    && proof.trackEpoch==route.currentDisplayTrackEpoch()) && route.displayCurrent();
    }
    static boolean consumeUiControl(UiControlProof proof,BrowserSession route,int command,long argument) {
        SelectionGuard.main();
        if(!uiControlCurrent(proof,route,command,argument)) return false;
        proof.consumed=true; return true;
    }
    private static boolean uiCommandView(View view,int command) {
        return command==PLAY || command==PAUSE ? card.is(view,"dock_card_btn_play_pause")
                : command==NEXT ? card.is(view,"dock_card_btn_next")
                : command==PREVIOUS ? card.is(view,"dock_card_btn_previous")
                : command==SEEK ? card.is(view,"seek_bar")
                : command==UI_MODE ? card.is(view,"dock_card_btn_loop")
                : command==UI_FAVORITE && card.is(view,"dock_card_btn_list");
    }
    private static final class SeekGesture {
        final BrowserSession route;
        final SelectedObservationOwner.Proof proof;
        final SelectionGuard.Stamp stamp;
        final CardLease lease;
        final Object owner;
        final SeekBar view;
        final long started=android.os.SystemClock.elapsedRealtime();
        final long trackEpoch;
        boolean fromUser;
        int progress;
        SeekGesture(BrowserSession value,Object holder,SeekBar input) {
            route=value; proof=value.displayProof(); stamp=SelectionGuard.current(); lease=cardLease; owner=holder; view=input;
            trackEpoch=value.currentDisplayTrackEpoch();
        }
        boolean current(Object holder,SeekBar input) {
            long age=android.os.SystemClock.elapsedRealtime()-started;
            return age>=0 && age<=30000L && owner==holder && view==input && route==browser && route!=null
                    && proof==route.displayProof() && lease==cardLease && SelectionGuard.accepts(stamp)
                    && holderLeaseCurrent(owner) && SourceRuntime.holder.get()==owner && viewOriginCurrent(view)
                    && card!=null && card.is(view,"seek_bar") && route.displayCurrent()
                    && trackEpoch>=0 && trackEpoch==route.currentDisplayTrackEpoch();
        }
    }
    private static SeekGesture restoredSeek;
    private static final Runnable RESTORED_SEEK_TIMEOUT=new Runnable() {
        @Override public void run() {
            SeekGesture gesture=restoredSeek;
            if(gesture==null) return;
            long remaining=30000L-(android.os.SystemClock.elapsedRealtime()-gesture.started);
            if(remaining>0) MAIN.postDelayed(this,remaining); else cancelSeek();
        }
    };
    private static SelectedObservationOwner observation;
    private static long nextDesktopEpoch, nextCardEpoch;
    private static volatile CardLease cardLease;
    private static WeakReference<Object> pendingInitialization = new WeakReference<Object>(null);
    private static final WeakHashMap<View,SourceItemBinding> SOURCE_VIEWS = new WeakHashMap<View,SourceItemBinding>();
    private static final class SourceItemBinding {
        final CardLease lease;
        int target;
        SourceItemBinding(CardLease value) { lease=value; }
    }
    static final class CardLease {
        final long desktopEpoch, epoch;
        final WeakReference<Object> holder;
        final WeakReference<View> root;
        final ArrayList<ObserverRegistration> observers = new ArrayList<ObserverRegistration>(2);
        volatile boolean constructing=true, selectionRestored;
        boolean restoringObservers, helperReady;
        long observerEpoch=1;
        CardLease(Object owner,View view) {
            holder=new WeakReference<Object>(owner); root=new WeakReference<View>(view);
            desktopEpoch=observation.desktopEpoch; epoch=++nextCardEpoch;
        }
    }
    private static final class ObserverRegistration {
        final ContentResolver resolver; final ContentObserver observer;
        ObserverRegistration(ContentResolver value,ContentObserver callback) { resolver=value; observer=callback; }
        void close() { try { resolver.unregisterContentObserver(observer); } catch(RuntimeException ignored) { } }
    }
    private static final class ObserverLease {
        final CardLease card; final long epoch;
        ObserverLease(CardLease captured) { card=captured; epoch=captured.observerEpoch; }
    }
    static SelectedObservationOwner observationOwner() { return observation; }
    static CardLease currentCardLease() { return cardLease; }
    static long cardEpoch() { return cardLease==null?0:cardLease.epoch; }
    public static void desktopCreated(Activity activity) {
        try {
            SelectionGuard.main();
            if (activity==null || observation!=null && observation.belongs(activity)) return;
            releaseCard(false); if (observation!=null) observation.close(); unregisterPackages();
            helper.clear(); directoryRoot.clear(); pendingInitialization.clear(); SOURCE_VIEWS.clear();
            cardLease=null; explicitRecoverySelection=-1; explicitRecoveryUid=-1; explicitRecoveryUpdated=-1;
            routeNotice(pendingOem,FollowDiagnostics.ROUTE_DELIVERY,11); pendingOem=null; latestOem=null; MAIN.removeCallbacks(OEM_DELIVERY);
            try { RouteChainDiagnostics.lifecycleGap(); } catch(Throwable ignored) { }
            SelectionGuard.select(null);
            context=activity.getApplicationContext(); observation=new SelectedObservationOwner(activity,++nextDesktopEpoch);
            try { OemPackageDiagnostics.warm(context); } catch(Throwable ignored) { }
            registerPackages();
        } catch(RuntimeException ignored) { /* A hook must never abort the host lifecycle. */ }
    }
    public static void desktopDestroyed(Activity activity) {
        try {
            SelectionGuard.main();
            if (observation==null) return;
            if (!observation.belongs(activity)) { observation.rejectedDestroy(); return; }
            releaseCard(false); observation.close(); observation=null; unregisterPackages();
            helper.clear(); directoryRoot.clear(); pendingInitialization.clear(); SOURCE_VIEWS.clear(); cardLease=null;
            MAIN.removeCallbacks(OEM_DELIVERY); routeNotice(pendingOem,FollowDiagnostics.ROUTE_DELIVERY,11); pendingOem=null; latestOem=null;
            try { RouteChainDiagnostics.lifecycleGap(); } catch(Throwable ignored) { }
            explicitRecoverySelection=-1; explicitRecoveryUid=-1; explicitRecoveryUpdated=-1;
        } catch(RuntimeException ignored) { }
    }
    private static Activity activityOf(View root) {
        if (root==null) return null;
        Context value=root.getContext();
        java.util.IdentityHashMap<Context,Boolean> seen=new java.util.IdentityHashMap<Context,Boolean>();
        for(int i=0;i<8 && value!=null;i++) {
            if(seen.put(value,Boolean.TRUE)!=null) return null;
            if(value instanceof Activity) return (Activity)value;
            if(!(value instanceof ContextWrapper)) return null;
            value=((ContextWrapper)value).getBaseContext();
        }
        return null;
    }
    static boolean cardLeaseCurrent(CardLease lease,boolean attached) {
        if(lease==null || lease!=cardLease || observation==null || !observation.alive()
                || lease.desktopEpoch!=observation.desktopEpoch || lease.holder.get()==null) return false;
        View root=lease.root.get();
        return root!=null && observation.belongs(activityOf(root)) && (!attached || root.isAttachedToWindow());
    }
    public static boolean holderLeaseCurrent(Object owner) {
        SelectionGuard.main();
        return cardLeaseCurrent(cardLease,false) && cardLease.holder.get()==owner
                && (cardLease.constructing || cardLease.root.get().isAttachedToWindow());
    }
    /** Called once after all local binding fields, before the first shared registration/write. */
    public static boolean prepareCard(Object owner) {
        SelectionGuard.main();
        try {
            Object binding=SourceDirectory.field(owner,"mDockCardItemMediaBinding");
            View root=(View)SourceDirectory.invoke(binding,"getRoot",new Class<?>[0]);
            if(observation==null || !observation.belongs(activityOf(root))) return false;
            releaseCard(true);
            cardLease=new CardLease(owner,root); SOURCE_VIEWS.clear(); pendingInitialization.clear();
            return true;
        } catch(ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }
    public static boolean prepareHelper(Object directory,Object binding) {
        SelectionGuard.main();
        try {
            View root=(View)SourceDirectory.invoke(binding,"getRoot",new Class<?>[0]);
            if(!cardLeaseCurrent(cardLease,false) || !cardLease.constructing || root!=cardLease.root.get()) return false;
            helper=new WeakReference<Object>(directory); directoryRoot=new WeakReference<View>(root);
            seedInitialFlag(directory);
            cardLease.helperReady=true;
            return true;
        } catch(ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }
    private static void seedInitialFlag(Object directory) throws ReflectiveOperationException {
        String flag=android.provider.Settings.System.getString(context.getContentResolver(),"netease_cloudmusic_installed");
        com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.neteaseFlag(flag,false);
        SourceDirectory.set(directory,"hasNetEaseSource",Boolean.valueOf("1".equals(flag)));
    }
    public static boolean constructionReady(Object owner) {
        return holderLeaseCurrent(owner) && cardLease.constructing && cardLease.helperReady;
    }
    public static boolean holderMediaReady(Object owner) {
        return holderLeaseCurrent(owner) && cardLease.helperReady;
    }
    public static boolean listenerCurrent(Object listener) {
        if(!helperLeaseCurrent(cardLease) || listener==null) return false;
        try { return holderLeaseCurrent(SourceDirectory.field(listener,"f$0")); }
        catch(ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }
    public static Object captureObserverLease(Object owner) {
        return holderLeaseCurrent(owner)?new ObserverLease(cardLease):null;
    }
    public static Object capturePendingLease(Object directory) {
        return helper.get()==directory && helperLeaseCurrent(cardLease)?new ObserverLease(cardLease):null;
    }
    public static boolean pendingLeaseCurrent(Object captured) {
        return observerLeaseCurrent(captured) && helperLeaseCurrent(((ObserverLease)captured).card);
    }
    public static boolean observerLeaseCurrent(Object captured) {
        if(!(captured instanceof ObserverLease)) return false;
        ObserverLease lease=(ObserverLease)captured;
        return cardLeaseCurrent(lease.card,false) && lease.epoch==lease.card.observerEpoch
                && lease.card.helperReady && holderLeaseCurrent(lease.card.holder.get());
    }
    public static Object captureHelperLease(Object directory) {
        SelectionGuard.main();
        return helper.get()==directory && cardLeaseCurrent(cardLease,false) ? cardLease : null;
    }
    public static Object captureCardLease() { SelectionGuard.main(); return cardLeaseCurrent(cardLease,false)?cardLease:null; }
    public static boolean helperLeaseCurrent(Object captured) {
        SelectionGuard.main();
        CardLease lease=captured instanceof CardLease?(CardLease)captured:null;
        boolean valid=cardLeaseCurrent(lease,false) && directoryRoot.get()==lease.root.get()
                && (lease.constructing || lease.root.get().isAttachedToWindow());
        if(!valid && observation!=null) continuity(45,10);
        return valid;
    }
    static boolean directoryCurrent(Object directory,Object captured) {
        return helper.get()==directory && helperLeaseCurrent(captured);
    }
    /** Main-thread connection capture/final-delivery boundary, including this card's real restore seam. */
    static CardLease recoveryCardLease(SelectionGuard.Stamp stamp) {
        SelectionGuard.main(); CardLease lease=cardLease;
        return SelectionGuard.accepts(stamp) && cardLeaseCurrent(lease,true)
                && !lease.constructing && lease.helperReady && lease.selectionRestored
                && card!=null && holder.get()==lease.holder.get() && helper.get()!=null
                && helperLeaseCurrent(lease) ? lease : null;
    }
    static boolean globalConnectionLeaseCurrent(CardLease lease) {
        SelectionGuard.main();
        return cardLeaseCurrent(lease,true) && !lease.constructing && lease.helperReady
                && card!=null && holder.get()==lease.holder.get() && helper.get()!=null && helperLeaseCurrent(lease);
    }
    static boolean recoveryOemMember(SelectionGuard.Stamp stamp,CardLease lease) {
        SelectionGuard.main();
        if(recoveryCardLease(stamp)!=lease || lease==null) return false;
        SourceCatalog.Entry entry=SourceCatalog.byUi(stamp.uiId); Object directory=helper.get();
        if(entry==null || entry.external()) return false;
        try { return SourceDirectory.joined(directory,entry) && SourceDirectory.available(context,entry,SourceDirectory.netease(directory)); }
        catch(ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }
    public static void sourceItemBound(View view,Object captured) {
        if(!(captured instanceof CardLease) || !cardLeaseCurrent((CardLease)captured,false)) return;
        if(SOURCE_VIEWS.size()>=128 && !SOURCE_VIEWS.containsKey(view)) return;
        SOURCE_VIEWS.put(view,new SourceItemBinding((CardLease)captured));
    }
    public static boolean viewOriginCurrent(View view) {
        if(!cardLeaseCurrent(cardLease,true) || view==null) return false;
        View child=view;
        for(int i=0;i<32;i++) {
            if(child==cardLease.root.get()) return true;
            ViewParent parent=child.getParent(); if(!(parent instanceof View)) return false; child=(View)parent;
        }
        return false;
    }
    public static boolean sourceItemCurrent(View view) {
        SourceItemBinding binding=SOURCE_VIEWS.get(view);
        return binding!=null && binding.lease==cardLease && viewOriginCurrent(view);
    }
    /** Binding records what this exact rendered icon represented; it never grants a command. */
    public static void sourceItemTargetBound(View view,int target) {
        SelectionGuard.main();
        SourceItemBinding binding=SOURCE_VIEWS.get(view);
        if(binding!=null && binding.lease==cardLease && cardLeaseCurrent(cardLease,false)) binding.target=target;
    }
    private static boolean sourceSelectionCurrent(View view,int index,int target,Object callback) {
        if(!globalConnectionLeaseCurrent(cardLease) || holder.get()!=cardLease.holder.get()
                || !sourceItemCurrent(view) || index<=0 || target==0 || target==SelectionGuard.current().uiId || callback==null) return false;
        SourceItemBinding binding=SOURCE_VIEWS.get(view);
        if(binding==null || binding.target!=target) return false;
        Object directory=helper.get();
        SourceCatalog.Entry next=SourceCatalog.byUi(target);
        if(next==null || directory==null) return false;
        try {
            if(SourceDirectory.field(callback,"this$0")!=directory || SourceDirectory.field(callback,"selectedLease")!=cardLease
                    || Class.forName("com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewAdapter")
                        .getField("iconCallBack").get(null)!=callback) return false;
            java.util.List<?> rows=(java.util.List<?>)SourceDirectory.field(directory,"iconList");
            if(rows==null || rows.size()>128 || index>=rows.size()) return false;
            Object bean=rows.get(index);
            return bean!=null && ((Integer)SourceDirectory.invoke(bean,"getMediaSource",new Class<?>[0])).intValue()==target
                    && SourceDirectory.joined(directory,next) && SourceDirectory.available(context,next,SourceDirectory.netease(directory));
        } catch(ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }
    /** Only the real Adapter view callback calls this, synchronously before its unchanged selection callback. */
    public static void pauseRestoredForSourceClick(View view,int index,Object callback) {
        try {
            SelectionGuard.main();
            BrowserSession route=browser;
            SourceItemBinding binding=SOURCE_VIEWS.get(view);
            if(route==null || !route.restoredDisplay() || binding==null
                    || !sourceSelectionCurrent(view,index,binding.target,callback) || !route.displayCurrent()) return;
            UiControlProof proof=new UiControlProof(route,holder.get(),view,index,binding.target,callback);
            route.command(PAUSE,0,proof);
        } catch(RuntimeException unavailable) { continuity(45,15); }
        // Failure to pause must not swallow the host's real selection callback.
    }
    public static void registerCardObserver(Object owner,ContentResolver resolver,Uri uri,boolean descendants,ContentObserver callback) {
        SelectionGuard.main();
        if(!holderLeaseCurrent(owner) || cardLease.observers.size()>=2) return;
        try {
            resolver.registerContentObserver(uri,descendants,callback);
            cardLease.observers.add(new ObserverRegistration(resolver,callback));
        } catch(RuntimeException unavailable) {
            try { resolver.unregisterContentObserver(callback); } catch(RuntimeException ignored) { }
            releaseObservers(cardLease); throw unavailable;
        }
    }
    private static void releaseObservers(CardLease lease) {
        if(lease==null) return;
        for(ObserverRegistration registration:lease.observers) registration.close();
        lease.observers.clear(); lease.observerEpoch++;
        pendingInitialization.clear();
        Object directory=helper.get();
        if(directory!=null && directoryRoot.get()==lease.root.get()) try {
            Handler handler=(Handler)SourceDirectory.field(directory,"mHandler");
            Runnable delayed=(Runnable)SourceDirectory.field(directory,"mDelayRunnable");
            if(handler!=null && delayed!=null) handler.removeCallbacks(delayed);
        } catch(ReflectiveOperationException | RuntimeException ignored) { }
    }
    private static void restoreObservers(CardLease lease) {
        if(!cardLeaseCurrent(lease,true) || !lease.observers.isEmpty() || lease.restoringObservers) return;
        Object owner=lease.holder.get(); lease.restoringObservers=true;
        try {
            seedInitialFlag(helper.get());
            Object directory=helper.get();
            Class<?> delay=Class.forName("com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper$DelayRunnable");
            java.lang.reflect.Constructor<?> constructor=delay.getDeclaredConstructor(directory.getClass()); constructor.setAccessible(true);
            SourceDirectory.set(directory,"mDelayRunnable",constructor.newInstance(directory));
            for(String name:new String[]{"initMusicCardSize","initNetEaseSource"}) {
                Method method=owner.getClass().getDeclaredMethod(name); method.setAccessible(true); method.invoke(owner);
            }
        } catch(ReflectiveOperationException | RuntimeException unavailable) { releaseObservers(lease); continuity(45,15); }
        finally { lease.restoringObservers=false; }
    }
    private static void releaseCard(boolean handoff) {
        OemConnectionRecovery.cardReleased();
        StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
        View root=boundRoot.get();
        SelectedObservationOwner.Seed seed=browser==null?null:browser.continuationSeed();
        if(handoff && observation!=null) observation.detached(seed);
        stopFollower(); closeBrowser(); SelectionGuard.reconnect(); cancelSeek();
        releaseObservers(cardLease);
        View sourceRoot = root != null ? root : directoryRoot.get();
        if (sourceRoot != null) SourceBar.release(sourceRoot);
        if(root!=null) { SourcePicker.dismissFor(root); if(attachListener!=null) root.removeOnAttachStateChangeListener(attachListener); }
        card=null; holder.clear(); boundRoot.clear(); attachListener=null; metadata=null; state=null;
        diagnosticLink=null; diagnosticTrace=null;
    }
    static void desktopLost(SelectedObservationOwner caller) {
        if(observation!=caller) return;
        releaseCard(false); caller.close(); observation=null; unregisterPackages();
        helper.clear(); directoryRoot.clear(); pendingInitialization.clear(); SOURCE_VIEWS.clear(); cardLease=null;
    }
    /** The old unleased synthetic OEM callback is rejected; live OEM delivery uses OemNotice. */
    public static void rejectUnleasedSource(Object directory,int id) { SelectionGuard.main(); continuity(45,10); }
    private static void continuity(int stage,int reason) {
        com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.continuity(stage,reason,
                com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.current(),
                observation==null?0:observation.desktopEpoch,cardEpoch(),0,0,0);
    }
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static WeakReference<Object> holder = new WeakReference<Object>(null);
    private static WeakReference<Object> helper = new WeakReference<Object>(null);
    private static Context context;
    private static SourceCard card;
    private static BrowserSession browser;
    private static volatile PlaybackSourceFollower follower;
    private static android.media.session.MediaSession.Token followedToken;
    private static boolean followedBinding;
    private static long explicitRecoverySelection = -1L, explicitRecoveryUpdated = -1L;
    private static int explicitRecoveryUid = -1;
    private static WeakReference<View> directoryRoot = new WeakReference<View>(null);
    private static OemNotice pendingOem;
    private static volatile OemNotice latestOem;
    private static volatile long explicitSelectionEpoch;
    private static volatile SelectionGuard.Stamp oemAwaitingInfo;
    private static long oemWaitAt;
    private static final long OEM_PENDING_MS = 10000L;
    private static final Runnable OEM_DELIVERY = new Runnable() {
        @Override public void run() { deliverPendingOem(); }
    };
    // Capability for this actual Stub dispatch only. Local callback replay never creates one.
    private static final ThreadLocal<OemIngress> OEM_INGRESS = new ThreadLocal<OemIngress>();
    private static volatile Object oemAudioEpoch = new Object();
    private static final java.util.concurrent.atomic.AtomicLong OEM_INGRESS_ORDER = new java.util.concurrent.atomic.AtomicLong();
    private static volatile OemIngress latestOemIngress;
    private static volatile OemDisplayCommit oemDisplayCommit;
    // Ten OEM IDs x (source notice, raw-playing metadata, non-playing metadata).
    private static final Object OEM_QUEUE_LOCK=new Object();
    private static final OemQueued[] OEM_QUEUE=new OemQueued[30];
    private static boolean oemQueuePosted;
    private static final class OemQueued {
        final OemDisplayEvent event; final Runnable delivery;
        OemQueued(OemDisplayEvent proof,Runnable task) { event=proof; delivery=task; }
    }
    private static final Runnable OEM_QUEUE_DELIVERY=new Runnable() {
        @Override public void run() {
            final OemQueued[] batch;
            synchronized(OEM_QUEUE_LOCK) {
                batch=OEM_QUEUE.clone(); java.util.Arrays.fill(OEM_QUEUE,null);
            }
            try {
                // Newest eligible authority wins; an ineligible newer ID cannot suppress another slot.
                for(int count=0;count<batch.length;count++) {
                    int newest=-1;
                    for(int slot=0;slot<batch.length;slot++) if(batch[slot]!=null
                            && (newest<0 || batch[slot].event.ingress.order>batch[newest].event.ingress.order)) newest=slot;
                    if(newest<0) break;
                    OemQueued next=batch[newest]; batch[newest]=null;
                    next.delivery.run();
                }
            } finally {
                synchronized(OEM_QUEUE_LOCK) {
                    boolean more=false;
                    for(OemQueued queued:OEM_QUEUE) if(queued!=null) { more=true; break; }
                    if(more) MAIN.post(OEM_QUEUE_DELIVERY); else oemQueuePosted=false;
                }
            }
        }
    };
    /** Binder may compare immutable/volatile local identity here; directory checks stay on main. */
    private static boolean oemQueueContextCurrent(OemDisplayEvent event,int id) {
        CardLease lease=cardLease;
        long age=event==null?-1L:android.os.SystemClock.elapsedRealtime()-event.ingress.at;
        return event!=null && event.ingress.audioEpoch==oemAudioEpoch && event.ingress.explicitEpoch==explicitSelectionEpoch
                && event.ingress.lease==lease && lease!=null && lease.selectionRestored && !lease.constructing
                && age>=0 && age<=3000L;
    }
    private static boolean oemQueuedNewer(OemDisplayEvent before,OemDisplayEvent incoming) {
        SelectionGuard.Stamp old=before.ingress.stamp, next=incoming.ingress.stamp;
        if(old.selectionEpoch!=next.selectionEpoch) return old.selectionEpoch>next.selectionEpoch;
        if(old.connectionEpoch!=next.connectionEpoch) return old.connectionEpoch>next.connectionEpoch;
        return before.ingress.order>=incoming.ingress.order;
    }
    static void enqueueOemDisplay(OemDisplayEvent event,int id,boolean rawPlaying,Runnable delivery) {
        if(!SourceCatalog.isOem(id)) return;
        synchronized(OEM_QUEUE_LOCK) {
            if(!oemQueueContextCurrent(event,id)) return;
            int slot=(id-1)*3+(event.ingress.kind==8?0:rawPlaying?1:2);
            OemQueued before=OEM_QUEUE[slot];
            if(before!=null && oemQueueContextCurrent(before.event,id) && oemQueuedNewer(before.event,event)) return;
            OEM_QUEUE[slot]=new OemQueued(event,delivery);
            if(!oemQueuePosted) { oemQueuePosted=true; MAIN.post(OEM_QUEUE_DELIVERY); }
        }
    }
    private static final class OemIngress {
        final Object callback, audioEpoch = oemAudioEpoch;
        final int kind;
        final long order=OEM_INGRESS_ORDER.incrementAndGet();
        final SelectionGuard.Stamp stamp = SelectionGuard.current();
        final long explicitEpoch = explicitSelectionEpoch, at = android.os.SystemClock.elapsedRealtime();
        final CardLease lease = cardLease;
        final boolean running = lease!=null && lease.selectionRestored && !lease.constructing;
        OemIngress(Object sink,int transaction) { callback=sink; kind=transaction; }
    }
    /** Brackets existing transaction 1/8 dispatch, including its original exception path. */
    public static Object enterOemCallback(Object sink,int transaction) {
        OemIngress previous=OEM_INGRESS.get();
        boolean remote=android.os.Binder.getCallingPid()!=android.os.Process.myPid();
        OemIngress ingress=new OemIngress(previous==null && remote?sink:null,transaction);
        OEM_INGRESS.set(ingress);
        return previous;
    }
    public static void exitOemCallback(Object previous) {
        if(previous==null) OEM_INGRESS.remove(); else OEM_INGRESS.set((OemIngress)previous);
    }
    /** Called by the existing audio-interface assignment and before explicit unbind. */
    public static void oemAudioConnectionChanged() { oemAudioEpoch=new Object(); latestOemIngress=null; oemDisplayCommit=null; }
    static final class OemDisplayEvent {
        final OemIngress ingress;
        final Object controller, callback, remote;
        final android.os.IBinder binder;
        OemDisplayEvent(OemIngress captured,Object owner,Object sink,Object connected,android.os.IBinder actual) {
            ingress=captured; controller=owner; callback=sink; remote=connected; binder=actual;
        }
    }
    private static final class OemDisplayCommit {
        final OemDisplayEvent event; final int id;
        final SelectionGuard.Stamp before, after;
        OemDisplayCommit(OemDisplayEvent proof,int source,SelectionGuard.Stamp from,SelectionGuard.Stamp to) {
            event=proof; id=source; before=from; after=to;
        }
    }
    static long oemDisplayOrder(OemDisplayEvent event) { return event.ingress.order; }
    static long oemDisplayReceived(OemDisplayEvent event) { return event.ingress.at; }
    static SelectionGuard.Stamp oemDisplayStamp(OemDisplayEvent event) { return event.ingress.stamp; }
    private static boolean oemDisplayAfter(OemDisplayEvent newer,OemDisplayEvent prior) {
        return newer!=null && prior!=null && newer.ingress.order>prior.ingress.order
                && newer.ingress.lease==prior.ingress.lease
                && newer.ingress.audioEpoch==prior.ingress.audioEpoch && newer.ingress.explicitEpoch==prior.ingress.explicitEpoch
                && newer.controller==prior.controller && newer.callback==prior.callback && newer.remote==prior.remote;
    }
    static boolean oemMetadataAfter(OemDisplayEvent newer,OemDisplayEvent prior) {
        return newer!=null && newer.ingress.kind==1 && oemDisplayAfter(newer,prior);
    }
    static boolean oemDisplayIsNotice(OemDisplayEvent event) { return event!=null && event.ingress.kind==8; }
    /** A source-only notice cannot make a source's content obsolete by its authority order. */
    static boolean oemMetadataForCommit(OemDisplayEvent content,OemDisplayEvent authority) {
        if(content==null || content.ingress.kind!=1 || authority==null) return false;
        if(!oemDisplayIsNotice(authority)) return oemMetadataAfter(content,authority);
        return content.ingress.lease==authority.ingress.lease
                && content.ingress.audioEpoch==authority.ingress.audioEpoch
                && content.ingress.explicitEpoch==authority.ingress.explicitEpoch
                && content.controller==authority.controller && content.callback==authority.callback
                && content.remote==authority.remote && content.binder==authority.binder;
    }
    /** Only a previously main-qualified waiting receipt in the actual precommit stamp may survive. */
    static boolean oemRetainedContentCurrent(OemDisplayEvent content,OemDisplayEvent authority,int id,SelectionGuard.Stamp stamp) {
        SelectionGuard.main();
        if(content==null || content.ingress.stamp!=stamp || !SelectionGuard.accepts(stamp)
                || !oemMetadataForCommit(content,authority) || !oemDisplayCurrent(authority,id,true)
                || !followJoined(SourceCatalog.byUi(id))) return false;
        long age=android.os.SystemClock.elapsedRealtime()-content.ingress.at;
        return age>=0 && age<=3000L;
    }
    private static boolean sameOemDisplayTransition(OemDisplayEvent event,int id) {
        OemDisplayCommit commit=oemDisplayCommit;
        return commit!=null && commit.id==id && SelectionGuard.accepts(commit.after)
                && event.ingress.stamp==commit.before && oemMetadataForCommit(event,commit.event);
    }
    /** Only a real source notice or caller-proven raw=true can use this cross-source one-hop seam. */
    private static boolean sameOemAuthorityTransition(OemDisplayEvent event) {
        OemDisplayCommit commit=oemDisplayCommit;
        return event!=null && commit!=null && (event.ingress.kind==1 || event.ingress.kind==8)
                && SelectionGuard.accepts(commit.after) && event.ingress.stamp==commit.before
                && oemDisplayAfter(event,commit.event);
    }
    static boolean oemMetadataStampCurrent(OemDisplayEvent event,int id,SelectionGuard.Stamp stamp,boolean authority) {
        return SelectionGuard.accepts(stamp) || event!=null && stamp==event.ingress.stamp
                && (sameOemDisplayTransition(event,id) || authority && sameOemAuthorityTransition(event));
    }
    /** Exact passive publication, used only to carry qualified local content receipts across this commit. */
    static boolean oemContentCommitCurrent(OemDisplayEvent authority,int id,SelectionGuard.Stamp before,SelectionGuard.Stamp selected) {
        SelectionGuard.main();
        OemDisplayCommit commit=oemDisplayCommit;
        return authority!=null && commit!=null && commit.event==authority && commit.id==id
                && commit.before==before && commit.after==selected && SelectionGuard.accepts(selected) && selected.uiId==id
                && !oemDisplaySuperseded(authority) && oemDisplayCurrent(authority,id,false,true)
                && followJoined(SourceCatalog.byUi(id));
    }
    /** Content-only receipt for this exact newly realized commit; it cannot create source authority. */
    static boolean oemContentRestoreCurrent(OemDisplayEvent content,OemDisplayEvent authority,int id,
                                            SelectionGuard.Stamp before,SelectionGuard.Stamp selected) {
        SelectionGuard.main();
        if(content==null || !oemContentCommitCurrent(authority,id,before,selected)
                || content.ingress.kind!=1 || !oemDisplayIsNotice(authority) && content.ingress.stamp!=authority.ingress.stamp
                || !oemMetadataForCommit(content,authority) || content.binder!=authority.binder
                || content.ingress.audioEpoch!=oemAudioEpoch || content.ingress.explicitEpoch!=explicitSelectionEpoch
                || content.ingress.lease!=cardLease || !cardLeaseCurrent(cardLease,true)
                || !cardLease.selectionRestored || SelectionGuard.emptySelected() || !followerActive(follower)) return false;
        long age=android.os.SystemClock.elapsedRealtime()-content.ingress.at;
        if(age<0 || age>3000L || !followJoined(SourceCatalog.byUi(id))) return false;
        try {
            return SourceDirectory.field(content.controller,"mIAudioSourceCallback")==content.callback
                    && SourceDirectory.field(content.controller,"mIAudioSourceInfoInterface")==content.remote
                    && Boolean.TRUE.equals(SourceDirectory.field(content.controller,"audioConnected"))
                    && content.binder.isBinderAlive();
        } catch(ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }
    static boolean oemDisplaySuperseded(OemDisplayEvent event) {
        OemIngress latest=latestOemIngress;
        return event!=null && latest!=null && latest.order>event.ingress.order;
    }
    private static boolean redundantOemNotice(OemNotice notice) {
        OemDisplayCommit commit=oemDisplayCommit; OemDisplayEvent event=notice.display;
        return event!=null && commit!=null && commit.id==notice.id && SelectionGuard.accepts(commit.after)
                && event.ingress.order>commit.event.ingress.order && event.ingress.stamp==commit.before
                && event.ingress.lease==commit.event.ingress.lease && event.ingress.audioEpoch==commit.event.ingress.audioEpoch
                && event.ingress.explicitEpoch==commit.event.ingress.explicitEpoch
                && event.controller==commit.event.controller && event.callback==commit.event.callback && event.remote==commit.event.remote;
    }
    static boolean oemDisplayProofRequired(Object sink,int kind) {
        OemIngress ingress=OEM_INGRESS.get();
        return ingress!=null && ingress.running && ingress.callback==sink && ingress.kind==kind;
    }
    static OemDisplayEvent captureOemDisplay(Object sink,int kind) {
        return captureOemDisplay(OEM_INGRESS.get(),sink,kind);
    }
    private static OemDisplayEvent captureOemDisplay(OemIngress ingress,Object sink,int kind) {
        if(ingress==null || !ingress.running || ingress.callback!=sink || ingress.kind!=kind) return null;
        try {
            Object controller=Class.forName("com.hozonauto.netahome.dockcard.media.MediaStatusManager")
                    .getMethod("getInstance").invoke(null);
            if(SourceDirectory.field(controller,"mIAudioSourceCallback")!=sink
                    || !Boolean.TRUE.equals(SourceDirectory.field(controller,"audioConnected"))) return null;
            Object remote=SourceDirectory.field(controller,"mIAudioSourceInfoInterface");
            if(!(remote instanceof android.os.IInterface)) return null;
            android.os.IBinder binder=((android.os.IInterface)remote).asBinder();
            if(binder==null || !binder.isBinderAlive()) return null;
            return new OemDisplayEvent(ingress,controller,sink,remote,binder);
        } catch(ReflectiveOperationException | RuntimeException unavailable) { return null; }
    }
    static void admitOemDisplay(OemDisplayEvent event) {
        SelectionGuard.main();
        if(event!=null && (latestOemIngress==null || event.ingress.order>latestOemIngress.order)) latestOemIngress=event.ingress;
    }
    static boolean oemDisplayCurrent(OemDisplayEvent event,int id,boolean authority) {
        return oemDisplayCurrent(event,id,authority,false);
    }
    /** Only this currently selected source's real content may ignore source-authority supersession. */
    static boolean oemContentCurrent(OemDisplayEvent event,int id) {
        SelectionGuard.main();
        return event!=null && event.ingress.kind==1 && SelectionGuard.current().uiId==id
                && oemDisplayCurrent(event,id,false,true);
    }
    /** This exact source event's own completed publication is a receipt, never another bridge. */
    private static boolean sameOemCommittedContent(OemDisplayEvent event,int id) {
        OemDisplayCommit commit=oemDisplayCommit;
        return event!=null && commit!=null && commit.event==event && commit.id==id
                && SelectionGuard.accepts(commit.after);
    }
    private static boolean oemDisplayCurrent(OemDisplayEvent event,int id,boolean authority,boolean contentOnly) {
        SelectionGuard.main();
        if(event==null || !contentOnly && oemDisplaySuperseded(event) || event.ingress.audioEpoch!=oemAudioEpoch
                || event.ingress.explicitEpoch!=explicitSelectionEpoch
                || authority && restoredFenceCurrent() && event.ingress.order<=restoredFence.ingressOrder
                || !(SelectionGuard.accepts(event.ingress.stamp) || event.ingress.kind==1 && sameOemDisplayTransition(event,id)
                    || authority && sameOemAuthorityTransition(event) || contentOnly && sameOemCommittedContent(event,id))
                || event.ingress.lease!=cardLease || !cardLeaseCurrent(cardLease,true)
                || !cardLease.selectionRestored || SelectionGuard.emptySelected() || !followerActive(follower)) return false;
        long age=android.os.SystemClock.elapsedRealtime()-event.ingress.at;
        if(age<0 || age>3000L) return false;
        try {
            return SourceDirectory.field(event.controller,"mIAudioSourceCallback")==event.callback
                    && SourceDirectory.field(event.controller,"mIAudioSourceInfoInterface")==event.remote
                    && Boolean.TRUE.equals(SourceDirectory.field(event.controller,"audioConnected"))
                    && event.binder.isBinderAlive();
        } catch(ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }
    /** Same passive publication, without replacing durable source choice. */
    static boolean followOemDisplay(OemDisplayEvent event,int id) {
        SelectionGuard.main();
        SourceCatalog.Entry entry=SourceCatalog.byUi(id);
        if(!oemDisplayCurrent(event,id,true) || entry==null || entry.external() || !followJoined(entry)) return false;
        admitOemDisplay(event); // Only after current-card/connection/selection and directory membership checks.
        if(SelectionGuard.current().uiId==id) return true;
        try {
            SelectionGuard.Stamp before=SelectionGuard.current();
            followSelection(entry,false,event);
            SelectionGuard.Stamp selected=SelectionGuard.current();
            oemDisplayCommit=new OemDisplayCommit(event,id,before,selected);
            // Both real notice and raw=true use this one realization/content seam.
            OemMetadataSnapshot.restoreForDisplay(event,id,before,selected);
            return true;
        }
        catch(ReflectiveOperationException | RuntimeException unavailable) {
            FollowDiagnostics.record(FollowDiagnostics.HOST,id,0,0,0); return false;
        }
    }
    static final class OemNotice {
        final long traceSequence=FollowDiagnostics.nextRouteSequence();
        final SelectionGuard.Stamp traceStamp;
        final OemDisplayEvent display;
        final boolean displayRequired;
        final int id; final long explicitEpoch; final WeakReference<View> root;
        final WeakReference<Object> manager, callback;
        final boolean hadRoot; final long at;
        OemNotice(Object controller, Object sink, int source, View view) {
            this(controller,sink,source,view,null,false);
        }
        OemNotice(Object controller,Object sink,int source,View view,OemDisplayEvent proof,boolean required) {
            display=proof; displayRequired=required;
            traceStamp=proof==null?SelectionGuard.current():proof.ingress.stamp;
            at=proof==null?android.os.SystemClock.elapsedRealtime():proof.ingress.at;
            id = source; explicitEpoch = proof==null?explicitSelectionEpoch:proof.ingress.explicitEpoch; root = new WeakReference<View>(view); hadRoot = view != null;
            manager = new WeakReference<Object>(controller); callback = new WeakReference<Object>(sink);
        }
    }
    private static MediaMetadata metadata;
    private static PlaybackState state;
    private static final PlaybackFollowDiagnostics.Lane DIAGNOSTIC_LANE=PlaybackFollowDiagnostics.lane();
    private static PlaybackFollowDiagnostics.Link diagnosticLink;
    private static OfflineMusicDiagnostics.Trace diagnosticTrace;
    private static String status = "媒体信息未连接";
    private static boolean receiverRegistered;
    private static View.OnAttachStateChangeListener attachListener;
    private static WeakReference<View> boundRoot = new WeakReference<View>(null);
    private static SelectionGuard.Stamp seekOrigin;
    private static WeakReference<View> seekView=new WeakReference<View>(null);
    private static CardLease seekLease;
    private static BroadcastReceiver packages;
    private static final class PackageReceiver extends BroadcastReceiver {
        final long desktopEpoch;
        PackageReceiver(long epoch) { desktopEpoch=epoch; }
        @Override public void onReceive(Context c,Intent event) {
            if(observation==null || !observation.alive() || observation.desktopEpoch!=desktopEpoch || event.getData()==null) return;
            String pkg=event.getData().getSchemeSpecificPart();
            StrictAppSelectionOwner.packageChanged(pkg);
            observation.packagesChanged(pkg);
            SourceCatalog.Entry selected=SourceCatalog.byUi(SelectionGuard.current().uiId);
            if(selected!=null && selected.external() && selected.packageName.equals(pkg)) {
                closeBrowser(); SelectionGuard.reconnect(); clear("应用已变化，媒体信息已清空");
                explicitRecoverySelection=-1; explicitRecoveryUid=-1; explicitRecoveryUpdated=-1;
            }
            // Detached responsibility never enters the helper -> onPageSelect side-effect chain.
            if(cardLeaseCurrent(cardLease,true) && card!=null) refreshDirectory();
            SourcePicker.packagesChanged();
            PlaybackSourceFollower live=follower; if(live!=null) live.packagesChanged(pkg);
        }
    }
    private SourceRuntime() { }
    public static void init(Object directoryHelper) {
        SelectionGuard.main();
        if(!directoryCurrent(directoryHelper,captureHelperLease(directoryHelper))) return;
        startFollower();
    }
    public static void bind(Object owner) {
        SelectionGuard.main();
        if(!holderLeaseCurrent(owner)) { continuity(45,10); return; }
        final CardLease lease=cardLease;
        if(holder.get()==owner && boundRoot.get()==lease.root.get()) { startFollower(); return; }
        final View root=lease.root.get();
        StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
        holder=new WeakReference<Object>(owner); boundRoot=new WeakReference<View>(root);
        attachListener=new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) {
                if(!cardLeaseCurrent(lease,true) || lease.root.get()!=view) return;
                attachCard(lease);
            }
            @Override public void onViewDetachedFromWindow(View view) {
                if(!cardLeaseCurrent(lease,false) || lease.root.get()!=view) return;
                OemConnectionRecovery.cardReleased(); lease.selectionRestored=false;
                StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
                SelectedObservationOwner.Seed seed=browser==null?null:browser.continuationSeed();
                if(observation!=null) observation.detached(seed);
                stopFollower(); closeBrowser(); SelectionGuard.reconnect(); cancelSeek();
                SourcePicker.dismissFor(view); releaseObservers(lease);
                if(card!=null) card.clear(); card=null; holder.clear(); metadata=null; state=null;
            }
        };
        root.addOnAttachStateChangeListener(attachListener); lease.constructing=false;
        if(root.isAttachedToWindow()) attachCard(lease);
    }
    private static void attachCard(CardLease lease) {
        if(!cardLeaseCurrent(lease,true)) return;
        try {
            StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
            Object owner=lease.holder.get(); holder=new WeakReference<Object>(owner); card=new SourceCard(owner);
            restoreObservers(lease); refreshDirectory(); startFollower();
            if(pendingInitialization.get()==lease) { pendingInitialization.clear(); restoreCardSelection(helper.get(),lease); }
            if(observation!=null) observation.cardWaiting(); render();
            OemConnectionRecovery.ready();
        } catch(ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
    static void directoryChanged(Object directory,Object captured,SourceCatalog.Entry fallback,Set<String> keys) {
        SelectionGuard.main();
        if(!directoryCurrent(directory,captured)) return;
        if(observation!=null) observation.membership(keys);
        SourceCatalog.Entry current=SourceCatalog.byUi(SelectionGuard.current().uiId);
        int fallbackId=current!=null && keys.contains(current.key)?current.uiId:fallback==null?0:fallback.uiId;
        int nextId=SourceDirectory.restoredId(directory,fallbackId);
        restoreSelection(nextId);
    }
    /** Exact initialization callback seam, captured before any queued runnable. Never invokes user selection. */
    public static void restoreCardSelection(Object directory,Object captured) {
        SelectionGuard.main();
        if(!directoryCurrent(directory,captured)) return;
        if(card==null || cardLease.constructing || !cardLease.root.get().isAttachedToWindow()) {
            pendingInitialization=new WeakReference<Object>(captured); return;
        }
        if(observation!=null) observation.cardWaiting(); render();
        OemConnectionRecovery.ready();
    }
    private static void refreshDirectory() {
        Object h = helper.get(); if (h == null) return;
        SourceDirectory.merge(h);
        SourceDirectory.refreshView(h);
    }

    public static void beforeSelect(int nextId) {
        SelectionGuard.main(); if(!helperLeaseCurrent(cardLease)) return; StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE); explicitSelectionEpoch++; oemAwaitingInfo = null; OemMetadataSnapshot.cancel(); PlaybackSourceFollower live = follower; if (live != null) live.manualSelection();
        followedBinding = false; followedToken = null; SourceCatalog.Entry entry = SourceCatalog.byUi(nextId);
        if (entry == null && nextId != 0) throw new IllegalArgumentException("Unknown source handle");
        SourceCatalog.Entry previous = SourceCatalog.byUi(SelectionGuard.current().uiId);
        if (nextId != 0 && previous != null && previous.external() && browser != null) browser.command(PAUSE, 0);
        closeBrowser(); cancelSeek();
        try { SelectionGuard.select(entry); cardLease.selectionRestored=true; OemConnectionRecovery.selected(SelectedObservationOwner.EXPLICIT); grantExplicitRecovery(entry); if(observation!=null) observation.selected(entry,SelectedObservationOwner.EXPLICIT); }
        finally { clear(entry==null?"请选择音源":"媒体信息未连接"); } // Clear even when an integration Invalidator rejects its ABI.
        com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(18, 1, com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.current());
        if (entry != null && entry.external()) com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(24, 0, com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.current());
        if (entry != null && !entry.external() && card != null) card.prepareOem();
        invalidateLyrics(previous, entry);
        Object h = helper.get(); if (h != null) SourceDirectory.persist(h, nextId, SelectedObservationOwner.EXPLICIT);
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
        if (card != null && card.root.isAttachedToWindow() && directoryRoot.get() == card.root) {
            synchronized (SourceRuntime.class) { if (pendingOem != null) { MAIN.removeCallbacks(OEM_DELIVERY); MAIN.post(OEM_DELIVERY); } }
        }
    }
    private static void stopFollower() {
        PlaybackSourceFollower old = follower; follower = null;
        if (old != null) old.close(); followedToken = null; followedBinding = false; oemAwaitingInfo = null; latestOemIngress=null; oemDisplayCommit=null; OemMetadataSnapshot.cancel();
    }
    static boolean followerActive(PlaybackSourceFollower value) {
        return value != null && follower == value && card != null && card.root.isAttachedToWindow() && directoryRoot.get() == card.root && holder.get() != null;
    }
    static boolean followJoined(SourceCatalog.Entry entry) {
        Object h = helper.get(); return entry != null && h != null && SourceDirectory.joined(h, entry);
    }
    /** Main-thread diagnostic snapshot only; never grants a directory lease. */
    static Object diagnosticHelper() { return Looper.myLooper()==Looper.getMainLooper()?helper.get():null; }
    /** Called only by the real OEM source notification, before its old selection-only filter. */
    public static void onOemSourceChanged(final Object controller,final Object sink,final int id) {
        if(oemDisplayProofRequired(sink,8)) {
            final OemDisplayEvent display=captureOemDisplay(sink,8);
            enqueueOemDisplay(display,id,false,new Runnable() {
                @Override public void run() { onRealOemSourceChanged(controller,sink,id,display); }
            });
            return;
        }
        try {
        synchronized (SourceRuntime.class) {
            OemNotice previous=pendingOem;
            latestOem = new OemNotice(controller, sink, id, directoryRoot.get());
            routeNotice(latestOem,FollowDiagnostics.ROUTE_IN,0);
            try { RouteChainDiagnostics.notice(latestOem.traceSequence,sink); } catch(Throwable ignored) { }
            try { OemPackageDiagnostics.source(id,latestOem.traceSequence); } catch(Throwable ignored) { }
            if(previous!=null) routeNotice(previous,FollowDiagnostics.ROUTE_DELIVERY,6);
            if (!SourceCatalog.isOem(id)) { pendingOem = null; routeNotice(latestOem,FollowDiagnostics.ROUTE_IN,1); FollowDiagnostics.record(FollowDiagnostics.NOT_JOINED, id, 0, 0, 0); return; }
            pendingOem = latestOem;
            routeNotice(latestOem,FollowDiagnostics.ROUTE_PENDING,0);
            MAIN.removeCallbacks(OEM_DELIVERY); MAIN.post(OEM_DELIVERY);
        }
        } finally { try { RouteChainDiagnostics.tick(); } catch(Throwable ignored) { } }
    }
    /** Qualify on main before a real notification can replace any existing pending source. */
    private static void onRealOemSourceChanged(Object controller,Object sink,int id,OemDisplayEvent display) {
        SelectionGuard.main();
        OemNotice incoming=new OemNotice(controller,sink,id,directoryRoot.get(),display,true);
        routeNotice(incoming,FollowDiagnostics.ROUTE_IN,0);
        try { RouteChainDiagnostics.notice(incoming.traceSequence,sink); } catch(Throwable ignored) { }
        try { OemPackageDiagnostics.source(id,incoming.traceSequence); } catch(Throwable ignored) { }
        if(!SourceCatalog.isOem(id) || !followJoined(SourceCatalog.byUi(id))) {
            routeNotice(incoming,FollowDiagnostics.ROUTE_DELIVERY,8); return;
        }
        if(display==null || display.controller!=controller || !oemDisplayCurrent(display,id,true)) {
            routeNotice(incoming,FollowDiagnostics.ROUTE_DELIVERY,10); return;
        }
        if(redundantOemNotice(incoming)) {
            // A qualified same-source notice still orders authority; omit only duplicate clear/getter.
            admitOemDisplay(display); return;
        }
        synchronized(SourceRuntime.class) {
            routeNotice(pendingOem,FollowDiagnostics.ROUTE_DELIVERY,6);
            latestOem=incoming; pendingOem=incoming;
            MAIN.removeCallbacks(OEM_DELIVERY);
        }
        deliverPendingOem();
    }
    /** Diagnostic-only scalar bridge. It never invokes a routing predicate or changes a lease. */
    static void routeTrace(int flow,long sequence,long parent,int event,int reason,int source,
            SelectionGuard.Stamp captured,long capturedExplicit,long observed,int uid,int catalog,int external,int joined,
            int sessions,int playing,int root,int follower,int latest,int lease,int externalSelected) {
        try {
            boolean main=Looper.myLooper()==Looper.getMainLooper();
            RouteChainDiagnostics.context(sequence,parent,main && observation!=null?observation.desktopEpoch:-1,
                    main && observation!=null?observation.diagnosticIntentOrigin():-1,-1);
            FollowDiagnostics.route(flow,sequence,parent,event,reason,source,captured,capturedExplicit,
                    explicitSelectionEpoch,main?cardEpoch():-1,observed,uid,catalog,external,joined,
                    sessions,playing,root,follower,latest,lease,externalSelected);
        } catch(Throwable ignored) { }
    }
    private static void routeNotice(OemNotice notice,int event,int reason) {
        if(notice==null) return;
        int root=-1,live=-1,latest=-1,catalog=-1,joined=-1;
        if(event==FollowDiagnostics.ROUTE_DELIVERY) {
            if(reason==3) root=0;
            if(reason==4) { root=1; live=0; }
            if(reason==5 || reason>=7 && reason<=10) { root=1; live=1; }
            if(reason==7) catalog=0;
            if(reason>=8 && reason<=10) catalog=1;
            if(reason==8) joined=0;
            if(reason==9 || reason==10) joined=1;
            if(reason==9) latest=0;
            if(reason==10) latest=1;
        } else if(event==FollowDiagnostics.ROUTE_COMMIT) { root=1; live=1; latest=latestOem==notice?1:0; catalog=1; joined=1; }
        try { RouteChainDiagnostics.context(notice.traceSequence,0,-1,-1,latestOem==notice?1:0);
            RouteChainDiagnostics.member(notice.traceSequence,catalog,joined); } catch(Throwable ignored) { }
        routeTrace(1,notice.traceSequence,0,event,reason,notice.id,notice.traceStamp,notice.explicitEpoch,notice.at,
                -1,catalog,-1,joined,-1,-1,root,live,latest,-1,-1);
    }
    static void routeOemDecision(OemNotice notice,int id,int reason,int sessions,int playing,boolean external) {
        routeTrace(1,notice==null?0:notice.traceSequence,0,FollowDiagnostics.ROUTE_ARBITRATION,reason,id,
                notice==null?null:notice.traceStamp,notice==null?-1:notice.explicitEpoch,notice==null?-1:notice.at,
                -1,-1,-1,-1,sessions,playing,-1,reason==0?0:1,-1,-1,external?1:0);
    }
    private static void routePublic(long sequence,SourceCatalog.Entry entry,SelectionGuard.Stamp captured,long at,int reason) {
        routeTrace(3,sequence,0,FollowDiagnostics.ROUTE_PUBLIC,reason,entry==null?0:entry.uiId,captured,-1,at,
                -1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1);
    }
    /** Original host getter locals only; never reads the media object again. */
    public static void observeOemPlaying(int source,boolean playing) {
        try { OemMetadataSnapshot.observePlaying(source,playing); } catch(Throwable ignored) { }
    }
    public static boolean dispatchOemInfo(Object sink, Object value) {
        return OemMetadataSnapshot.dispatchNative(sink, value);
    }
    static boolean latestOem(OemNotice notice) { return latestOem == notice && notice.explicitEpoch == explicitSelectionEpoch; }
    static boolean snapshotCurrent(OemNotice notice, SelectionGuard.Stamp stamp, PlaybackSourceFollower caller,
                                   Object owner, View root, Object directory) {
        SelectionGuard.main();
        if (!latestOem(notice) || !SelectionGuard.accepts(stamp) || stamp.uiId != notice.id
                || !followerActive(caller) || holder.get() != owner || card.root != root || helper.get() != directory) return false;
        SourceCatalog.Entry entry = SourceCatalog.byUi(notice.id);
        if (entry == null || !followJoined(entry)) return false;
        try {
            java.util.List<?> rows = (java.util.List<?>) SourceDirectory.field(directory, "iconList");
            return !rows.isEmpty() && ((Integer) SourceDirectory.invoke(rows.get(0), "getMediaSource", new Class<?>[0])).intValue() == notice.id
                    && ((Integer) SourceDirectory.invoke(manager(), "getCurrentMode", new Class<?>[0])).intValue() == notice.id;
        } catch (ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }
    private static void deliverPendingOem() {
        SelectionGuard.main();
        final OemNotice notice;
        synchronized (SourceRuntime.class) { notice = pendingOem; }
        if (notice == null) return;
        long remaining = OEM_PENDING_MS - (android.os.SystemClock.elapsedRealtime() - notice.at);
        // Passive binds may occur between two actual notifications; only a new explicit selection retires them.
        boolean fresh = notice.explicitEpoch == explicitSelectionEpoch;
        int staleReason=remaining<=0?1:!fresh?2:(notice.hadRoot && notice.root.get()!=directoryRoot.get())?3:0;
        try { RouteChainDiagnostics.delivery(notice.traceSequence,staleReason==3?0:remaining>0 && fresh && notice.hadRoot?1:-1,-1); } catch(Throwable ignored) { }
        routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,0);
        if (staleReason!=0) {
            synchronized (SourceRuntime.class) { if (pendingOem == notice) pendingOem = null; }
            routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,staleReason);
            FollowDiagnostics.record(FollowDiagnostics.STALE, notice.id, 0, 0, 0); return;
        }
        PlaybackSourceFollower live = follower;
        if (live == null || !followerActive(live)) {
            try { RouteChainDiagnostics.delivery(notice.traceSequence,-1,0); } catch(Throwable ignored) { }
            routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,4);
            FollowDiagnostics.record(FollowDiagnostics.OEM_PENDING, notice.id, 0, 0, 0);
            synchronized (SourceRuntime.class) {
                if (pendingOem == notice) { MAIN.removeCallbacks(OEM_DELIVERY); MAIN.postDelayed(OEM_DELIVERY, remaining); }
            }
            return;
        }
        synchronized (SourceRuntime.class) {
            try { RouteChainDiagnostics.delivery(notice.traceSequence,-1,1); } catch(Throwable ignored) { }
            if (pendingOem != notice) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,5); return; }
            pendingOem = null;
        }
        SourceCatalog.Entry entry = SourceCatalog.byUi(notice.id);
        if (entry == null) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,7); FollowDiagnostics.record(FollowDiagnostics.NOT_JOINED, notice.id, 0, 0, 0); return; }
        boolean joined=followJoined(entry);
        try { RouteChainDiagnostics.member(notice.traceSequence,1,joined?1:0); } catch(Throwable ignored) { }
        if (!joined) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,8); FollowDiagnostics.record(FollowDiagnostics.NOT_JOINED, notice.id, 0, 0, 0); return; }
        if (!latestOem(notice)) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,9); return; }
        if(notice.displayRequired) {
            if(notice.display==null || notice.display.controller!=notice.manager.get() || !followOemDisplay(notice.display,notice.id)) {
                routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,10); return;
            }
        } else {
            // A local replay has no authority to replace a restored passive display.
            if(restoredFenceCurrent()) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,10); return; }
            // Legacy/unproven local calls retain every existing arbitration gate.
            if (!live.acceptsOem(notice.id, SelectionGuard.externalSelected(),notice)) { routeNotice(notice,FollowDiagnostics.ROUTE_DELIVERY,10); return; }
            if (!followOem(live, notice.id)) { routeNotice(notice,FollowDiagnostics.ROUTE_COMMIT,1); return; }
        }
        routeNotice(notice,FollowDiagnostics.ROUTE_COMMIT,0);
        FollowDiagnostics.record(FollowDiagnostics.OEM_BOUND, notice.id, 0, 0, 0);
        OemMetadataSnapshot.request(notice, SelectionGuard.current(), live, holder.get(), card.root, helper.get());
    }
    static boolean followTokenValid(android.media.session.MediaController actual) {
        PlaybackSourceFollower live = follower;
        return live != null && followerActive(live) && live.permits(actual);
    }
    static void observeOemWait(PlaybackSourceFollower caller) {
        try { RouteChainDiagnostics.tick(); } catch(Throwable ignored) { }
        SelectionGuard.Stamp waiting = oemAwaitingInfo;
        if (!followerActive(caller) || waiting == null || !SelectionGuard.accepts(waiting)) return;
        int reason = android.os.SystemClock.elapsedRealtime() - oemWaitAt >= 10000L
                ? FollowDiagnostics.OEM_INFO_TIMEOUT : FollowDiagnostics.OEM_INFO_WAIT;
        FollowDiagnostics.record(reason, waiting.uiId, 0, 0, 0);
    }
    static void followUnavailable(PlaybackSourceFollower caller) {
        if (!followerActive(caller) || !followedBinding || followedToken == null) return;
        if(browser!=null) browser.returnObservationBeforeRetirement();
        com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
        closeBrowser(); SelectionGuard.reconnect(); cancelSeek(); followedToken = null;
        SourceCapabilities.begin(SelectionGuard.current());
        SourceCapabilities.lyrics(SelectionGuard.current(), "自动跟随等待明确播放会话");
        clear("自动跟随等待明确播放会话");
    }
    /** Passive path: deliberately never delegates to beforeSelect/onPageSelect/setCurrentMode. */
    @SuppressWarnings("unchecked")
    private static void followSelection(SourceCatalog.Entry entry) throws ReflectiveOperationException {
        followSelection(entry,true,null);
    }
    @SuppressWarnings("unchecked")
    private static void followSelection(SourceCatalog.Entry entry,boolean durable,OemDisplayEvent display) throws ReflectiveOperationException {
        followSelection(entry,durable,display,-1L,null);
    }
    @SuppressWarnings("unchecked")
    private static void followSelection(SourceCatalog.Entry entry,boolean durable,OemDisplayEvent display,
            long scanAuthority,SelectionGuard.Stamp scanSelection) throws ReflectiveOperationException {
        StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
        Object h = helper.get();
        java.util.List<Object> rows = (java.util.List<Object>) SourceDirectory.field(h, "iconList");
        if (rows.size() > 128) throw new IllegalStateException("Source list bound");
        Object selectedBean = null;
        for (Object bean : rows) if (bean != null && ((Integer) SourceDirectory.invoke(bean, "getMediaSource", new Class<?>[0])).intValue() == entry.uiId) { selectedBean = bean; break; }
        if (selectedBean == null) throw new IllegalStateException("Source no longer joined");
        if(scanSelection!=null && (scanAuthority!=routeAuthorityEpoch || !SelectionGuard.accepts(scanSelection)))
            throw new IllegalStateException("Global scan no longer current");
        if(display!=null && !oemDisplayCurrent(display,entry.uiId,true)) throw new IllegalStateException("OEM authority no longer current");
        SourceCatalog.Entry previous = SourceCatalog.byUi(SelectionGuard.current().uiId);
        com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
        closeBrowser(); cancelSeek(); followedToken = null; oemAwaitingInfo = null;
        if(display==null) OemMetadataSnapshot.cancel(); else OemMetadataSnapshot.cancelForDisplay(display,entry.uiId);
        explicitRecoverySelection = -1L;
        explicitRecoveryUid = -1; explicitRecoveryUpdated = -1L;
        SelectionGuard.select(entry); followedBinding = true;
        cardLease.selectionRestored=true; OemConnectionRecovery.selected(SelectedObservationOwner.AUTOMATIC);
        if(observation!=null) observation.selected(entry,SelectedObservationOwner.AUTOMATIC);
        com.hozonauto.netahome.dockcard.media.McLyricEngine.onNativeIngress();
        invalidateLyrics(previous, entry);
        clear("等待新音源的实际媒体信息");
        // Reorder only the existing bean before saving. This also works before the adapter is ready.
        rows.remove(selectedBean); rows.add(0, selectedBean);
        if(durable) SourceDirectory.persist(h, entry.uiId, SelectedObservationOwner.AUTOMATIC);
        SourceDirectory.refreshView(h);
        if (!entry.external()) {
            Object manager = manager();
            SourceDirectory.set(manager, "mCurrentMode", Integer.valueOf(entry.uiId));
            SourceDirectory.invoke(manager, "removeMediaInfo", new Class<?>[]{int.class}, entry.uiId);
            card.prepareOem();
            // Real host empty UI is a display fallback, not a synthetic media snapshot or playback request.
            Object owner = holder.get();
            Method empty = owner.getClass().getDeclaredMethod("updateEmptyView", int.class);
            empty.setAccessible(true); empty.invoke(owner, entry.uiId);
            oemWaitAt = android.os.SystemClock.elapsedRealtime(); oemAwaitingInfo = SelectionGuard.current();
            FollowDiagnostics.record(FollowDiagnostics.OEM_INFO_WAIT, entry.uiId, 0, 0, 0);
        }
        SourceBar.refreshOwner();
    }
    static boolean followPublic(PlaybackSourceFollower caller, SourceCatalog.Entry entry,
                                android.media.session.MediaController actual,long capturedAuthority,SelectionGuard.Stamp capturedSelection) {
        SelectionGuard.main();
        if(capturedAuthority!=routeAuthorityEpoch || !SelectionGuard.accepts(capturedSelection)) return false;
        long trace=FollowDiagnostics.nextRouteSequence(), traceAt=android.os.SystemClock.elapsedRealtime();
        SelectionGuard.Stamp traceStamp=SelectionGuard.current();
        if (!followerActive(caller)) { routePublic(trace,entry,traceStamp,traceAt,1); return false; }
        if (!followJoined(entry)) { routePublic(trace,entry,traceStamp,traceAt,2); return false; }
        if (!caller.permits(actual) || capturedAuthority!=routeAuthorityEpoch || !SelectionGuard.accepts(capturedSelection)) { routePublic(trace,entry,traceStamp,traceAt,3); return false; }
        if (followedToken != null && followedToken.equals(actual.getSessionToken()) && browser != null && browser.matchesToken(actual.getSessionToken())) { routePublic(trace,entry,traceStamp,traceAt,4); return true; }
        // Retain an explicit route only when its actual token and current identity match.
        if (!followedBinding && SelectionGuard.current().uiId == entry.uiId && browser != null && browser.matchesToken(actual.getSessionToken())) { routePublic(trace,entry,traceStamp,traceAt,5); return true; }
        // Same selected key belongs to its current intent. Its passive owner handles continuation;
        // follower discovery must not turn a restored/explicit intent into a fresh automatic selection.
        if(observation!=null && observation.selectedIntent(entry)) { observation.cardWaiting(); routePublic(trace,entry,traceStamp,traceAt,6); return false; }
        routePublic(trace,entry,traceStamp,traceAt,0);
        try {
            followSelection(entry,true,null,capturedAuthority,capturedSelection);
            followedToken = actual.getSessionToken();
            SelectionGuard.Stamp stamp = SelectionGuard.current();
            browser = new BrowserSession(context, entry, stamp, new BrowserSession.Sink() {
                @Override public void changed(SelectionGuard.Stamp observed, MediaMetadata value, PlaybackState playback, String reason,
                                              PlaybackFollowDiagnostics.Link link) {
                    boolean accepted=SelectionGuard.accepts(observed);
                    OfflineMusicDiagnostics.Trace trace=PlaybackFollowDiagnostics.trace(observed);
                    diagnosticSink(trace,link,playback,accepted?0:1,1);
                    if (!accepted) return;
                    diagnosticLink=link; diagnosticTrace=trace;
                    if (metadata != value) cancelSeek(); metadata = value; state = playback; status = reason; render();
                }
            });
            browser.connectObserved(actual); render();
            if(!browser.closed() && observation!=null) observation.cardDelegated(browser.continuationSeed());
            boolean accepted=!browser.closed(); routePublic(trace,entry,traceStamp,traceAt,accepted?8:7); return accepted;
        } catch (ReflectiveOperationException | RuntimeException error) {
            routePublic(trace,entry,traceStamp,traceAt,9);
            followUnavailable(caller); FollowDiagnostics.record(FollowDiagnostics.HOST, entry.uiId, 0, 0, 0); return false;
        }
    }
    private static void grantExplicitRecovery(SourceCatalog.Entry entry) {
        explicitRecoverySelection = -1L; explicitRecoveryUid = -1; explicitRecoveryUpdated = -1L;
        if (entry == null || !entry.external() || context == null) return;
        try {
            int uid = SourceAvailability.inspect(context, entry).uid;
            long updated = context.getPackageManager().getPackageInfo(entry.packageName, 0).lastUpdateTime;
            if (uid >= 0 && updated >= 0) {
                explicitRecoveryUid = uid; explicitRecoveryUpdated = updated;
                explicitRecoverySelection = SelectionGuard.current().selectionEpoch;
            }
        } catch (android.content.pm.PackageManager.NameNotFoundException | RuntimeException unavailable) { }
    }
    /** Passive selection commit. Rebinding the same key keeps origin and immutable identity anchors. */
    public static void restoreSelection(int nextId) {
        SelectionGuard.main(); if(!helperLeaseCurrent(cardLease)) {FollowDiagnostics.intent(4,12,nextId,nextId,0,0,0);return;}
        SourceCatalog.Entry entry=SourceCatalog.byUi(nextId);
        if(entry==null && nextId!=0) return;
        SourceCatalog.Entry previous=SourceCatalog.byUi(SelectionGuard.current().uiId);
        if(SelectionGuard.current().uiId==nextId) {
            restoredConnectionSelection(entry);
            if(observation!=null) observation.selected(entry,SelectedObservationOwner.RESTORED);
            FollowDiagnostics.intent(4,10,nextId,nextId,0,0,0);return;
        }
        closeBrowser(); cancelSeek(); followedBinding=false; followedToken=null;
        explicitRecoverySelection=-1; explicitRecoveryUid=-1; explicitRecoveryUpdated=-1;
        SelectionGuard.select(entry);
        restoredConnectionSelection(entry);
        if(observation!=null) observation.selected(entry,SelectedObservationOwner.RESTORED);
        invalidateLyrics(previous,entry); clear(entry==null?"请选择音源":"等待选中应用的媒体会话");
        // A passive bind changes only the live projection; durable intent belongs to real selection commits.
        FollowDiagnostics.intent(4,11,nextId,nextId,0,0,0);
        if(entry!=null && !entry.external() && card!=null) card.prepareOem();
    }
    private static void restoredConnectionSelection(SourceCatalog.Entry entry) {
        cardLease.selectionRestored=projectRestoredOem(entry);
        if(!cardLease.selectionRestored) OemConnectionRecovery.cardReleased();
        OemConnectionRecovery.selected(SelectedObservationOwner.RESTORED);
    }
    /** Direct live OEM projection only; never calls the host's persistence or transport setters. */
    private static boolean projectRestoredOem(SourceCatalog.Entry entry) {
        if(entry==null || entry.external()) return true;
        Object directory=helper.get();
        try {
            if(directory==null || !SourceDirectory.joined(directory,entry)
                    || !SourceDirectory.available(context,entry,SourceDirectory.netease(directory))) return false;
            SourceDirectory.set(manager(),"mCurrentMode",Integer.valueOf(entry.uiId));
            return true;
        } catch(ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }
    static SelectionGuard.Stamp selectedRecoveryStamp(PlaybackSourceFollower caller) {
        SelectionGuard.main(); SelectionGuard.Stamp selected = SelectionGuard.current();
        SourceCatalog.Entry entry = SourceCatalog.byUi(selected.uiId);
        return followerActive(caller) && !followedBinding && explicitRecoverySelection == selected.selectionEpoch
                && entry != null && entry.external() && followJoined(entry)
                && browser != null && browser.expectedUid() == explicitRecoveryUid
                && browser.expectedUpdated() == explicitRecoveryUpdated && browser.recoverableSelection() ? selected : null;
    }
    /** Resume observing the same explicitly selected source. No source selection or player command. */
    static boolean recoverSelected(PlaybackSourceFollower caller, SelectionGuard.Stamp selected,
                                   android.media.session.MediaController actual) {
        SelectionGuard.main();
        if (selected == null || selectedRecoveryStamp(caller) != selected || actual == null) return false;
        SourceCatalog.Entry entry = SourceCatalog.byUi(selected.uiId);
        int previousUid = browser.expectedUid(); long previousUpdated = browser.expectedUpdated(), previousInstalled = browser.expectedInstalled();
        closeBrowser(); cancelSeek();
        SelectionGuard.Stamp connected = SelectionGuard.reconnect(); clear("正在恢复选中音源的媒体会话");
        com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.repair(37, 0,
                com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.capture(connected));
        try {
            browser = new BrowserSession(context, entry, connected, new RecoverySink(), previousUid, previousUpdated, previousInstalled);
            browser.connectSelectedObserved(actual); render();
            if(!browser.closed() && observation!=null) observation.cardDelegated(browser.continuationSeed());
            com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.repair(37, browser.closed() ? 11 : 1,
                    com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.capture(connected));
            return !browser.closed();
        } catch (RuntimeException unavailable) {
            com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.repair(37, 15,
                    com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.capture(connected));
            closeBrowser(); clear("选中音源会话恢复未确认"); return false;
        }
    }
    private static final class RecoverySink implements BrowserSession.Sink {
        @Override public void changed(SelectionGuard.Stamp observed, MediaMetadata value, PlaybackState playback, String reason,
                                      PlaybackFollowDiagnostics.Link link) {
            boolean accepted=SelectionGuard.accepts(observed);
            OfflineMusicDiagnostics.Trace trace=PlaybackFollowDiagnostics.trace(observed);
            diagnosticSink(trace,link,playback,accepted?0:1,2);
            if (!accepted) return;
            diagnosticLink=link; diagnosticTrace=trace;
            boolean trackChanged=browser!=null && browser.restoredDisplay()
                    ?browser.restoredTrackChangedForSink():metadata!=value;
            if (trackChanged) cancelSeek(); metadata = value; state = playback; status = reason; render();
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
        if(!holderLeaseCurrent(owner) || holder.get()!=owner) { continuity(45,10); return true; }
        if (next == 0) {
            beforeSelect(0); // A real empty-choice callback also supersedes a suspended saved intent.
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
            @Override public void changed(SelectionGuard.Stamp observed, MediaMetadata value, PlaybackState playback, String reason,
                                          PlaybackFollowDiagnostics.Link link) {
                boolean accepted=SelectionGuard.accepts(observed);
                OfflineMusicDiagnostics.Trace trace=PlaybackFollowDiagnostics.trace(observed);
                diagnosticSink(trace,link,playback,accepted?0:1,3);
                if (!accepted) { com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(22, 10, com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.capture(observed)); return; }
                diagnosticLink=link; diagnosticTrace=trace;
                if (metadata != value) cancelSeek();
                metadata = value; state = playback; status = reason; render();
            }
        });
        browser.connect(); render();
        if(!browser.closed() && observation!=null) observation.cardDelegated(browser.continuationSeed());
    }
    static boolean acceptObservation(SelectedObservationOwner.Proof proof) {
        SelectionGuard.main();
        if(proof==null || observation!=proof.issuer || !proof.issuer.seedPermitted(proof)
                || !cardLeaseCurrent(proof.card,true) || card==null) return false;
        PlaybackSourceFollower live=follower;
        BrowserSession next=null; boolean accepted=false; SelectionGuard.Stamp attempted=null;
        try {
            boolean display=proof.scope==SelectedObservationOwner.RESTORED_DISPLAY;
            if(!display && !proof.explicitPublic && (live==null || !live.seedContinued(proof))) return false;
            closeBrowser(); cancelSeek();
            SelectionGuard.Stamp before=SelectionGuard.current();
            SelectionGuard.Stamp connected=SelectionGuard.reconnect(); attempted=connected;
            if(!proof.issuer.reconnectProof(proof,before,connected)) return false;
            clear("正在交还选中音源的媒体会话");
            next=new BrowserSession(context,proof.entry,connected,new RecoverySink(),proof.uid,proof.updated,proof.installed);
            browser=next;
            next.connectContinuedObserved(proof);
            boolean qualified=!next.closed() && SelectionGuard.accepts(connected) && proof.issuer.valid(proof,proof.controller)
                    && (display || proof.explicitPublic || live==follower && live.permits(proof.controller));
            if(!qualified) return false;
            if(display) {
                // Same main-thread commit, before attach's deferred first visible publication.
                if(!proof.issuer.valid(proof,proof.controller) || browser!=next || !SelectionGuard.accepts(connected)) return false;
                restoredFence=new RestoredFence(next,proof,connected); routeAuthorityEpoch++;
                if(live!=null) live.restoredDisplayCommitted();
                followedBinding=false; followedToken=null;
                StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
                next.activateRestoredDisplay();
                if(browser!=next || next.closed() || !proof.issuer.valid(proof,proof.controller)) return false;
            } else {
                if(live!=null) live.commitContinued(proof);
                followedBinding=!proof.explicitPublic; followedToken=proof.token;
                next.publishStrictOwner();
            }
            render(); accepted=true; return true;
        } catch(RuntimeException unavailable) { continuity(45,15); return false; }
        finally {
            if(!accepted) {
                try { if(next!=null) next.close(); }
                finally {
                    if(next!=null && browser==next) browser=null;
                    if(restoredFence!=null && restoredFence.route==next) restoredFence=null;
                    if(live!=null) live.clearContinued(proof);
                    proof.issuer.returned(proof);
                    if(SelectionGuard.accepts(attempted) && browser==null && cardLease==proof.card)
                        clear("等待选中音源的媒体会话");
                }
            }
        }
    }
    static boolean delegateCurrent(SelectedObservationOwner caller,BrowserSession route,SelectionGuard.Stamp stamp,CardLease lease) {
        return observation==caller && caller!=null && caller.alive() && lease==cardLease
                && cardLeaseCurrent(lease,true) && holder.get()==lease.holder.get()
                && browser==route && route!=null && !route.closed() && SelectionGuard.accepts(stamp)
                && caller.selectedIntent(SourceCatalog.byUi(stamp.uiId));
    }
    /** Passive compensation for lost callbacks; never starts a Browser, selects a source or controls playback. */
    static void reconcileDelegated(SelectedObservationOwner caller) {
        SelectionGuard.main();
        BrowserSession route=browser; CardLease lease=cardLease; SelectionGuard.Stamp stamp=SelectionGuard.current();
        if(!delegateCurrent(caller,route,stamp,lease)) { if(caller==observation && caller!=null) caller.delegateDiagnostic(9,0,0,0); return; }
        int packed=route.reconcileDelegated(caller,lease),result=packed&255;
        caller.delegateDiagnostic(result,(packed&256)==0?0:1,(packed&512)==0?0:1,route.delegateConfirmation());
        if(!delegateCurrent(caller,route,stamp,lease)) return;
        boolean lost=(result==4 || result==5 || result==6) && route.delegateConfirmation()==2;
        if(!lost && result!=7 && result!=8) return;
        // Keep the current stamp while returning its exact proof. Only the later accepted Owner proof reconnects.
        route.returnObservationBeforeRetirement();
        if(browser!=route || observation!=caller || !SelectionGuard.accepts(stamp)) return;
        route.close(); browser=null; cancelSeek(); followedToken=null;
        clear("等待选中音源的媒体会话");
    }
    /** Retain an established UI token before a later failure returns observation responsibility. */
    static void browserRouteAttached(BrowserSession route,SelectionGuard.Stamp stamp) {
        SelectionGuard.main();
        SelectedObservationOwner owner=observation;
        if(!delegateCurrent(owner,route,stamp,cardLease)) return;
        SelectedObservationOwner.Seed seed=route.continuationSeed();
        if(seed!=null) owner.cardDelegated(seed);
    }

    static void browserRouteFailed(BrowserSession route,SelectedObservationOwner.Proof proof,SelectionGuard.Stamp stamp,boolean destroyed) {
        if(browser!=route || observation==null || !SelectionGuard.accepts(stamp)) return;
        if(proof!=null) {
            observationRouteFailed(proof);
            if(destroyed) observation.tokenDestroyed(proof.token);
        } else observation.uiFailed(destroyed);
    }
    static void observationRouteFailed(SelectedObservationOwner.Proof proof) {
        if(proof!=null && observation==proof.issuer) proof.issuer.returned(proof);
    }
    /** A real same-key explicit action retires the previous UI proof without changing selection. */
    static void explicitObservationUpgraded(SelectedObservationOwner caller) {
        SelectionGuard.main();
        if(observation!=caller) return;
        StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
        BrowserSession previous=browser; browser=null;
        SelectionGuard.reconnect(); followedBinding=false; followedToken=null;
        try { if(previous!=null) previous.close(); }
        finally { cancelSeek(); clear("等待选中音源的媒体会话"); }
    }
    /** Identity reads only; no QQ binding or strict provider is registered here. */
    public static com.hozonauto.netahome.dockcard.media.QqSelectionGuard.Owner strictAppQqOwner() {
        SelectionGuard.main(); return StrictAppSelectionOwner.INSTANCE;
    }
    static long beginStrictAppRoute(BrowserSession route) {
        SelectionGuard.main();
        return browser==route && route!=null && !route.restoredDisplay() && cardLeaseCurrent(cardLease,true) ? StrictAppSelectionOwner.begin(route,SelectionGuard.current(),cardLease)
                : StrictAppSelectionOwner.beginRejected(route,SelectionGuard.current(),cardLease);
    }
    static void commitStrictAppRoute(long ticket,BrowserSession route,Context userContext,SourceCatalog.Entry entry,
            SelectionGuard.Stamp stamp,android.media.session.MediaController actual,int uid,long updated) {
        SelectionGuard.main();
        if(browser!=route || route==null || route.closed() || route.restoredDisplay()) {
            StrictAppSelectionOwner.rejected(StrictAppSelectionOwner.RUNTIME_ROUTE,ticket,route,stamp,cardLease); return;
        }
        if(!followJoined(entry)) {
            StrictAppSelectionOwner.rejected(StrictAppSelectionOwner.RUNTIME_MEMBERSHIP,ticket,route,stamp,cardLease); return;
        }
        StrictAppSelectionOwner.commit(ticket,route,userContext,entry,stamp,actual,uid,updated,cardLease,holder.get());
    }
    private static void closeBrowser() {
        restoredFence=null; restoredSeek=null; MAIN.removeCallbacks(RESTORED_SEEK_TIMEOUT);
        if (browser != null) { browser.close(); browser = null; }
    }
    private static void diagnosticSink(OfflineMusicDiagnostics.Trace trace,PlaybackFollowDiagnostics.Link link,
                                       PlaybackState playback,int gate,int flags) {
        SelectedObservationOwner owner=observation;
        CardLease lease=cardLease;
        PlaybackFollowDiagnostics.record(DIAGNOSTIC_LANE,trace,PlaybackFollowDiagnostics.RUNTIME_SINK,link,0,
                playback,-1,-1,0,gate,flags,owner==null?0:owner.desktopEpoch,lease==null?0:lease.epoch,
                owner==null?0:owner.diagnosticObservationEpoch(),owner==null?0:owner.diagnosticIntentOrigin());
    }
    private static void clear(String reason) {
        metadata = null; state = null; status = reason;
        diagnosticLink=null; diagnosticTrace=PlaybackFollowDiagnostics.trace(SelectionGuard.current());
        diagnosticSink(diagnosticTrace,null,null,0,4);
        if (card != null) card.clear();
        render();
        SourceBar.refreshOwner();
    }
    private static void render() {
        SelectionGuard.Stamp diagnosticRenderStamp=SelectionGuard.current();
        SourceCatalog.Entry entry = SourceCatalog.byUi(diagnosticRenderStamp.uiId);
        if (card != null && SelectionGuard.emptySelected()) {
            com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
            card.clear();
        }
        if (card != null && entry != null && entry.external()) {
            com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
            SelectedObservationOwner diagnosticOwner=observation;
            CardLease diagnosticCard=cardLease;
            card.external(entry, metadata, state, status,diagnosticLink,
                    diagnosticTrace==null?PlaybackFollowDiagnostics.trace(diagnosticRenderStamp):diagnosticTrace,
                    diagnosticOwner==null?0:diagnosticOwner.desktopEpoch,diagnosticCard==null?0:diagnosticCard.epoch,
                    diagnosticOwner==null?0:diagnosticOwner.diagnosticObservationEpoch(),
                    diagnosticOwner==null?0:diagnosticOwner.diagnosticIntentOrigin());
            card.netaControls(entry, browser == null ? NetaControlState.UNKNOWN : browser.netaState());
            com.hozonauto.netahome.dockcard.media.McLyricEngine.refreshExternal();
        }
        SourcePicker.refreshStatus();
    }
    static String capabilitySummary(SourceCatalog.Entry entry) {
        return context == null ? "启动／媒体／控制／歌词：等待初始化" : SourceCapabilities.describe(context, entry);
    }
    /** Main-thread lyric status changes refresh metadata fallback and an open picker. */
    public static void refreshExternalStatus() { SelectionGuard.main(); if (SelectionGuard.externalSelected()) render(); }

    static void refreshNetaControls(SelectionGuard.Stamp observed) {
        SelectionGuard.main();
        if (!SelectionGuard.accepts(observed) || card == null || !card.root.isAttachedToWindow()) return;
        SourceCatalog.Entry entry = SourceCatalog.byUi(observed.uiId);
        if (entry != null && NetaControls.PACKAGE.equals(entry.packageName))
            card.netaControls(entry, browser == null ? NetaControlState.UNKNOWN : browser.netaState());
    }
    public static boolean renderExternal(Object owner) {
        if (!SelectionGuard.externalSelected() && !SelectionGuard.emptySelected()) {
            OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_HOLDER_GATE,0,-1,-1); return false;
        }
        if (!holderLeaseCurrent(owner)) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_HOLDER_GATE,1,-1,0); continuity(45,10); return true; }
        if (holder.get()!=owner) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_HOLDER_GATE,3,-1,1); continuity(45,10); return true; }
        OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_HOLDER_GATE,2,-1,1); render(); return true;
    }
    public static boolean handleClick(Object owner, View view) {
        SelectionGuard.main();
        if (!holderLeaseCurrent(owner) || holder.get()!=owner || !viewOriginCurrent(view)) { continuity(45,10); return true; }
        if (!SelectionGuard.externalSelected() && !SelectionGuard.emptySelected()) return false;
        if (card == null || SelectionGuard.emptySelected()) return true;
        if (card.isRootOrCover(view)) {
            SourceCatalog.Entry selected=SourceCatalog.byUi(SelectionGuard.current().uiId); grantExplicitRecovery(selected);
            if(observation!=null) observation.selected(selected,SelectedObservationOwner.EXPLICIT);
            open(SelectionGuard.current().uiId);
        }
        else if (browser!=null && browser.restoredDisplay()) {
            BrowserSession route=browser;
            if(!route.displayCurrent()) return true;
            int command=card.is(view,"dock_card_btn_play_pause")?route.liveToggleCommand()
                    :card.is(view,"dock_card_btn_next")?NEXT:card.is(view,"dock_card_btn_previous")?PREVIOUS
                    :card.is(view,"dock_card_btn_loop")?UI_MODE:card.is(view,"dock_card_btn_list")?UI_FAVORITE:0;
            if(command==0) return true;
            UiControlProof proof=new UiControlProof(route,owner,view,command,0);
            if(command==UI_MODE || command==UI_FAVORITE) route.netaClick(command==UI_FAVORITE,proof);
            else route.command(command,0,proof);
        }
        else if (card.is(view, "dock_card_btn_play_pause")) control(SelectionGuard.current().uiId,
                state != null && state.getState() == PlaybackState.STATE_PLAYING ? PAUSE : PLAY, 0);
        else if (card.is(view, "dock_card_btn_next")) control(SelectionGuard.current().uiId, NEXT, 0);
        else if (card.is(view, "dock_card_btn_previous")) control(SelectionGuard.current().uiId, PREVIOUS, 0);
        else if (card.is(view, "dock_card_btn_loop") || card.is(view, "dock_card_btn_list")) {
            if (browser != null) browser.netaClick(card.is(view, "dock_card_btn_list"));
        }
        return true;
    }
    public static boolean beginSeekFor(Object owner,SeekBar view) {
        SelectionGuard.main();
        if(!holderLeaseCurrent(owner) || !viewOriginCurrent(view) || card==null) return false;
        restoredSeek=null; MAIN.removeCallbacks(RESTORED_SEEK_TIMEOUT);
        if(browser!=null && browser.restoredDisplay()) {
            if(holder.get()!=owner || !card.is(view,"seek_bar") || !browser.displayCurrent()) return false;
            restoredSeek=new SeekGesture(browser,owner,view); MAIN.postDelayed(RESTORED_SEEK_TIMEOUT,30000L);
        }
        seekLease=cardLease; seekView=new WeakReference<View>(view); beginSeek(); return true;
    }
    /** p3 is the real framework fromUser value; no gesture is minted by a progress callback. */
    public static void noteSeekFromUser(Object owner,SeekBar view,int progress,boolean fromUser) {
        SelectionGuard.main();
        SeekGesture gesture=restoredSeek;
        if(!fromUser || gesture==null) return;
        if(!gesture.current(owner,view) || progress<0 || progress>view.getMax()) { cancelSeek(); return; }
        gesture.fromUser=true; gesture.progress=progress;
    }
    public static boolean finishSeekFor(Object owner,SeekBar view) {
        SelectionGuard.main();
        if(seekLease!=cardLease || seekView.get()!=view || cardLease==null
                || cardLease.holder.get()!=owner) return true;
        if(!holderLeaseCurrent(owner) || !viewOriginCurrent(view) || !SelectionGuard.accepts(seekOrigin)) {
            cancelSeek(); return true;
        }
        SeekGesture gesture=restoredSeek;
        if(gesture!=null || browser!=null && browser.restoredDisplay()) {
            boolean qualified=gesture!=null && gesture.current(owner,view) && gesture.fromUser
                    && gesture.progress>=0 && gesture.progress<=view.getMax() && gesture.progress==view.getProgress();
            restoredSeek=null;
            UiControlProof proof=qualified?new UiControlProof(gesture.route,owner,view,SEEK,gesture.progress):null;
            cancelSeek();
            if(qualified && proof.trackEpoch==gesture.trackEpoch) gesture.route.command(SEEK,gesture.progress,proof);
            return true;
        }
        seekLease=null; seekView.clear(); return finishSeek(view);
    }
    private static void beginSeek() { SelectionGuard.main(); seekOrigin = SelectionGuard.current(); }
    static boolean dragging() { return seekOrigin != null && SelectionGuard.accepts(seekOrigin); }
    private static void cancelSeek() {
        seekOrigin = null; seekLease=null; seekView.clear(); restoredSeek=null; MAIN.removeCallbacks(RESTORED_SEEK_TIMEOUT);
        Object owner = holder.get();
        try { if (owner != null) SourceDirectory.set(owner, "isDragSeekBar", false); }
        catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
    private static boolean finishSeek(SeekBar seek) {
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
        if (info == null) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,1,0,-1); com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(25,11,com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.current()); return false; }
        if (SelectionGuard.externalSelected()) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,2,0,-1); return false; }
        try {
            int id=((Integer) SourceDirectory.invoke(info, "getSourceType", new Class<?>[0])).intValue();
            boolean allowed=allowOemMetadata(id);
            OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,allowed?0:3,id,-1);
            SelectionGuard.Stamp waiting = oemAwaitingInfo;
            if (allowed && waiting != null && waiting.uiId == id && SelectionGuard.accepts(waiting)) {
                // Ingress receipt only: the original host still owns cache population and UI delivery.
                oemAwaitingInfo = null;
                FollowDiagnostics.record(FollowDiagnostics.OEM_INFO_ACCEPTED, id, 0, 0, 0);
            }
            com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(25,allowed?1:10,com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.source(id));
            return allowed;
        }
        catch (ReflectiveOperationException error) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,4,0,-1); return false; }
    }
    private static Object manager() throws ReflectiveOperationException {
        return Class.forName("com.hozonauto.netahome.dockcard.media.MediaManager").getMethod("getInstance").invoke(null);
    }
    private static void registerPackages() {
        if (context == null || receiverRegistered || observation==null) return;
        packages=new PackageReceiver(observation.desktopEpoch);
        IntentFilter filter = new IntentFilter();
        filter.addAction(Intent.ACTION_PACKAGE_ADDED); filter.addAction(Intent.ACTION_PACKAGE_REMOVED);
        filter.addAction(Intent.ACTION_PACKAGE_REPLACED); filter.addAction(Intent.ACTION_PACKAGE_CHANGED); filter.addDataScheme("package");
        if (Build.VERSION.SDK_INT >= 33) context.registerReceiver(packages, filter, Context.RECEIVER_NOT_EXPORTED);
        else context.registerReceiver(packages, filter);
        receiverRegistered = true;
    }
    private static void unregisterPackages() {
        if (receiverRegistered) { context.unregisterReceiver(packages); receiverRegistered = false; packages=null; }
    }
}
