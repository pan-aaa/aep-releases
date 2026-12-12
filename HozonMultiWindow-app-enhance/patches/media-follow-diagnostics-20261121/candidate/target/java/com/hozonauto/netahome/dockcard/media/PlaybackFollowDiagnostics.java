package com.hozonauto.netahome.dockcard.media;

import android.media.session.PlaybackState;
import android.os.SystemClock;
import com.hozonauto.netahome.dockcard.media.sources.SelectionGuard;
import java.util.concurrent.atomic.AtomicLong;

/** Fixed scalar observations only. No authority, controller, view, token or content retention. */
public final class PlaybackFollowDiagnostics {
    public static final int CALLBACK=1, LYRIC_GATE=2, PUBLICATION_ENTER=3, PUBLICATION_RETURN=4,
            RUNTIME_SINK=5, CARD_ENTER=6, CARD_RETURN=7, RECONCILE=8, INITIAL=9;
    private static final AtomicLong IDS=new AtomicLong(), ERRORS=new AtomicLong();
    private PlaybackFollowDiagnostics() { }
    public static final class Lane {
        final long id;
        final Sample[] last=new Sample[10];
        final long[] attempts=new long[10], suppressed=new long[10], at=new long[10];
        Lane(long value) { id=value; }
    }
    /** Immutable numeric correlation. Zero means unavailable, never a permission grant. */
    public static final class Link {
        public final long browserLane, inputSeq, publicationSeq, trackEpoch;
        public final int route, inputSource;
        Link(long lane,long input,long publication,int via,int source,long track) {
            browserLane=lane;inputSeq=input;publicationSeq=publication;route=via;inputSource=source;trackEpoch=track;
        }
    }
    public static long next() {
        try { long n=IDS.incrementAndGet();return n>0?n:0; } catch(Throwable ignored) { return 0; }
    }
    public static Lane lane() { try { return new Lane(next()); } catch(Throwable ignored) { return null; } }
    public static Link link(Lane lane,long input,long publication,int route,int source) {
        return link(lane,input,publication,route,source,0);
    }
    public static Link link(Lane lane,long input,long publication,int route,int source,long track) {
        try { return new Link(lane==null?0:lane.id,input,publication,route,source,track); }
        catch(Throwable ignored) { return null; }
    }
    public static OfflineMusicDiagnostics.Trace trace(SelectionGuard.Stamp stamp) {
        try { return OfflineMusicDiagnostics.capture(stamp); } catch(Throwable ignored) { return null; }
    }
    static final class Sample {
        long lane,event,input,publication,browser,sample,now,duration,await,position,update,actions;
        long desktop,card,observation,attempt,suppressed,errors,selection,connection,track;
        int sourceSlot;
        int phase,present,kind,speedBits,gate,flags,route,source,origin,mask;
        boolean sameKind(Sample b) {
            return b!=null && present==b.present && kind==b.kind && gate==b.gate && flags==b.flags
                    && route==b.route && source==b.source && origin==b.origin && mask==b.mask
                    && desktop==b.desktop && card==b.card && observation==b.observation
                    && sourceSlot==b.sourceSlot && selection==b.selection && connection==b.connection
                    && actions==b.actions && speedBits==b.speedBits && track==b.track;
        }
        String fields() {
            return " lane_id="+lane+" event_seq="+event+" phase="+phase+" input_seq="+input
                    +" publication_seq="+publication+" browser_lane="+browser+" sample_seq="+sample
                    +" state_present="+present+" state_enum="+kind+" position_ms="+position
                    +" update_ms="+update+" speed_bits="+speedBits+" actions="+actions
                    +" sample_now_ms="+now+" duration_ms="+duration+" await_update_ms="+await
                    +" gate="+gate+" failure_mask="+mask+" flags="+flags+" route="+route
                    +" input_source="+source+" desktop_epoch="+desktop+" card_epoch="+card
                    +" observation_epoch="+observation+" intent_origin="+origin
                    +" track_epoch="+track+" phase_attempt="+attempt+" phase_suppressed="+suppressed+" diagnostic_errors="+errors;
        }
    }
    /** now is the existing predicate clock, or -1 for a diagnostic capture clock. */
    public static void record(Lane lane,OfflineMusicDiagnostics.Trace trace,int phase,Link link,long sampleSeq,
            PlaybackState state,long now,long duration,long await,int gate,int flags,
            long desktop,long card,long observation,int origin) {
        record(lane,trace,phase,link,sampleSeq,state,now,duration,await,gate,flags,desktop,card,observation,origin,link==null?0:link.trackEpoch);
    }
    /** track is a binding-local diagnostic epoch advanced only by the existing changed/replay branch. */
    public static void record(Lane lane,OfflineMusicDiagnostics.Trace trace,int phase,Link link,long sampleSeq,
            PlaybackState state,long now,long duration,long await,int gate,int flags,
            long desktop,long card,long observation,int origin,long track) {
        try {
            if(lane==null || trace==null || phase<1 || phase>9) return;
            Sample s=new Sample();s.lane=lane.id;s.event=next();s.phase=phase;s.sample=sampleSeq;
            s.sourceSlot=trace.slot;s.selection=trace.selection;s.connection=trace.connection;
            s.track=track;
            s.now=now<0?SystemClock.elapsedRealtime():now;s.duration=duration;s.await=await;
            s.gate=gate;s.flags=flags;s.desktop=desktop;s.card=card;s.observation=observation;s.origin=origin;
            if(link!=null) { s.input=link.inputSeq;s.publication=link.publicationSeq;s.browser=link.browserLane;
                s.route=link.route;s.source=link.inputSource; }
            if(state!=null) { s.present=1;s.kind=state.getState();s.position=state.getPosition();
                s.update=state.getLastPositionUpdateTime();s.speedBits=Float.floatToRawIntBits(state.getPlaybackSpeed());s.actions=state.getActions(); }
            // Independent explanation only. Business decisions still use the untouched validState predicate.
            if(phase==LYRIC_GATE && gate<=2) {
                if(state==null) s.mask|=1;
                if(duration<=0) s.mask|=2;
                if(duration>Integer.MAX_VALUE) s.mask|=4;
                if(state!=null) {
                    float speed=Float.intBitsToFloat(s.speedBits);
                    if(s.position<0) s.mask|=8;if(s.position>duration) s.mask|=16;
                    if(s.update<=0) s.mask|=32;if(s.update>s.now) s.mask|=64;
                    if(s.kind==PlaybackState.STATE_PLAYING && s.position+(s.now-s.update)*(double)speed>duration+5000L) s.mask|=128;
                    if(s.kind!=PlaybackState.STATE_PAUSED && s.kind!=PlaybackState.STATE_PLAYING) s.mask|=256;
                    if(Float.isNaN(speed)) s.mask|=512;if(Float.isInfinite(speed)) s.mask|=1024;
                    if(s.kind==PlaybackState.STATE_PLAYING && !(speed>0 && speed<=4f)) s.mask|=2048;
                }
            }
            synchronized(lane) {
                if(lane.attempts[phase]<Long.MAX_VALUE) lane.attempts[phase]++;
                if(s.sameKind(lane.last[phase]) && lane.at[phase]!=0 && s.now-lane.at[phase]<60000L) {
                    if(lane.suppressed[phase]<Long.MAX_VALUE) lane.suppressed[phase]++;return;
                }
                s.attempt=lane.attempts[phase];s.suppressed=lane.suppressed[phase];s.errors=ERRORS.get();
                lane.last[phase]=s;lane.at[phase]=s.now;
            }
            OfflineMusicDiagnostics.follow(trace,s);
        } catch(Throwable ignored) { try { ERRORS.incrementAndGet(); } catch(Throwable ignoredAgain) { } }
    }
}
