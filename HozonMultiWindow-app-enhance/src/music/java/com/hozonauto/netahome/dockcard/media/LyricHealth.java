package com.hozonauto.netahome.dockcard.media;

import android.os.SystemClock;
import android.view.View;
import com.hozonauto.netahome.dockcard.media.sources.SelectionGuard;
import java.util.concurrent.atomic.AtomicLong;

/** Opportunity-based observations only: no timer, context, owner, document or metadata retention. */
final class LyricHealth {
    static final int STARTUP=0, ACTIVE=1, UNATTACHED=2, SLEEP=3, DETACHED=4, CLOSED=5, ERROR=6;
    static final int SUBMITTED=1, STATUS=2, PRELUDE=3, NO_DOCUMENT=4, ROW_INVALID=5, ROW_EMPTY=6,
            ROOT_HIDDEN=7, EMPTY_UI=8, PANEL_HIDDEN=9, NOT_ATTACHED=10, DISPOSED=11,
            WIDTH=12, HEIGHT=13, DISC=14, EXCEPTION=15, CLEARED=16;
    private static final AtomicLong IDS=new AtomicLong(), ERRORS=new AtomicLong();
    private static boolean started;
    private static long lastUnattached, lastFailed, markerSequence;
    final long id=LyricDiagnosticStore.increment(IDS);
    private long lastSample, sequence, lastDraw, frameEpoch=-1, drawEpoch=-2;
    private long submittedCount,drawCount,lastSubmitted;
    private int lifecycle=UNATTACHED;
    private boolean pendingSession=true;
    int display, lastClear;

    static final class State {
        OfflineMusicDiagnostics.Trace trace;
        int route, connectionState, metadata, playback, requestState, cacheState, cacheEntries, document, rows, sampleAge;
        int capabilityState,playbackGate;
        long factsGeneration,statusGeneration,submittedCount,drawCount,lastSubmitted,lastDraw;
    }
    private static void captureFailure() { LyricDiagnosticStore.increment(ERRORS);LyricDiagnosticStore.captureFailure(); }
    static int bucket(int n) { return n<=0?0:n==1?1:n<=8?2:n<=64?3:4; }
    static int age(long receipt,long now) {
        return receipt<=0?0:now<receipt?5:now-receipt<=5000L?1:now-receipt<=30000L?2:now-receipt<=120000L?3:4;
    }
    static int readiness(LyricProtocol.Track t) {
        return t==null?1:t.title.isEmpty() || t.artist.isEmpty() || t.durationMs<=0 || t.durationMs>Integer.MAX_VALUE?2:3;
    }
    static void startup() {
        try {
            if(started) return;
            started=true;
            marker(STARTUP,0);
        } catch(Throwable ignored) { captureFailure(); }
    }
    static void unattached() {
        try {
            startup(); long now=SystemClock.elapsedRealtime();
            if(lastUnattached!=0 && now-lastUnattached<30000L) return;
            lastUnattached=now; marker(UNATTACHED,6);
        } catch(Throwable ignored) { captureFailure(); }
    }
    static void failed() {
        try {
            long now=SystemClock.elapsedRealtime();
            if(lastFailed!=0 && now-lastFailed<30000L) return;
            lastFailed=now;marker(ERROR,7);
        } catch(Throwable ignored) { captureFailure(); }
    }
    private static void marker(int life,int trigger) {
        State state=new State();state.trace=OfflineMusicDiagnostics.current();
        emit(state,0,(markerSequence=markerSequence==Long.MAX_VALUE?Long.MAX_VALUE:markerSequence+1),life,trigger,0,0,0,0,ERRORS.get());
    }
    void created(LyricHost host) {
        try { lifecycle=life(host);sample(host,1,true); }
        catch(Throwable ignored) { captureFailure(); }
    }
    private int life(LyricHost host) {
        return !host.root.isAttachedToWindow()?UNATTACHED:host.root.getWindowVisibility()!=View.VISIBLE?SLEEP:ACTIVE;
    }
    void tick(LyricHost host) {
        try {
            if(lifecycle==DETACHED || lifecycle==CLOSED) return;
            int next=life(host);boolean changed=next!=lifecycle;lifecycle=next;
            // Hidden windows get only a boundary observation. No recurring diagnostic work follows.
            if(changed) sample(host,next==ACTIVE?8:3,true);
            else if(next==ACTIVE) sample(host,pendingSession?9:2,pendingSession);
            if(next==ACTIVE) pendingSession=false;
        } catch(Throwable ignored) { captureFailure(); }
    }
    void window(LyricHost host,int visibility) {
        try {
            if(lifecycle==DETACHED || lifecycle==CLOSED) return;
            int next=!host.root.isAttachedToWindow()?UNATTACHED:visibility==View.VISIBLE?ACTIVE:SLEEP;
            if(next==lifecycle) return;
            lifecycle=next;sample(host,next==ACTIVE?8:3,true);
        } catch(Throwable ignored) { captureFailure(); }
    }
    void stop(LyricHost host,boolean reattach) {
        try {
            lifecycle=reattach?DETACHED:CLOSED;display=DISPOSED;
            sample(host,reattach?4:5,true);
        } catch(Throwable ignored) { captureFailure(); }
    }
    void frame(long epoch) {
        frameEpoch=epoch;if(submittedCount<Long.MAX_VALUE) submittedCount++;
        lastSubmitted=SystemClock.elapsedRealtime();
    }
    void changed() { pendingSession=true; }
    void drawn(long epoch) {
        drawEpoch=epoch;lastDraw=SystemClock.elapsedRealtime();if(drawCount<Long.MAX_VALUE) drawCount++;
    }
    private void sample(LyricHost host,int trigger,boolean force) {
        long now=SystemClock.elapsedRealtime();
        if(!force && lastSample!=0 && now-lastSample<30000L) return;
        lastSample=now;
        State state=new State();state.trace=OfflineMusicDiagnostics.current();
        McLyricEngine.healthState(state);
        state.submittedCount=submittedCount;state.drawCount=drawCount;state.lastSubmitted=lastSubmitted;state.lastDraw=lastDraw;
        emit(state,id,(sequence=sequence==Long.MAX_VALUE?Long.MAX_VALUE:sequence+1),lifecycle,trigger,display,lastClear,age(lastDraw,now),
                display==SUBMITTED && frameEpoch==drawEpoch?1:0,ERRORS.get());
    }
    private static void emit(State s,long holder,long seq,int lifecycle,int trigger,int display,int clear,
                             int drawAge,int drawCurrent,long errors) {
        OfflineMusicDiagnostics.health(s.trace," holder="+holder+" seq="+seq+" lifecycle="+lifecycle
                +" trigger="+trigger+" route="+s.route+" connection_state="+s.connectionState+" metadata="+s.metadata+" playback="+s.playback
                +" playback_gate="+s.playbackGate
                +" capability_state="+s.capabilityState+" facts_generation="+s.factsGeneration+" status_generation="+s.statusGeneration
                +" request_state="+s.requestState+" cache_state="+s.cacheState+" cache_entries="+s.cacheEntries
                +" document="+s.document+" rows="+s.rows+" display="+display+" last_clear="+clear
                +" sample_age="+s.sampleAge+" draw_age="+drawAge+" draw_current="+drawCurrent
                +" submitted_count="+s.submittedCount+" draw_count="+s.drawCount
                +" last_submit_mono_ms="+s.lastSubmitted+" last_draw_mono_ms="+s.lastDraw
                +" sampler_errors="+errors);
    }
}
