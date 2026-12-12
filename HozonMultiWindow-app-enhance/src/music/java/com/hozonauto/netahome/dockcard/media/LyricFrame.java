package com.hozonauto.netahome.dockcard.media;

import android.os.SystemClock;
import com.hozonauto.netahome.dockcard.media.sources.SelectionGuard;

/** Display correlation only. Never admits a document or renews a source/clock lease. */
final class LyricFrame {
    static final int DOCUMENT=52,CLOCK=53,HOST=54,SUBMIT=55,DRAW=56;
    static final int NONE=0,LYRIC=1,REST=2,STATUS=3,PRELUDE=4;
    static final int ACCEPTED=0,CLOSED=1,READY=2,NO_DOCUMENT=3,INDEX=4,HIDDEN=5,
            GEOMETRY=6,INVALID_IDENTITY=7,INVALID_CLOCK=8,CLEAR=9,SUBMITTED=10,DRAWN=11,
            PREVIEW=12,FAILED=13,DETACHED=14,WINDOW=15,DISPOSED=16;
    final LyricDocument document;
    final Object owner;
    final LyricProtocol.Track track;
    final SelectionGuard.Stamp selection;
    final OfflineMusicDiagnostics.Trace trace;
    private long raw=-1,position=-1,age=-1,previousPosition=-1,previousAt=-1;
    private float previousSpeed;
    private int speed;
    private boolean wasPlaying;
    boolean continuous;
    boolean retired;
    void retire(long revision) {
        retired=true;stopMotion();
        if(document!=null) event(DOCUMENT,CLOSED,NONE,revision,-1,false);
    }
    static final class Budget { long at=-1,suppressed;int emitted; }
    private Budget budget=new Budget();
    private long sequence;
    private boolean accepted,closed;
    private boolean lyricSubmitted,lyricDrawn;
    private int lyricHiddenCause=-1;
    private boolean readyClock;
    private final long[] lastRevision=new long[4];
    private final int[] lastCause=new int[4],lastKind=new int[4],lastIndex=new int[4];
    private final boolean[] observed=new boolean[4];
    void budget(Budget shared) { if(shared!=null) budget=shared; }
    LyricFrame(LyricDocument doc,Object source,LyricProtocol.Track song,
               SelectionGuard.Stamp stamp,OfflineMusicDiagnostics.Trace captured) {
        document=doc;owner=source;track=song;selection=stamp;trace=captured;
    }
    boolean matches(LyricDocument doc,Object source,LyricProtocol.Track song) {
        return !retired && document==doc && owner==source && track==song
                && (doc==null?selection==SelectionGuard.current():SelectionGuard.accepts(selection));
    }
    void clock(long actual,long projected,long sampleAge,float playbackSpeed,boolean active) {
        long now=SystemClock.elapsedRealtime();
        continuous=wasPlaying && active && document!=null && document.serial()>0 && projected>=0 && actual>=0
                && sampleAge>=0 && playbackSpeed>0 && !Float.isNaN(playbackSpeed) && !Float.isInfinite(playbackSpeed)
                && previousPosition>=0 && previousAt>=0 && now>=previousAt
                && projected>=previousPosition && playbackSpeed==previousSpeed
                && Math.abs(projected-(previousPosition+(now-previousAt)*(double)previousSpeed))<=250d;
        raw=actual;position=projected;age=sampleAge;
        speed=!Float.isNaN(playbackSpeed) && !Float.isInfinite(playbackSpeed)
                ?playbackSpeed==0?0:playbackSpeed<0?1:playbackSpeed<1?2:playbackSpeed==1?3:playbackSpeed<=4?4:5:6;
        previousPosition=projected;previousAt=now;previousSpeed=playbackSpeed;wasPlaying=active;
    }
    void stopMotion() { continuous=false;wasPlaying=false; }
    void event(int stage,int cause,int kind,long revision,int index,boolean transition) {
        try {
            long now=SystemClock.elapsedRealtime();
            if(stage==DOCUMENT) {
                if(cause==ACCEPTED) { if(accepted) return;accepted=true; }
                if(cause==CLOSED) { if(closed) return;closed=true;stopMotion(); }
            } else {
                // Every submitted/drawn revision carries the latest clock fields. The dedicated
                // ready-clock row is initial context; repeating it per draw would starve receipts.
                if(stage==CLOCK && cause==READY) { if(readyClock) return;readyClock=true; }
                int slot=stage-CLOCK;
                if(slot<0 || slot>=observed.length) return;
                if(observed[slot] && lastRevision[slot]==revision && lastCause[slot]==cause
                        && lastKind[slot]==kind && lastIndex[slot]==index) return;
                observed[slot]=true;lastRevision[slot]=revision;lastCause[slot]=cause;
                lastKind[slot]=kind;lastIndex[slot]=index;
                if(budget.at<0 || now<budget.at || now-budget.at>=1000L) { budget.at=now;budget.emitted=0; }
                // Keep one of the two shared slots available for an actual draw receipt.
                if(budget.emitted>=(stage==DRAW?2:1)) { if(budget.suppressed<Long.MAX_VALUE) budget.suppressed++;return; }
                budget.emitted++;
            }
            if(sequence<Long.MAX_VALUE) sequence++;
            int rows=document==null?0:document.lines().size();
            boolean valid=index>=0 && index<rows;
            int before=valid?document.neighbor(index,-1):-1,after=valid?document.neighbor(index,1):-1;
            long[] values={document==null?0:document.serial(),revision,kind,cause,raw,position,age,speed,index,rows,
                    valid?document.timeAt(index):-1,valid?document.timeAt(index-1):-1,valid?document.timeAt(index+1):-1,
                    valid && document.lines().get(index).isEmpty()?1:0,before,after,transition?1:0,budget.suppressed,sequence};
            OfflineMusicDiagnostics.lyricFrame(stage,trace,values);
            boolean milestone=stage==DOCUMENT || stage==SUBMIT && cause==SUBMITTED && !lyricSubmitted
                    || stage==DRAW && !lyricDrawn || stage==HOST && cause!=READY && cause!=lyricHiddenCause;
            if(milestone) {
                if(stage==SUBMIT) lyricSubmitted=true;
                if(stage==DRAW) lyricDrawn=true;
                if(stage==HOST) lyricHiddenCause=cause;
                OfflineMusicDiagnostics.lyrics(trace,track==null?0:track.generation,trace==null?0:trace.lyricAttempt,
                        trace==null?0:trace.lyricProvider,9,cause==FAILED?OfflineMusicDiagnostics.FAILED:OfflineMusicDiagnostics.OBSERVED,
                        document==null?0:document.serial(),stage,cause,kind);
            }
        } catch(Throwable ignored) { }
    }
    static final String[] FIELDS={"document_seq","view_revision","frame_kind","frame_cause","raw_position_ms",
            "projected_position_ms","sample_age_ms","speed_bucket","row_index","row_count","row_time_ms",
            "previous_time_ms","next_time_ms","row_empty","previous_text_index","next_text_index",
            "transition","frame_suppressed","frame_seq"};
    static boolean valid(long[] v) {
        if(v==null || v.length!=FIELDS.length) return false;
        for(int i=0;i<v.length;i++) if(v[i]<-1) return false;
        if(v[0]<0 || v[1]<0 || v[2]<0 || v[2]>4 || v[3]<0 || v[3]>16 || v[7]<0 || v[7]>6
                || v[8]>=LyricDocument.MAX_LINES || v[9]<0 || v[9]>LyricDocument.MAX_LINES || v[13]<0 || v[13]>1
                || v[14]>=v[9] || v[15]>=v[9] || v[16]<0 || v[16]>1 || v[17]<0 || v[18]<=0) return false;
        return v[8]<v[9];
    }
    static String fields(long[] values) {
        StringBuilder result=new StringBuilder();
        for(int i=0;i<values.length;i++) result.append(' ').append(FIELDS[i]).append('=').append(values[i]);
        return result.toString();
    }
}
