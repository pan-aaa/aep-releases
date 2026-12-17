package com.hozonauto.netahome.dockcard.media;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.io.IOException;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.FutureTask;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** Only the existing historical implementation registers this adapter. No strict identity is claimed. */
public final class HistoricalLyricProvider implements NativeLyricAdapter {
    /** Read the last captured event; never stamp a getter or cached value as a new source observation. */
    public interface PlaybackReader { Sample read(LyricProtocol.Track captured); }
    public static final class Sample {
        public final LyricProtocol.Track track;
        public final long sequence, observedElapsedMs, positionMs;
        public final int state;
        public Sample(LyricProtocol.Track captured, long observation, long observed, int status, long position) {
            track = captured; sequence = observation; observedElapsedMs = observed; state = status; positionMs = position;
        }
    }
    private static final long MAX_AGE_MS = 5000L, POLL_MS = 1000L, CACHE_TTL_MS = 1800000L;
    private static final int CACHE_ENTRIES = 16, CACHE_CHARS = 524288;
    private static final long[] RETRY_DELAYS_MS = {3000L, 5000L, 8000L, 10000L, 15000L};
    private final Handler main = new Handler(Looper.getMainLooper());
    private final PlaybackReader playback;
    private final ThreadPoolExecutor worker = new ThreadPoolExecutor(1, 1, 30L, TimeUnit.SECONDS,
            new ArrayBlockingQueue<Runnable>(1), new ThreadFactory() {
                @Override public Thread newThread(Runnable work) {
                    Thread thread = new Thread(work, "HistoricalLyrics"); thread.setDaemon(true); return thread;
                }
            }, new ThreadPoolExecutor.AbortPolicy());
    private final LinkedHashMap<String, Cached> cache = new LinkedHashMap<String, Cached>(16, 0.75f, true);
    private int cachedChars, failures;
    private long retryAfter;
    private String retryKey;
    private volatile Run current;

    public HistoricalLyricProvider(PlaybackReader events) {
        if (events == null) throw new IllegalArgumentException("Captured historical playback required");
        playback = events; worker.allowCoreThreadTimeOut(true);
    }

    @Override public void start(Context application, LyricProtocol.Track expected) {
        LyricProtocol.requireLocalMain(); stop();
        if (application == null || !HistoricalLyricsClient.eligible(expected)) {
            LyricDiagnostics.record(LyricDiagnostics.PROVIDER_INELIGIBLE, OfflineMusicDiagnostics.track(expected)); return;
        }
        LyricDiagnostics.record(LyricDiagnostics.PROVIDER_STARTED, OfflineMusicDiagnostics.track(expected));
        OfflineMusicDiagnostics.lyricIdentity(application.getApplicationContext());
        Run next = new Run(expected,application.getApplicationContext());
        // A fresh Run for the same song retains its ordinary retry history, including after stop().
        if (!next.key.equals(retryKey)) { retryKey = next.key; failures = 0; retryAfter = 0; }
        current = next;
        try { next.open(); }
        catch (RuntimeException unavailable) { next.close(); McLyricEngine.diagnostic("historical_start", unavailable); }
    }

    @Override public void stop() {
        LyricProtocol.requireLocalMain();
        Run old = current; current = null;
        if (old != null) old.close();
    }

    /** May be called at Binder ingress; no protocol/UI state is touched on this thread. */
    public void cancelPending() {
        Run old = current;
        if (old != null) old.cancelWork();
    }

    public boolean runningFor(LyricProtocol.Track expected) {
        LyricProtocol.requireLocalMain();
        Run active = current; return active != null && active.track == expected && active.live();
    }

    /** A snapshot never performs a cache lookup (which would alter LRU/expiry) or starts a Run. */
    void healthState(LyricHealth.State s) {
        Run active=current;
        s.cacheEntries=LyricHealth.bucket(cache.size());
        s.cacheState=active==null?0:active.diagnosticCache;
        s.requestState=active==null?1:active.closed || active.cancelled?7:active.documentSent?4:
                active.busy?2:SystemClock.elapsedRealtime()<Math.max(retryAfter,
                        HistoricalLyricsClient.serviceRetryAt())?5:6;
        if(active!=null) s.trace=active.diagnosticRequest;
    }
    private final class Run implements Runnable {
        final LyricProtocol.Track track;
        OfflineMusicDiagnostics.Trace diagnosticRequest;
        final String key;
        final HistoricalLyricsClient.Cancel cancellation = new HistoricalLyricsClient.Cancel();
        LyricProtocol.Session session;
        Sample last;
        long eventSequence, lastObservation = -1;
        volatile boolean cancelled;
        boolean closed, busy, documentSent;
        int diagnosticCache; // 0 unobserved, 1 hit, 2 miss
        int diagnosticAttempts;
        volatile FutureTask<Void> task;
        Runnable delivery;
        long requestExpires;
        final Runnable requestTimeout = new Runnable() {
            @Override public void run() {
                if (busy && live()) { diagnosticDelivery(OfflineMusicDiagnostics.TIMEOUT,0); OfflineMusicDiagnostics.record(6,2,diagnosticRequest); backoff(Run.this, null); close(); }
            }
        };

        final HistoricalLyricsClient client;
        Run(LyricProtocol.Track captured,Context context) {
            track = captured; key = cacheKey(captured); diagnosticRequest=OfflineMusicDiagnostics.track(captured);
            client=new HistoricalLyricsClient(context,"");
        }

        void open() {
            // Capture the Run before connect: an old reply can never obtain a replacement Session.
            session = LyricProtocol.connect(LyricProtocol.VERSION, "historical.metadata.search");
            if (session.track() != track || !observe()) { close(); return; }
            request(); if (live()) main.postDelayed(this, POLL_MS);
        }

        boolean live() {
            return !closed && !cancelled && current == this && session != null && !session.closed
                    && session.track == track;
        }

        boolean observe() {
            if (!live()) { OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 1, 1); return false; }
            Sample sample = playback.read(track);
            long now = SystemClock.elapsedRealtime();
            int pauseCause = sampleRejection(sample, now);
            if (pauseCause != 0) {
                OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 1, pauseCause);
                LyricDiagnostics.record(LyricDiagnostics.SAMPLE_REJECTED, diagnosticRequest); return false;
            }
            if (now - sample.observedElapsedMs > MAX_AGE_MS) {
                if (sample != last) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 1);
                else if (!documentSent) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 2);
                else if (sample.state != LyricProtocol.PAUSED) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 3);
                else if (McLyricEngine.retireHistoricalPause(session, sample)) {
                    // The engine closed this session. Normal close below still cancels every Run task;
                    // it must not issue a real disconnect for the separate display-only record.
                    session = null;
                }
                LyricDiagnostics.record(LyricDiagnostics.SAMPLE_REJECTED, diagnosticRequest); return false;
            }
            if (sample.sequence == lastObservation) return sample == last;
            last = sample; lastObservation = sample.sequence;
            if (!send(LyricProtocol.POSITION, null)) return false;
            return sample.state != LyricProtocol.STOPPED;
        }

        /** Same original observe predicate, grouped only to expose the first rejection. */
        int sampleRejection(Sample sample, long now) {
            if (!live()) return 1;
            if (sample == null
                    || sample.track != track) return 2;
            if (sample.sequence <= 0
                    || sample.sequence < lastObservation) return 3;
            if (sample.observedElapsedMs < 0
                    || now < sample.observedElapsedMs) return 4;
            if (sample.state < LyricProtocol.PLAYING
                    || sample.state > LyricProtocol.STOPPED) return 5;
            if (sample.positionMs < 0
                    || sample.positionMs > Integer.MAX_VALUE) return 6;
            if (track.durationMs>0 && sample.positionMs > track.durationMs) return 7;
            if ((last != null && sample.observedElapsedMs < last.observedElapsedMs)) return 8;
            return 0;
        }

        boolean send(int kind, String lrc) {
            if (!live() || last == null || eventSequence == Long.MAX_VALUE) return false;
            long now = SystemClock.elapsedRealtime();
            long age = now - last.observedElapsedMs;
            if (age < 0 || age > MAX_AGE_MS) return false;
            long position = last.positionMs;
            if (last.state == LyricProtocol.PLAYING) position += age;
            position = Math.min(track.durationMs>0?track.durationMs:Integer.MAX_VALUE, position);
            // Keep the original observation timestamp. Network completion cannot renew playback health.
            boolean accepted = session.submit(LyricProtocol.VERSION, track, ++eventSequence, last.observedElapsedMs,
                    LyricProtocol.TIME_UNIT, kind, last.state, position, lrc);
            if (kind == LyricProtocol.DOCUMENT) LyricDiagnostics.record(accepted
                    ? LyricDiagnostics.DOCUMENT_ACCEPTED : LyricDiagnostics.DOCUMENT_REJECTED, diagnosticRequest);
            if (kind == LyricProtocol.DOCUMENT) diagnosticDelivery(accepted?OfflineMusicDiagnostics.OK:OfflineMusicDiagnostics.REFUSED,1);
            return accepted;
        }

        void diagnosticDelivery(int reason,long documentAttempt) {
            OfflineMusicDiagnostics.lyrics(diagnosticRequest,track.generation,diagnosticAttempts,
                    diagnosticRequest==null?0:diagnosticRequest.lyricProvider,8,reason,documentAttempt,documentSent?1:0,busy?1:0,0);
        }

        @Override public void run() {
            try {
                if (!observe()) { close(); return; }
                if (!documentSent && !busy) request();
                if (live()) main.postDelayed(this, POLL_MS);
            } catch (RuntimeException unavailable) {
                close(); McLyricEngine.diagnostic("historical_poll", unavailable);
            }
        }

        void request() {
            if (!live() || busy || documentSent) return;
            String hit = cached(key);
            if (hit != null && OnlineLyricsFlow.accepts(track,hit)) {
                diagnosticRequest=OfflineMusicDiagnostics.request(track);
                if(diagnosticRequest!=null) diagnosticRequest.lyricProvider=cache.get(key).provider;
                diagnosticCache=1;
                LyricDiagnostics.record(LyricDiagnostics.CACHE_HIT, diagnosticRequest);
                OfflineMusicDiagnostics.lyrics(diagnosticRequest,track.generation,diagnosticAttempts,cache.get(key).provider,6,OfflineMusicDiagnostics.OK,1,cache.size(),0,0);
                documentSent = send(LyricProtocol.DOCUMENT, hit);
                if (documentSent) clearRetry(this); else close();
                return;
            }
            diagnosticCache=2;
            if (SystemClock.elapsedRealtime() < Math.max(retryAfter, HistoricalLyricsClient.serviceRetryAt())) return;
            final OfflineMusicDiagnostics.Trace attempt=OfflineMusicDiagnostics.request(track);
            diagnosticRequest=attempt;
            final int number=diagnosticAttempts==Integer.MAX_VALUE?diagnosticAttempts:++diagnosticAttempts;
            OfflineMusicDiagnostics.lyrics(attempt,track.generation,number,0,6,OfflineMusicDiagnostics.OBSERVED,0,cache.size(),0,0);
            LyricDiagnostics.record(LyricDiagnostics.REQUEST_STARTED, attempt);
            busy = true;
            requestExpires = SystemClock.elapsedRealtime() + HistoricalLyricsClient.DEADLINE_MS;
            main.postDelayed(requestTimeout, HistoricalLyricsClient.DEADLINE_MS);
            FutureTask<Void> next = new FutureTask<Void>(new java.util.concurrent.Callable<Void>() {
                @Override public Void call() {
                    HistoricalLyricsClient.Document answer = null;
                    Exception failed = null;
                    try {
                        answer = client.fetch(track, cancellation, attempt,number);
                        LyricDiagnostics.record(LyricDiagnostics.REQUEST_MATCHED, attempt);
                    }
                    catch (IOException | RuntimeException unavailable) {
                        failed = unavailable; LyricDiagnostics.record(LyricDiagnostics.REQUEST_FAILED, attempt);
                        OfflineMusicDiagnostics.record(LyricDiagnostics.REQUEST_FAILED,
                                HistoricalLyricsClient.failureReason(unavailable), attempt);
                    }
                    final HistoricalLyricsClient.Document result = answer;
                    final Exception failure = failed;
                    synchronized (Run.this) {
                        if (cancelled) { diagnosticDelivery(OfflineMusicDiagnostics.CANCELLED,0); OfflineMusicDiagnostics.record(22,16,attempt); return null; }
                        delivery = new Runnable() {
                            @Override public void run() {
                                main.removeCallbacks(requestTimeout);
                                delivery = null; busy = false; task = null;
                                try {
                                    if (!live()) { diagnosticDelivery(OfflineMusicDiagnostics.STALE,0); OfflineMusicDiagnostics.record(22,10,attempt); close(); return; }
                                    if (SystemClock.elapsedRealtime() >= requestExpires) { diagnosticDelivery(OfflineMusicDiagnostics.TIMEOUT,0); backoff(Run.this, failure); close(); return; }
                                    if (failure != null || result == null) { diagnosticDelivery(failure==null?OfflineMusicDiagnostics.FAILED:HistoricalLyricsClient.failureReason(failure),0); backoff(Run.this, failure); return; }
                                    // Revalidate the captured instance and a real recent event before any cache/commit.
                                    if (!observe() || !send(LyricProtocol.DOCUMENT, result.lrc) || !live()) { close(); return; }
                                    if(result.primary) put(key,result.lrc,result.provider);
                                    clearRetry(Run.this); documentSent = true;
                                    OfflineMusicDiagnostics.lyrics(attempt,track.generation,number,result.provider,8,OfflineMusicDiagnostics.OK,1,cache.size(),0,0);
                                } catch (RuntimeException unavailable) {
                                    close(); McLyricEngine.diagnostic("historical_delivery", unavailable);
                                }
                            }
                        };
                        main.post(delivery);
                    }
                    return null;
                }
            });
            synchronized (this) {
                if (cancelled) { busy = false; next.cancel(true); return; }
                task = next;
            }
            try { worker.execute(next); }
            catch (RuntimeException capacity) {
                OfflineMusicDiagnostics.record(6,15,attempt);
                main.removeCallbacks(requestTimeout); task = null; busy = false; backoff(this, capacity);
            }
        }

        void cancelWork() {
            FutureTask<Void> previous;
            synchronized (this) {
                cancelled = true; previous = task; task = null;
                if (delivery != null) { main.removeCallbacks(delivery); delivery = null; }
            }
            cancellation.cancel();
            if (previous != null) { previous.cancel(true); worker.remove(previous); worker.purge(); }
        }

        void close() {
            if (closed) return;
            diagnosticDelivery(OfflineMusicDiagnostics.DESTROYED,0);
            closed = true;
            if (current == this) current = null;
            main.removeCallbacks(this); main.removeCallbacks(requestTimeout); cancelWork(); last = null;
            LyricProtocol.Session previous = session; session = null;
            if (previous != null) previous.close();
        }
    }

    private static String cacheKey(LyricProtocol.Track track) {
        return track.source + ":" + part(track.id) + part(track.title) + part(track.artist)
                + part(track.album) + track.durationMs;
    }
    private static String part(String value) { return value.length() + ":" + value; }

    private String cached(String key) {
        long now = SystemClock.elapsedRealtime();
        Iterator<Map.Entry<String, Cached>> iterator = cache.entrySet().iterator();
        while (iterator.hasNext()) {
            Cached item = iterator.next().getValue();
            if (now < item.created || now - item.created > CACHE_TTL_MS) { cachedChars -= item.lrc.length(); iterator.remove(); }
        }
        Cached value = cache.get(key); return value == null ? null : value.lrc;
    }

    private void put(String key, String lrc,int provider) {
        Cached previous = cache.put(key, new Cached(lrc, SystemClock.elapsedRealtime(),provider));
        if (previous != null) cachedChars -= previous.lrc.length();
        cachedChars += lrc.length();
        Iterator<Map.Entry<String, Cached>> iterator = cache.entrySet().iterator();
        while ((cache.size() > CACHE_ENTRIES || cachedChars > CACHE_CHARS) && iterator.hasNext()) {
            cachedChars -= iterator.next().getValue().lrc.length(); iterator.remove();
        }
    }

    private void clearRetry(Run run) {
        if (!run.live() || !run.key.equals(retryKey)) return;
        failures = 0; retryAfter = 0;
    }

    private void backoff(Run run, Exception error) {
        if (!run.live() || !run.key.equals(retryKey) || HistoricalLyricsClient.isServiceFailure(error)) return;
        failures = Math.min(RETRY_DELAYS_MS.length, failures + 1);
        retryAfter = SystemClock.elapsedRealtime() + RETRY_DELAYS_MS[failures - 1];
        OfflineMusicDiagnostics.lyrics(run.diagnosticRequest,run.track.generation,run.diagnosticAttempts,0,5,OfflineMusicDiagnostics.OBSERVED,
                1,retryAfter-SystemClock.elapsedRealtime(),failures,0);
    }

    private static final class Cached {
        final String lrc;
        final long created;
        final int provider;
        Cached(String text, long time,int source) { lrc = text; created = time; provider=source; }
    }
}
