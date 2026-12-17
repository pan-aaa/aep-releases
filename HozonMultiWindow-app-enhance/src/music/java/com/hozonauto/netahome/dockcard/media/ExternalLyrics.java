package com.hozonauto.netahome.dockcard.media;

import android.content.Context;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.PlaybackState;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.hozonauto.netahome.dockcard.media.sources.SelectionGuard;
import com.hozonauto.netahome.dockcard.media.sources.SourceAvailability;
import com.hozonauto.netahome.dockcard.media.sources.SourceCapabilities;
import com.hozonauto.netahome.dockcard.media.sources.SourceCatalog;
import java.io.IOException;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.FutureTask;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** Selected session documents and metadata search; neither is an atomic playback event protocol. */
public final class ExternalLyrics {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ThreadPoolExecutor WORK = new ThreadPoolExecutor(1, 1, 30L, TimeUnit.SECONDS,
            new ArrayBlockingQueue<Runnable>(1), new ThreadFactory() {
                @Override public Thread newThread(Runnable action) {
                    Thread thread = new Thread(action, "ExternalMetadataLyrics"); thread.setDaemon(true); return thread;
                }
            }, new ThreadPoolExecutor.AbortPolicy());
    private static Binding current;
    private static long generations;
    static { WORK.allowCoreThreadTimeOut(true); }
    private ExternalLyrics() { }

    /** Already-observed scalar only; no validation, controller read or business decision. */
    public static long diagnosticTrackEpoch(SelectionGuard.Stamp stamp) {
        try { Binding value=current;return value!=null && value.stamp==stamp?value.diagnosticTrackEpoch:0; }
        catch(Throwable ignored) { return 0; }
    }

    /** Only BrowserSession calls this after package/user/UID/signer and actual token validation. */
    public static void observe(Context context, SelectionGuard.Stamp stamp, MediaController controller, PlaybackFollowDiagnostics.Link link) {
        observe(context, stamp, controller, true,link);
    }
    /** An extras callback is a passive wakeup, never a search or retry trigger. Its payload is ignored. */
    public static void extrasChanged(Context context, SelectionGuard.Stamp stamp, MediaController controller, PlaybackFollowDiagnostics.Link link) {
        observe(context, stamp, controller, false,link);
    }
    private static void observe(Context context, SelectionGuard.Stamp stamp, MediaController controller, boolean search, PlaybackFollowDiagnostics.Link link) {
        LyricProtocol.requireLocalMain();
        if (!SelectionGuard.accepts(stamp) || !stamp.external() || controller == null) return;
        OfflineMusicDiagnostics.lyricIdentity(context.getApplicationContext());
        if (current == null || current.closed || current.stamp != stamp || !current.token.equals(controller.getSessionToken())) {
            stop(); current = new Binding(context.getApplicationContext(), stamp, controller);
        }
        current.followLink=link;
        current.refresh(search,true);
    }
    /** Current publication only. The caller retains its raw metadata for delegate reconciliation. */
    public static MediaMetadata metadata(SelectionGuard.Stamp stamp, MediaController controller, MediaMetadata raw) {
        LyricProtocol.requireLocalMain();
        Binding value = current;
        try {
            if (value == null || value.closed || value.stamp != stamp || controller == null) return raw;
            if (!value.token.equals(controller.getSessionToken()) || !value.valid()) {
                value.clearProjection(); return raw;
            }
            return value.metadata(raw);
        } catch (RuntimeException unavailable) {
            if (value != null) value.clearProjection();
            return raw;
        }
    }
    public static void close(SelectionGuard.Stamp stamp) {
        LyricProtocol.requireLocalMain(); if (current != null && current.stamp == stamp) stop();
    }
    static void stop() {
        if (current != null) { Binding old = current; current = null; old.close(); }
    }
    public static void beforeCommand(SelectionGuard.Stamp stamp, int command) {
        LyricProtocol.requireLocalMain();
        Binding value = current;
        if (value == null || value.stamp != stamp || command < 3 || command > 5) return;
        value.awaitUpdate = SystemClock.elapsedRealtime();
        value.awaitSong = command == 5 ? null : value.song;
        value.cancel(); SourceCapabilities.lyrics(stamp, "等待播放器确认新曲目／进度");
        McLyricEngine.refreshExternal();
    }

    private static final class Song {
        final String id, title, artist, album, sodaId;
        final long duration;
        Song(MediaMetadata metadata, boolean soda) {
            this(metadata, text(metadata, MediaMetadata.METADATA_KEY_ARTIST), soda);
        }
        Song(MediaMetadata metadata, String originalArtist) {
            this(metadata, originalArtist, false);
        }
        Song(MediaMetadata metadata, String originalArtist, boolean soda) {
            id = text(metadata, MediaMetadata.METADATA_KEY_MEDIA_ID);
            sodaId = soda ? HistoricalLyricsClient.sodaHint(metadata, id) : "";
            title = text(metadata, MediaMetadata.METADATA_KEY_TITLE);
            artist = originalArtist;
            album = text(metadata, MediaMetadata.METADATA_KEY_ALBUM);
            duration = metadata.getLong(MediaMetadata.METADATA_KEY_DURATION);
        }
        boolean same(Song other) {
            return other != null && id.equals(other.id) && sodaId.equals(other.sodaId) && title.equals(other.title) && artist.equals(other.artist)
                    && album.equals(other.album) && duration == other.duration;
        }
        boolean sameBase(Song other) {
            return other != null && id.equals(other.id) && sodaId.equals(other.sodaId) && title.equals(other.title)
                    && album.equals(other.album) && duration == other.duration;
        }
    }
    private static String text(MediaMetadata metadata, String key) {
        CharSequence text = metadata.getText(key);
        if (text == null) return "";
        if (text.length() > 512) throw new IllegalArgumentException("metadata_bound");
        return text.toString();
    }
    private static final class Binding implements Runnable {
        final Context context;
        final SelectionGuard.Stamp stamp;
        final MediaController controller;
        final MediaSession.Token token;
        final SourceCatalog.Entry entry;
        final int uid;
        final OfflineMusicDiagnostics.Trace trace;
        final PlaybackFollowDiagnostics.Lane followLane=PlaybackFollowDiagnostics.lane();
        PlaybackFollowDiagnostics.Link followLink;
        long diagnosticTrackEpoch;
        long metadataStableAt;
        int metadataGate=-1,searchAttempts;
        LyricDocument retainedDocument;
        int retainedProvider;
        boolean deterministicHeld;
        Song song, awaitSong;
        PlaybackState playback;
        Request request;
        NetaSessionLyrics.Input projection, inspected;
        LyricDocument inspectedDocument;
        Song inspectedSong, loadingBase;
        MediaMetadata projectedRaw, projectedMetadata;
        long awaitUpdate, loadingUntil;
        int retriesForSong; // Retry budget survives pause/invalid-state cancellation; changes only for a new song/replay.
        boolean closed, refreshing, scheduled;
        Binding(Context application, SelectionGuard.Stamp selected, MediaController actual) {
            context = application; stamp = selected; controller = actual; token = actual.getSessionToken();
            entry = SourceCatalog.byUi(stamp.uiId); uid = entry == null ? -1 : SourceAvailability.inspect(context, entry).uid;
            trace = OfflineMusicDiagnostics.capture(stamp);
        }
        boolean valid() {
            return !closed && current == this && SelectionGuard.accepts(stamp) && entry != null
                    && entry.packageName.equals(controller.getPackageName()) && token.equals(controller.getSessionToken())
                    && SourceAvailability.identityRejection(context, entry, uid) == null;
        }
        void refresh() { refresh(true,false); }
        MediaMetadata metadata(MediaMetadata raw) {
            if (raw == null || projection == null || song == null) { clearMetadataMemo(); return raw; }
            try {
                if (!new Song(raw, projection.artist).same(song) || !projection.id.equals(song.id)) {
                    clearMetadataMemo(); return raw;
                }
                if (projectedRaw == raw) return projectedMetadata;
                projectedRaw = raw;
                projectedMetadata = NetaSessionLyrics.restoreArtist(raw, projection);
                return projectedMetadata;
            } catch (RuntimeException malformed) { clearProjection(); return raw; }
        }
        void clearMetadataMemo() { projectedRaw = null; projectedMetadata = null; }
        void clearProjection() { projection = null; clearMetadataMemo(); }
        void projection(NetaSessionLyrics.Input value) {
            if (projection == null || !projection.same(value)) clearMetadataMemo();
            projection = value;
        }
        void refresh(boolean search, boolean diagnosticDirect) {
            if (refreshing) return;
            if (search) { MAIN.removeCallbacks(this); scheduled = false; }
            refreshing = true;
            long sample=PlaybackFollowDiagnostics.next();
            PlaybackFollowDiagnostics.Link diagnosticLink=followLink;
            try {
                if (!valid()) {
                    PlaybackFollowDiagnostics.record(followLane,trace,PlaybackFollowDiagnostics.LYRIC_GATE,diagnosticLink,
                            sample,null,-1,0,awaitUpdate,5,(search?1:0)|(diagnosticDirect?16:0),0,0,0,0,diagnosticTrackEpoch);
                    OfflineMusicDiagnostics.record(22, 10, trace); close(); return;
                }
                // Header/metadata reads fence observed changes; they are not a source-atomic transaction.
                MediaMetadata first = controller.getMetadata();
                boolean neta = NetaSessionLyrics.PACKAGE.equals(entry.packageName);
                boolean soda = "com.luna.music.car".equals(entry.packageName);
                NetaSessionLyrics.Input before = null, afterExtras = null;
                if (!neta) before = NetaSessionLyrics.fromPlayer(first);
                if (neta) try { before = NetaSessionLyrics.read(entry.packageName, first, controller.getExtras()); }
                catch (RuntimeException unavailable) { before = null; }
                PlaybackState state = controller.getPlaybackState();
                MediaMetadata second = controller.getMetadata();
                if (!neta) afterExtras = NetaSessionLyrics.fromPlayer(second);
                if (neta) try { afterExtras = NetaSessionLyrics.read(entry.packageName, second, controller.getExtras()); }
                catch (RuntimeException unavailable) { afterExtras = null; }
                NetaSessionLyrics.Input previousProjection = projection;
                NetaSessionLyrics.Input source = NetaSessionLyrics.fence(before, afterExtras);
                Song candidate = first == null ? null : neta ? new Song(first, source == null ? "" : source.artist) : new Song(first, soda);
                Song after = second == null ? null : neta ? new Song(second, source == null ? "" : source.artist) : new Song(second, soda);
                if (candidate == null || !candidate.same(after)) {
                    PlaybackFollowDiagnostics.record(followLane,trace,PlaybackFollowDiagnostics.LYRIC_GATE,diagnosticLink,
                            sample,state,-1,candidate==null?0:candidate.duration,awaitUpdate,3,(search?1:0)|(diagnosticDirect?16:0),0,0,0,0,diagnosticTrackEpoch);
                    OfflineMusicDiagnostics.record(29, candidate == null ? 18 : 17, trace);
                    cancel(); clearProjection(); song = null; playback = null; SourceCapabilities.lyrics(stamp, "没有稳定的曲目信息");
                    metadataStableAt=0;metadataObservation(3,candidate);
                } else {
                    if (source == null) { clearProjection(); clearInspection(); } else if (neta) projection(source);
                    long now = SystemClock.elapsedRealtime();
                    boolean changed = !candidate.same(song);
                    boolean replay = state != null && playback != null
                            && state.getLastPositionUpdateTime() > playback.getLastPositionUpdateTime()
                            && state.getPosition() + 1000L < position(playback, state.getLastPositionUpdateTime(), candidate.duration);
                    boolean projectionOnly = changed && candidate.sameBase(song)
                            && (source != null || previousProjection != null);
                    if (!candidate.sameBase(loadingBase) || replay) { loadingBase = null; loadingUntil = 0L; }
                    if (source != null && "loading".equals(source.state) && loadingBase == null) {
                        loadingBase = new Song(first, ""); loadingUntil = now + 2000L;
                    }
                    if (changed || replay) {
                        metadataStableAt=now;metadataGate=-1;retainedDocument=null;retainedProvider=0;
                        searchAttempts=0;
                        deterministicHeld=false;
                        diagnosticTrackEpoch=PlaybackFollowDiagnostics.next();
                        OfflineMusicDiagnostics.record(29, 17, trace); cancel();
                        if (!candidate.sameBase(song) || replay) clearMetadataMemo();
                        if (!projectionOnly || replay) retriesForSong = 0;
                    }
                    song = candidate; playback = state;
                    metadataObservation(now-metadataStableAt<750L?1:HistoricalLyricsClient.eligible(trackShape(candidate))?0:2,candidate);
                    if (awaitUpdate != 0 && state != null && state.getLastPositionUpdateTime() >= awaitUpdate
                            && (awaitSong == null || changed && !projectionOnly || replay)) { awaitUpdate = 0; awaitSong = null; }
                    boolean diagnosticValidState=validState(state, now, candidate.duration);
                    PlaybackFollowDiagnostics.record(followLane,trace,PlaybackFollowDiagnostics.LYRIC_GATE,diagnosticLink,
                            sample,state,now,candidate.duration,awaitUpdate,!diagnosticValidState?1:awaitUpdate!=0?2:0,
                            (search?1:0)|(changed?2:0)|(replay?4:0)|(projectionOnly?8:0)|(diagnosticDirect?16:0),0,0,0,0,diagnosticTrackEpoch);
                    if (!diagnosticValidState || awaitUpdate != 0) {
                        OfflineMusicDiagnostics.record(30, 19, trace);
                        cancel(); SourceCapabilities.lyrics(stamp, "等待真实播放状态／进度");
                    } else {
                        if (source != null) {
                            if (inspected == null || !inspected.same(source) || !candidate.same(inspectedSong)) {
                                inspected = source; inspectedSong = candidate; inspectedDocument = source.document(first);
                                OfflineMusicDiagnostics.lyrics(trace,diagnosticTrackEpoch,0,7,19,
                                        inspectedDocument == null ? OfflineMusicDiagnostics.REFUSED : OfflineMusicDiagnostics.OK,1,0,0,0);
                            }
                            source = inspected;
                            if (neta) projection(source);
                        }
                        LyricDocument sourceDocument = source == null ? null : inspectedDocument;
                        if (sourceDocument != null && sourceDocument.timed()) {
                            if (request == null || request.sessionInput != source) {
                                retireRequest();
                                LyricProtocol.Track track = track(candidate);
                                request = new Request(this, track, source);
                                OfflineMusicDiagnostics.lyrics(request.trace,track.generation,0,7,19,OfflineMusicDiagnostics.OK,1,0,0,0);
                                request.accept(sourceDocument);
                            }
                        } else {
                            if (request != null && request.sessionInput != null) retireRequest();
                            if (sourceDocument!=null && sourceDocument.plain() && request!=null && request.document==null) {
                                request.provider=7;
                                if(request.trace!=null) request.trace.lyricProvider=7;
                                OfflineMusicDiagnostics.lyrics(request.trace,request.track.generation,request.attempt,7,19,OfflineMusicDiagnostics.LYRIC_PLAIN,0,0,0,0);
                                request.accept(sourceDocument);
                            }
                            boolean loading = source != null && "loading".equals(source.state) && now < loadingUntil;
                            if (neta && loading) {
                                retireRequest();
                                SourceCapabilities.sessionLyrics(stamp, loading ? "等待源应用完整歌词" : "暂不可用，显示媒体信息");
                            } else if (search && request != null && request.retryAt > 0
                                    && now >= request.retryAt && now >= HistoricalLyricsClient.serviceRetryAt() && retriesForSong < 2 && searchAttempts<3
                                    && state.getState() == PlaybackState.STATE_PLAYING) {
                                Request previous = request;
                                LyricProtocol.Track retryTrack = previous.track;
                                 LyricDocument preview = previous.document != null && previous.document.plain() ? previous.document : null;
                                 int previousProvider = previous.provider;
                                request = null; previous.close(); retriesForSong++;
                                request = new Request(this, retryTrack);
                                 if(preview!=null) {
                                     request.provider=previousProvider;
                                     if(request.trace!=null) request.trace.lyricProvider=previousProvider;
                                     request.accept(preview);
                                 }
                                OfflineMusicDiagnostics.lyrics(request.trace,retryTrack.generation,searchAttempts+1,0,5,OfflineMusicDiagnostics.OBSERVED,retriesForSong,0,0,0);
                                request.start();
                            } else if (search && request == null) {
                                LyricProtocol.Track track = track(candidate);
                                if (!HistoricalLyricsClient.eligible(track)) {
                                    OfflineMusicDiagnostics.record(29, 18, trace);
                                    SourceCapabilities.lyrics(stamp, "曲目信息不可用，显示媒体信息");
                                } else if(retainedDocument!=null && retainedDocument.timed()) {
                                    request=new Request(this,track);request.provider=retainedProvider;
                                    if(request.trace!=null) request.trace.lyricProvider=retainedProvider;
                                    OfflineMusicDiagnostics.lyrics(request.trace,track.generation,searchAttempts,retainedProvider,6,OfflineMusicDiagnostics.OK,1,0,0,0);
                                    request.accept(retainedDocument);
                                } else if(now-metadataStableAt>=750L && searchAttempts<3 && !deterministicHeld) {
                                    request = new Request(this, track);
                                    if(sourceDocument!=null && sourceDocument.plain()) {
                                        request.provider=7;
                                        if(request.trace!=null) request.trace.lyricProvider=7;
                                        OfflineMusicDiagnostics.lyrics(request.trace,track.generation,searchAttempts+1,7,19,OfflineMusicDiagnostics.LYRIC_PLAIN,0,0,0,0);
                                        request.accept(sourceDocument);
                                    }
                                    OfflineMusicDiagnostics.record(29, 1, request.trace);
                                    OfflineMusicDiagnostics.record(30, 1, request.trace);
                                    request.start();
                                }
                            }
                        }
                    }
                }
            } catch (RuntimeException unavailable) {
                PlaybackFollowDiagnostics.record(followLane,trace,PlaybackFollowDiagnostics.LYRIC_GATE,diagnosticLink,
                        sample,null,-1,0,awaitUpdate,4,(search?1:0)|(diagnosticDirect?16:0),0,0,0,0,diagnosticTrackEpoch);
                OfflineMusicDiagnostics.record(29, 15, trace);
                cancel(); clearProjection(); playback = null; SourceCapabilities.lyrics(stamp, "会话信息不可读取，显示媒体信息");
            } finally {
                refreshing = false;
            }
            if (!closed && current == this && SelectionGuard.accepts(stamp) && !scheduled) {
                long stableRemaining=metadataStableAt+750L-SystemClock.elapsedRealtime();
                scheduled = true; MAIN.postDelayed(this,request==null && stableRemaining>0L?Math.min(1000L,stableRemaining):1000L);
            }
            McLyricEngine.refreshExternal();
        }
        @Override public void run() { scheduled = false; refresh(); }
        LyricProtocol.Track trackShape(Song candidate) {
            return new LyricProtocol.Track(stamp.uiId,candidate.id.isEmpty()?"local":candidate.id,candidate.title,candidate.artist,candidate.album,candidate.duration,0);
        }
        void metadataObservation(int gate,Song candidate) {
            if(metadataGate==gate) return;metadataGate=gate;
            OfflineMusicDiagnostics.lyrics(trace,diagnosticTrackEpoch,0,0,7,gate==0?OfflineMusicDiagnostics.OK:
                    gate==2?OfflineMusicDiagnostics.METADATA_MISSING:OfflineMusicDiagnostics.REFUSED,gate,
                    candidate==null?0:candidate.title.length(),candidate==null?0:candidate.artist.length(),candidate==null?0:candidate.duration);
        }
        LyricProtocol.Track track(Song candidate) {
            long epoch = ++generations;
            // A missing ID remains only a local search key, never an upstream identity claim.
            String identity = candidate.sodaId.isEmpty() ? candidate.id : candidate.sodaId;
            if(NetaSessionLyrics.PACKAGE.equals(entry.packageName) && (projection==null || !identity.equals(projection.id)))
                identity="unverified:"+identity;
            return new LyricProtocol.Track(stamp.uiId, identity.isEmpty() ? "session-metadata-" + epoch : identity,
                    candidate.title, candidate.artist, candidate.album, candidate.duration, epoch);
        }
        void retireRequest() { if (request != null) { Request old = request; request = null; old.close(); } }
        void clearInspection() { inspected = null; inspectedSong = null; inspectedDocument = null; }
        void cancel() { retireRequest(); clearInspection(); }
        void close() { closed = true; MAIN.removeCallbacks(this); scheduled = false; cancel(); clearProjection(); playback = null; song = null; retainedDocument=null;loadingBase = null; loadingUntil = 0L; }
    }
    private static boolean validState(PlaybackState state, long now, long duration) {
        if (state == null || duration > Integer.MAX_VALUE || state.getPosition() < 0
                || state.getPosition() > (duration>0?duration:Integer.MAX_VALUE) || state.getLastPositionUpdateTime() <= 0
                || state.getLastPositionUpdateTime() > now) return false;
        int kind = state.getState(); float speed = state.getPlaybackSpeed();
        if (duration>0 && kind == PlaybackState.STATE_PLAYING && state.getPosition()
                + (now - state.getLastPositionUpdateTime()) * (double) speed > duration + 5000L) return false;
        return (kind == PlaybackState.STATE_PAUSED || kind == PlaybackState.STATE_PLAYING)
                && !Float.isNaN(speed) && !Float.isInfinite(speed)
                && (kind != PlaybackState.STATE_PLAYING || (speed > 0 && speed <= 4f));
    }
    private static long position(PlaybackState state, long at, long duration) {
        double value = state.getPosition();
        if (state.getState() == PlaybackState.STATE_PLAYING)
            value += Math.max(0L, at - state.getLastPositionUpdateTime()) * (double) state.getPlaybackSpeed();
        return Math.max(0L, Math.min(duration>0?duration:Integer.MAX_VALUE, (long) value));
    }
    private static final class Request {
        final Binding binding;
        final LyricProtocol.Track track;
        NetaSessionLyrics.Input sessionInput;
        final HistoricalLyricsClient.Cancel cancellation = new HistoricalLyricsClient.Cancel();
        final OfflineMusicDiagnostics.Trace trace;
        final long deadline = SystemClock.elapsedRealtime() + HistoricalLyricsClient.DEADLINE_MS;
        FutureTask<Void> task;
        Runnable delivery;
        volatile boolean closed;
        LyricDocument document;
        LyricFrame frame;
        boolean presented, displayed;
        long retryAt; // Zero means no automatic retry (permanent failure or exhausted budget).
        int healthStatus=1; // 1 inflight, 2 failed and held, 3 document, 4 closed. Diagnostics only.
        int provider,attempt;
        Request(Binding captured, LyricProtocol.Track identity) {
            this(captured, identity, null);
        }
        Request(Binding captured, LyricProtocol.Track identity, NetaSessionLyrics.Input source) {
            binding = captured; track = identity; sessionInput = source;
            trace = OfflineMusicDiagnostics.request(track);
            provider=source==null?0:7;
            if(source!=null && trace!=null) trace.lyricProvider=7;
            McLyricEngine.healthChanged();
        }
        boolean live() { return !closed && binding.valid() && binding.request == this; }
        void accept(LyricDocument source) {
            document = source;
            frame = new LyricFrame(document, this, track, binding.stamp, trace);
            frame.event(LyricFrame.DOCUMENT, LyricFrame.ACCEPTED, LyricFrame.NONE, 0, -1, false);
            healthStatus = 3;
            if(sessionInput!=null) SourceCapabilities.sessionLyrics(binding.stamp, "等待卡内显示");
            else SourceCapabilities.lyrics(binding.stamp,document.plain()?"文字歌词已匹配，暂无法同步":"已匹配，等待卡内显示");
            OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,provider,8,OfflineMusicDiagnostics.OK,document.serial(),1,0,0);
            OfflineMusicDiagnostics.record(8, 1, trace);
            McLyricEngine.refreshExternal();
        }
        void start() {
            attempt=++binding.searchAttempts;
            if(trace!=null) trace.lyricAttempt=attempt;
            OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,0,6,OfflineMusicDiagnostics.OBSERVED,0,0,0,0);
            SourceCapabilities.lyrics(binding.stamp, document!=null && document.plain()
                    ? "保留文字歌词，补查同步歌词" : "检索中");
            OfflineMusicDiagnostics.record(5, 0, trace);
            task = new FutureTask<Void>(new java.util.concurrent.Callable<Void>() {
                @Override public Void call() {
                    HistoricalLyricsClient.Document result = null; String failure = null; int diagnostic = 0; boolean retryable = false; long retryNotBefore=0L;
                    try { result = new HistoricalLyricsClient(binding.context, binding.entry.packageName).fetch(track, cancellation, trace,attempt); }
                    catch (IOException | RuntimeException error) { failure = failure(error); diagnostic = HistoricalLyricsClient.failureReason(error); retryable = transientFailure(error); retryNotBefore=HistoricalLyricsClient.retryNotBefore(error); }
                    final HistoricalLyricsClient.Document answer = result; final String reason = failure;
                    final int resultReason = diagnostic;
                    final boolean recoverable = retryable;
                    final long recoveryAt=retryNotBefore;
                    synchronized (Request.this) {
                        if (closed) { OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,provider,8,OfflineMusicDiagnostics.CANCELLED,0,0,0,0);return null; }
                        delivery = new Runnable() { @Override public void run() {
                            delivery = null;
                            if (!live()) { OfflineMusicDiagnostics.record(22, 10, trace); OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,provider,8,OfflineMusicDiagnostics.STALE,0,0,0,0);return; }
                            if (SystemClock.elapsedRealtime() >= deadline) {
                                OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,provider,8,OfflineMusicDiagnostics.TIMEOUT,0,0,0,0);
                                failed(answer != null || recoverable,recoveryAt);
                                 SourceCapabilities.lyrics(binding.stamp, document!=null && document.plain()
                                         ? "文字歌词暂无法同步" : retryAt > 0 ? "检索超时，稍后自动重试" : "检索超时，显示媒体信息");
                                OfflineMusicDiagnostics.record(6, 2, trace); return;
                            }
                            binding.refresh(); // Actual selected token, immutable metadata and original playback clock rechecked.
                            if (!live()) { OfflineMusicDiagnostics.record(22, 10, trace); OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,provider,8,OfflineMusicDiagnostics.STALE,1,0,0,0);return; }
                            if (answer == null) {
                                OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,provider,8,resultReason==0?OfflineMusicDiagnostics.FAILED:resultReason,document==null?0:document.serial(),0,0,0);
                                failed(recoverable,recoveryAt);
                                 SourceCapabilities.lyrics(binding.stamp, document!=null && document.plain()
                                         ? "文字歌词暂无法同步" : retryAt > 0 ? "检索暂时不可用，稍后自动重试" : reason == null ? "未匹配，显示媒体信息" : reason);
                                OfflineMusicDiagnostics.record(6, resultReason == 0 ? 15 : resultReason, trace); return;
                            }
                             LyricDocument accepted = LyricDocument.parseHistorical(answer.lrc);
                             if(accepted!=null && accepted.plain() && document!=null && document.plain() && provider==7) {
                                 if(trace!=null) trace.lyricProvider=7;
                                 OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,7,8,OfflineMusicDiagnostics.LYRIC_PLAIN,document.serial(),1,0,0);
                                 SourceCapabilities.lyrics(binding.stamp,"保留播放器文字歌词");
                                 return;
                             }
                             if (accepted == null) {
                                OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,provider,8,OfflineMusicDiagnostics.LYRIC_FORMAT,0,0,0,0);
                                healthStatus=2;
                                SourceCapabilities.lyrics(binding.stamp, "无可用歌词，显示媒体信息");
                                OfflineMusicDiagnostics.record(9, 14, trace); return;
                            }
                             if(frame!=null) frame.retire(0);
                             document=accepted;
                            frame=new LyricFrame(document,Request.this,track,binding.stamp,trace);
                            provider=answer.provider;if(trace!=null) trace.lyricProvider=provider;
                            binding.retainedDocument=answer.primary?document:null;binding.retainedProvider=provider;
                            frame.event(LyricFrame.DOCUMENT,LyricFrame.ACCEPTED,LyricFrame.NONE,0,-1,false);
                             healthStatus=3; retryAt=0L;
                             if(!document.plain()) binding.retriesForSong=0;
                             else if(answer.upgradeAvailable) failed(true,answer.upgradeNotBefore);
                            SourceCapabilities.lyrics(binding.stamp, document.plain()
                                    ? "文字歌词已匹配，暂无法同步" : "已匹配，等待卡内显示");
                            OfflineMusicDiagnostics.record(7, 1, trace); OfflineMusicDiagnostics.record(8, 1, trace);
                            OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,provider,8,OfflineMusicDiagnostics.OK,document.serial(),1,0,0);
                            McLyricEngine.refreshExternal();
                        }};
                        MAIN.post(delivery);
                    }
                    return null;
                }
            });
            try { WORK.execute(task); }
            catch (RejectedExecutionException busy) {
                failed(true);
                SourceCapabilities.lyrics(binding.stamp, retryAt > 0 ? "请求队列忙，稍后自动重试" : "请求队列忙，显示媒体信息");
                OfflineMusicDiagnostics.record(6, 23, trace);
            } catch (RuntimeException unavailable) {
                failed(false);
                SourceCapabilities.lyrics(binding.stamp, "检索未完成，显示媒体信息");
                OfflineMusicDiagnostics.record(6, 15, trace);
            }
        }
        void failed(boolean retryable) {
            failed(retryable,0L);
        }
        void failed(boolean retryable,long notBefore) {
            healthStatus = document==null ? 2 : 3;
            if(!retryable) binding.deterministicHeld=true;
            retryAt = live() && retryable && (document == null || document.plain()) && binding.retriesForSong < 2 && binding.searchAttempts<3
                    ? Math.max(SystemClock.elapsedRealtime() + (binding.retriesForSong == 0 ? 15000L : 60000L),
                            Math.max(notBefore,HistoricalLyricsClient.serviceRetryAt())) : 0L;
            OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,provider,5,retryAt>0?OfflineMusicDiagnostics.OBSERVED:OfflineMusicDiagnostics.REFUSED,
                    retryable?1:0,Math.max(0L,retryAt-SystemClock.elapsedRealtime()),binding.searchAttempts,3);
        }
        synchronized void close() {
            if(closed) return;
            OfflineMusicDiagnostics.lyrics(trace,track.generation,attempt,provider,8,OfflineMusicDiagnostics.CANCELLED,document==null?0:document.serial(),healthStatus,0,0);
            if(frame!=null) frame.retire(0);
            healthStatus=4;
            closed = true; document = null; sessionInput = null; cancellation.cancel();
            if (task != null) task.cancel(true); if (delivery != null) MAIN.removeCallbacks(delivery);
            WORK.purge(); OfflineMusicDiagnostics.record(23, 16, trace);
        }
    }
    /** Only transport failures, typed service protection or the client's explicit deadline can retry. Never classify
     * all IOException/NETWORK diagnostics as transient: deterministic match and response errors use them too. */
    private static boolean transientFailure(Exception error) {
        if (error instanceof HistoricalLyricsClient.MatchFailure) return false;
        String message = error.getMessage();
        if ("cancelled".equals(message)) return false;
        if (HistoricalLyricsClient.isServiceFailure(error)) return true;
        if (HistoricalLyricsClient.isTransportFailure(error)) return true;
        return error instanceof java.net.SocketTimeoutException
                || error instanceof java.net.SocketException
                || error instanceof java.net.UnknownHostException
                || error instanceof java.io.InterruptedIOException
                || error instanceof IOException && "deadline".equals(message);
    }
    private static String failure(Exception error) {
        if (error instanceof HistoricalLyricsClient.MatchFailure) {
            switch (((HistoricalLyricsClient.MatchFailure) error).diagnosticReason) {
                case OfflineMusicDiagnostics.SEARCH_EMPTY: return "检索无候选，显示媒体信息";
                case OfflineMusicDiagnostics.TITLE_MISMATCH: return "曲名未匹配，显示媒体信息";
                case OfflineMusicDiagnostics.CANDIDATE_INVALID: return "候选信息不完整，显示媒体信息";
                case OfflineMusicDiagnostics.ARTIST_MISMATCH: return "歌手未匹配，显示媒体信息";
                case OfflineMusicDiagnostics.DURATION_MISMATCH: return "版本时长未匹配，显示媒体信息";
                default: break;
            }
        }
        if (error instanceof HistoricalLyricsClient.FetchFailure) {
            switch (((HistoricalLyricsClient.FetchFailure) error).kind) {
                case HistoricalLyricsClient.FetchFailure.NO_LYRICS: return "该曲无歌词，显示媒体信息";
                case HistoricalLyricsClient.FetchFailure.UNCOLLECTED: return "上游暂未收录歌词，显示媒体信息";
                case HistoricalLyricsClient.FetchFailure.FORMAT: return "歌词格式不可用，显示媒体信息";
                case HistoricalLyricsClient.FetchFailure.BUSINESS: return "歌词服务返回业务错误，显示媒体信息";
                case HistoricalLyricsClient.FetchFailure.SERVICE: return "歌词服务繁忙，稍后重试";
                default: break;
            }
        }
        String reason = error.getMessage();
        if ("candidate_mismatch".equals(reason) || "search_empty".equals(reason)) return "曲名／歌手／时长未匹配，显示媒体信息";
        if ("ambiguous_candidate".equals(reason)) return "候选不唯一，显示媒体信息";
        if ("no_lyrics".equals(reason) || "invalid_lrc".equals(reason)) return "没有可用时间轴歌词，显示媒体信息";
        return "检索未完成，重新选择可重试";
    }
    /** Read cached state only: no controller getters, identity checks, requests or retries. */
    private static int healthGate(Binding value,long now) {
        if(value.awaitUpdate!=0) return 11;
        Song song=value.song;if(song==null) return 12;
        PlaybackState state=value.playback;if(state==null) return 2;
        long duration=song.duration;
        if(duration>Integer.MAX_VALUE) return 6;
        int kind=state.getState();
        if(kind==PlaybackState.STATE_STOPPED) return 3;
        if(kind==PlaybackState.STATE_BUFFERING) return 4;
        if(kind!=PlaybackState.STATE_PAUSED && kind!=PlaybackState.STATE_PLAYING) return 5;
        if(state.getPosition()<0 || state.getPosition()>(duration>0?duration:Integer.MAX_VALUE)) return 7;
        if(state.getLastPositionUpdateTime()<=0 || state.getLastPositionUpdateTime()>now) return 8;
        float speed=state.getPlaybackSpeed();
        if(Float.isNaN(speed) || Float.isInfinite(speed) || kind==PlaybackState.STATE_PLAYING && (speed<=0 || speed>4f)) return 9;
        if(duration>0 && kind==PlaybackState.STATE_PLAYING && state.getPosition()+(now-state.getLastPositionUpdateTime())*(double)speed>duration+5000L) return 10;
        return 1;
    }
    static void healthState(LyricHealth.State s) {
        Binding value=current;
        s.route=2;s.cacheState=4; // external path has no document cache
        s.connectionState=value==null || value.closed?1:SelectionGuard.accepts(value.stamp)?2:3;
        if(value==null || value.closed || !SelectionGuard.accepts(value.stamp)) {
            s.metadata=1;s.requestState=1;return;
        }
        Song song=value.song;Request request=value.request;
        s.trace=request==null?value.trace:request.trace;
        s.metadata=song==null?1:song.title.isEmpty() || song.duration>Integer.MAX_VALUE?2:3;
        PlaybackState playback=value.playback;
        long at=SystemClock.elapsedRealtime();s.playbackGate=healthGate(value,at);
        s.playback=playback==null?1:playback.getState()==PlaybackState.STATE_PLAYING?3:
                playback.getState()==PlaybackState.STATE_PAUSED?2:playback.getState()==PlaybackState.STATE_STOPPED?4:
                playback.getState()==PlaybackState.STATE_BUFFERING?5:6;
        s.sampleAge=playback==null?0:LyricHealth.age(playback.getLastPositionUpdateTime(),at);
        s.requestState=value.awaitUpdate!=0?8:request==null?1:request.closed?7:
                request.healthStatus==2?3:request.document!=null?4:2;
        if(request!=null && request.document!=null) { s.document=3;s.rows=LyricHealth.bucket(request.document.lines().size()); }
    }
    static void present(LyricHost host) {
        Binding value = current; Request request = value == null ? null : value.request;
        boolean selected = value != null && !value.closed && SelectionGuard.accepts(value.stamp);
        if (!selected || request == null
                || request.closed || request.document == null || value.playback == null) {
            host.presentStatus(SourceCapabilities.lyricStatus(SelectionGuard.current()),
                    selected && request != null && !request.closed ? request.track : null);
            return;
        }
        long now = SystemClock.elapsedRealtime();
        request.frame.budget(host.frameBudget);
        if (!validState(value.playback, now, request.track.durationMs)) {
            if(request.frame!=null) { request.frame.stopMotion();
                request.frame.event(LyricFrame.CLOCK,LyricFrame.INVALID_CLOCK,LyricFrame.STATUS,host.view.healthRevision(),-1,false); }
            host.presentStatus("等待播放器更新进度", request.track,LyricFrame.INVALID_CLOCK); return;
        }
        if (request.document.plain()) {
            request.frame.stopMotion();
            host.view.setDiagnosticTrace(request.trace);
            request.presented = host.present(request.document, 0, 0L, 0L, false,
                    request.track.generation, true, request.track, request.frame);
            return;
        }
        long position = position(value.playback, now, request.track.durationMs);
        int index = request.document.indexAt(position);
        request.frame.clock(value.playback.getPosition(),position,now-value.playback.getLastPositionUpdateTime(),
                value.playback.getPlaybackSpeed(),value.playback.getState()==PlaybackState.STATE_PLAYING);
        request.frame.event(LyricFrame.CLOCK,LyricFrame.READY,
                index<0?LyricFrame.NONE:request.document.lines().get(index).isEmpty()?LyricFrame.REST:LyricFrame.LYRIC,
                host.view.healthRevision(),index,false);
        // Host owns prelude status/preview and returns false until a real current lyric is present.
        host.view.setDiagnosticTrace(request.trace);
        request.presented = host.present(request.document, index, request.document.lineDuration(index, request.track.durationMs),
                request.document.elapsedInLine(index, position), value.playback.getState() == PlaybackState.STATE_PLAYING,
                request.track.generation, true, request.track, request.frame);
    }
    /** Called only after SmallLyricView draws the nonempty current frame. */
    static void frameDrawn(long epoch,LyricFrame frame) {
        Binding value = current; Request request = value == null ? null : value.request;
        if (value != null && SelectionGuard.accepts(value.stamp) && request != null && !request.closed
                && request.document != null && !request.document.plain() && request.frame==frame
                && request.presented && request.track.generation == epoch && !request.displayed) {
            request.displayed = true;
            if (request.sessionInput != null) SourceCapabilities.sessionLyrics(value.stamp, "卡内已显示");
            else SourceCapabilities.lyrics(value.stamp, "卡内已显示");
            OfflineMusicDiagnostics.record(17, 1, request.trace);
        }
    }
}
