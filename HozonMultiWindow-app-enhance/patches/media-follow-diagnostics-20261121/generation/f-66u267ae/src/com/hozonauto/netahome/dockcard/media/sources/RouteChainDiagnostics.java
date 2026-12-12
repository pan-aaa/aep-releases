package com.hozonauto.netahome.dockcard.media.sources;

import android.os.SystemClock;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicLongArray;

/** D1 observations only. Short scalar critical sections; formatting uses the existing F10 worker. */
public final class RouteChainDiagnostics {
    private static final Object LOCK=new Object();
    private static final Chain[] CHAINS=new Chain[4];
    private static final Registration[] REGISTRATIONS=new Registration[4];
    private static final AtomicLong INGRESS=new AtomicLong(), META=new AtomicLong(), ERRORS=new AtomicLong();
    private static final AtomicLongArray LOSSES=new AtomicLongArray(5);
    private static final long[] LOSS_SEQ=new long[4];
    private static final int[] LOSS_KIND=new int[4], LOSS_CAUSE=new int[4];
    private static long lossCursor;
    private static long window,notAdmitted,metadataDrop,registrationDrop,publicDrop,registrationCount,censoredCount,lastProjectionSeq;
    private static int lastProjectionReason=-1;
    private static long metadataWindow,registrationWindow,publicWindow,healthAt,lastNotAdmitted;
    private static int admitted,metadataRows,registrationRows,publicRows;
    private static final class Chain {
        long seq,at,mask,explicit=-1,selection=-1,connection=-1,card=-1,desktop=-1,registration=-1;
        long endSelection=-1,endConnection=-1,snapshotSeq=-1,snapshotParent=-1,lastAt,gapAt;
        final int[] reason=new int[14]; final long[] dt=new long[14];
        int source,selected=-1,endSelected=-1,terminal=-1,origin=-1,latest=-1,sessions=-1,playing=-1,catalog=-1,joined=-1;
        int root=-1,follower=-1;
        int registrationState=-1,reused=-1,workerEarly,censored,gap,lastEvent,lastReason;
        Chain(long value,int id,long now){seq=value;source=id;at=lastAt=now;for(int i=0;i<14;i++){reason[i]=-1;dt[i]=-1;}}
    }
    private static final class Registration {int owner,binder,callback,state,reused;long number;}
    private RouteChainDiagnostics() { }
    private static Chain find(long seq){if(seq!=0)for(Chain c:CHAINS)if(c!=null&&c.seq==seq)return c;return null;}
    private static int number(Object value){return value==null?-1:System.identityHashCode(value);}
    /** Last four complete loss tuples; same monitor for writes and health snapshot, no torn seq/category pair. */
    static void loss(int kind,long seq,int cause){
        try {synchronized(LOCK){LOSSES.incrementAndGet(kind);int i=(int)(lossCursor++&3L);LOSS_SEQ[i]=seq;LOSS_KIND[i]=kind;LOSS_CAUSE[i]=cause;}}
        catch(Throwable ignored){ERRORS.incrementAndGet();}
    }
    private static void submit(final int kind,final long seq,final Runnable task){
        try {FollowDiagnostics.chainTask(kind,seq,task);}catch(Throwable ignored){loss(kind,seq,2);}
    }
    private static void emit(final Chain c,final long now){
        submit(0,c.seq,new Runnable(){@Override public void run(){
            StringBuilder stages=new StringBuilder(180);
            for(int i=1;i<14;i++)if(c.reason[i]>=0){if(stages.length()!=0)stages.append(',');stages.append(i).append(':').append(c.reason[i]).append(':').append(c.dt[i]);}
            FollowDiagnostics.chainWrite(0,c.seq,"music_chain","v=2 seq="+c.seq+" source="+c.source+" at="+c.at+" end="+now+" mask="+c.mask
                    +" stages="+stages+" terminal="+c.terminal+" selected="+c.selected+" selection="+c.selection+" connection="+c.connection
                    +" end_selected="+c.endSelected+" end_selection="+c.endSelection+" end_connection="+c.endConnection+" explicit="+c.explicit
                    +" origin="+c.origin+" card="+c.card+" desktop="+c.desktop+" latest_observed="+c.latest+" catalog="+c.catalog+" joined="+c.joined
                    +" notice_root_match="+c.root+" follower_active="+c.follower+" sessions="+c.sessions+" observed_playing="+c.playing
                    +" old_token_state=-1 playing_identity_known=0 snapshot_seq="+c.snapshotSeq+" snapshot_parent="+c.snapshotParent
                    +" worker_early="+c.workerEarly+" observed_registration="+c.registration+" reg_state="+c.registrationState+" reused="+c.reused+" censored="+c.censored+" gap="+c.gap+" gap_at="+c.gapAt+" provenance_unknown=1 dt_cap_ms=10000");
        }});
    }
    /** No time-based eviction: admitted real terminals take priority over new admissions. */
    static void route(int flow,long seq,long parent,int event,int reason,int source,SelectionGuard.Stamp current,
                      long explicit,long card,int sessions,int playing,long now){
        if(flow==3&&event==7){projection(seq,source,reason,current,now);return;}
        Chain completed=null;
        try {
            synchronized(LOCK){
                if(flow==1&&event==1&&reason==0){
                    INGRESS.incrementAndGet();
                    if(window==0||now-window>=10000L){window=now;admitted=0;}
                    int empty=-1;for(int i=0;i<4;i++)if(CHAINS[i]==null){empty=i;break;}
                    if(admitted>=4||empty<0){notAdmitted++;lastNotAdmitted=seq;return;}
                    admitted++;CHAINS[empty]=new Chain(seq,source,now);
                }
                Chain c=find(flow==1?seq:parent);if(c==null||event<1||event>13)return;
                c.lastAt=now;c.lastEvent=event;c.lastReason=reason;c.gap=0;c.gapAt=0;
                c.mask|=1L<<event;c.reason[event]=reason;long delta=now-c.at;c.dt[event]=delta<0?-1:Math.min(delta,10000L);
                c.endSelection=current==null?-1:current.selectionEpoch;c.endConnection=current==null?-1:current.connectionEpoch;c.endSelected=current==null?-1:current.uiId;
                if(c.selection<0&&current!=null){c.selection=current.selectionEpoch;c.connection=current.connectionEpoch;c.selected=current.uiId;}
                if(explicit>=0)c.explicit=explicit;if(card>=0)c.card=card;if(sessions>=0)c.sessions=sessions;if(playing>=0)c.playing=playing;
                if(flow==2&&parent!=0){c.snapshotSeq=seq;c.snapshotParent=parent;if(event==13&&reason==13)c.workerEarly=1;}
                boolean terminal=flow==1&&(event==1&&reason!=0||event==3&&reason!=0&&reason!=4||event==5&&reason!=0)
                        ||flow==2&&parent!=0&&(event==13&&reason!=0&&reason!=13||event==10&&reason==1);
                if(terminal){c.terminal=event*100+reason;for(int i=0;i<4;i++)if(CHAINS[i]==c){CHAINS[i]=null;break;}completed=c;}
            }
            if(completed!=null)emit(completed,now);
        }catch(Throwable ignored){ERRORS.incrementAndGet();loss(0,flow==1?seq:parent,5);}
    }
    static void context(long seq,long parent,long desktop,int origin,int latest){
        try{synchronized(LOCK){Chain c=find(parent==0?seq:parent);if(c!=null){if(desktop>=0)c.desktop=desktop;if(origin>=0)c.origin=origin;if(latest>=0)c.latest=latest;}}}
        catch(Throwable ignored){ERRORS.incrementAndGet();}
    }
    static void notice(long seq,Object callback){
        try{int key=number(callback);synchronized(LOCK){Chain c=find(seq);if(c!=null)for(Registration r:REGISTRATIONS)if(r!=null&&r.callback==key){c.registration=r.number;c.registrationState=r.state;c.reused=r.reused;break;}}}
        catch(Throwable ignored){ERRORS.incrementAndGet();}
    }
    static void member(long seq,int catalog,int joined){try{synchronized(LOCK){Chain c=find(seq);if(c!=null){if(catalog>=0)c.catalog=catalog;if(joined>=0)c.joined=joined;}}}catch(Throwable ignored){ERRORS.incrementAndGet();}}
    static void delivery(long seq,int root,int follower){try{synchronized(LOCK){Chain c=find(seq);if(c!=null){if(root>=0)c.root=root;if(follower>=0)c.follower=follower;}}}catch(Throwable ignored){ERRORS.incrementAndGet();}}
    /** A real metadata getter was not executed on gate rejection: playing stays -1. */
    static void metadata(final long seq,final int source,final int playing,final int gate,final int replay){
        try{final long now=SystemClock.elapsedRealtime();synchronized(LOCK){
            if(gate>=0)META.incrementAndGet();
            if(metadataWindow==0||now-metadataWindow>=10000L){metadataWindow=now;metadataRows=0;}
            if(metadataRows>=4){metadataDrop++;return;}metadataRows++;
        }
        submit(1,seq,new Runnable(){@Override public void run(){FollowDiagnostics.chainWrite(1,seq,"music_chain_meta","v=2 seq="+seq+" source="+source+" mono="+now+" playing="+playing+" gate="+gate+" replay="+replay+" correlation_only=1");}});
        }catch(Throwable ignored){ERRORS.incrementAndGet();}
    }
    static void projection(final long seq,final int source,final int reason,final SelectionGuard.Stamp current,final long now){
        try{synchronized(LOCK){
            if(publicWindow==0||now-publicWindow>=10000L){publicWindow=now;publicRows=0;}
            // Preserve scarce rows for the existing post-projection success, never its preceding attempt.
            if(reason!=8||publicRows>=4){publicDrop++;lastProjectionSeq=seq;lastProjectionReason=reason;return;}publicRows++;
        }
        submit(2,seq,new Runnable(){@Override public void run(){FollowDiagnostics.chainWrite(2,seq,"music_chain_projection","v=2 seq="+seq+" source="+source+" reason="+reason+" mono="+now+" selected="+(current==null?-1:current.uiId)+" selection="+(current==null?-1:current.selectionEpoch)+" connection="+(current==null?-1:current.connectionEpoch)+" correlation_only=1");}});
        }catch(Throwable ignored){ERRORS.incrementAndGet();}
    }
    /** Uses original host locals. observed_registration never certifies the callback event's origin. */
    public static void registration(Object owner,Object binder,Object callback,final int state){
        try{final long now=SystemClock.elapsedRealtime();final long observed;final int binderId,callbackId,reused;
            int key=number(owner),cb=number(callback),bi=number(binder);
            synchronized(LOCK){Registration r=null;for(Registration v:REGISTRATIONS)if(v!=null&&v.owner==key){r=v;break;}
                if(r==null)for(int i=0;i<4;i++)if(REGISTRATIONS[i]==null){r=new Registration();r.owner=key;REGISTRATIONS[i]=r;break;}
                if(r==null){registrationDrop++;return;}
                if(state==1){r.reused=r.number!=0&&r.callback==cb?1:0;r.number=++registrationCount;r.binder=bi;r.callback=cb;}r.state=state;
                observed=r.number;binderId=r.binder;callbackId=r.callback;reused=r.reused;
                if(registrationWindow==0||now-registrationWindow>=10000L){registrationWindow=now;registrationRows=0;}
                if(registrationRows>=4){registrationDrop++;return;}registrationRows++;
            }
            submit(3,observed,new Runnable(){@Override public void run(){FollowDiagnostics.chainWrite(3,observed,"music_chain_registration","v=2 mono="+now+" observed_registration="+observed+" binder_local="+binderId+" callback_local="+callbackId+" state="+state+" reused="+reused+" provenance_unknown=1");}});
        }catch(Throwable ignored){ERRORS.incrementAndGet();}
    }
    /** Lifecycle boundary is correlation only: concurrent ingress can make exact discarded identity unknowable. */
    static void lifecycleGap(){
        try{synchronized(LOCK){long now=SystemClock.elapsedRealtime();for(Chain c:CHAINS)if(c!=null&&c.gap==0){c.gap=2;c.gapAt=Math.max(now,c.lastAt);}}}
        catch(Throwable ignored){ERRORS.incrementAndGet();}
    }
    /** After an original ingress callback completes, or on an existing follower turn. No new scheduling. */
    static void maintenance(){
        try{long now=SystemClock.elapsedRealtime();Chain[] retired=null;
            synchronized(LOCK){for(int i=0;i<4;i++){Chain c=CHAINS[i];if(c==null)continue;
                if(c.gap==0&&now-c.lastAt>=30000L){c.gap=1;c.gapAt=now;}
                else if(c.gap!=0&&now-c.gapAt>=10000L&&c.lastAt<=c.gapAt){
                    c.censored=1;censoredCount++;CHAINS[i]=null;if(retired==null)retired=new Chain[4];retired[i]=c;
                }
            }}
            if(retired!=null)for(Chain c:retired)if(c!=null)emit(c,now);
        }catch(Throwable ignored){ERRORS.incrementAndGet();}
    }
    /** Existing follower turn only; snapshots are captured together before worker formatting. */
    static void tick(){
        maintenance();
        try{final long now=SystemClock.elapsedRealtime();final long[] values,open,openAge,lossSeq;final int[] lossKind,lossCause,openEvent,openReason,openGap;
            synchronized(LOCK){if(healthAt!=0&&now-healthAt<10000L)return;healthAt=now;
                values=new long[17];open=new long[4];openAge=new long[4];openEvent=new int[4];openReason=new int[4];openGap=new int[4];
                lossSeq=LOSS_SEQ.clone();lossKind=LOSS_KIND.clone();lossCause=LOSS_CAUSE.clone();values[5]=lossCursor;
                values[0]=notAdmitted;values[1]=metadataDrop;values[2]=registrationDrop;values[3]=publicDrop;values[4]=lastNotAdmitted;
                values[6]=INGRESS.get();values[7]=META.get();values[8]=ERRORS.get();for(int i=0;i<5;i++)values[9+i]=LOSSES.get(i);
                values[14]=censoredCount;values[15]=lastProjectionSeq;values[16]=lastProjectionReason;
                for(int i=0;i<4;i++){Chain c=CHAINS[i];if(c!=null){open[i]=c.seq;openAge[i]=Math.max(0L,now-c.at);openEvent[i]=c.lastEvent;openReason[i]=c.lastReason;openGap[i]=c.gap;}}
            }
            submit(4,0,new Runnable(){@Override public void run(){
                StringBuilder loss=new StringBuilder(140);for(int i=0;i<4;i++){if(i!=0)loss.append(',');loss.append(lossSeq[i]).append(':').append(lossKind[i]).append(':').append(lossCause[i]);}
                StringBuilder opens=new StringBuilder(220);for(int i=0;i<4;i++){if(i!=0)opens.append(',');opens.append(open[i]).append(':').append(openEvent[i]).append(':').append(openReason[i]).append(':').append(openAge[i]).append(':').append(openGap[i]);}
                FollowDiagnostics.chainWrite(4,0,"music_chain_health","v=3 mono="+now+" ingress="+values[6]+" metadata_ingress="+values[7]+" chain_not_admitted="+values[0]+" last_not_admitted="+values[4]+" metadata_drop="+values[1]+" registration_drop="+values[2]+" projection_drop="+values[3]+" errors="+values[8]+" chain_loss="+values[9]+" meta_loss="+values[10]+" projection_loss="+values[11]+" registration_loss="+values[12]+" health_loss="+values[13]+" loss_ring="+loss+" loss_cursor="+values[5]+" open="+opens+" censored="+values[14]+" projection_drop_seq="+values[15]+" projection_drop_reason="+values[16]);
            }});
        }catch(Throwable ignored){ERRORS.incrementAndGet();}
    }
}
