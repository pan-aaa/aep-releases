package com.hozonauto.sr.util;

import android.graphics.Rect;
import android.os.Looper;
import android.os.SystemClock;
import android.view.SurfaceView;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import com.hozonauto.multiwindow.roadtest.TurnDiagnostics;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

/** Explicit local request observations. Never identifies a physical vehicle event. */
public final class SrRoutingDiagnostics {
    private static final long M = Long.MIN_VALUE;
    private static volatile State state;
    private SrRoutingDiagnostics() { }
    private static State state() {
        State s = state;
        if (s != null) return s;
        synchronized (SrRoutingDiagnostics.class) {
            s = state;
            if (s == null) state = s = new State();
        }
        return s;
    }
    private static int ticket(AtomicInteger counter, int cap) {
        for (;;) {
            int n = counter.get();
            if (n >= cap) return 0;
            if (counter.compareAndSet(n, n + 1)) return n + 1;
        }
    }
    private static Request request(State s, Object owner, int source, long a, long b) {
        int id = ticket(s.requests, 128);
        if (id == 0) { s.requestDropped.incrementAndGet(); return null; }
        Request r = new Request(id, source, System.identityHashCode(owner));
        emit(s, r, null, 1, a, b);
        return r;
    }
    public static Runnable wrap(Runnable original, Object owner, int source, int a, int b) {
        try {
            if (original == null || source < 1 || source > 3) return original;
            State s = state();
            Request r = request(s, owner, source, a, source == 2 ? b : M);
            // Avoid sustained wrapper allocations after the process cap. An inline
            // caller with a live scope still needs a blocker to prevent borrowing it.
            if (r == null && s.local.get() == null) return original;
            return new Envelope(s, original, r);
        } catch (Throwable ignored) { return original; }
    }
    public static void dispatched(Runnable runnable, int outcome) {
        try {
            if (!(runnable instanceof Envelope)) return;
            Envelope e = (Envelope) runnable;
            // outcome 0: original void dispatcher returned; acceptance is unknown.
            emit(e.s, e.r, null, outcome == 0 ? 2 : 3, outcome, M);
        } catch (Throwable ignored) { }
    }
    public static Object enter(Object owner, int source, int a, int b) {
        try {
            if (source < 4 || source > 7) return null;
            State s = state(); Scope previous = s.local.get();
            long av = source >= 6 ? M : a, bv = source >= 6 ? M : b;
            Request r = previous == null ? request(s, owner, source, av, bv) : previous.r;
            return open(s, r, previous, owner, source, 7, av, bv);
        } catch (Throwable ignored) { return null; }
    }
    private static Scope open(State s, Request r, Scope previous, Object owner,
                              int source, int stage, long a, long b) {
        if (r == null) return null;
        int depth = previous == null ? 1 : previous.depth + 1;
        if (depth > 8) { s.scopeDropped.incrementAndGet(); return null; }
        int call = ticket(r.calls, 16);
        if (call == 0) { s.scopeDropped.incrementAndGet(); return null; }
        Scope scope = new Scope(r, previous, source,
                                owner == null ? r.owner : System.identityHashCode(owner), call, depth);
        // Finish all fallible preparation before publishing a scope.
        emit(s, r, scope, stage, a, b);
        s.local.set(scope);
        return scope;
    }
    public static void exit(Object token, int outcome) {
        try {
            if (!(token instanceof Scope)) return;
            State s = state; if (s == null) return;
            Scope scope = (Scope) token;
            try {
                if (s.local.get() == scope)
                    emit(s, scope.r, scope, outcome < 0 ? 9 : 8, outcome, M);
            } finally { restore(s, scope); }
        } catch (Throwable ignored) { }
    }
    private static void restore(State s, Scope scope) {
        if (s.local.get() != scope) return;
        if (scope.previous == null) s.local.remove(); else s.local.set(scope.previous);
    }
    public static void page(Object token, int stage, int value) {
        try {
            if (!(token instanceof Scope) || stage < 10 || stage > 12) return;
            State s = state; if (s == null) return;
            Scope scope = (Scope) token;
            if (s.local.get() == scope) emit(s, scope.r, scope, stage, value, M);
        } catch (Throwable ignored) { }
    }
    public static void point(int originalStage, int detail) {
        try {
            State s = state; if (s == null) return;
            Scope scope = s.local.get();
            if (scope != null) emit(s, scope.r, scope, 15, originalStage,
                                   originalStage >= 100 ? M : detail);
        } catch (Throwable ignored) { }
    }
    private static long[] header(Request r, Scope scope, int stage, long a, long b, int length) {
        long[] data = new long[length]; Arrays.fill(data, M);
        data[0] = r == null ? 0 : r.id; data[1] = scope == null ? 0 : scope.call;
        data[2] = scope == null ? (r == null ? 0 : r.source) : scope.source;
        data[3] = stage; data[4] = scope == null ? (r == null ? M : r.owner) : scope.owner;
        data[5] = a; data[6] = b; data[7] = scope == null ? 0 : scope.depth;
        data[8] = SystemClock.elapsedRealtimeNanos(); data[10] = Thread.currentThread().getId();
        data[11] = r == null ? 0 : r.source; data[20] = r == null ? 0 : 1;
        return data;
    }
    private static long[] losses(State s) {
        return new long[]{s.requestDropped.get(),s.eventDropped.get(),s.scopeDropped.get(),
                          s.captureDropped.get(),s.captureFailed.get()};
    }
    private static void emit(State s, Request r, Scope scope, int stage, long a, long b) {
        try {
            if (r == null) return;
            int ordinal = ticket(r.events, 32);
            if (ordinal == 0) { s.eventDropped.incrementAndGet(); return; }
            long[] data = header(r, scope, stage, a, b, 32);
            data[21] = ordinal; data[9] = SystemClock.elapsedRealtimeNanos();
            TurnDiagnostics.srObservationCommit(1, data, losses(s));
        } catch (Throwable ignored) {
            try { s.eventDropped.incrementAndGet(); } catch (Throwable ignoredAgain) { }
        }
    }

    /** phase1 is the synchronous field-write site; phase2 is independently unlinked layout. */
    public static void capture(Object token, View owner, View searchRoot, int phase) {
        try {
            if (phase < 1 || phase > 2 || owner == null || Looper.myLooper() != Looper.getMainLooper()) return;
            State s = state();
            // UI-only weak slots. No Views or listeners are queued or retained strongly.
            int slot = -1, vacant = -1;
            for (int i = 0; i < 16; i++) {
                View v = s.owners[i] == null ? null : s.owners[i].get();
                if (v == owner) { slot = i; break; }
                if (v == null && vacant < 0) vacant = i;
            }
            if (slot < 0) {
                if (vacant < 0) { s.captureDropped.incrementAndGet(); return; }
                slot = vacant; s.owners[slot] = new WeakReference<View>(owner);
                s.captures[slot][0] = s.captures[slot][1] = 0;
            }
            if (s.captureCount >= 16 || s.captures[slot][phase - 1] >= 2) {
                s.captureDropped.incrementAndGet(); return;
            }
            s.captureCount++; s.captures[slot][phase - 1]++;
            Scope scope = phase == 1 && token instanceof Scope ? (Scope) token : null;
            if (scope != null && s.local.get() != scope) scope = null;
            Request r = scope == null ? null : scope.r;
            long[] a = header(r, scope, 17, M, M, 848);
            a[4] = System.identityHashCode(owner); a[12] = phase; a[16] = -1;
            a[19] = s.captureCount; a[22] = 0;
            Search search = new Search(a[8] + 2000000L);
            int started = 0, complete = 0, end = 4;
            try {
                SurfaceView surface = find(searchRoot, search, 0);
                if (surface == null) end = search.flags != 0 ? 5 : 4;
                else {
                    Rect visible = new Rect();
                    boolean global = surface.getGlobalVisibleRect(visible);
                    geo(a,0,global ? 1 : 0);
                    if (global) {
                        geo(a,1,visible.left); geo(a,2,visible.top);
                        geo(a,3,visible.right); geo(a,4,visible.bottom);
                    }
                    int[] screen = new int[2]; surface.getLocationOnScreen(screen);
                    geo(a,5,screen[0]); geo(a,6,screen[1]);
                    geo(a,7,surface.isShown() ? 1 : 0);
                    geo(a,8,surface.isAttachedToWindow() ? 1 : 0);
                    View cursor = surface; View[] seen = new View[24];
                    float[] matrix = new float[9]; int[] location = new int[2];
                    end = 1;
                    while (cursor != null) {
                        if (started == 24) { end = 2; break; }
                        if (SystemClock.elapsedRealtimeNanos() >= search.deadline) { end = 3; break; }
                        boolean cycle = false;
                        for (int i = 0; i < started; i++) if (seen[i] == cursor) cycle = true;
                        if (cycle) { end = 7; break; }
                        int at = 32 + started * 34;
                        a[at+32] = 0; a[at+33] = 0;
                        seen[started++] = cursor;
                        if (cursor == owner) a[16] = started - 1;
                        ViewParent parent = cursor.getParent();
                        node(cursor, parent, owner, a, at, matrix, location);
                        complete++;
                        cursor = parent instanceof View ? (View) parent : null;
                    }
                }
            } catch (Throwable ignored) { end = 6; s.captureFailed.incrementAndGet(); }
            a[13] = started; a[14] = complete; a[15] = end;
            a[17] = search.visited; a[18] = search.flags;
            a[9] = SystemClock.elapsedRealtimeNanos();
            TurnDiagnostics.srObservationCommit(2, Arrays.copyOf(a, 32 + started * 34), losses(s));
        } catch (Throwable ignored) {
            State s = state; if (s != null) s.captureFailed.incrementAndGet();
        }
    }
    private static SurfaceView find(View v, Search s, int depth) {
        if (v == null) return null;
        if (depth > 8) { s.flags |= 2; return null; }
        if (s.visited >= 64) { s.flags |= 1; return null; }
        if (SystemClock.elapsedRealtimeNanos() >= s.deadline) { s.flags |= 4; return null; }
        s.visited++;
        if (v instanceof SurfaceView) return (SurfaceView)v;
        if (v instanceof ViewGroup) {
            ViewGroup group = (ViewGroup)v;
            for (int i = 0, n = group.getChildCount(); i < n; i++) {
                if (s.visited >= 64) { s.flags |= 1; break; }
                if (SystemClock.elapsedRealtimeNanos() >= s.deadline) { s.flags |= 4; break; }
                SurfaceView found = find(group.getChildAt(i), s, depth + 1);
                if (found != null) return found;
            }
        }
        return null;
    }
    private static long bits(float f) { return Float.floatToRawIntBits(f); }
    private static void geo(long[] a, int field, long value) {
        a[23+field] = value; a[22] |= 1L << field;
    }
    private static void put(long[] a, int at, int field, long value) {
        a[at+field] = value; a[at+32] |= 1L << field;
    }
    private static void node(View v, ViewParent parent, View owner, long[] a, int at,
                             float[] matrix, int[] location) {
        put(a,at,0,System.identityHashCode(v)); put(a,at,1,v.getId());
        put(a,at,2,v.getClass().getName().hashCode());
        put(a,at,3,parent instanceof View ? System.identityHashCode(parent) : M);
        put(a,at,4,v.getLeft()); put(a,at,5,v.getTop()); put(a,at,6,v.getRight()); put(a,at,7,v.getBottom());
        put(a,at,8,v.getScrollX()); put(a,at,9,v.getScrollY());
        put(a,at,10,bits(v.getTranslationX())); put(a,at,11,bits(v.getTranslationY()));
        put(a,at,12,bits(v.getScaleX())); put(a,at,13,bits(v.getScaleY()));
        put(a,at,14,bits(v.getRotation())); put(a,at,15,bits(v.getAlpha()));
        put(a,at,16,v.getVisibility()); put(a,at,17,v.isAttachedToWindow() ? 1 : 0);
        put(a,at,18,v.isLayoutRequested() ? 1 : 0); put(a,at,19,v == owner ? 1 : 0);
        v.getMatrix().getValues(matrix);
        for (int i = 0; i < 9; i++) put(a,at,20+i,bits(matrix[i]));
        v.getLocationInWindow(location); put(a,at,29,location[0]); put(a,at,30,location[1]);
        put(a,at,31,v.getWindowVisibility()); a[at+33] = 1;
    }
    private static final class Envelope implements Runnable {
        final State s; final Runnable original; final Request r;
        Envelope(State s, Runnable original, Request r) { this.s=s; this.original=original; this.r=r; }
        public void run() {
            Scope scope = null, previous = null;
            boolean cleared = false;
            try {
                // An explicit async ingress starts its own depth. Save/restore an inline caller,
                // but never borrow that caller's request if diagnostic admission fails.
                try {
                    previous = s.local.get(); s.local.remove(); cleared = true;
                    if (r != null) scope = open(s, r, null, null, r.source, 4, M, M);
                }
                catch (Throwable ignored) { }
                original.run();
                emit(s, r, scope, 5, M, M);
            } catch (Throwable failure) {
                emit(s, r, scope, 6, M, M);
                SrRoutingDiagnostics.<RuntimeException>rethrow(failure);
            } finally {
                try {
                    if (cleared) {
                        if (previous == null) s.local.remove(); else s.local.set(previous);
                    }
                } catch (Throwable ignored) { }
            }
        }
    }
    @SuppressWarnings("unchecked")
    private static <T extends Throwable> void rethrow(Throwable failure) throws T { throw (T)failure; }
    private static final class Request {
        final int id, source, owner;
        final AtomicInteger calls = new AtomicInteger(), events = new AtomicInteger();
        Request(int id,int source,int owner) { this.id=id; this.source=source; this.owner=owner; }
    }
    private static final class Scope {
        final Request r; final Scope previous; final int source,owner,call,depth;
        Scope(Request r,Scope previous,int source,int owner,int call,int depth) {
            this.r=r; this.previous=previous; this.source=source; this.owner=owner; this.call=call; this.depth=depth;
        }
    }
    private static final class Search {
        final long deadline; int visited, flags;
        Search(long deadline) { this.deadline=deadline; }
    }
    private static final class State {
        final ThreadLocal<Scope> local = new ThreadLocal<Scope>();
        final AtomicInteger requests = new AtomicInteger();
        final AtomicLong requestDropped=new AtomicLong(), eventDropped=new AtomicLong(),
                scopeDropped=new AtomicLong(), captureDropped=new AtomicLong(), captureFailed=new AtomicLong();
        @SuppressWarnings("unchecked") final WeakReference<View>[] owners = (WeakReference<View>[])new WeakReference<?>[16];
        final int[][] captures = new int[16][2];
        int captureCount;
    }
}
