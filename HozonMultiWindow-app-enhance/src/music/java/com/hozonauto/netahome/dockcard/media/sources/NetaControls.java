package com.hozonauto.netahome.dockcard.media.sources;

import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.media.session.MediaController;
import android.media.session.MediaSessionManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.util.List;
import java.util.UUID;

/** Candidate CONTROL adapter. A RESULT is untrusted acknowledgement, never state or permission. */
final class NetaControls {
    static final String PACKAGE="io.neta.music", ACTION="io.neta.music.action.CONTROL";
    private static final String RECEIVER=PACKAGE+".playback.PlaybackBroadcastReceiver";
    private static long nextBinding;
    private final Context context;
    private final SourceCatalog.Entry entry;
    private final SelectionGuard.Stamp stamp;
    private final MediaController controller;
    private final int uid;
    private final long updated,binding=++nextBinding;
    private final Handler main=new Handler(Looper.getMainLooper());
    private final String replyAction,processNonce=UUID.randomUUID().toString();
    private MediaSessionManager manager;
    private boolean closed,sessionDestroyed,registered,callbackRegistered,listening,endpoint,queriesStarted;
    private long trackGeneration,sequence,presentedTrackGeneration;
    private NetaControlState state=NetaControlState.UNKNOWN;
    private NetaControlState presented=NetaControlState.UNKNOWN;
    private Pending pending;
    private static final class Pending {
        final String id,command,track,mode;
        final long generation,sequence,deadline;
        final int favorite,code;
        Pending(String id,String command,NetaControlState before,long generation,long sequence,int code,String mode,int favorite) {
            this.id=id;this.command=command;track=before.track;this.generation=generation;this.sequence=sequence;
            this.code=code;this.mode=mode;this.favorite=favorite;deadline=SystemClock.elapsedRealtime()+3000L;
        }
    }
    private final Runnable timeout=new Runnable(){@Override public void run(){
        Pending p=pending;if(p==null)return;
        if(SystemClock.elapsedRealtime()<p.deadline){main.postDelayed(this,p.deadline-SystemClock.elapsedRealtime());return;}
        log(NetaControlDiagnostics.TIMEOUT,NetaControlDiagnostics.EXPIRED,p.code);finish();
    }};
    private final BroadcastReceiver receiver=new BroadcastReceiver(){@Override public void onReceive(Context ignored,Intent intent){receive(intent);}};
    private final MediaController.Callback callback=new MediaController.Callback(){
        @Override public void onMetadataChanged(android.media.MediaMetadata ignored){refresh(true);}
        @Override public void onSessionDestroyed(){sessionDestroyed=true;invalidate(NetaControlDiagnostics.SESSION);}
    };
    private final MediaSessionManager.OnActiveSessionsChangedListener listener=new MediaSessionManager.OnActiveSessionsChangedListener(){
        @Override public void onActiveSessionsChanged(List<MediaController> ignored){if(!gate())invalidate(NetaControlDiagnostics.SESSION);}
    };
    NetaControls(Context context,SourceCatalog.Entry entry,SelectionGuard.Stamp stamp,MediaController controller,int uid,long updated) {
        this.context=context;this.entry=entry;this.stamp=stamp;this.controller=controller;this.uid=uid;this.updated=updated;
        replyAction=context.getPackageName()+".NETA_CONTROL_RESULT."+processNonce;
    }
    void start() {
        SelectionGuard.main();
        try {
            manager=(MediaSessionManager)context.getSystemService(Context.MEDIA_SESSION_SERVICE);
            if(!gate()){invalidate(NetaControlDiagnostics.IDENTITY);return;}
            endpoint=endpoint();
            log(NetaControlDiagnostics.CAPABILITY,endpoint?NetaControlDiagnostics.OK:NetaControlDiagnostics.ENDPOINT,0);
            if(!endpoint)return;
            if(Build.VERSION.SDK_INT>=33)context.registerReceiver(receiver,new IntentFilter(replyAction),Context.RECEIVER_EXPORTED);
            else context.registerReceiver(receiver,new IntentFilter(replyAction));
            registered=true;
            manager.addOnActiveSessionsChangedListener(listener,null,main);listening=true;
            controller.registerCallback(callback,main);callbackRegistered=true;
            refresh(false); // Register first, then read the actual current system metadata snapshot.
        } catch(RuntimeException failed){invalidate(NetaControlDiagnostics.REGISTER);}
    }
    private boolean endpoint() {
        try {
            PackageManager pm=context.getPackageManager();
            ComponentName component=new ComponentName(PACKAGE,RECEIVER);
            ActivityInfo info=pm.getReceiverInfo(component,0);
            int enabled=pm.getComponentEnabledSetting(component);
            if(!info.exported || !info.enabled || info.applicationInfo==null || info.applicationInfo.uid!=uid
                    || !PACKAGE.equals(info.packageName) || !RECEIVER.equals(info.name)
                    || info.permission!=null && !info.permission.isEmpty()
                    || enabled!=PackageManager.COMPONENT_ENABLED_STATE_DEFAULT && enabled!=PackageManager.COMPONENT_ENABLED_STATE_ENABLED)return false;
            List<ResolveInfo> values=pm.queryBroadcastReceivers(new Intent(ACTION).setPackage(PACKAGE),0);
            if(values==null || values.size()>64)return false;
            for(ResolveInfo value:values)if(value!=null && value.activityInfo!=null
                    && PACKAGE.equals(value.activityInfo.packageName) && RECEIVER.equals(value.activityInfo.name))return true;
            return false;
        } catch(PackageManager.NameNotFoundException | RuntimeException missing){return false;}
    }
    private boolean gate() {
        if(closed || !SelectionGuard.accepts(stamp) || !PACKAGE.equals(entry.packageName)
                || !SourceRuntime.followJoined(entry) || uid<0 || updated<0 || manager==null)return false;
        try {
            if(SourceAvailability.identityRejection(context,entry,uid)!=null)return false;
            PackageInfo info=context.getPackageManager().getPackageInfo(PACKAGE,0);
            if(info.getLongVersionCode()<9L || info.lastUpdateTime!=updated || info.applicationInfo==null || info.applicationInfo.uid!=uid
                    || !PACKAGE.equals(controller.getPackageName())
                    || context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL")!=PackageManager.PERMISSION_GRANTED)return false;
            List<MediaController> values=manager.getActiveSessions(null);
            if(values==null || values.size()>64)return false;
            android.media.session.MediaSession.Token only=null;
            for(MediaController value:values)if(value!=null && PACKAGE.equals(value.getPackageName())) {
                android.media.session.MediaSession.Token token=value.getSessionToken();
                if(only!=null && !only.equals(token))return false;only=token;
            }
            return only!=null && only.equals(controller.getSessionToken());
        } catch(PackageManager.NameNotFoundException | RuntimeException lost){return false;}
    }
    NetaControlState snapshot(android.media.MediaMetadata rendered) {
        SelectionGuard.main();
        if(closed || !endpoint)return NetaControlState.UNKNOWN;
        if(!gate()){invalidate(NetaControlDiagnostics.IDENTITY);return NetaControlState.UNKNOWN;}
        presentedTrackGeneration=trackGeneration;
        // The independent callbacks may be delivered in either order. Do not show controls
        // for one track beside the BrowserSession's still-queued metadata for another.
        presented=state.sameValues(NetaControlState.read(rendered))?state.busy(pending!=null):NetaControlState.UNKNOWN;
        return presented;
    }
    private void refresh(boolean event) {
        if(!gate()){invalidate(NetaControlDiagnostics.STALE);return;}
        try {
            // Re-read the bound controller rather than accepting a queued callback's old payload.
            NetaControlState next=NetaControlState.read(controller.getMetadata());
            if(!NetaControlState.same(state.track,next.track) || state.protocol!=next.protocol) {
                trackGeneration++;
                if(pending!=null){log(NetaControlDiagnostics.INVALIDATE,NetaControlDiagnostics.TRACK,pending.code);cancelPending();}
            }
            state=next;
            log(NetaControlDiagnostics.METADATA,state.protocol?NetaControlDiagnostics.OBSERVED:NetaControlDiagnostics.PROTOCOL,0);
            Pending p=pending;
            if(event && p!=null && p.generation==trackGeneration && SystemClock.elapsedRealtime()<=p.deadline
                    && NetaControlState.same(p.track,state.track) && (p.code==3 && state.favorite==p.favorite
                    || p.code==4 && NetaControlState.same(p.mode,state.mode)
                    && state.shuffle==("shuffle".equals(p.mode)?1:0)
                    && state.repeat==("one".equals(p.mode)?1:"all".equals(p.mode)||"shuffle".equals(p.mode)?2:0))) {
                log(NetaControlDiagnostics.METADATA,NetaControlDiagnostics.CONFIRMED,p.code);cancelPending();
            }
            changed();
            if(!queriesStarted && state.protocol && state.mode!=null) {
                queriesStarted=true;send("query_mode",1,null,-1);
            }
        } catch(RuntimeException failed){invalidate(NetaControlDiagnostics.MALFORMED);}
    }
    boolean click(boolean favorite,BrowserSession route,SourceRuntime.UiControlProof proof) {
        SelectionGuard.main();
        if(!endpoint || !registered || !gate()){log(NetaControlDiagnostics.REQUEST,NetaControlDiagnostics.IDENTITY,favorite?3:4);return false;}
        if(pending!=null){log(NetaControlDiagnostics.REQUEST,NetaControlDiagnostics.BUSY,favorite?3:4);return false;}
        // Bind the click to the last snapshot offered to the card, even if a callback has
        // already updated internal state while its UI refresh is still queued.
        NetaControlState before=presented;
        long generation=presentedTrackGeneration;
        if(favorite?!before.canFavorite():!before.canMode()) {
            log(NetaControlDiagnostics.REQUEST,favorite?NetaControlDiagnostics.TRACK:NetaControlDiagnostics.UNKNOWN,favorite?3:4);return false;
        }
        refresh(false);
        if(closed || pending!=null || generation!=trackGeneration || !before.sameValues(state)) {
            log(NetaControlDiagnostics.REQUEST,NetaControlDiagnostics.STALE,favorite?3:4);return false;
        }
        // One final live read before dispatch. This narrows, but cannot remove, the receiver-side song race.
        try {
            NetaControlState live=NetaControlState.read(controller.getMetadata());
            if(!gate() || !before.sameValues(live)){refresh(false);log(NetaControlDiagnostics.REQUEST,NetaControlDiagnostics.STALE,favorite?3:4);return false;}
            return favorite?send(before.favorite==1?"unfavorite":"favorite",3,null,before.favorite==1?0:1,route,proof)
                    :send("set_mode",4,NetaControlState.nextMode(before.mode),-1,route,proof);
        } catch(RuntimeException unavailable){invalidate(NetaControlDiagnostics.SESSION);return false;}
    }
    private boolean send(String command,int code,String mode,int favorite) {
        // Automatic query/reply paths cannot upgrade into a write.
        return code<=2 && send(command,code,mode,favorite,null,null);
    }
    private boolean send(String command,int code,String mode,int favorite,BrowserSession route,SourceRuntime.UiControlProof proof) {
        if(closed || pending!=null || !registered || !gate() || !endpoint())return false;
        try {
            if(code>=3 && !state.sameValues(NetaControlState.read(controller.getMetadata()))) {
                refresh(false);log(NetaControlDiagnostics.REQUEST,NetaControlDiagnostics.STALE,code);return false;
            }
        } catch(RuntimeException failed){invalidate(NetaControlDiagnostics.SESSION);return false;}
        sequence++;
        String id=processNonce+":"+stamp.selectionEpoch+":"+stamp.connectionEpoch+":"+binding+":"+trackGeneration+":"+sequence;
        Pending p=new Pending(id,command,state,trackGeneration,sequence,code,mode,favorite);pending=p;
        Intent request=new Intent(ACTION).setPackage(PACKAGE).setComponent(new ComponentName(PACKAGE,RECEIVER))
                .putExtra("command",command).putExtra("request_id",id)
                .putExtra("reply_package",context.getPackageName()).putExtra("reply_action",replyAction);
        if(mode!=null)request.putExtra("mode",mode);
        main.postDelayed(timeout,3000L);
        log(NetaControlDiagnostics.REQUEST,NetaControlDiagnostics.OBSERVED,code);
        try {
            // Final write gate, after track/endpoint/pending binding and immediately before the side effect.
            if(code>=3 && (route==null || !route.authorizeNetaWrite(proof,code))) { cancelPending(); changed(); return false; }
            context.sendBroadcast(request);log(NetaControlDiagnostics.REQUEST,NetaControlDiagnostics.DISPATCHED,code);changed();return true;
        }
        catch(RuntimeException failed){log(NetaControlDiagnostics.REQUEST,NetaControlDiagnostics.ERROR,code);finish();return false;}
    }
    private void receive(Intent intent) {
        SelectionGuard.main();Pending p=pending;
        try {
            if(closed || p==null || intent==null || !replyAction.equals(intent.getAction())
                    || !context.getPackageName().equals(intent.getPackage()) || !gate()
                    || p.generation!=trackGeneration || SystemClock.elapsedRealtime()>p.deadline) {
                log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.STALE,p==null?0:p.code);return;
            }
            Bundle extras=intent.getExtras();
            if(extras==null || !p.id.equals(extras.get("request_id")) || !p.command.equals(extras.get("command"))) {
                log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.STALE,p.code);return;
            }
            NetaControlState live=NetaControlState.read(controller.getMetadata());
            if(!live.protocol || !NetaControlState.same(p.track,live.track)) {
                refresh(false);log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.TRACK,p.code);return;
            }
            Object success=extras.get("success"),status=extras.get("status");
            if(!(success instanceof Boolean) || !(status instanceof String)
                    || !"completed".equals(status) && !"error".equals(status)) {
                log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.MALFORMED,p.code);return;
            }
            if(!Boolean.TRUE.equals(success) || "error".equals(status)) {
                log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.ERROR,p.code);finish();return;
            }
            if(!(extras.get("has_song") instanceof Boolean) || !(extras.get("shuffle") instanceof Boolean)
                    || !(extras.get("repeat_mode") instanceof String) || !(extras.get("mode") instanceof String)
                    || Boolean.TRUE.equals(extras.get("has_song")) && (!(extras.get("source") instanceof String)
                    || !(extras.get("song_id") instanceof String) || !(extras.get("favorite") instanceof Boolean))) {
                log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.MALFORMED,p.code);return;
            }
            boolean hasSong=Boolean.TRUE.equals(extras.get("has_song"));
            if(hasSong && (((String)extras.get("source")).length()>128 || ((String)extras.get("song_id")).length()>512)) {
                log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.MALFORMED,p.code);return;
            }
            if(hasSong!=(p.track!=null) || hasSong && !p.track.equals(extras.get("source")+":"+extras.get("song_id"))) {
                log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.TRACK,p.code);return;
            }
            String resultMode=(String)extras.get("mode"),resultRepeat=(String)extras.get("repeat_mode");
            if(NetaControlState.nextMode(resultMode)==null || !("off".equals(resultRepeat) || "one".equals(resultRepeat) || "all".equals(resultRepeat))) {
                log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.MALFORMED,p.code);return;
            }
            log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.ACK_ONLY,p.code);
            // A forged completed cannot confirm a mutation or supply persistent favorite/mode/track identity.
            if(p.code<=2)finish();
        } catch(RuntimeException malformed){log(NetaControlDiagnostics.REPLY,NetaControlDiagnostics.MALFORMED,p==null?0:p.code);}
    }
    private void finish() {
        Pending p=pending;cancelPending();
        if(!closed)refresh(false);
        if(!closed && p!=null && p.code==1 && state.canFavorite())send("query_favorite",2,null,-1);
        changed();
    }
    private void cancelPending(){pending=null;main.removeCallbacks(timeout);}
    private void changed(){main.post(new Runnable(){@Override public void run(){if(SelectionGuard.accepts(stamp))SourceRuntime.refreshNetaControls(stamp);}});}
    private void invalidate(int reason){if(closed)return;log(NetaControlDiagnostics.INVALIDATE,reason,0);close();changed();}
    // A real Browser callback may retry a failed binding; a destroyed session is terminal.
    boolean retryable() { return closed && !sessionDestroyed; }
    void close() {
        SelectionGuard.main();if(closed)return;
        log(NetaControlDiagnostics.INVALIDATE,NetaControlDiagnostics.CLOSED,0);closed=true;cancelPending();state=NetaControlState.UNKNOWN;presented=NetaControlState.UNKNOWN;
        if(callbackRegistered){try{controller.unregisterCallback(callback);}catch(RuntimeException ignored){}callbackRegistered=false;}
        if(listening && manager!=null){try{manager.removeOnActiveSessionsChangedListener(listener);}catch(RuntimeException ignored){}listening=false;}
        if(registered){try{context.unregisterReceiver(receiver);}catch(RuntimeException ignored){}registered=false;}
    }
    private void log(int stage,int reason,int command){NetaControlDiagnostics.record(stage,reason,stamp,binding,trackGeneration,pending==null?sequence:pending.sequence,command,state.busy(pending!=null));}
}
