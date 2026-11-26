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
    private static final long[] NATIVE_ORDERS = new long[11];
    private static final Packet[] WAITING_NATIVE = new Packet[11];
    // Ten fixed source slots, populated only after main-thread real content qualification.
    private static final Packet[] RECENT_NATIVE = new Packet[11];
    // Carried only by exact passive commits; any unrecorded stamp change retires the cached receipts.
    private static SelectionGuard.Stamp recentNativeStamp;
    private static void alignRecentNative(SelectionGuard.Stamp stamp) {
        if(recentNativeStamp!=stamp) {
            java.util.Arrays.fill(RECENT_NATIVE,null); recentNativeStamp=stamp;
        }
    }
    private static Request active;
    private static Result pendingResult;
    private static Packet pendingNative;
    private static boolean resultPosted, nativePosted;
    // Only the main thread reads these; replay traverses the original OEM callback exactly once.
    private static Object replayValue, replayCallback;
    private static long replaySequence,replayParent,replayAt;
    private static int replaySource;
    private static SelectionGuard.Stamp replayStamp;
    private static void trace(long seq,long parent,int event,int reason,int id,SelectionGuard.Stamp stamp,long at) {
        SourceRuntime.routeTrace(2,seq,parent,event,reason,id,stamp,-1,at,
                -1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1);
    }
    static void traceGate(int event,int reason,int source,int lease) {
        try {
            boolean context=Looper.myLooper()==Looper.getMainLooper() && replaySequence!=0;
            SourceRuntime.routeTrace(2,context?replaySequence:FollowDiagnostics.nextRouteSequence(),context?replayParent:0,
                    event,reason,event==FollowDiagnostics.ROUTE_HOLDER_GATE?(context?replaySource:0):source,
                    context?replayStamp:SelectionGuard.current(),-1,context?replayAt:SystemClock.elapsedRealtime(),
                    -1,-1,-1,-1,-1,-1,-1,-1,-1,lease,-1);
        } catch(Throwable ignored) { }
    }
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
            synchronized (LOCK) {
                packet = pendingNative; pendingNative = null; nativePosted = false;
                if(packet!=null && packet.display!=null && packet.nativeOrder==NATIVE_ORDERS[packet.id]
                        && packet.revision==REVISIONS[packet.id]) {
                    // A retained real arrival delivers after the notice requested its snapshot.
                    // Retire that older getter result at actual delivery, using the existing revision contract.
                    packet.revision=new Object(); REVISIONS[packet.id]=packet.revision;
                }
            }
            deliverNative(packet);
        }
    };
    private OemMetadataSnapshot() { }
    private static int source(Object value) throws ReflectiveOperationException {
        return ((Integer) SourceDirectory.invoke(value, "getSourceType", new Class<?>[0])).intValue();
    }
    /** Marshal real metadata before its legacy gate/cache writes, closing clear-vs-Binder mutation races. */
    static boolean dispatchNative(Object callback, Object value) {
        if (value == null) { trace(FollowDiagnostics.nextRouteSequence(),0,FollowDiagnostics.ROUTE_META_IN,1,0,null,-1); return false; } // Original null diagnostic remains authoritative.
        final boolean main = Looper.myLooper() == Looper.getMainLooper();
        if (main && replayCallback == callback && replayValue == value) return false;
        final long sequence=FollowDiagnostics.nextRouteSequence();
        final int id;
        try { id = source(value); }
        catch (ReflectiveOperationException | RuntimeException invalid) { trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,2,0,null,-1); return false; }
        if (!SourceCatalog.isOem(id)) { trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,3,id,null,-1); return false; }
        try { OemPackageDiagnostics.metadata(id,value,sequence); } catch(Throwable ignored) { }
        if(SourceRuntime.oemDisplayProofRequired(callback,1)) {
            final SourceRuntime.OemDisplayEvent display=SourceRuntime.captureOemDisplay(callback,1);
            if(display==null) { trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,4,id,SelectionGuard.current(),-1); return true; }
            boolean playing=false;
            try { playing=Boolean.TRUE.equals(SourceDirectory.invoke(value,"isPlayState",new Class<?>[0])); }
            catch(ReflectiveOperationException | RuntimeException unavailable) { }
            final boolean rawPlaying=playing;
            final Object realCallback=callback, realValue=value; final int realId=id; final long realSequence=sequence;
            SourceRuntime.enqueueOemDisplay(display,id,rawPlaying,new Runnable() {
                @Override public void run() { dispatchReal(realCallback,realValue,realId,realSequence,display,rawPlaying); }
            });
            return true;
        }
        int diagnosticGate=-1;
        try {
        final Packet packet;
        synchronized (LOCK) {
            Object revision = new Object(); REVISIONS[id] = revision;
            if (!SourceRuntime.allowOemMetadata(id)) { diagnosticGate=4; trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,4,id,SelectionGuard.current(),-1); return true; }
            packet = new Packet(callback, value, id, SelectionGuard.current(), revision,sequence);
            diagnosticGate=0;
            trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,0,id,packet.stamp,packet.at);
            if (!main) {
                if(pendingNative!=null) trace(pendingNative.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,6,pendingNative.id,pendingNative.stamp,pendingNative.at);
                pendingNative = packet;
                if (!nativePosted) { nativePosted = true; MAIN.post(NATIVE_DELIVERY); }
                return true;
            }
        }
        // Synchronous delivery uses the same replay guard, so the original body still runs exactly once.
        deliverNative(packet);
        return true;
        } finally {
            // Runs after original Packet timestamp/publication, and after leaving the revision monitor.
            if(diagnosticGate>=0) try { RouteChainDiagnostics.metadata(sequence,id,-1,diagnosticGate,0); } catch(Throwable ignored) { }
        }
    }
    /** No Binder-side directory reads or order/revision/slot mutations for this path. */
    private static void dispatchReal(Object callback,Object value,int id,long sequence,SourceRuntime.OemDisplayEvent display,boolean rawPlaying) {
        SelectionGuard.main();
        final boolean sourceProof=SourceRuntime.oemDisplayCurrent(display,id,rawPlaying);
        final boolean contentOnly=!sourceProof && SourceRuntime.oemContentCurrent(display,id);
        if((!sourceProof && !contentOnly) || !SourceRuntime.followJoined(SourceCatalog.byUi(id))
                || contentOnly && !SourceRuntime.allowOemMetadata(id)) {
            trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,4,id,SourceRuntime.oemDisplayStamp(display),SourceRuntime.oemDisplayReceived(display)); return;
        }
        // Source authority and source-local content order are independent.
        // A newer pause may retire this content while its real raw=true still orders source following.
        final boolean sourceAuthority=sourceProof && rawPlaying;
        if(sourceAuthority) SourceRuntime.admitOemDisplay(display);
        final boolean olderContent;
        synchronized(LOCK) { olderContent=SourceRuntime.oemDisplayOrder(display)<NATIVE_ORDERS[id]; }
        if(olderContent) {
            // Stale playing content cannot draw, but qualified real authority must realize its source.
            if(sourceAuthority) SourceRuntime.followOemDisplay(display,id);
            trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,5,id,SelectionGuard.current(),-1); return;
        }
        final Packet packet;
        synchronized(LOCK) {
            long order=SourceRuntime.oemDisplayOrder(display);
            Object revision=new Object();
            packet=new Packet(callback,value,id,SelectionGuard.current(),revision,sequence,display,rawPlaying,sourceAuthority,order);
            if(!SourceRuntime.allowOemMetadata(id) && !rawPlaying) {
                // A content-only exception never enters an unselected source's waiting slot.
                if(contentOnly) return;
                // Bounded parked real data: cannot select, supersede a source or displace another source's packet.
                if(WAITING_NATIVE[id]==null || WAITING_NATIVE[id].nativeOrder<order) WAITING_NATIVE[id]=packet;
                trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,4,id,packet.stamp,packet.at); return;
            }
            NATIVE_ORDERS[id]=order; REVISIONS[id]=revision;
            alignRecentNative(SelectionGuard.current()); RECENT_NATIVE[id]=packet;
            if(WAITING_NATIVE[id]!=null && WAITING_NATIVE[id].nativeOrder<=order) WAITING_NATIVE[id]=null;
        }
        trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,0,id,packet.stamp,packet.at);
        deliverNative(packet);
    }
    /** A notice restores latest qualified content; a playing metadata commit still requires newer content. */
    static void restoreForDisplay(SourceRuntime.OemDisplayEvent authority,int id,
                                  SelectionGuard.Stamp before,SelectionGuard.Stamp selected) {
        SelectionGuard.main();
        if(!SourceRuntime.oemContentCommitCurrent(authority,id,before,selected)) return;
        final Packet packet;
        synchronized(LOCK) {
            if(recentNativeStamp!=before) { alignRecentNative(selected); return; }
            recentNativeStamp=selected; packet=RECENT_NATIVE[id];
            if(packet==null || NATIVE_ORDERS[id]!=packet.nativeOrder || REVISIONS[id]!=packet.revision) return;
        }
        if(packet.display==null || !SourceRuntime.oemDisplayIsNotice(authority)
                    && packet.stamp!=SourceRuntime.oemDisplayStamp(packet.display)
                || !SourceRuntime.oemContentRestoreCurrent(packet.display,authority,id,before,selected)) return;
        try {
            if(source(packet.value)!=id
                    || Boolean.TRUE.equals(SourceDirectory.invoke(packet.value,"isPlayState",new Class<?>[0]))!=packet.rawPlaying) return;
        } catch(ReflectiveOperationException | RuntimeException unavailable) { return; }
        synchronized(LOCK) {
            if(recentNativeStamp!=selected || RECENT_NATIVE[id]!=packet
                    || NATIVE_ORDERS[id]!=packet.nativeOrder || REVISIONS[id]!=packet.revision) return;
            // The existing retained-packet runnable already owns delivery of this exact receipt.
            if(pendingNative==packet) return;
            packet.revision=new Object(); REVISIONS[id]=packet.revision;
        }
        com.hozonauto.netahome.dockcard.media.McLyricEngine.NativeMetadataPause pause=
                com.hozonauto.netahome.dockcard.media.McLyricEngine.captureNativeMetadataPause(packet.value,packet.at,selected);
        if(!SourceRuntime.oemContentRestoreCurrent(packet.display,authority,id,before,selected)
                || !invokeTraced(packet.callback,packet.value,packet.traceSequence,0,id,selected,packet.at)) return;
        synchronized(LOCK) {
            if(SelectionGuard.accepts(selected) && recentNativeStamp==selected && RECENT_NATIVE[id]==packet
                    && NATIVE_ORDERS[id]==packet.nativeOrder && REVISIONS[id]==packet.revision)
                com.hozonauto.netahome.dockcard.media.McLyricEngine.acceptNativeMetadataPause(pause);
        }
    }
    private static void deliverNative(Packet packet) {
        if (packet == null) return;
        if (!SourceRuntime.oemMetadataStampCurrent(packet.display,packet.id,packet.stamp,packet.sourceAuthority)) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,1,packet.id,packet.stamp,packet.at); return; }
        long age = SystemClock.elapsedRealtime() - packet.at;
        if (age < 0 || age > DEADLINE_MS) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,3,packet.id,packet.stamp,packet.at); return; }
        synchronized (LOCK) { if (REVISIONS[packet.id] != packet.revision || packet.nativeOrder>0 && packet.nativeOrder!=NATIVE_ORDERS[packet.id]) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,4,packet.id,packet.stamp,packet.at); return; } }
        final boolean sourceProof=packet.sourceAuthority && SourceRuntime.oemDisplayCurrent(packet.display,packet.id,true);
        final boolean contentProof=packet.display!=null && SourceRuntime.oemContentCurrent(packet.display,packet.id);
        if(packet.display!=null && ((!sourceProof && !contentProof)
                || !SourceRuntime.followJoined(SourceCatalog.byUi(packet.id)))) {
            trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,2,packet.id,packet.stamp,packet.at); return;
        }
        if(!SourceRuntime.allowOemMetadata(packet.id)
                && !(sourceProof && SourceRuntime.followOemDisplay(packet.display,packet.id))) {
            trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,2,packet.id,packet.stamp,packet.at); return;
        }
        if(sourceProof && SourceRuntime.oemDisplayCurrent(packet.display,packet.id,true)) SourceRuntime.admitOemDisplay(packet.display);
        // Following may retain newer same-source content; recheck before drawing this older packet.
        synchronized(LOCK) {
            if(REVISIONS[packet.id]!=packet.revision || packet.nativeOrder>0 && packet.nativeOrder!=NATIVE_ORDERS[packet.id]) return;
        }
        SelectionGuard.Stamp delivered=SelectionGuard.current();
        // Recheck the selected target and real identity after any source publication, before drawing.
        if(packet.display!=null && (!SourceRuntime.oemContentCurrent(packet.display,packet.id)
                || !SourceRuntime.followJoined(SourceCatalog.byUi(packet.id)))) return;
        // Preserve the existing pause predicate for a real packet retained across exactly one source commit.
        com.hozonauto.netahome.dockcard.media.McLyricEngine.NativeMetadataPause pause=packet.pause;
        if(packet.display!=null && !SelectionGuard.accepts(packet.stamp))
            pause=com.hozonauto.netahome.dockcard.media.McLyricEngine.captureNativeMetadataPause(packet.value,packet.at,delivered);
        if (!invokeTraced(packet.callback,packet.value,packet.traceSequence,0,packet.id,delivered,packet.at)) return;
        trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,0,packet.id,packet.stamp,packet.at);
        synchronized (LOCK) {
            if (REVISIONS[packet.id] != packet.revision || packet.nativeOrder>0 && packet.nativeOrder!=NATIVE_ORDERS[packet.id]) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,5,packet.id,packet.stamp,packet.at); return; }
            com.hozonauto.netahome.dockcard.media.McLyricEngine.acceptNativeMetadataPause(pause);
        }
    }
    /** Preserve latest source content across one exact same-source publication, independently of notice order. */
    static void cancelForDisplay(SourceRuntime.OemDisplayEvent committing,int id) {
        SelectionGuard.main();
        synchronized(LOCK) {
            alignRecentNative(SelectionGuard.current());
            Packet keep=WAITING_NATIVE[id];
            boolean retain=keep!=null && keep.nativeOrder>NATIVE_ORDERS[id]
                    && SourceRuntime.oemRetainedContentCurrent(keep.display,committing,id,keep.stamp);
            if(retain) WAITING_NATIVE[id]=null;
            cancel(true);
            if(retain) {
                NATIVE_ORDERS[id]=keep.nativeOrder; REVISIONS[id]=keep.revision; RECENT_NATIVE[id]=keep;
                pendingNative=keep; nativePosted=true; MAIN.post(NATIVE_DELIVERY);
            }
        }
    }
    static void cancel() { cancel(false); }
    private static void cancel(boolean keepRecent) {
        SelectionGuard.main();
        synchronized (LOCK) {
            if (active != null) { trace(active.traceSequence,active.notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,3,active.notice.id,active.stamp,active.at); active.expired = true; MAIN.removeCallbacks(active.timeout); }
            if(pendingNative!=null) trace(pendingNative.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,7,pendingNative.id,pendingNative.stamp,pendingNative.at);
            for(int id=1;id<WAITING_NATIVE.length;id++) {
                Packet waiting=WAITING_NATIVE[id];
                if(waiting!=null) trace(waiting.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,7,id,waiting.stamp,waiting.at);
                WAITING_NATIVE[id]=null;
                if(!keepRecent) RECENT_NATIVE[id]=null;
            }
            if(!keepRecent) recentNativeStamp=null;
            active = null; WORKER.getQueue().clear(); pendingResult = null;
            pendingNative = null; resultPosted = false; nativePosted = false;
            MAIN.removeCallbacks(RESULT_DELIVERY); MAIN.removeCallbacks(NATIVE_DELIVERY);
        }
    }
    static void request(SourceRuntime.OemNotice notice, SelectionGuard.Stamp stamp, PlaybackSourceFollower follower,
                        Object owner, View root, Object directory) {
        SelectionGuard.main();
        if (!SourceRuntime.snapshotCurrent(notice, stamp, follower, owner, root, directory)) {
            trace(FollowDiagnostics.nextRouteSequence(),notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,4,notice.id,stamp,-1); return;
        }
        final Request request;
        try { request = new Request(notice, stamp, follower, owner, root, directory); }
        catch (ReflectiveOperationException | RuntimeException unavailable) {
            trace(FollowDiagnostics.nextRouteSequence(),notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,5,notice.id,stamp,-1);
            FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, notice.id, 0, 0, 0); return;
        }
        synchronized (LOCK) {
            if (active != null) { trace(active.traceSequence,active.notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,14,active.notice.id,active.stamp,active.at); active.expired = true; MAIN.removeCallbacks(active.timeout); }
            WORKER.getQueue().clear(); active = request;
            request.revision = REVISIONS[notice.id];
            MAIN.postDelayed(request.timeout, DEADLINE_MS);
            try { WORKER.execute(request); }
            catch (RuntimeException busy) {
                request.expired = true; active = null; MAIN.removeCallbacks(request.timeout);
                trace(request.traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,6,notice.id,stamp,request.at);
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, notice.id, 0, 0, 0); return;
            }
        }
        trace(request.traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,0,notice.id,stamp,request.at);
        FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_REQUEST, notice.id, 0, 0, 0);
    }
    private static boolean invokeTraced(Object callback,Object value,long sequence,long parent,int id,SelectionGuard.Stamp stamp,long at) {
        long oldSequence=replaySequence,oldParent=replayParent,oldAt=replayAt;
        int oldSource=replaySource; SelectionGuard.Stamp oldStamp=replayStamp;
        replaySequence=sequence; replayParent=parent; replaySource=id; replayStamp=stamp; replayAt=at;
        try {
            boolean result=invokeCallback(callback,value);
            trace(sequence,parent,FollowDiagnostics.ROUTE_META_REPLAY,result?0:1,id,stamp,at);
            return result;
        } finally { replaySequence=oldSequence; replayParent=oldParent; replaySource=oldSource; replayStamp=oldStamp; replayAt=oldAt; }
    }
    static void observePlaying(int source,boolean playing) {
        try { RouteChainDiagnostics.metadata(replaySequence,source,playing?1:0,-1,replayParent==0?0:1); }
        catch(Throwable ignored) { }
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
        final Object callback, value; Object revision; final int id; final SelectionGuard.Stamp stamp;
        final SourceRuntime.OemDisplayEvent display; final boolean rawPlaying,sourceAuthority; final long nativeOrder;
        final long at;
        final com.hozonauto.netahome.dockcard.media.McLyricEngine.NativeMetadataPause pause;
        final long traceSequence;
        Packet(Object sink, Object info, int source, SelectionGuard.Stamp captured, Object sequence,long diagnosticSequence) {
            this(sink,info,source,captured,sequence,diagnosticSequence,null,false,false,0L);
        }
        Packet(Object sink,Object info,int source,SelectionGuard.Stamp captured,Object sequence,long diagnosticSequence,
               SourceRuntime.OemDisplayEvent proof,boolean playing,boolean authority,long order) {
            display=proof; rawPlaying=playing; sourceAuthority=authority; nativeOrder=order;
            at=proof==null?SystemClock.elapsedRealtime():SourceRuntime.oemDisplayReceived(proof);
            callback = sink; value = info; id = source; stamp = captured; revision = sequence; traceSequence=diagnosticSequence;
            pause = com.hozonauto.netahome.dockcard.media.McLyricEngine.captureNativeMetadataPause(info, at, stamp);
        }
    }
    private static final class Result {
        final Request request; final Object value; final boolean failed;
        Result(Request origin, Object info, boolean error) { request = origin; value = info; failed = error; }
    }
    private static final class Request implements Runnable {
        final SourceRuntime.OemNotice notice; final SelectionGuard.Stamp stamp;
        final long traceSequence=FollowDiagnostics.nextRouteSequence();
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
                trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,1,notice.id,stamp,at);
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
                    || SystemClock.elapsedRealtime() - at >= DEADLINE_MS) {
                trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,13,notice.id,stamp,at); return;
            }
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
                trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,7,notice.id,stamp,at);
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
            }
            try {
                Object controller = manager.get(); Object sink = callback.get();
                if (controller == null || sink == null || SourceDirectory.field(controller, "mIAudioSourceCallback") != sink
                        || SourceDirectory.field(controller, "mIMediaSourceCommonCMDAidlInterface") != remote
                        || !((Boolean) SourceDirectory.field(controller, "mediaConnected")).booleanValue() || !binder.isBinderAlive()) {
                    trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,8,notice.id,stamp,at);
                    FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
                }
                if (failed || value == null) {
                    trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,9,notice.id,stamp,at);
                    FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, notice.id, 0, 0, 0); return;
                }
                if (source(value) != notice.id) {
                    trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,10,notice.id,stamp,at);
                    FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
                }
                // Keep the revision lock through ingress; a later native arrival wins instead of being overwritten.
                synchronized (LOCK) {
                    if (revision != REVISIONS[notice.id] || !SourceRuntime.latestOem(notice)) {
                        trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,11,notice.id,stamp,at);
                        FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_STALE, notice.id, 0, 0, 0); return;
                    }
                    if (!invokeTraced(sink,value,traceSequence,notice.traceSequence,notice.id,stamp,at)) return;
                }
                trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,2,notice.id,stamp,at);
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_ACCEPTED, notice.id, 0, 0, 0);
            } catch (ReflectiveOperationException | RuntimeException unavailable) {
                trace(traceSequence,notice.traceSequence,FollowDiagnostics.ROUTE_SNAPSHOT,12,notice.id,stamp,at);
                FollowDiagnostics.record(FollowDiagnostics.OEM_SNAPSHOT_FAILED, notice.id, 0, 0, 0);
            }
        }
    }
}
