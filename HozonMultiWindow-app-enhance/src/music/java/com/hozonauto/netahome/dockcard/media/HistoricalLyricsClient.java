package com.hozonauto.netahome.dockcard.media;

import android.content.Context;
import android.media.MediaMetadata;
import android.os.SystemClock;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.Normalizer;
import java.text.ParsePosition;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/** Historical metadata search only: a matching result never proves source playback identity. */
final class HistoricalLyricsClient {
    static final long DEADLINE_MS = 8000L;
    static final int SEARCH_BYTES = 262144, LYRIC_BYTES = 393216, LRCLIB_BYTES = 1048576;
    private static final int NETEASE_CANDIDATES = 10;
    private static final String ORIGIN = "https://music.163.com";
    private static final String LRCLIB_ORIGIN = "https://lrclib.net";
    static final String LRCLIB_USER_AGENT = "HozonMultiWindow/1.3.1 (Android; https://gitee.com/cat-fishing-fish/zq-muwin)";
    private static final long LRCLIB_INTERVAL_MS = 500L;
    private static final long DEFAULT_SERVICE_DELAY_MS = 60000L;
    private static final long LRCLIB_DEFAULT_OVERLOAD_DELAY_MS = 1000L;
    // Provider cooldowns survive Run replacement and song changes.
    private static volatile long serviceUntil;
    private static volatile long lrclibServiceUntil;
    private static final Object LRCLIB_REQUEST_LOCK = new Object();
    private static boolean lrclibRequestActive;
    private static long lrclibNextRequestAt;
    private static final long[] SOURCE_UNTIL = new long[7];
    private static final java.util.LinkedHashMap<String,Document> SUCCESS_CACHE = new java.util.LinkedHashMap<String,Document>(16,0.75f,true);

    private final Context context;
    private final String player;

    HistoricalLyricsClient() { this(null, ""); }
    HistoricalLyricsClient(Context application, String packageName) {
        context = application;
        player = packageName;
    }

    private String cacheKey(LyricProtocol.Track track) {
        String identity = track.id.startsWith("session-metadata-") ? "" : track.id;
        return new JSONArray().put("lrc16").put(player).put(track.source).put(identity).put(track.generation).put(track.title)
                .put(track.artist).put(track.album).put(track.durationMs).toString();
    }
    private static synchronized Document cached(String key) {
        Document saved=SUCCESS_CACHE.get(key);
        if(saved==null) return null;
        Document result=new Document(saved.lrc,saved.candidateId);result.provider=saved.provider;return result;
    }
    private static synchronized void remember(String key,Document document) {
        SUCCESS_CACHE.put(key,document);
        while(SUCCESS_CACHE.size()>8) SUCCESS_CACHE.remove(SUCCESS_CACHE.keySet().iterator().next());
    }

    static final class Cancel {
        private volatile boolean cancelled;
        private HttpURLConnection connection;
        private OfflineMusicDiagnostics.Trace trace;
        private long epoch;
        int attempt=1,provider;
        final java.util.HashMap<String,String> replies = new java.util.HashMap<>();
        final java.util.HashMap<String,IOException> failures = new java.util.HashMap<>();
        final java.util.HashSet<String> recoveryUrls = new java.util.HashSet<>();
        int replyBytes;
        int recoveryAttempts,scoreEvents,responseStatus;
        boolean primary;
        void context(LyricProtocol.Track track,OfflineMusicDiagnostics.Trace captured,int number) {
            replies.clear(); failures.clear(); recoveryUrls.clear(); replyBytes=0; recoveryAttempts=0; primary=true; provider=0;
            trace=captured;epoch=track.generation;attempt=Math.max(1,number);
            if(trace!=null) trace.lyricAttempt=attempt;
        }
        void event(int phase,int reason,long a,long b,long c,long d) {
            OfflineMusicDiagnostics.lyrics(trace,epoch,attempt,provider,phase,reason,a,b,c,d);
        }
        void contract(int code,int reason,long a,long b,long c,long d) {
            OfflineMusicDiagnostics.lyricContract(trace,epoch,attempt,provider,code,reason,a,b,c,d);
        }
        synchronized boolean attach(HttpURLConnection next) {
            if (cancelled) return false;
            connection = next; return true;
        }
        synchronized void detach(HttpURLConnection previous) {
            if (connection == previous) connection = null;
        }
        void cancel() {
            HttpURLConnection active;
            synchronized (this) { cancelled = true; active = connection; connection = null; }
            if (active != null) {
                try { active.disconnect(); } catch (RuntimeException unavailable) { /* Cancellation stays terminal. */ }
            }
        }
        void check(long deadline) throws IOException {
            if (cancelled || Thread.currentThread().isInterrupted()) throw new IOException("cancelled");
            if (SystemClock.elapsedRealtime() >= deadline) throw new IOException("deadline");
        }
    }

    static final class Document {
        final String lrc;
        final long candidateId;
        int provider;
        boolean primary;
        long upgradeNotBefore;
        boolean upgradeAvailable;
        Document(String text, long selected) { lrc = text; candidateId = selected; }
    }

    /** Fixed rejection category only; callers never log search content or metadata. */
    static final class MatchFailure extends IOException {
        final int diagnosticReason;
        MatchFailure(String message, int reason) { super(message); diagnosticReason = reason; }
    }

    /** Fixed categories and bounded numeric detail only; no response or exception text is retained. */
    static final class FetchFailure extends IOException {
        static final int TRANSPORT = 1, NO_LYRICS = 2, UNCOLLECTED = 3, FORMAT = 4, BUSINESS = 5, SERVICE = 6;
        final int kind, httpStatus, businessCode;
        final long retryAfterMs, retryAtElapsedMs;
        FetchFailure(int category, int status, int code, long retry) {
            super("fetch_failure"); kind = category; httpStatus = status; businessCode = code; retryAfterMs = retry;
            long now=SystemClock.elapsedRealtime(),delay=Math.max(0L,retry);
            retryAtElapsedMs=category!=SERVICE?0L:delay>Long.MAX_VALUE-now?Long.MAX_VALUE:now+delay;
        }
        FetchFailure(FetchFailure source,long recoveryAt) {
            super("fetch_failure");kind=source.kind;httpStatus=source.httpStatus;businessCode=source.businessCode;
            retryAfterMs=source.retryAfterMs;retryAtElapsedMs=recoveryAt;
        }
    }

    /** Captured absolute provider recovery time; another source's hard rejection cannot erase it. */
    static long retryNotBefore(Exception error) {
        return isServiceFailure(error)?((FetchFailure)error).retryAtElapsedMs:0L;
    }

    /** A retry can proceed as soon as either independent provider is available again. */
    static long serviceRetryAt() {
        long now = SystemClock.elapsedRealtime();
        long netease = serviceUntil > now ? serviceUntil : 0L;
        long lrclib = lrclibServiceUntil > now ? lrclibServiceUntil : 0L;
        long earliest=netease==0L || lrclib==0L?0L:Math.min(netease,lrclib);
        synchronized(SOURCE_UNTIL) {
            for(int provider=3;provider<=6;provider++) {
                long until=SOURCE_UNTIL[provider]>now?SOURCE_UNTIL[provider]:0L;
                if(until==0L) return 0L;
                earliest=Math.min(earliest,until);
            }
        }
        return earliest;
    }

    static boolean isServiceFailure(Exception error) {
        return error instanceof FetchFailure && ((FetchFailure) error).kind == FetchFailure.SERVICE;
    }

    /** Typed HTTP/transport failures need explicit retry wiring in the external route. */
    static boolean isTransportFailure(Exception error) {
        return error instanceof FetchFailure && ((FetchFailure) error).kind == FetchFailure.TRANSPORT
                || error instanceof java.net.SocketTimeoutException;
    }

    private static synchronized void extendServiceCooldown(long delay) {
        long now = SystemClock.elapsedRealtime(), positive = Math.max(0L, delay);
        long until = positive > Long.MAX_VALUE - now ? Long.MAX_VALUE : now + positive;
        if (until > serviceUntil) serviceUntil = until;
    }

    private static synchronized void extendLrclibCooldown(long delay) {
        long now = SystemClock.elapsedRealtime(), positive = Math.max(0L, delay);
        long until = positive > Long.MAX_VALUE - now ? Long.MAX_VALUE : now + positive;
        if (until > lrclibServiceUntil) lrclibServiceUntil = until;
    }

    private static long jitteredRetryDelay(long delay) {
        long maximumExtra = Math.max(0L, delay / 3L);
        if (maximumExtra == 0L) return delay;
        long extra = (long) (Math.random() * (maximumExtra + 1L));
        return delay > Long.MAX_VALUE - extra ? Long.MAX_VALUE : delay + extra;
    }

    private static FetchFailure serviceFailure(int status, int code) {
        long remaining = Math.max(0L, serviceUntil - SystemClock.elapsedRealtime());
        return new FetchFailure(FetchFailure.SERVICE, status, code, remaining);
    }

    private static FetchFailure lrclibServiceFailure(int status, int code) {
        long remaining = Math.max(0L, lrclibServiceUntil - SystemClock.elapsedRealtime());
        return new FetchFailure(FetchFailure.SERVICE, status, code, remaining);
    }

    private static FetchFailure businessFailure(int code) {
        if (code == 429 || code == 503) {
            extendServiceCooldown(DEFAULT_SERVICE_DELAY_MS);
            return serviceFailure(0, code);
        }
        return new FetchFailure(FetchFailure.BUSINESS, 0, code, 0);
    }

    Document fetch(LyricProtocol.Track captured, Cancel cancellation, OfflineMusicDiagnostics.Trace trace) throws IOException {
        return fetch(captured,cancellation,trace,1);
    }
    Document fetch(LyricProtocol.Track captured,Cancel cancellation,OfflineMusicDiagnostics.Trace trace,int attempt) throws IOException {
        try { return resolve(captured,cancellation,trace,attempt); }
        finally { cancellation.replies.clear(); cancellation.failures.clear(); }
    }
    private Document resolve(LyricProtocol.Track captured,Cancel cancellation,OfflineMusicDiagnostics.Trace trace,int attempt) throws IOException {
        if (!eligible(captured)) throw new IOException("metadata_unavailable");
        cancellation.context(captured,trace,attempt);
        cancellation.check(Long.MAX_VALUE);
        String key = cacheKey(captured);
        Document saved=cached(key);
        boolean diskHit = false;
        if (saved == null && context != null) {
            saved = LyricDiskCache.read(context, key, cancellation);
            cancellation.check(Long.MAX_VALUE);
            diskHit = saved != null;
        }
        if (saved != null && !OnlineLyricsFlow.accepts(captured,saved.lrc)) {
            cancellation.event(6,OfflineMusicDiagnostics.REFUSED,diskHit?2:1,saved.provider,0,0);
            saved=null;
        }
        if(saved!=null) {
            if (diskHit) remember(key,saved);
            saved.primary=true;
            if(trace!=null) trace.lyricProvider=saved.provider;
            cancellation.provider=saved.provider;
            cancellation.check(Long.MAX_VALUE);
            cancellation.event(6,OfflineMusicDiagnostics.OK,diskHit?2:1,saved.provider,1,0);
            return saved;
        }
        cancellation.event(7,OfflineMusicDiagnostics.OBSERVED,
                captured.title.length()-queryText(captured.title).length(),captured.artist.length()-queryText(captured.artist).length(),
                captured.album.length()-queryText(captured.album).length(),0);
        long deadline = SystemClock.elapsedRealtime() + DEADLINE_MS - 500L;
        OnlineLyricsFlow flow = new OnlineLyricsFlow(captured,player,cancellation,trace);
        Document match = flow.resolve();
        cancellation.check(deadline);
        if (match != null) {
            match.primary=true;
            if (trace!=null) trace.lyricProvider=match.provider;
            remember(key,match);
            if (context!=null) LyricDiskCache.write(context,key,match,cancellation);
            cancellation.check(deadline);
            return match;
        }
        cancellation.primary=false;
        cancellation.provider=0;
        cancellation.check(deadline);
        cancellation.event(17,OfflineMusicDiagnostics.OBSERVED,deadline-SystemClock.elapsedRealtime(),0,0,0);
        try {
            Document backup=secondary(captured,cancellation,trace,deadline,flow.preferred,flow.failure);
            cancellation.check(deadline);
            if(trace!=null) trace.lyricProvider=backup.provider;
            cancellation.provider=backup.provider;
            cancellation.event(21,timed(backup.lrc)?OfflineMusicDiagnostics.OK:OfflineMusicDiagnostics.LYRIC_PLAIN,0,0,0,0);
            return backup;
        } catch(IOException error) {
            cancellation.event(21,failureReason(error),0,0,0,0);
            throw error;
        }
    }

    private Document secondary(LyricProtocol.Track captured,Cancel cancellation,OfflineMusicDiagnostics.Trace trace,
                               long deadline,int preferred,IOException failure) throws IOException {
        Document plain = null;
        int[] order=preferred==3?new int[]{3,1,4,5,2}:preferred==4?new int[]{4,1,5,2}:
                preferred==5?new int[]{5,1,4,2}:new int[]{1,4,5,2};
        for(int index=0;index<order.length;index++) {
            int provider=order[index];cancellation.provider=provider;
            long start=SystemClock.elapsedRealtime();
            long reserve=Math.min(2000L,Math.max(0L,(deadline-start)/order.length))*(order.length-index-1);
            long budget=provider==3?8000L:provider==1?7000L:5000L;
            long sourceDeadline=Math.min(deadline-reserve,start+budget);
            cancellation.event(0,OfflineMusicDiagnostics.OBSERVED,Math.max(0L,sourceDeadline-start),index,0,0);
            if(sourceDeadline<=start) {
                cancellation.event(1,OfflineMusicDiagnostics.REFUSED,0,0,0,1); // skip_budget, not a network/no-lyrics result
                failure=preferredFailure(failure,new IOException("deadline"));continue;
            }
            try {
                cancellation.check(sourceDeadline);
                Document answer;
                switch(provider) {
                    case 1: answer=fetchNetease(captured,cancellation,trace,sourceDeadline);break;
                    case 2: answer=fetchLrclib(captured,cancellation,trace,sourceDeadline);break;
                    case 3: answer=fetchSoda(captured,cancellation,sourceDeadline);break;
                    case 4: answer=fetchQq(captured,cancellation,sourceDeadline);break;
                    case 5: answer=fetchKugou(captured,cancellation,sourceDeadline);break;
                    default: throw new IOException("provider");
                }
                answer.provider=provider;
                boolean synchronizedLyrics=timed(answer.lrc);
                if(!OnlineLyricsFlow.headers(captured.title,captured.artist,answer.lrc)
                        || synchronizedLyrics && !OnlineLyricsFlow.accepts(captured,answer.lrc))
                    throw new MatchFailure("identity_mismatch",OfflineMusicDiagnostics.IDENTITY);
                cancellation.event(1,synchronizedLyrics?OfflineMusicDiagnostics.OK:OfflineMusicDiagnostics.LYRIC_PLAIN,
                        SystemClock.elapsedRealtime()-start,synchronizedLyrics?1:0,0,0);
                if(synchronizedLyrics) {
                    cancellation.check(deadline);
                    return answer;
                }
                if(plain==null) plain=answer;
            } catch(IOException | RuntimeException error) {
                IOException unavailable=error instanceof IOException?(IOException)error:
                        new FetchFailure(FetchFailure.FORMAT,0,0,0);
                FetchFailure detail=unavailable instanceof FetchFailure?(FetchFailure)unavailable:null;
                if(detail!=null && detail.kind==FetchFailure.SERVICE && provider>=3 && detail.retryAfterMs==0) {
                    synchronized(SOURCE_UNTIL) { SOURCE_UNTIL[provider]=Math.max(SOURCE_UNTIL[provider],
                            SystemClock.elapsedRealtime()+DEFAULT_SERVICE_DELAY_MS); }
                    cancellation.event(4,OfflineMusicDiagnostics.LYRIC_RATE_LIMIT,DEFAULT_SERVICE_DELAY_MS,detail.httpStatus,detail.businessCode,0);
                }
                if(detail!=null && detail.kind==FetchFailure.SERVICE) {
                    synchronized(SOURCE_UNTIL) {
                        unavailable=new FetchFailure(detail,provider==1?serviceUntil:provider==2?lrclibServiceUntil:SOURCE_UNTIL[provider]);
                    }
                }
                cancellation.event(1,failureReason(unavailable),SystemClock.elapsedRealtime()-start,
                        detail==null?0:detail.httpStatus,detail==null?0:detail.businessCode,detail==null?0:detail.retryAfterMs);
                if(terminalForRequest(unavailable,deadline)) {
                    if(plain==null || "cancelled".equals(unavailable.getMessage())) throw unavailable;
                    failure=preferredFailure(failure,unavailable);
                    break;
                }
                failure=preferredFailure(failure,unavailable);
            }
        }
        if (plain != null) {
            cancellation.check(Long.MAX_VALUE);
            plain.upgradeAvailable |= failure != null && retryable(failure);
            plain.upgradeNotBefore = plain.upgradeAvailable ? Math.max(plain.upgradeNotBefore,retryNotBefore(failure)) : 0L;
            return plain;
        }
        cancellation.check(deadline);
        throw failure==null?new IOException("no_lyrics"):failure;
    }

    private Document fetchNetease(LyricProtocol.Track captured, Cancel cancellation,
                                  OfflineMusicDiagnostics.Trace trace, long deadline) throws IOException {
        int[] observation = searchShape(captured);
        try {
            String query = URLEncoder.encode(queryText(captured.title) + " " + queryText(captured.artist), "UTF-8");
            String search = requestProvider(ORIGIN,"music.163.com","https://music.163.com/",WEB_UA,
                    "/api/search/get/web",("s="+query+"&type=1&offset=0&limit="+NETEASE_CANDIDATES).getBytes(StandardCharsets.UTF_8),
                    SEARCH_BYTES,cancellation,deadline,1);
            final long selected;
            try { selected = match(search, captured, observation, trace); }
            catch (JSONException malformed) { throw new FetchFailure(FetchFailure.FORMAT, 200, 0, 0); }
            String plain = null;
            IOException failure = null, transport = null;
            for (int endpoint = 0; endpoint < 2; endpoint++) {
                cancellation.check(deadline);
                try {
                    String reply = endpoint == 0
                            ? get("/api/song/lyric?id=" + selected + "&lv=-1&kv=-1&tv=-1&rv=-1&yv=-1",
                                    LYRIC_BYTES, cancellation, deadline)
                            : postLyric(selected, cancellation, deadline);
                    Variant answer = lyric(reply);
                    cancellation.check(deadline);
                    if (answer.timed) return new Document(answer.text, selected);
                    if (plain == null) plain = answer.text;
                    if (SystemClock.elapsedRealtime() < serviceUntil) break;
                } catch (IOException unavailable) {
                    // Server protection stops more network work; already obtained plain content stays usable.
                    if (terminal(unavailable)) throw unavailable;
                    cancellation.check(deadline);
                    if (isServiceFailure(unavailable)) {
                        if (plain != null) return plainResult(plain, selected, trace);
                        throw unavailable;
                    }
                    failure = unavailable;
                    if (isTransportFailure(unavailable)) transport = unavailable;
                    if (SystemClock.elapsedRealtime() < serviceUntil) {
                        if (plain != null) return plainResult(plain, selected, trace);
                        throw serviceFailure(0, 0);
                    }
                }
            }
            cancellation.check(deadline);
            if (plain != null) {
                Document answer=plainResult(plain,selected,trace);
                answer.upgradeAvailable=transport!=null || isServiceFailure(failure);
                answer.upgradeNotBefore=retryNotBefore(failure);
                return answer;
            }
            // A transient endpoint failure means absence was not established on every route.
            if (transport != null) throw transport;
            if (failure != null) throw failure;
            throw new FetchFailure(FetchFailure.FORMAT, 200, 0, 0);
        } finally {
            OfflineMusicDiagnostics.search(trace, observation);
            cancellation.event(2,OfflineMusicDiagnostics.OBSERVED,observation[12],observation[13],
                    observation[14]*1000000L+observation[15]*10000L+observation[16]*100L+observation[17],observation[18]);
        }
    }

    private Document fetchLrclib(LyricProtocol.Track captured, Cancel cancellation,
                                 OfflineMusicDiagnostics.Trace trace, long deadline) throws IOException {
        long now = SystemClock.elapsedRealtime();
        if (now < lrclibServiceUntil) throw lrclibServiceFailure(0, 0);
        String path;
        try {
            path = "/api/search?track_name=" + URLEncoder.encode(queryText(captured.title), "UTF-8")
                    + "&artist_name=" + URLEncoder.encode(queryText(captured.artist), "UTF-8");
        } catch (java.io.UnsupportedEncodingException impossible) { throw new FetchFailure(FetchFailure.FORMAT, 0, 0, 0); }
        waitForLrclibSlot(cancellation, deadline);
        String reply;
        try {
            reply = request(LRCLIB_ORIGIN, "lrclib.net", null, LRCLIB_USER_AGENT,
                    path, null, LRCLIB_BYTES, cancellation, deadline, true);
        } finally { releaseLrclibSlot(); }
        try { return matchLrclib(reply, captured, trace, cancellation); }
        catch (JSONException malformed) { throw new FetchFailure(FetchFailure.FORMAT, 200, 0, 0); }
    }

    private static boolean timed(String lrc) {
        LyricDocument parsed = LyricDocument.parseHistorical(lrc);
        return parsed != null && !parsed.plain();
    }

    // Public endpoint contracts examined at neta-car-music commit 7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5.
    // Independent strict selection below deliberately does not adopt its fuzzy score / first tie behavior.
    static final String WEB_UA="Mozilla/5.0 (Linux; Android 12) AppleWebKit/537.36 Chrome/134.0.0.0 Safari/537.36";
    private static final class Candidate {
        final String id,title,album,access;
        final String[] artists;
        final long duration;
        Candidate(String key,String name,String[] singers,String record,long ms,String token) {
            id=key;title=name;artists=singers;album=record;duration=ms;access=token;
        }
    }
    private static String[] names(JSONArray rows) {
        if(rows==null || rows.length()==0 || rows.length()>16) return null;
        String[] values=new String[rows.length()];
        for(int i=0;i<values.length;i++) { JSONObject row=rows.optJSONObject(i);values[i]=row==null?null:boundedString(row,"name",512); }
        return values;
    }
    private static String objectName(JSONObject row,String field) {
        JSONObject object=row==null?null:row.optJSONObject(field);
        return object==null?null:boundedString(object,"name",512);
    }
    private static boolean safeKey(String id) { return id!=null && id.matches("[A-Za-z0-9_-]{1,128}"); }
    static String encode(String value) throws IOException { return URLEncoder.encode(value,"UTF-8"); }
    private static String online(String host,String referer,String path,int size,Cancel cancel,long deadline,int provider) throws IOException {
        return requestProvider("https://"+host,host,referer,WEB_UA,path,null,size,cancel,deadline,provider);
    }
    static JSONObject json(String body) throws IOException {
        try { return new JSONObject(body); }
        catch(JSONException malformed) { throw new FetchFailure(FetchFailure.FORMAT,200,0,0); }
    }
    private static void business(JSONObject value,String field,int expected) throws IOException {
        int code=value.optInt(field,Integer.MIN_VALUE);
        if(code!=expected) throw new FetchFailure(code==429 || code==503?FetchFailure.SERVICE:FetchFailure.BUSINESS,200,code,0);
    }
    private static Document document(String text) throws IOException {
        if(text==null || text.length()>LyricDocument.MAX_CHARS)
            throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
        if(LyricDocument.parseHistorical(text)==null)
            throw new FetchFailure(FetchFailure.NO_LYRICS,200,0,0);
        return new Document(text,0);
    }
    static String base64(JSONObject value,String field) throws IOException {
        String encoded=boundedString(value,field,350000);
        if(encoded==null || encoded.isEmpty()) throw new FetchFailure(FetchFailure.NO_LYRICS,200,0,0);
        try {
            byte[] bytes=android.util.Base64.decode(encoded,android.util.Base64.DEFAULT);
            if(bytes.length>LyricDocument.MAX_CHARS*4) throw new IllegalArgumentException("size");
            return new String(bytes,StandardCharsets.UTF_8);
        } catch(IllegalArgumentException malformed) { throw new FetchFailure(FetchFailure.FORMAT,200,0,0); }
    }
    private static Candidate choose(Candidate[] rows,int returned,LyricProtocol.Track track,Cancel cancel) throws IOException {
        cancel.scoreEvents=0;
        Candidate[] ties=new Candidate[rows.length];int count=0,bestScore=Integer.MIN_VALUE;long best=Long.MAX_VALUE;
        boolean title=false,artist=false,valid=false;
        for(int index=0;index<rows.length;index++) {
            Candidate row=rows[index];int reason=OfflineMusicDiagnostics.OK;
            int commonScore=row==null?-200:OnlineLyricsFlow.candidateScore(track.title,track.artist,track.durationMs,
                    row.title,join(row.artists),row.duration);
            if(cancel.scoreEvents<3) {
                cancel.contract(58,commonScore>=100?OfflineMusicDiagnostics.OK:OfflineMusicDiagnostics.REFUSED,
                        index,commonScore,100,cancel.provider==3?1:0);cancel.scoreEvents++;
            }
            if(row==null || !safeKey(row.id) || row.title==null || row.title.length()>512 || row.duration<=0
                    || row.duration>Integer.MAX_VALUE || row.artists==null || row.artists.length==0) reason=OfflineMusicDiagnostics.CANDIDATE_INVALID;
            else if(cancel.provider==3 && !OnlineLyricsFlow.versionsMatch(track.title,row.title)) reason=OfflineMusicDiagnostics.TITLE_MISMATCH;
            else if(cancel.provider==3 && commonScore<100) reason=OfflineMusicDiagnostics.CANDIDATE_MISMATCH;
            else if(titleScore(track.title,row.title)<0) reason=OfflineMusicDiagnostics.TITLE_MISMATCH;
            else {
                title=true;valid=true;
                if(!artistMatches(track.artist,row.artists)) reason=OfflineMusicDiagnostics.ARTIST_MISMATCH;
                else { artist=true;if(Math.abs(row.duration-track.durationMs)>8000L) reason=OfflineMusicDiagnostics.DURATION_MISMATCH; }
            }
            if(reason!=OfflineMusicDiagnostics.OK) { cancel.event(2,reason,index,row==null?0:Math.abs(row.duration-track.durationMs),0,0);continue; }
            long difference=Math.abs(row.duration-track.durationMs);
            int score=titleScore(track.title,row.title)+artistScore(track.artist,row.artists)+durationScore(difference);
            String album=normalizeAlbum(track.album);
            if(!album.isEmpty() && album.equals(normalizeAlbum(row.album))) score+=20;
            if(score>bestScore) { bestScore=score;best=difference;count=0; }
            if(score==bestScore) ties[count++]=row;
        }
        if(count==0) {
            cancel.event(2,OfflineMusicDiagnostics.REFUSED,returned,rows.length,0,0);
            throw new MatchFailure("candidate_mismatch",rows.length==0?OfflineMusicDiagnostics.SEARCH_EMPTY:
                    !title?OfflineMusicDiagnostics.TITLE_MISMATCH:!valid?OfflineMusicDiagnostics.CANDIDATE_INVALID:
                    !artist?OfflineMusicDiagnostics.ARTIST_MISMATCH:OfflineMusicDiagnostics.DURATION_MISMATCH);
        }
        int distinct=0;boolean consistent=true;
        for(int i=0;i<count;i++) {
            boolean seen=false;
            for(int j=0;j<i;j++) if(ties[i].id.equals(ties[j].id)) {
                seen=true;consistent &= normalizeAlbum(ties[i].album).equals(normalizeAlbum(ties[j].album));
            }
            if(!seen) distinct++;
        }
        Candidate selected=consistent?ties[0]:null;
        if(distinct>1 && consistent) {
            String album=normalizeAlbum(track.album);int matches=0;boolean complete=!album.isEmpty();
            for(int i=0;i<count;i++) {
                String candidateAlbum=normalizeAlbum(ties[i].album);complete &= !candidateAlbum.isEmpty();
                boolean seen=false;for(int j=0;j<i;j++) seen |= ties[i].id.equals(ties[j].id);
                if(!seen && album.equals(candidateAlbum)) { selected=ties[i];matches++; }
            }
            if(!complete || matches!=1) selected=ties[0];
        }
        cancel.event(2,selected==null?OfflineMusicDiagnostics.CANDIDATE_AMBIGUOUS:OfflineMusicDiagnostics.OK,returned,rows.length,distinct,best);
        if(selected==null) throw new MatchFailure("ambiguous_candidate",OfflineMusicDiagnostics.CANDIDATE_AMBIGUOUS);
        return selected;
    }
    private static Document fetchQq(LyricProtocol.Track track,Cancel cancel,long deadline) throws IOException {
        JSONObject root=json(online("c.y.qq.com","https://y.qq.com/","/soso/fcgi-bin/client_search_cp?format=json&n=6&w="
                +encode(queryText(track.title)+" "+queryText(track.artist)),SEARCH_BYTES,cancel,deadline,4));
        business(root,"code",0);
        JSONObject data=root.optJSONObject("data"),song=data==null?null:data.optJSONObject("song");
        JSONArray list=song==null?null:song.optJSONArray("list");
        if(list==null) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
        Candidate[] candidates=new Candidate[list==null?0:Math.min(6,list.length())];
        for(int i=0;i<candidates.length;i++) {
            JSONObject row=list.optJSONObject(i);if(row==null) continue;
            long seconds=row.optLong("interval",0);long duration=seconds>0 && seconds<=Integer.MAX_VALUE/1000?seconds*1000L:0;
            candidates[i]=new Candidate(boundedString(row,"songmid",128),boundedString(row,"songname",512),names(row.optJSONArray("singer")),
                    boundedString(row,"albumname",512),duration,null);
        }
        Candidate chosen=choose(candidates,list==null?0:list.length(),track,cancel);
        JSONObject response=json(online("c.y.qq.com","https://y.qq.com/","/lyric/fcgi-bin/fcg_query_lyric_new.fcg?songmid="+encode(chosen.id)
                +"&g_tk=5381&format=json&loginUin=0&hostUin=0&inCharset=utf8&outCharset=utf-8&notice=0&platform=yqq.json&needNewCode=0",
                LYRIC_BYTES,cancel,deadline,4));
        business(response,"code",0);return document(base64(response,"lyric"));
    }
    private static Document fetchKugou(LyricProtocol.Track track,Cancel cancel,long deadline) throws IOException {
        JSONObject root=json(online("lyrics.kugou.com",null,"/search?ver=1&man=yes&client=pc&keyword="
                +encode(queryText(track.artist)+" - "+queryText(track.title))+"&duration="+track.durationMs,SEARCH_BYTES,cancel,deadline,5));
        business(root,"status",200);
        JSONArray rows=root.optJSONArray("candidates");
        if(rows==null) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
        Candidate[] candidates=new Candidate[rows==null?0:Math.min(20,rows.length())];
        for(int i=0;i<candidates.length;i++) {
            JSONObject row=rows.optJSONObject(i);if(row==null) continue;
            candidates[i]=new Candidate(boundedString(row,"id",128),boundedString(row,"song",512),new String[]{boundedString(row,"singer",512)},
                    null,row.optLong("duration",0),boundedString(row,"accesskey",128));
        }
        Candidate chosen=choose(candidates,rows==null?0:rows.length(),track,cancel);
        if(!safeKey(chosen.access)) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
        JSONObject response=json(online("lyrics.kugou.com",null,"/download?ver=1&client=pc&id="+encode(chosen.id)
                +"&accesskey="+encode(chosen.access)+"&fmt=lrc&charset=utf8",LYRIC_BYTES,cancel,deadline,5));
        if(response.has("status")) business(response,"status",200);
        return document(base64(response,"content"));
    }
    private static Candidate sodaCandidate(JSONObject row) {
        String id=jsonId(row,"id");if(id==null) id=jsonId(row,"track_id");
        return row==null?null:new Candidate(id,boundedString(row,"name",512),names(row.optJSONArray("artists")),
                objectName(row,"album"),row.optLong("duration",0),null);
    }
    private static String jsonId(JSONObject row,String key) {
        Object value=row==null?null:row.opt(key);
        if(value instanceof String) return ((String)value).length()<=128?(String)value:null;
        if(value instanceof Number) {
            double numeric=((Number)value).doubleValue();
            if(!Double.isNaN(numeric) && !Double.isInfinite(numeric) && numeric>0
                    && numeric<=Long.MAX_VALUE && numeric==Math.rint(numeric)) return Long.toString(((Number)value).longValue());
        }
        return null;
    }
    private static Candidate sodaVerifiedCandidate(JSONObject row,LyricProtocol.Track expected,String id,Cancel cancel,int shape) throws IOException {
        Candidate candidate=sodaCandidate(row);
        boolean idMatches=candidate!=null && id.equals(candidate.id)
                && (!row.has("track_id") || id.equals(jsonId(row,"track_id")));
        boolean versionMatches=candidate!=null && OnlineLyricsFlow.versionsMatch(expected.title,candidate.title);
        int score=candidate==null?-200:OnlineLyricsFlow.candidateScore(expected.title,expected.artist,expected.durationMs,
                candidate.title,join(candidate.artists),candidate.duration);
        boolean scoreMatches=score>=100;
        boolean titleMatches=candidate!=null && titleScore(expected.title,candidate.title)>=0;
        boolean artistGate=candidate!=null && artistMatches(expected.artist,candidate.artists);
        boolean durationMatches=candidate!=null && expected.durationMs>0 && candidate.duration>0
                && Math.abs(candidate.duration-expected.durationMs)<=8000L;
        boolean legacyMatches=titleMatches && artistGate && durationMatches;
        boolean accepted=idMatches && versionMatches && scoreMatches && legacyMatches;
        int reason=!idMatches?OfflineMusicDiagnostics.IDENTITY:!versionMatches?OfflineMusicDiagnostics.TITLE_MISMATCH
                :!legacyMatches?OfflineMusicDiagnostics.CANDIDATE_MISMATCH:accepted?OfflineMusicDiagnostics.OK:OfflineMusicDiagnostics.REFUSED;
        long gates=(idMatches?1:0)|(titleMatches?2:0)|(artistGate?4:0)|(durationMatches?8:0)
                |(versionMatches?16:0)|(scoreMatches?32:0);
        cancel.contract(56,reason,shape,gates,score,accepted?1:0);
        if(!accepted) throw new MatchFailure("identity_mismatch",reason);
        cancel.scoreEvents=0;
        return choose(new Candidate[]{candidate},1,expected,cancel);
    }
    private static String join(String[] values) {
        if(values==null || values.length==0) return "";
        StringBuilder text=new StringBuilder();
        for(String value:values) { if(value==null) return "";if(text.length()>0) text.append('/');text.append(value); }
        return text.toString();
    }
    private static final String SHARE_PREFIX = "https://www.qishui.com/share/track?track_id=";
    static String shareTrack(String value) {
        if (value == null || !value.startsWith(SHARE_PREFIX) || value.length() > SHARE_PREFIX.length()+24) return null;
        String id = value.substring(SHARE_PREFIX.length());
        return id.matches("[0-9]{6,24}") ? id : null;
    }
    static String sodaHint(MediaMetadata metadata, String mediaId) {
        String fromId = shareTrack(mediaId);
        String fromUri = null;
        try { fromUri = shareTrack(metadata.getString(MediaMetadata.METADATA_KEY_MEDIA_URI)); }
        catch(RuntimeException malformed) { }
        if (fromId != null && fromUri != null && !fromId.equals(fromUri)) return "conflict";
        String id = fromUri != null ? fromUri : fromId;
        String explicit = null;
        if(metadata.containsKey("track_id")) {
            try { explicit=metadata.getString("track_id"); } catch(RuntimeException malformed) { explicit=null; }
            if(explicit==null || explicit.isEmpty()) {
                try { long value=metadata.getLong("track_id");if(value>0) explicit=Long.toString(value); }
                catch(RuntimeException malformed) { explicit=null; }
            }
        }
        if (explicit != null && explicit.matches("[0-9]{19}")) {
            if (id != null && !explicit.equals(id)) return "conflict";
            id = explicit;
        }
        return id == null ? "" : SHARE_PREFIX + id;
    }
    private static Document fetchSoda(LyricProtocol.Track track,Cancel cancel,long deadline) throws IOException {
        String id=track.source == -1001 ? shareTrack(track.id) : null;
        int[] attempted=new int[1];
        cancel.event(7,OfflineMusicDiagnostics.OBSERVED,id==null?0:1,track.id.startsWith("session-metadata-")?1:0,
                "conflict".equals(track.id)?2:track.id.matches("[0-9]{19}")?1:0,0);
        if(id!=null) {
            try {
                return fetchSodaId(track,id,cancel,deadline-4500L,false,attempted);
            } catch(IOException error) {
                if("cancelled".equals(error.getMessage()) || isServiceFailure(error)) throw error;
            }
        }
        long now=SystemClock.elapsedRealtime();
        long searchDeadline=Math.min(deadline-2000L,now+2500L);
        if(searchDeadline<=now) {
            cancel.event(2,OfflineMusicDiagnostics.REFUSED,3,0,0,1);
            throw new IOException("deadline");
        }
        String response=online("api.qishui.com","https://www.qishui.com/","/luna/pc/search/track?q="
                +encode(queryText(track.title)+" "+queryText(track.artist))+"&cursor=0&search_method=input&aid=386088&device_platform=web&channel=pc_web",
                SEARCH_BYTES,cancel,searchDeadline,3);
        if (response.trim().isEmpty()) {
            cancel.event(2,OfflineMusicDiagnostics.LYRIC_FORMAT,3,0,0,2);
            throw new FetchFailure(cancel.attempt == 1 ? FetchFailure.TRANSPORT : FetchFailure.FORMAT,200,0,0);
        }
        JSONObject root=json(response);
        if(root.has("status_code")) business(root,"status_code",0);
        JSONArray groups=root.optJSONArray("result_groups");
        if(groups==null || groups.length()>16) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
        java.util.ArrayList<Candidate> candidates=new java.util.ArrayList<Candidate>();int returned=0;
        for(int i=0;i<groups.length();i++) {
            JSONObject group=groups.optJSONObject(i);JSONArray rows=group==null?null:group.optJSONArray("data");
            if(rows==null) continue;returned+=rows.length();
            for(int j=0;j<rows.length() && candidates.size()<20;j++) {
                JSONObject item=rows.optJSONObject(j),entity=item==null?null:item.optJSONObject("entity");
                candidates.add(sodaCandidate(entity==null?null:entity.optJSONObject("track")));
            }
        }
        Candidate chosen=choose(candidates.toArray(new Candidate[candidates.size()]),returned,track,cancel);
        if(!chosen.id.matches("[0-9]{6,24}")) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
        return fetchSodaId(track,chosen.id,cancel,deadline,true,chosen.id.equals(id)?attempted:new int[1]);
    }
    private static Document fetchSodaId(LyricProtocol.Track track,String id,Cancel cancel,long deadline,boolean searched,int[] attempted) throws IOException {
        IOException failure=null;
        for(int endpoint : new int[]{1,2,0}) {
            if((attempted[0] & (1<<endpoint))!=0) continue;
            long start=SystemClock.elapsedRealtime();
            long reserve=endpoint==1?1200L:endpoint==2?600L:0L;
            long endpointDeadline=Math.min(deadline-reserve,start+1500L);
            if(endpointDeadline<=start) {
                cancel.event(2,OfflineMusicDiagnostics.REFUSED,endpoint,0,0,1);
                failure=preferredFailure(failure,new IOException("deadline"));
                continue;
            }
            cancel.event(2,OfflineMusicDiagnostics.OBSERVED,endpoint,endpointDeadline-start,searched?1:0,0);
            attempted[0]|=1<<endpoint;
            try {
                Document answer;
                if(endpoint==2) {
                    String page=online("www.qishui.com","https://www.qishui.com/","/share/track?track_id="+encode(id),LRCLIB_BYTES,cancel,endpointDeadline,3);
                    answer=document(sodaPage(page,track,id,cancel));
                } else {
                    JSONObject value=json(online(endpoint==0?"api.qishui.com":"beta-luna.douyin.com","https://www.qishui.com/",
                            endpoint==0?"/luna/pc/track_v2?track_id="+encode(id)+"&media_type=track&aid=386088&device_platform=web&channel=pc_web":
                            "/luna/h5/seo_track?track_id="+encode(id)+"&device_platform=web",LYRIC_BYTES,cancel,endpointDeadline,3));
                    if(endpoint==0 || value.has("status_code")) business(value,"status_code",0);
                    JSONObject status=value.optJSONObject("status_info");
                    if(status!=null && status.has("status_code")) business(status,"status_code",0);
                    JSONObject envelope=endpoint==0?value:value.optJSONObject("seo_track");
                    if(envelope==null) envelope=value;
                    JSONObject audio=envelope.optJSONObject("audioWithLyricsOption");
                    if(audio==null) audio=value.optJSONObject("audioWithLyricsOption");
                    JSONObject row=audio==null?null:audio.optJSONObject("trackInfo");
                    if(row==null) row=envelope.optJSONObject("trackInfo");
                    if(row==null) row=envelope.optJSONObject("track");
                    if(row==null && audio!=null) row=audio;
                    if(row==null) row=envelope;
                    int shape=audio!=null && row==audio?2:row==envelope.optJSONObject("trackInfo")?1
                            :audio!=null && row==audio.optJSONObject("trackInfo")?1:3;
                    sodaVerifiedCandidate(row,track,id,cancel,shape);
                    if(audio!=null && audio.has("track_id") && !id.equals(jsonId(audio,"track_id"))
                            || envelope.has("track_id") && !id.equals(jsonId(envelope,"track_id"))) {
                        cancel.contract(56,OfflineMusicDiagnostics.IDENTITY,shape,0,0,0);
                        throw new MatchFailure("identity_mismatch",OfflineMusicDiagnostics.IDENTITY);
                    }
                    if(audio!=null) {
                        String converted=sodaSentences(audio,track,cancel);
                        if(converted==null) throw new FetchFailure(FetchFailure.NO_LYRICS,200,0,0);
                        answer=document(converted);
                        cancel.event(2,OfflineMusicDiagnostics.OK,endpoint,SystemClock.elapsedRealtime()-start,searched?1:0,0);
                        return answer;
                    }
                    JSONObject lyric=envelope.optJSONObject("lyric");
                    if(lyric==null) lyric=value.optJSONObject("lyric");
                    String raw=lyric==null?null:boundedString(lyric,"content",LyricDocument.MAX_CHARS);
                    String converted=sodaContent(raw,track.durationMs);
                    if(converted==null) throw new FetchFailure(FetchFailure.NO_LYRICS,200,0,0);
                    answer=document(converted);
                }
                cancel.event(2,OfflineMusicDiagnostics.OK,endpoint,SystemClock.elapsedRealtime()-start,searched?1:0,0);
                return answer;
            } catch(IOException error) {
                cancel.event(2,failureReason(error),endpoint,SystemClock.elapsedRealtime()-start,searched?1:0,0);
                if("cancelled".equals(error.getMessage()) || isServiceFailure(error)) throw error;
                failure=preferredFailure(failure,error);
            }
        }
        throw failure==null?new FetchFailure(FetchFailure.NO_LYRICS,200,0,0):failure;
    }
    private static String sodaContent(String raw,long duration) {
        if(raw==null || raw.length()>LyricDocument.MAX_CHARS) return null;
        if(timed(raw)) return raw;
        StringBuilder out=new StringBuilder();
        java.util.regex.Pattern pattern=java.util.regex.Pattern.compile("^\\[(\\d{1,10}),\\d{1,10}\\](.*)$");
        long previous=-1;
        for(String line:raw.split("\\r?\\n",LyricDocument.MAX_LINES+1)) {
            java.util.regex.Matcher match=pattern.matcher(line);
            if(!match.matches()) continue;
            long ms;try { ms=Long.parseLong(match.group(1)); } catch(NumberFormatException invalid) { return null; }
            if(ms<previous || ms>duration+8000L) return null;
            previous=ms;
            String text=match.group(2).replaceAll("<\\d{1,10},\\d{1,10}(?:,\\d{1,4})?>","")
                    .replaceAll("\\(\\d{1,10},\\d{1,10}(?:,\\d{1,4})?\\)","");
            if(!appendLrc(out,ms,text)) return null;
        }
        return timed(out.toString())?out.toString():null;
    }
    static String sodaPage(String page,LyricProtocol.Track expected,String id,Cancel cancel) throws IOException {
        int marker=page.indexOf("_ROUTER_DATA"),equals=marker<0?-1:page.indexOf('=',marker+12),start=equals<0?-1:page.indexOf('{',equals+1);
        if(start<0) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
        int depth=0,end=-1;boolean quoted=false,escaped=false;
        for(int i=start;i<page.length();i++) {
            char value=page.charAt(i);
            if(quoted) { if(escaped) escaped=false;else if(value=='\\') escaped=true;else if(value=='"') quoted=false; }
            else if(value=='"') quoted=true;
            else if(value=='{') depth++;
            else if(value=='}' && --depth==0) {end=i+1;break;}
        }
        if(end<0) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
        JSONObject root=json(page.substring(start,end)),loader=root.optJSONObject("loaderData"),track=loader==null?null:loader.optJSONObject("track_page"),
                audio=track==null?null:track.optJSONObject("audioWithLyricsOption");
        if(audio==null || audio.has("track_id") && !id.equals(jsonId(audio,"track_id"))
                || track==null || track.has("track_id") && !id.equals(jsonId(track,"track_id")))
        { cancel.contract(56,OfflineMusicDiagnostics.IDENTITY,2,0,0,0);
            throw new MatchFailure("identity_mismatch",OfflineMusicDiagnostics.IDENTITY);
        }
        if(audio.has("status_code")) business(audio,"status_code",0);
        JSONObject info=audio.optJSONObject("trackInfo");
        if(info==null) info=track.optJSONObject("trackInfo");
        if(info==null) info=track.optJSONObject("track");
        if(info==null) info=audio;
        sodaVerifiedCandidate(info,expected,id,cancel,audio.optJSONObject("trackInfo")==null?2:1);
        return sodaSentences(audio,expected,cancel);
    }
    private static String sodaSentences(JSONObject audio,LyricProtocol.Track expected,Cancel cancel) throws IOException {
        JSONObject lyrics=audio==null?null:audio.optJSONObject("lyrics");
        long duration=expected.durationMs;
        JSONArray rows=lyrics==null?null:lyrics.optJSONArray("sentences");
        if(rows==null) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
        if(rows.length()==0) throw new FetchFailure(FetchFailure.NO_LYRICS,200,0,0);
        if(rows.length()>LyricDocument.MAX_LINES) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
        StringBuilder out=new StringBuilder();long previous=-1;
        for(int i=0;i<rows.length();i++) {
            JSONObject row=rows.optJSONObject(i);if(row==null) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
            long ms=row.optLong("startMs",-1);String text=boundedString(row,"text",1024);
            if(text==null || text.trim().isEmpty()) {
                JSONArray words=row.optJSONArray("words");StringBuilder line=new StringBuilder();
                if(words!=null && words.length()<=512) for(int j=0;j<words.length();j++) {
                    JSONObject word=words.optJSONObject(j);String part=word==null?null:boundedString(word,"text",1024);
                    if(part==null && word!=null) part=boundedString(word,"word",1024);
                    if(part==null || line.length()+part.length()>1024) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
                    line.append(part);
                }
                text=line.toString();
            }
            if(ms<0 || text.trim().isEmpty()) continue;
            if(!cancel.primary && (ms<previous || ms>duration+8000L) || !appendLrc(out,ms,text)) throw new FetchFailure(FetchFailure.FORMAT,200,0,0);
            previous=ms;
        }
        return out.toString();
    }
    static boolean appendLrc(StringBuilder out,long ms,String text) {
        if(ms<0 || ms>Integer.MAX_VALUE || text==null || text.length()>1024 || text.indexOf('\n')>=0 || text.indexOf('\r')>=0) return false;
        out.append(String.format(Locale.ROOT,"[%02d:%02d.%03d]%s\n",ms/60000L,(ms/1000L)%60L,ms%1000L,text.trim()));
        return out.length()<=LyricDocument.MAX_CHARS;
    }

    private static boolean terminalForRequest(IOException error, long requestDeadline) {
        String message = error.getMessage();
        if ("cancelled".equals(message)) return true;
        return "deadline".equals(message) && SystemClock.elapsedRealtime() >= requestDeadline;
    }

    /** A provider budget can expire while the overall request still has time for its next source. */
    static IOException preferredFailure(IOException first, IOException second) {
        if (first == null) return second == null ? new IOException("no_lyrics") : second;
        if (second == null) return first;
        // Failure aggregation controls request retry only; each provider keeps its own hard-rejection terminal.
        if (retryable(first) != retryable(second)) return retryable(first) ? first : second;
        if (isServiceFailure(first) && isServiceFailure(second)) {
            return retryNotBefore(first)<=retryNotBefore(second)?first:second;
        }
        // A transport failure can retry before another provider's service cooldown, with ordinary backoff.
        if (isServiceFailure(first) != isServiceFailure(second)) {
            return isServiceFailure(first) ? second : first;
        }
        if (retryable(first)) return first;
        if (retryable(second)) return second;
        return second;
    }

    static boolean retryable(IOException error) {
        if (error instanceof MatchFailure) return false;
        String message = error.getMessage();
        return isServiceFailure(error) || isTransportFailure(error)
                || error instanceof java.net.SocketTimeoutException
                || error instanceof java.net.SocketException
                || error instanceof java.net.UnknownHostException
                || error instanceof java.io.InterruptedIOException
                || "deadline".equals(message);
    }

    static void waitForLrclibSlot(Cancel cancellation, long deadline) throws IOException {
        synchronized (LRCLIB_REQUEST_LOCK) {
            while (true) {
                cancellation.check(deadline);
                long now = SystemClock.elapsedRealtime();
                if (!lrclibRequestActive && now >= lrclibNextRequestAt) {
                    lrclibRequestActive = true;
                    lrclibNextRequestAt = now > Long.MAX_VALUE - LRCLIB_INTERVAL_MS
                            ? Long.MAX_VALUE : now + LRCLIB_INTERVAL_MS;
                    return;
                }
                long wait = lrclibRequestActive ? 100L : Math.min(100L, Math.max(1L, lrclibNextRequestAt - now));
                try { LRCLIB_REQUEST_LOCK.wait(wait); }
                catch (InterruptedException interrupted) {
                    Thread.currentThread().interrupt(); throw new IOException("cancelled");
                }
            }
        }
    }

    static void releaseLrclibSlot() {
        synchronized (LRCLIB_REQUEST_LOCK) {
            lrclibRequestActive = false;
            LRCLIB_REQUEST_LOCK.notifyAll();
        }
    }

    private static Document matchLrclib(String reply, LyricProtocol.Track track,
                                        OfflineMusicDiagnostics.Trace trace,Cancel cancellation) throws JSONException, IOException {
        JSONArray rows = new JSONArray(reply);
        if (rows.length() == 0) throw new MatchFailure("search_empty", OfflineMusicDiagnostics.SEARCH_EMPTY);
        String title = normalize(track.title), artist = normalize(track.artist);
        String sourceAlbum = normalizeAlbum(track.album);
        int count = Math.min(20, rows.length());
        JSONObject[] tiedRows = new JSONObject[count];
        long[] tiedIds = new long[count];
        long best = Long.MAX_VALUE;
        int tiedCount = 0;
        boolean titleMatched = false, artistMatched = false, validCandidate = false;
        boolean durationMatched = false, lyricCandidate = false;
        for (int i = 0; i < count; i++) {
            JSONObject row = rows.optJSONObject(i);
            if (row == null) continue;
            String name = boundedString(row, "trackName", 512);
            if (name == null || titleScore(track.title,name)<0) { cancellation.event(2,OfflineMusicDiagnostics.TITLE_MISMATCH,i,0,0,0);continue; }
            titleMatched = true;
            String singer = boundedString(row, "artistName", 512);
            if (singer == null) { cancellation.event(2,OfflineMusicDiagnostics.CANDIDATE_INVALID,i,0,0,0);continue; }
            validCandidate = true;
            if (!artistMatches(track.artist,new String[]{singer})) { cancellation.event(2,OfflineMusicDiagnostics.ARTIST_MISMATCH,i,0,0,0);continue; }
            artistMatched = true;
            long id = row.optLong("id", 0L);
            double seconds = row.optDouble("duration", Double.NaN);
            if (id <= 0L || Double.isNaN(seconds) || Double.isInfinite(seconds)
                    || seconds <= 0d || seconds > Integer.MAX_VALUE / 1000d) { cancellation.event(2,OfflineMusicDiagnostics.CANDIDATE_INVALID,i,0,0,0);continue; }
            long duration = Math.round(seconds * 1000d);
            if (Math.abs(duration - track.durationMs) > 8000L) { cancellation.event(2,OfflineMusicDiagnostics.DURATION_MISMATCH,i,Math.abs(duration-track.durationMs),0,0);continue; }
            durationMatched = true;
            String timed = boundedString(row, "syncedLyrics", LyricDocument.MAX_CHARS);
            String plain = boundedString(row, "plainLyrics", LyricDocument.MAX_CHARS);
            String lyrics = usableLyrics(timed) ? timed : usableLyrics(plain) ? plain : null;
            if (lyrics == null) { cancellation.event(2,OfflineMusicDiagnostics.NO_LYRICS,i,0,0,0);continue; }
            lyricCandidate = true;
            long difference = Math.abs(duration - track.durationMs);
            long rank=1000L-titleScore(track.title,name)-artistScore(track.artist,new String[]{singer})-durationScore(difference)
                    -(normalizeAlbum(track.album).isEmpty()?0:normalizeAlbum(track.album).equals(normalizeAlbum(row.optString("albumName","")))?20:0)
                    -(timed!=null && usableLyrics(timed) && !LyricDocument.parseHistorical(timed).plain()?40:0);
            if (rank < best) { best = rank; tiedCount = 0; }
            if (rank == best && tiedCount < tiedRows.length) {
                tiedRows[tiedCount] = row; tiedIds[tiedCount++] = id;
            }
        }
        if (tiedCount == 0) {
            cancellation.event(2,OfflineMusicDiagnostics.REFUSED,rows.length(),count,0,0);
            if (titleMatched && artistMatched && durationMatched && !lyricCandidate)
                throw new FetchFailure(FetchFailure.NO_LYRICS, 200, 0, 0);
            throw new MatchFailure("candidate_mismatch", !titleMatched ? OfflineMusicDiagnostics.TITLE_MISMATCH
                    : !validCandidate ? OfflineMusicDiagnostics.CANDIDATE_INVALID
                    : !artistMatched ? OfflineMusicDiagnostics.ARTIST_MISMATCH
                    : OfflineMusicDiagnostics.DURATION_MISMATCH);
        }
        int distinct = 0;
        for (int i = 0; i < tiedCount; i++) {
            boolean seen = false;
            for (int j = 0; j < i; j++) seen |= tiedIds[j] == tiedIds[i];
            if (!seen) distinct++;
        }
        int selected = tiedCount>0?0:-1;
        if (distinct == 1) {
            for (int i = 0; i < tiedCount; i++) if (tiedIds[i] > 0L) { selected = i; break; }
        } else {
            String[] albums = new String[tiedCount];
            boolean complete = !sourceAlbum.isEmpty();
            for (int i = 0; i < tiedCount; i++) {
                albums[i] = normalizeAlbum(boundedString(tiedRows[i], "albumName", 512));
                complete &= !albums[i].isEmpty();
            }
            if (complete) {
                int albumMatches = 0;
                for (int i = 0; i < tiedCount; i++) {
                    if (!sourceAlbum.equals(albums[i])) continue;
                    boolean seen = false;
                    for (int j = 0; j < i; j++) seen |= tiedIds[j] == tiedIds[i];
                    if (!seen) { selected = i; albumMatches++; }
                }
                if (albumMatches != 1) selected = 0;
            }
        }
        cancellation.event(2,selected<0?OfflineMusicDiagnostics.CANDIDATE_AMBIGUOUS:OfflineMusicDiagnostics.OK,
                rows.length(),count,distinct,selected<0?0:1);
        if (selected < 0) throw new IOException("ambiguous_candidate");
        JSONObject row = tiedRows[selected];
        String timed = boundedString(row, "syncedLyrics", LyricDocument.MAX_CHARS);
        String plain = boundedString(row, "plainLyrics", LyricDocument.MAX_CHARS);
        String text = usableLyrics(timed) ? timed : usableLyrics(plain) ? plain : null;
        if (text == null) throw new FetchFailure(FetchFailure.NO_LYRICS, 200, 0, 0);
        LyricDocument parsed = LyricDocument.parseHistorical(text);
        if (parsed == null) throw new FetchFailure(FetchFailure.FORMAT, 200, 0, 0);
        if (parsed.plain()) OfflineMusicDiagnostics.record(7, OfflineMusicDiagnostics.LYRIC_PLAIN, trace);
        return new Document(text, tiedIds[selected]);
    }

    private static String boundedString(JSONObject row, String field, int maximum) {
        Object value = row.opt(field);
        return value instanceof String && ((String) value).length() <= maximum ? (String) value : null;
    }

    private static boolean usableLyrics(String value) {
        return value != null && LyricDocument.parseHistorical(value) != null;
    }

    private static Document plainResult(String text, long selected, OfflineMusicDiagnostics.Trace trace) {
        OfflineMusicDiagnostics.record(7, OfflineMusicDiagnostics.LYRIC_PLAIN, trace);
        return new Document(text, selected);
    }

    private static final class Variant {
        final String text;
        final boolean timed;
        Variant(String value, boolean hasTimeline) { text = value; timed = hasTimeline; }
    }

    private static Variant lyric(String reply) throws IOException {
        try {
            JSONObject envelope = new JSONObject(reply);
            int code = envelope.optInt("code", 200);
            if (code != 0 && code != 200) throw businessFailure(code);
            if (envelope.optBoolean("nolyric", false))
                throw new FetchFailure(FetchFailure.NO_LYRICS, 200, code, 0);
            if (envelope.optBoolean("uncollected", false))
                throw new FetchFailure(FetchFailure.UNCOLLECTED, 200, code, 0);
            String lrc = lyricField(envelope, "lrc");
            LyricDocument parsed = lrc == null ? null : LyricDocument.parseHistorical(lrc);
            if (parsed != null && !parsed.plain()) return new Variant(lrc, true);
            String converted = NeteaseLyricCodec.yrcToLrc(lyricField(envelope, "yrc"));
            if (converted != null && LyricDocument.parseHistorical(converted) != null) return new Variant(converted, true);
            if (parsed != null) return new Variant(lrc, false);
            throw new FetchFailure(FetchFailure.FORMAT, 200, code, 0);
        } catch (JSONException malformed) { throw new FetchFailure(FetchFailure.FORMAT, 200, 0, 0); }
    }

    private static String lyricField(JSONObject envelope, String name) {
        JSONObject body = envelope.optJSONObject(name);
        Object value = body == null ? null : body.opt("lyric");
        return value instanceof String && ((String) value).length() <= LyricDocument.MAX_CHARS ? (String) value : null;
    }

    private static boolean terminal(IOException error) {
        return "cancelled".equals(error.getMessage()) || "deadline".equals(error.getMessage());
    }

    /** Fixed failure categories shared by OEM and external empirical lyric routes. */
    static int failureReason(Exception error) {
        if (error instanceof MatchFailure) return ((MatchFailure) error).diagnosticReason;
        if (error instanceof FetchFailure) {
            switch (((FetchFailure) error).kind) {
                case FetchFailure.NO_LYRICS: return OfflineMusicDiagnostics.NO_LYRICS;
                case FetchFailure.UNCOLLECTED: return OfflineMusicDiagnostics.LYRIC_UNCOLLECTED;
                case FetchFailure.FORMAT: return OfflineMusicDiagnostics.LYRIC_FORMAT;
                case FetchFailure.BUSINESS: return OfflineMusicDiagnostics.LYRIC_BUSINESS;
                case FetchFailure.SERVICE: return OfflineMusicDiagnostics.LYRIC_RATE_LIMIT;
                default: return OfflineMusicDiagnostics.NETWORK;
            }
        }
        if (error instanceof java.net.SocketTimeoutException) return OfflineMusicDiagnostics.TIMEOUT;
        String reason = error.getMessage();
        if ("candidate_mismatch".equals(reason) || "search_empty".equals(reason)) return OfflineMusicDiagnostics.CANDIDATE_MISMATCH;
        if ("ambiguous_candidate".equals(reason)) return OfflineMusicDiagnostics.CANDIDATE_AMBIGUOUS;
        if ("no_lyrics".equals(reason)) return OfflineMusicDiagnostics.NO_LYRICS;
        if ("invalid_lrc".equals(reason) || "malformed_json".equals(reason)) return OfflineMusicDiagnostics.LYRIC_FORMAT;
        if ("deadline".equals(reason)) return OfflineMusicDiagnostics.TIMEOUT;
        if ("cancelled".equals(reason)) return OfflineMusicDiagnostics.CANCELLED;
        return OfflineMusicDiagnostics.NETWORK;
    }

    static boolean eligible(LyricProtocol.Track track) {
        return track != null && track.id != null && track.id.length() <= 2048
                && track.title != null && track.title.length() <= 512 && !queryText(track.title).isEmpty()
                && track.artist != null && track.artist.length() <= 512
                && track.album != null && track.album.length() <= 512
                && track.durationMs <= Integer.MAX_VALUE;
    }

    private static long match(String reply, LyricProtocol.Track track, int[] observation, OfflineMusicDiagnostics.Trace trace) throws JSONException, IOException {
        JSONObject envelope = new JSONObject(reply);
        int code = envelope.optInt("code", 200);
        if (code != 200) throw businessFailure(code);
        JSONObject result = envelope.optJSONObject("result");
        JSONArray songs = result == null ? null : result.optJSONArray("songs");
        String sourceAlbum = normalizeAlbum(track.album);
        int[] albumDecision = {0, sourceAlbum.isEmpty() ? 0 : 1, 0, 0, 0};
        try {
        observation[12] = songs == null ? 0 : Math.min(4, songs.length());
        if (songs == null || songs.length() == 0) {
            observation[18] = 1;
            throw new MatchFailure("search_empty", OfflineMusicDiagnostics.SEARCH_EMPTY);
        }
        long selected = 0, best = Long.MAX_VALUE;
        long[] tiedIds = new long[NETEASE_CANDIDATES];
        JSONObject[] tiedRows = new JSONObject[NETEASE_CANDIDATES];
        int tiedCount = 0;
        boolean titleMatched = false, validCandidate = false, artistMatched = false;
        String title = normalize(track.title), artist = normalize(track.artist);
        Candidate[] ranked=new Candidate[Math.min(NETEASE_CANDIDATES,songs.length())];
        for (int i = 0; i < Math.min(NETEASE_CANDIDATES, songs.length()); i++) {
            observation[13]++;
            JSONObject song = songs.optJSONObject(i);
            if (song == null || titleScore(track.title,song.optString("name", ""))<0) continue;
            titleMatched = true; observation[14]++;
            long id = song.optLong("id", 0), duration = song.optLong("duration", song.optLong("dt", 0));
            JSONArray singers = song.optJSONArray("artists");
            if (singers == null) singers = song.optJSONArray("ar");
            if (id <= 0 || duration <= 0 || duration > Integer.MAX_VALUE || singers == null
                    || singers.length() == 0 || singers.length() > 16) continue;
            validCandidate = true; observation[15]++;
            String[] singerNames=new String[singers.length()];
            for (int j = 0; j < singers.length(); j++) {
                JSONObject singer = singers.optJSONObject(j);
                String name = singer == null ? "" : singer.optString("name", "");
                if (name.length() > 512) throw new IOException("artist_bound");
                singerNames[j]=name;
            }
            boolean sameArtist = artistMatches(track.artist,singerNames);
            long difference = Math.abs(duration - track.durationMs);
            if (!sameArtist) continue;
            artistMatched = true; observation[16]++;
            if (difference > 8000L) continue;
            observation[17]++;
            ranked[i]=new Candidate(Long.toString(id),song.optString("name",""),singerNames,candidateAlbum(song),duration,null);
            if (difference < best) { selected = id; best = difference; tiedCount = 0; }
            if (difference == best) { tiedIds[tiedCount] = id; tiedRows[tiedCount++] = song; }
        }
        int distinct = 0;
        for (int i = 0; i < tiedCount; i++) {
            boolean seen = false;
            for (int j = 0; j < i; j++) seen |= tiedIds[j] == tiedIds[i];
            if (!seen) distinct++;
        }
        albumDecision[0] = distinct;
        boolean ambiguous = false;
        if (distinct > 1) {
            albumDecision[4] = 3;
            long narrowed = albumChoice(tiedRows, tiedIds, tiedCount, sourceAlbum, albumDecision);
            if (narrowed > 0) { selected = narrowed; albumDecision[4] = 2; }
        } else if (selected > 0) albumDecision[4] = 1;
        observation[18] = selected == 0 ? 1 : ambiguous ? 2 : 3;
        if (selected == 0) throw new MatchFailure("candidate_mismatch",
                !titleMatched ? OfflineMusicDiagnostics.TITLE_MISMATCH
                : !validCandidate ? OfflineMusicDiagnostics.CANDIDATE_INVALID
                : !artistMatched ? OfflineMusicDiagnostics.ARTIST_MISMATCH
                : OfflineMusicDiagnostics.DURATION_MISMATCH);
        Cancel selection=new Cancel();selection.context(track,trace,trace==null?1:trace.lyricAttempt);selection.provider=1;
        Candidate chosen=choose(ranked,songs.length(),track,selection);
        return Long.parseLong(chosen.id);
        } finally {
            try { SearchCandidateDiagnostics.record(trace, songs, track, observation[18]); }
            catch (Throwable diagnosticUnavailable) { /* Preserve the original return or failure, including first class load. */ }
            try { OfflineMusicDiagnostics.albumTie(trace, albumDecision); }
            catch (Throwable diagnosticUnavailable) { /* Numeric observation cannot change the search result. */ }
        }
    }

    /** All rows are already eligible and share the original minimum duration difference. */
    private static long albumChoice(JSONObject[] rows, long[] ids, int count, String source, int[] decision) {
        String[] albums = new String[count];
        for (int i = 0; i < count; i++) {
            albums[i] = candidateAlbum(rows[i]);
            if (albums[i].isEmpty()) return 0;
            for (int j = 0; j < i; j++)
                if (ids[j] == ids[i] && !albums[j].equals(albums[i])) return 0;
        }
        decision[2] = 1;
        if (source.isEmpty()) return 0;
        long selected = 0;
        int matches = 0;
        for (int i = 0; i < count; i++) {
            boolean seen = false;
            for (int j = 0; j < i; j++) seen |= ids[j] == ids[i];
            if (!seen && source.equals(albums[i])) { matches++; selected = ids[i]; }
        }
        decision[3] = matches;
        return matches == 1 ? selected : 0;
    }

    /** Both advertised fields must be real objects with readable, consistent string names. */
    private static String candidateAlbum(JSONObject song) {
        boolean first = song.has("album"), second = song.has("al");
        if (!first && !second) return "";
        String a = first ? albumField(song.opt("album")) : "";
        String b = second ? albumField(song.opt("al")) : "";
        if (first && a.isEmpty() || second && b.isEmpty() || first && second && !a.equals(b)) return "";
        return first ? a : b;
    }

    private static String albumField(Object field) {
        if (!(field instanceof JSONObject)) return "";
        Object name = ((JSONObject) field).opt("name");
        return name instanceof String ? normalizeAlbum((String) name) : "";
    }

    /** Keep punctuation and recording/version words; collapse whitespace only. */
    private static String normalizeAlbum(String value) {
        if (value == null || value.isEmpty() || value.length() > 512) return "";
        return queryText(value).toLowerCase(Locale.ROOT)
                .replaceAll("[\\p{Z}\\s]+", " ").trim();
    }

    /** Numeric shape only. Raw values never leave this worker-local snapshot. */
    private static int[] searchShape(LyricProtocol.Track track) {
        int[] values = new int[19]; values[12] = -1;
        String[] fields = {track.title, track.artist, track.album};
        for (int field = 0; field < fields.length; field++) {
            String value = fields[field]; values[field] = value.length();
            for (int offset = 0; offset < value.length();) {
                int point = value.codePointAt(offset); offset += Character.charCount(point);
                if (Character.getType(point) == Character.FORMAT) values[3 + field]++;
                if (Character.isISOControl(point)) values[6 + field]++;
            }
            int left = 0, right = value.length();
            while (left < right && value.charAt(left) == '\u200b') left++;
            while (right > left && value.charAt(right - 1) == '\u200b') right--;
            values[9 + field] = left + value.length() - right;
        }
        return values;
    }

    private static String normalize(String value) {
        if (value == null || value.length() > 2048) return "";
        return queryText(value).toLowerCase(Locale.ROOT)
                .replaceAll("[\\p{Z}\\s\\p{Punct}、，；]+", "");
    }
    static String queryText(String value) {
        if(value==null || value.length()>2048) return "";
        return Normalizer.normalize(value,Normalizer.Form.NFKC).replaceAll("[\\p{Cf}]","").trim();
    }
    /** Explicit delimiters only; artist order may differ, membership may not. Version words survive. */
    private static java.util.Set<String> artistSet(String value) {
        java.util.Set<String> result=new java.util.TreeSet<String>();
        String[] parts=queryText(value).split("[、,，;；/&]+");
        if(parts.length>16) return result;
        for(String part:parts) { String normalized=normalize(part);if(normalized.isEmpty()) {result.clear();return result;}
            if("摩登兄弟刘宇宁".equals(normalized)) normalized="刘宇宁";
            result.add(normalized); }
        return result;
    }
    private static boolean artistMatches(String source,String[] artists) {
        return artistScore(source,artists)>0;
    }
    private static int artistScore(String source,String[] artists) {
        if(artists==null || artists.length==0 || artists.length>16) return -45;
        java.util.Set<String> expected=artistSet(source),actual=new java.util.TreeSet<String>();
        for(String artist:artists) {
            if(artist==null || artist.length()>512 || normalize(artist).isEmpty()) return -45;
            actual.addAll(artistSet(artist));
        }
        if(expected.isEmpty() || actual.isEmpty()) return 0;
        if(expected.equals(actual)) return 70;
        if(expected.size()==1 && actual.size()==1) {
            String left=expected.iterator().next(),right=actual.iterator().next();
            if(left.contains(right) || right.contains(left)) return 45;
        }
        return -45;
    }
    private static int durationScore(long difference) {
        return difference<=2000L?35:difference<=5000L?25:5;
    }
    private static java.util.Set<String> versions(String title) {
        String value=queryText(title).toLowerCase(Locale.ROOT);java.util.Set<String> result=new java.util.TreeSet<String>();
        if(value.contains("live") || value.contains("现场")) result.add("live");
        if(value.contains("cover") || value.contains("翻唱")) result.add("cover");
        for(String tag:new String[]{"伴奏","升调","降调","remix","dj","sped","slowed","ktv","r&b","飞奔版"})
            if(value.contains(tag)) result.add(tag);
        return result;
    }
    private static int titleScore(String expected,String candidate) {
        if(!versions(expected).equals(versions(candidate))) return -1;
        String left=normalize(expected),right=normalize(candidate);
        if(left.isEmpty() || right.isEmpty()) return -1;
        if(left.equals(right)) return 100;
        return Math.min(left.length(),right.length())>=4 && Math.min(left.length(),right.length())*2>=Math.max(left.length(),right.length())
                && (left.contains(right) || right.contains(left))?55:-1;
    }

    /** Positive seconds or full HTTP date; valid long delays saturate instead of expiring early. */
    private static long retryDelay(String value) {
        if (value == null || value.length() > 128) return -1L;
        String header = value.trim();
        if (header.isEmpty()) return -1L;
        boolean numeric = true;
        for (int i = 0; i < header.length(); i++) {
            char c = header.charAt(i);
            if (c < '0' || c > '9') { numeric = false; break; }
        }
        if (numeric) {
            long seconds = 0;
            for (int i = 0; i < header.length(); i++) {
                int digit = header.charAt(i) - '0';
                if (seconds > (Long.MAX_VALUE - digit) / 10L) return Long.MAX_VALUE;
                seconds = seconds * 10L + digit;
            }
            if (seconds <= 0) return -1L;
            return seconds > Long.MAX_VALUE / 1000L ? Long.MAX_VALUE : seconds * 1000L;
        }
        String[] formats = {"EEE, dd MMM yyyy HH:mm:ss 'GMT'", "EEEE, dd-MMM-yy HH:mm:ss 'GMT'",
                "EEE MMM d HH:mm:ss yyyy"};
        for (String pattern : formats) {
            SimpleDateFormat format = new SimpleDateFormat(pattern, Locale.US);
            format.setTimeZone(TimeZone.getTimeZone("GMT")); format.setLenient(false);
            if (pattern.indexOf("-yy ") >= 0) {
                // RFC 850 dates use the most recent year no more than 50 years into the future.
                Calendar pivot = Calendar.getInstance(TimeZone.getTimeZone("GMT"), Locale.US);
                pivot.add(Calendar.YEAR, -50); format.set2DigitYearStart(pivot.getTime());
            }
            ParsePosition position = new ParsePosition(0);
            Date parsed = format.parse(header, position);
            if (parsed != null && position.getIndex() == header.length()) {
                long target = parsed.getTime(), now = System.currentTimeMillis();
                if (target <= now) return -1L;
                return now < 0 && target > Long.MAX_VALUE + now ? Long.MAX_VALUE : target - now;
            }
        }
        return -1L;
    }

    private static int timeout(long deadline, int maximum, Cancel cancellation) throws IOException {
        cancellation.check(deadline);
        return (int) Math.max(1L, Math.min((long) maximum, deadline - SystemClock.elapsedRealtime()));
    }

    private static String get(String path, int maximumBytes, Cancel cancellation, long deadline) throws IOException {
        return request(ORIGIN, "music.163.com", ORIGIN,
                "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36",
                path, null, maximumBytes, cancellation, deadline, false);
    }

    private static String postLyric(long selected, Cancel cancellation, long deadline) throws IOException {
        cancellation.check(deadline);
        if (SystemClock.elapsedRealtime() < serviceUntil) throw serviceFailure(0, 0);
        final String form;
        try { form = NeteaseLyricCodec.form(selected); }
        catch (IOException unavailable) { throw new FetchFailure(FetchFailure.FORMAT, 0, 0, 0); }
        return request(ORIGIN, "music.163.com", ORIGIN,
                "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36",
                "/weapi/song/lyric", form.getBytes(StandardCharsets.UTF_8), LYRIC_BYTES,
                cancellation, deadline, false);
    }

    private static String request(String origin, String expectedHost, String referer, String userAgent,
                                  String path, byte[] form, int maximumBytes, Cancel cancellation,
                                  long deadline, boolean lrclib) throws IOException {
        return requestProvider(origin,expectedHost,referer,userAgent,path,form,maximumBytes,cancellation,deadline,lrclib?2:1);
    }
    static void protect(int provider,FetchFailure error) {
        if(error.kind!=FetchFailure.SERVICE || error.retryAfterMs>0) return;
        if(provider==1) extendServiceCooldown(DEFAULT_SERVICE_DELAY_MS);
        else if(provider==2) extendLrclibCooldown(DEFAULT_SERVICE_DELAY_MS);
        else synchronized(SOURCE_UNTIL) { SOURCE_UNTIL[provider]=Math.max(SOURCE_UNTIL[provider],
                SystemClock.elapsedRealtime()+DEFAULT_SERVICE_DELAY_MS); }
    }

    static String requestProvider(String origin,String expectedHost,String referer,String userAgent,
                                  String path,byte[] form,int maximumBytes,Cancel cancellation,long deadline,int provider) throws IOException {
        cancellation.check(deadline);
        String key=origin+path+(form==null?"":"\n"+new String(form,StandardCharsets.UTF_8));
        IOException prior=cancellation.failures.get(key);
        String reply=cancellation.replies.get(key);
        if(prior!=null || reply!=null) {
            cancellation.event(18,prior==null?OfflineMusicDiagnostics.OK:failureReason(prior),provider,0,0,0);
            cancellation.contract(57,prior==null?OfflineMusicDiagnostics.OK:OfflineMusicDiagnostics.REFUSED,
                    prior==null?1:2,cancellation.recoveryAttempts,0,0);
            if(prior!=null) throw prior;
            return reply;
        }
        int phase=path.contains("search") || path.startsWith("/r.s?")?12:13;
        IOException failure=null;
        for(int request=0;;request++) {
            long now=SystemClock.elapsedRealtime();
            long limit=Math.min(deadline,now+4000L);
            cancellation.event(phase,OfflineMusicDiagnostics.OBSERVED,limit-now,request,0,0);
            try {
                reply=transport(origin,expectedHost,referer,userAgent,path,form,maximumBytes,cancellation,limit,provider);
                cancellation.check(limit);failure=null;
            } catch(IOException error) {
                failure="deadline".equals(error.getMessage()) && SystemClock.elapsedRealtime()<deadline
                        ?new java.net.SocketTimeoutException("request_timeout"):error;reply=null;
            }
            if(failure!=null) cancellation.check(deadline);
            boolean empty=reply!=null && reply.trim().isEmpty();
            if(request==0 && (failure!=null || empty) && canRecover(failure,empty)
                    && cancellation.recoveryAttempts<2 && !cancellation.recoveryUrls.contains(key)
                    && SystemClock.elapsedRealtime()+1L<deadline) {
                cancellation.recoveryUrls.add(key);cancellation.recoveryAttempts++;
                cancellation.contract(57,OfflineMusicDiagnostics.OBSERVED,3,cancellation.recoveryAttempts,
                        failure==null?0:failureReason(failure),cancellation.responseStatus);
                continue;
            }
            if(failure!=null || empty) {
                boolean eligible=canRecover(failure,empty);
                cancellation.contract(57,OfflineMusicDiagnostics.REFUSED,
                        failure==null?6:eligible?4:5,cancellation.recoveryAttempts,
                        failure==null?0:failureReason(failure),cancellation.responseStatus);
            }
            if(failure!=null) { cancellation.failures.put(key,failure);throw failure; }
            break;
        }
        if(reply!=null) {
            int size=reply.length()*2;
            if(cancellation.replyBytes+size<=8*1024*1024 && cancellation.replies.size()<32) {
                cancellation.replies.put(key,reply); cancellation.replyBytes+=size;
            } else cancellation.failures.put(key,new MatchFailure("replay_budget",OfflineMusicDiagnostics.REFUSED));
            return reply;
        }
        throw new FetchFailure(FetchFailure.FORMAT,cancellation.responseStatus,0,0);
    }

    private static boolean canRecover(IOException error,boolean emptyResponse) {
        if(emptyResponse) return true;
        if(error==null || "cancelled".equals(error.getMessage()) || "deadline".equals(error.getMessage())) return false;
        if(error instanceof FetchFailure) {
            FetchFailure response=(FetchFailure)error;
            return response.httpStatus==429 || response.httpStatus>=500
                    || response.kind==FetchFailure.TRANSPORT && response.httpStatus==0;
        }
        return error instanceof java.net.SocketTimeoutException || error instanceof java.net.SocketException
                || error instanceof java.net.UnknownHostException;
    }

    private static String transport(String origin,String expectedHost,String referer,String userAgent,
                                  String path,byte[] form,int maximumBytes,Cancel cancellation,long deadline,int provider) throws IOException {
        cancellation.check(deadline);
        boolean lrclib=provider==2;
        long now=SystemClock.elapsedRealtime(),until;
        synchronized(SOURCE_UNTIL) { until=provider==1?serviceUntil:lrclib?lrclibServiceUntil:SOURCE_UNTIL[provider]; }
        if(now<until) { cancellation.event(4,OfflineMusicDiagnostics.LYRIC_RATE_LIMIT,until-now,0,0,0);
            throw new FetchFailure(FetchFailure.SERVICE,0,0,until-now); }
        URL url = new URL(origin + path);
        if (!"https".equals(url.getProtocol()) || !expectedHost.equals(url.getHost())
                || url.getUserInfo() != null) throw new IOException("endpoint");
        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
        if (!cancellation.attach(connection)) { connection.disconnect(); throw new IOException("cancelled"); }
        int status = 0,reason=OfflineMusicDiagnostics.OK,totalBytes=0,shape=0;
        long started=SystemClock.elapsedRealtime();
        cancellation.responseStatus=0;
        try {
            connection.setConnectTimeout(timeout(deadline, 3000, cancellation));
            connection.setReadTimeout(timeout(deadline, 4000, cancellation));
            connection.setInstanceFollowRedirects(false);
            connection.setUseCaches(false);
            connection.setRequestMethod(form == null ? "GET" : "POST");
            if (referer != null) connection.setRequestProperty("Referer", referer);
            connection.setRequestProperty("User-Agent", userAgent);
            connection.setRequestProperty("Accept-Encoding", "identity");
            connection.setRequestProperty("Cookie", "");
            connection.setRequestProperty("Authorization", "");
            if (form != null) {
                connection.setDoOutput(true);
                connection.setFixedLengthStreamingMode(form.length);
                connection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
                cancellation.check(deadline);
                try (OutputStream output = connection.getOutputStream()) {
                    cancellation.check(deadline); output.write(form);
                }
            }
            cancellation.check(deadline);
            connection.connect();
            cancellation.check(deadline);
            connection.setReadTimeout(timeout(deadline, 4000, cancellation));
            status = connection.getResponseCode();
            cancellation.responseStatus=status;
            long retry = retryDelay(connection.getHeaderField("Retry-After"));
            boolean service = status == 429 || status == 503 || retry > 0;
            // A genuine server signal also protects a later song if this Run is cancelled meanwhile.
            if (service) {
                long delay = retry > 0 ? retry
                        : lrclib && status == 503 ? LRCLIB_DEFAULT_OVERLOAD_DELAY_MS : DEFAULT_SERVICE_DELAY_MS;
                if (lrclib) extendLrclibCooldown(jitteredRetryDelay(delay));
                else if(provider==1) extendServiceCooldown(delay);
                else synchronized(SOURCE_UNTIL) { SOURCE_UNTIL[provider]=Math.max(SOURCE_UNTIL[provider],
                        delay>Long.MAX_VALUE-SystemClock.elapsedRealtime()?Long.MAX_VALUE:SystemClock.elapsedRealtime()+delay); }
                cancellation.event(4,OfflineMusicDiagnostics.LYRIC_RATE_LIMIT,delay,status,0,0);
            }
            if (status != 200) {
                if (service) throw new FetchFailure(FetchFailure.SERVICE,status,0,retry>0?retry:DEFAULT_SERVICE_DELAY_MS);
                throw new FetchFailure(status>=500?FetchFailure.TRANSPORT:FetchFailure.BUSINESS, status, 0, 0);
            }
            cancellation.check(deadline);
            long length = connection.getContentLengthLong();
            if (length > maximumBytes) throw new FetchFailure(FetchFailure.FORMAT, status, 0, 0);
            try (InputStream input = connection.getInputStream();
                 ByteArrayOutputStream output = new ByteArrayOutputStream(Math.min(maximumBytes, 8192))) {
                byte[] buffer = new byte[4096];
                int total = 0;
                while (true) {
                    connection.setReadTimeout(timeout(deadline, 4000, cancellation));
                    int count = input.read(buffer);
                    if (count < 0) break;
                    if (count == 0) continue;
                    total += count;
                    totalBytes=total;
                    if (total > maximumBytes) throw new FetchFailure(FetchFailure.FORMAT, status, 0, 0);
                    output.write(buffer, 0, count);
                }
                cancellation.check(deadline);
                totalBytes=total;
                byte[] body=output.toByteArray();
                shape=responseShape(body);
                return new String(body, StandardCharsets.UTF_8);
            }
        } catch (IOException unavailable) {
            reason=failureReason(unavailable);
            if (unavailable instanceof FetchFailure || terminal(unavailable)) throw unavailable;
            cancellation.check(deadline);
            if (unavailable instanceof java.net.SocketTimeoutException) throw unavailable;
            throw new FetchFailure(FetchFailure.TRANSPORT, status, 0, 0);
        } finally {
            cancellation.event(3,reason==OfflineMusicDiagnostics.OK && totalBytes==0?OfflineMusicDiagnostics.NO_LYRICS:reason,
                    status,SystemClock.elapsedRealtime()-started,totalBytes,path.contains("search") || path.startsWith("/r.s?")?12:13);
            cancellation.contract(59,reason,status,totalBytes,shape,maximumBytes);
            cancellation.detach(connection); connection.disconnect();
        }
    }

    private static int responseShape(byte[] body) {
        for(byte value:body) {
            char first=(char)(value&0xff);
            if(Character.isWhitespace(first)) continue;
            return first=='{'?1:first=='['?2:first=='<'?3:4;
        }
        return 0;
    }
}
