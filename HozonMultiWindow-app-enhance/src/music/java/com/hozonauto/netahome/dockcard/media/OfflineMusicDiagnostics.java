package com.hozonauto.netahome.dockcard.media;

import android.os.SystemClock;
import com.hozonauto.netahome.dockcard.media.sources.SelectionGuard;
import com.hozonauto.netahome.dockcard.media.sources.SourceCatalog;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;
import java.lang.ref.WeakReference;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;

/** Local diagnostic correlation only. Never accepts content, tokens, paths or exception messages. */
public final class OfflineMusicDiagnostics {
    public static final int SELECT=18, AVAILABILITY=19, BROWSER_CONNECT=20, BROWSER_CLOSE=21,
            CALLBACK_DROP=22, CLEAR=23, CAPABILITY=24, METADATA=25, PLAYBACK=26, PACKAGE_CHANGE=27,
            SESSION_COMPAT=28, EXTERNAL_METADATA=29, EXTERNAL_PLAYBACK=30,
            NETEASE_FLAG_INIT=31, NETEASE_FLAG_CHANGE=32, NETEASE_HELPER=33, NETEASE_DIRECTORY=34,
            SEARCH_DIAGNOSTIC=35, MANUAL_VETO_RETIRED=36, SELECTED_RECOVERY=37,
            NATIVE_PAUSE_RECEIPT=38, PAUSE_DOCUMENT_RETIRE=39, PAUSE_DISPLAY_INVALIDATED=40, DESKTOP_OWNER_CREATED=41, DESKTOP_OWNER_CLOSED=42,
            SELECTED_OBSERVATION=43, SELECTED_OBSERVATION_INVALIDATED=44, CARD_OBSERVATION_HANDOFF=45, SEARCH_CANDIDATES=46,
            STRICT_OWNER_BEGIN=47, STRICT_OWNER_REJECTED=48, STRICT_OWNER_ISSUED=49,
            STRICT_OWNER_RETIRED=50, STRICT_OWNER_BOUNDARY=51,
            LYRIC_FRAME_DOCUMENT=52, LYRIC_FRAME_CLOCK=53, LYRIC_FRAME_HOST=54,
            LYRIC_FRAME_SUBMIT=55, LYRIC_FRAME_DRAW=56, ALBUM_TIE=57, PAUSE_BOUNDARY=58;
    public static final int OBSERVED=0, OK=1, TIMEOUT=2, PERMISSION=3, IDENTITY=4,
            SIGNER=5, SERVICE=6, REFUSED=7, SUSPENDED=8, DESTROYED=9, STALE=10,
            UNAVAILABLE=11, DISABLED=12, LAUNCH=13, NO_LYRICS=14, FAILED=15, CANCELLED=16,
            METADATA_CHANGED=17, METADATA_MISSING=18, PLAYBACK_MISSING=19, CANDIDATE_MISMATCH=20,
            CANDIDATE_AMBIGUOUS=21, NETWORK=22, QUEUE_BUSY=23, SESSION_AMBIGUOUS=24, SESSION_MISSING=25,
            GEOMETRY_WIDTH=26, GEOMETRY_HEIGHT=27, GEOMETRY_DISC=28, SEARCH_EMPTY=29,
            TITLE_MISMATCH=30, CANDIDATE_INVALID=31, ARTIST_MISMATCH=32, DURATION_MISMATCH=33,
            FLAG_MISSING=34, FLAG_ZERO=35, FLAG_ONE=36, FLAG_OTHER=37,
            HELPER_ENABLED=38, HELPER_DISABLED=39, SOURCE8_PRESENT=40,
            SOURCE8_FLAG_FILTERED=41, SOURCE8_MISSING=42,
            LYRIC_UNCOLLECTED=43, LYRIC_FORMAT=44, LYRIC_BUSINESS=45,
            LYRIC_RATE_LIMIT=46, LYRIC_PLAIN=47;
    private static final String[] STAGES={"native_received","native_accepted","native_rejected",
            "provider_started","provider_ineligible","request_started","request_failed","request_matched",
            "document_accepted","document_rejected","host_present","host_no_document","host_geometry",
            "host_hidden","external_route","cache_hit","sample_rejected","view_draw",
            "selection","availability","browser_connect","browser_close","callback_drop","clear","capability","metadata","playback","package_change","session_compat","external_metadata","external_playback",
            "netease_flag_init","netease_flag_change","netease_helper","netease_directory","search_diagnostic","manual_veto_retired","selected_recovery","native_pause_receipt",
            "pause_document_retire","pause_display_invalidated","desktop_owner_created","desktop_owner_closed",
            "selected_observation","selected_observation_invalidated","card_observation_handoff","search_candidates","strict_owner_begin","strict_owner_rejected",
            "strict_owner_issued","strict_owner_retired","strict_owner_boundary",
            "lyric_frame_document","lyric_frame_clock","lyric_frame_host","lyric_frame_submit","lyric_frame_draw","album_tie","pause_boundary"};
    private static final String[] REASONS={"observed","ok","timeout","permission","identity","signer",
            "service","refused","suspended","destroyed","stale","unavailable","disabled","launch",
            "lyrics_unavailable","failed","cancelled","metadata_changed","metadata_missing","playback_missing",
            "candidate_mismatch","candidate_ambiguous","network","queue_busy","session_ambiguous","session_missing",
            "geometry_width","geometry_height","geometry_disc","search_empty","title_mismatch",
            "candidate_invalid","artist_mismatch","duration_mismatch","flag_missing","flag_zero","flag_one","flag_other",
            "helper_enabled","helper_disabled","source8_present","source8_flag_filtered","source8_missing",
            "lyric_uncollected","lyric_format","lyric_business","lyric_rate_limit","lyric_plain"};
    private static final String[] FIXED_KEYS={"unknown","oem:bluetooth","oem:usb","oem:fm","oem:mini",
            "oem:qq","oem:ximalaya","oem:vohico","oem:netease","oem:bilibili","oem:yunting",
            "app:com.luna.music.car","app:com.fenghuolun.audio.player"};
    // OEM transport identity is its fixed source key; do not guess its implementation package.
    private static final String[] FIXED_PACKAGES={"none","none","none","none","none","none","none","none",
            "none","none","none","com.luna.music.car","com.fenghuolun.audio.player"};
    private static final int DYNAMIC_LIMIT=64;
    private static final String[] KEYS=java.util.Arrays.copyOf(FIXED_KEYS,FIXED_KEYS.length+DYNAMIC_LIMIT);
    private static final String[] PACKAGES=java.util.Arrays.copyOf(FIXED_PACKAGES,KEYS.length);
    private static int registered=FIXED_KEYS.length;
    private static long sourceOverflow;
    private static final long[][][] COUNTS=new long[KEYS.length][STAGES.length][REASONS.length], LAST=new long[KEYS.length][STAGES.length][REASONS.length];
    private static final Trace[][][] LAST_TRACE=new Trace[KEYS.length][STAGES.length][REASONS.length];
    private static final Trace[] TRACKS=new Trace[16];
    private static final WeakReference<?>[] OWNERS=new WeakReference<?>[16];
    private static int nextOwner;
    private static final AtomicLong IDS=new AtomicLong(), DROPPED=new AtomicLong();
    private static final String PROCESS=android.os.Process.myPid()+"-"+SystemClock.elapsedRealtimeNanos();
    // Fixed-size diagnostic state only. Never stores the raw Settings value or a helper/list reference.
    private static final String[] FLAG_VALUES={"missing","0","1","other","unobserved"};
    private static final String[] BOOL_VALUES={"0","1","unknown","na"};
    private static final int[] NETEASE_LAST_STATE=new int[4];
    private static int neteaseFlagValue=4;
    private static long neteaseReadSequence, neteaseEventSequence;
    private OfflineMusicDiagnostics() { }
    // v12 stays on the existing bounded writer and public music_diag export lane.
    // The package builder stamps assets/lyrics-build.json for each actual build slot.
    private static volatile String lyricBuild="unknown", lyricProfile="unknown", lyricPackageProfile="unknown";
    private static boolean lyricIdentityQueued;
    private static final AtomicLong LYRIC_SEQ=new AtomicLong(), LYRIC_DROP=new AtomicLong(),
            LYRIC_API_ACCEPTED=new AtomicLong(), LYRIC_API_REJECTED=new AtomicLong();
    private static long lyricReportedDrop;
    static final int BT_TITLE = 8;
    private static final String[] LYRIC_PROVIDERS={"route","netease","lrclib","soda","qq","kugou","kuwo","session","bt_title","kugou_mobile"};
    private static final String[] LYRIC_PHASES={"start","terminal","candidates","http","cooldown","retry","cache","metadata","delivery","display","sink",
            "direct_id","search","detail","score","version_reject","main_terminal","fallback_start","reuse","native","timed_gate","fallback_terminal",
            "identity","recovery","anonymous_score","response_shape"};
    /** The retained music packages predate two logger methods. Keep their host class intact. */
    private static final class LyricSink {
        static final java.lang.reflect.Method WRITE=method("ssSystemLog",int.class,String.class,String.class,String.class,Throwable.class);
        static final java.lang.reflect.Method COUNTERS=method("ssLogcatCountersBeforeDispatch");
        static long sequence,rateAt,rateBytes;
        static int rateParts;
        static java.lang.reflect.Method method(String name,Class<?>... types) {
            try { return RoadTestLog.class.getMethod(name,types); } catch(Throwable unavailable) { return null; }
        }
        static String counters() {
            if(COUNTERS!=null) try { Object value=COUNTERS.invoke(null);if(value instanceof String) return (String)value; }
            catch(Throwable unavailable) { }
            return ""; // Absent host counters are unavailable, never fabricated as zero.
        }
        // Called only on the existing single bounded Writer. Same MWEnhance/music_diag public lane.
        static boolean write(String row) {
            if(WRITE!=null) try { return Boolean.TRUE.equals(WRITE.invoke(null,android.util.Log.INFO,"music","music_diag",row,null)); }
            catch(Throwable unavailable) { return false; }
            try {
                String line="module=music event=music_diag sink=logcat versionProfile="+lyricProfile+" buildId="+lyricBuild
                        +" pid="+android.os.Process.myPid()+" session="+PROCESS.substring(PROCESS.indexOf('-')+1)
                        +" seq="+(++sequence)+" encoding=backslash parts=1 part=1 offset=0 end="+row.length()
                        +" chars="+row.length()+" escaped_chars="+row.length()+" | "+row;
                // v12 accepts only printable ASCII tokens/numbers. Oversize rows fail whole, never truncate.
                if(line.length()>2950) return false;
                long now=SystemClock.elapsedRealtime();
                if(now-rateAt>=1000L) {rateAt=now;rateBytes=0;rateParts=0;}
                if(rateParts>=128 || rateBytes+line.length()>262144L) return false;
                rateParts++;rateBytes+=line.length();
                return android.util.Log.println(android.util.Log.INFO,"MWEnhance",line)>=0;
            } catch(Throwable unavailable) { return false; }
        }
    }
    static synchronized void lyricIdentity(final android.content.Context context) {
        if(context==null || lyricIdentityQueued) return;
        try { Writer.QUEUE.execute(new Runnable() { public void run() {
            LyricDiagnosticStore.journalInitialize();
            try(java.io.InputStream input=context.getAssets().open("lyrics-build.json")) {
                java.io.ByteArrayOutputStream out=new java.io.ByteArrayOutputStream();
                byte[] bytes=new byte[1024];int n;
                while((n=input.read(bytes))!=-1) { if(out.size()+n>4096) return;out.write(bytes,0,n); }
                org.json.JSONObject value=new org.json.JSONObject(new String(out.toByteArray(),java.nio.charset.StandardCharsets.UTF_8));
                String build=value.optString("buildId"),profile=value.optString("versionProfile"),kind=value.optString("packageProfile");
                if(!build.matches("[A-Za-z0-9_.-]{1,128}") || !profile.matches("1[.]([23])[.]1")
                        || !(kind.equals("full") || kind.equals("music"))) return;
                lyricProfile=profile;lyricPackageProfile=kind;lyricBuild=build;
            } catch(Throwable ignored) { LyricDiagnosticStore.captureFailure(); }
        }});lyricIdentityQueued=true; } catch(Throwable ignored) { LyricDiagnosticStore.rejected(false); }
    }
    static int lyricPlatform(Trace trace) {
        if(trace==null) return 1;
        String pkg=PACKAGES[trace.slot];
        if(trace.slot==11) return 3;
        if(OnlineLyricsFlow.sodaPlayer(pkg)) return 3;
        if(trace.slot==5 || "com.tencent.qqmusic".equals(pkg) || "com.tencent.qqmusiccar".equals(pkg)) return 4;
        if("com.kugou.android".equals(pkg) || "com.kugou.android.auto".equals(pkg)) return 5;
        if("cn.kuwo.player".equals(pkg) || "cn.kuwo.kwmusiccar".equals(pkg)) return 6;
        return 1;
    }
    /** Fixed enums/numbers only. API acceptance is not durable delivery or visible pixels. */
    static void lyrics(final Trace trace,final long epoch,final int attempt,final int provider,final int phase,
                       final int reason,final long a,final long b,final long c,final long d) {
        lyricEvent(trace,epoch,attempt,provider,phase,reason,a,b,c,d,0);
    }
    /** Dedicated code field for the cross-product lyric contract; legacy numeric stage slots stay unchanged. */
    static void lyricContract(Trace trace,long epoch,int attempt,int provider,int code,int reason,
                              long a,long b,long c,long d) {
        if(code<56 || code>59) return;
        lyricEvent(trace,epoch,attempt,provider,22+(code-56),reason,a,b,c,d,code);
    }
    private static void lyricEvent(final Trace trace,final long epoch,final int attempt,final int provider,final int phase,
                                   final int reason,final long a,final long b,final long c,final long d,final int contractCode) {
        if(trace==null || epoch<0 || attempt<0 || provider<0 || provider>=LYRIC_PROVIDERS.length
                || phase<0 || phase>=LYRIC_PHASES.length || reason<0 || reason>=REASONS.length) return;
        try {
            if(Writer.QUEUE.getQueue().remainingCapacity()<=8) { LyricDiagnosticStore.increment(LYRIC_DROP);LyricDiagnosticStore.rejected(false);return; }
            final long seq=LYRIC_SEQ.incrementAndGet(),mono=SystemClock.elapsedRealtime(),wall=System.currentTimeMillis();
            Writer.QUEUE.execute(new Runnable() { public void run() {
                try {
                    long drop=LYRIC_DROP.get(),recovered=Math.max(0L,drop-lyricReportedDrop);
                    long[] logical=LyricDiagnosticStore.counters();
                    String row="v=12 process="+PROCESS+" source="+KEYS[trace.slot]+" package="+PACKAGES[trace.slot]
                            +" selection="+trace.selection+" connection="+trace.connection+" flow="+trace.flow+" request="+trace.request
                            +" wall_ms="+wall+" mono_ms="+mono+" build="+lyricBuild+" profile="+lyricProfile+" package_profile="+lyricPackageProfile
                            +" track_epoch="+epoch+" attempt="+attempt+" provider="+LYRIC_PROVIDERS[provider]+" phase="+LYRIC_PHASES[phase]
                            +" contract_code="+contractCode
                            +" reason="+REASONS[reason]+" event_seq="+seq+" detail_a="+a+" detail_b="+b+" detail_c="+c+" detail_d="+d
                            +" queue_dropped="+drop+" recovered_drops="+recovered+" legacy_queue_dropped="+DROPPED.get()
                            +" store_budget_dropped="+logical[3]+" store_queue_rejected="+logical[7]+" store_worker_failures="+logical[0]
                            +" api_accepted_before="+LYRIC_API_ACCEPTED.get()+" api_rejected_before="+LYRIC_API_REJECTED.get()
                            +" sink_api="+(LyricSink.WRITE==null?"compat":"host")+" durable=0"+LyricDiagnosticStore.journalCounters();
                    LyricDiagnosticStore.journal(row);
                    boolean accepted=LyricSink.write(row);
                    LyricDiagnosticStore.increment(accepted?LYRIC_API_ACCEPTED:LYRIC_API_REJECTED);
                    if(accepted) lyricReportedDrop=drop;
                    // A terminal receipt observes the actual preceding API result. Its own delivery stays unknown.
                    if(phase==1 || phase==8) {
                        String receipt=row.replace("phase="+LYRIC_PHASES[phase],"phase=sink")
                                .replace("detail_a="+a+" detail_b="+b+" detail_c="+c+" detail_d="+d,
                                         "detail_a="+seq+" detail_b="+(accepted?1:0)+" detail_c="+LYRIC_API_ACCEPTED.get()+" detail_d="+LYRIC_API_REJECTED.get());
                        boolean delivered=LyricSink.write(receipt);
                        LyricDiagnosticStore.increment(delivered?LYRIC_API_ACCEPTED:LYRIC_API_REJECTED);
                    }
                } catch(Throwable ignored) { LyricDiagnosticStore.increment(LYRIC_DROP);LyricDiagnosticStore.workerFailure(); }
            }});LyricDiagnosticStore.enqueued(false);
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(LYRIC_DROP);LyricDiagnosticStore.rejected(false); }
    }
    public static final class Trace {
        volatile int lyricProvider,lyricAttempt;
        final int slot;
        final long selection, connection, flow, request;
        final long desktop, card, observation, observedTrack;
        final int origin;
        private Trace(int slot,long selection,long connection,long flow,long request) {
            this(slot,selection,connection,flow,request,0,0,0,0,0);
        }
        private Trace(int slot,long selection,long connection,long flow,long request,
                      long desktop,long card,long observation,long observedTrack,int origin) {
            this.slot=slot; this.selection=selection; this.connection=connection; this.flow=flow; this.request=request;
            this.desktop=desktop; this.card=card; this.observation=observation; this.observedTrack=observedTrack; this.origin=origin;
        }
    }
    private static synchronized int slot(int id) {
        if(id>=1 && id<=10) return id;
        if(id==-1001) return 11;
        if(id==-1002) return 12;
        SourceCatalog.Entry entry=SourceCatalog.byUi(id);
        if(entry==null || !entry.external()) return 0;
        String pkg=entry.packageName;
        // Names come only from the current user's registered PackageManager catalog.
        // Keep source keys stable across launches, without accepting arbitrary log text.
        if(pkg==null || pkg.length()>255 || !pkg.matches("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*)+")) return 0;
        for(int i=FIXED_KEYS.length;i<registered;i++) if(pkg.equals(PACKAGES[i])) return i;
        if(registered==KEYS.length) { if(sourceOverflow<Long.MAX_VALUE) sourceOverflow++; return 0; }
        int next=registered++;PACKAGES[next]=pkg;KEYS[next]="app:"+pkg;return next;
    }
    public static Trace capture(SelectionGuard.Stamp stamp) {
        try { return new Trace(slot(stamp.uiId),stamp.selectionEpoch,stamp.connectionEpoch,0,0); }
        catch (Throwable ignored) { return null; }
    }
    public static Trace source(int id) {
        try { SelectionGuard.Stamp s=SelectionGuard.current(); return new Trace(slot(id),s.selectionEpoch,s.connectionEpoch,0,0); }
        catch(Throwable ignored) { return null; }
    }
    public static Trace current() { try { return capture(SelectionGuard.current()); } catch (Throwable ignored) { return null; } }
    public static synchronized Trace track(LyricProtocol.Track track) {
        try {
            if (track==null) return current();
            for(int i=0;i<16;i++) if(OWNERS[i]!=null && OWNERS[i].get()==track) return TRACKS[i];
            SelectionGuard.Stamp stamp=SelectionGuard.current();
            Trace trace=new Trace(slot(track.source),stamp.selectionEpoch,stamp.connectionEpoch,IDS.incrementAndGet(),0);
            int index=nextOwner++ & 15; OWNERS[index]=new WeakReference<LyricProtocol.Track>(track); TRACKS[index]=trace;
            return trace;
        } catch (Throwable ignored) { return null; }
    }
    public static synchronized Trace request(LyricProtocol.Track track) {
        try {
            Trace before=track(track); if(before==null) return null;
            Trace trace=new Trace(before.slot,before.selection,before.connection,before.flow,IDS.incrementAndGet());
            for(int i=0;i<16;i++) if(OWNERS[i]!=null && OWNERS[i].get()==track) TRACKS[i]=trace;
            return trace;
        } catch (Throwable ignored) { return null; }
    }
    private static final class NeteaseState {
        final int flag, helperBefore, helperAfter, sourceBefore, sourceAfter, user;
        final long readSequence, eventSequence;
        NeteaseState(int beforeHelper,int afterHelper,int beforeSource,int afterSource) {
            flag=neteaseFlagValue; helperBefore=beforeHelper; helperAfter=afterHelper;
            sourceBefore=beforeSource; sourceAfter=afterSource;
            user=android.os.Process.myUid()/100000;
            readSequence=neteaseReadSequence;
            if(neteaseEventSequence<Long.MAX_VALUE) neteaseEventSequence++;
            eventSequence=neteaseEventSequence;
        }
        int fingerprint() { return 1+flag+5*(helperBefore+4*(helperAfter+4*(sourceBefore+4*sourceAfter))); }
        String fields() {
            return " android_user="+user+" availability_seq="+eventSequence+" flag_read_seq="+readSequence
                    +" flag_value="+FLAG_VALUES[flag]+" helper_before="+BOOL_VALUES[helperBefore]
                    +" helper_after="+BOOL_VALUES[helperAfter]+" source8_before="+BOOL_VALUES[sourceBefore]
                    +" source8_after="+BOOL_VALUES[sourceAfter];
        }
    }
    /** Observe the value already read by OEM code; no Settings access and no raw value retention. */
    public static synchronized void neteaseFlag(String value,boolean change) {
        try {
            neteaseFlagValue=value==null?0:"0".equals(value)?1:"1".equals(value)?2:3;
            if(neteaseReadSequence<Long.MAX_VALUE) neteaseReadSequence++;
            enqueue(change?NETEASE_FLAG_CHANGE:NETEASE_FLAG_INIT,FLAG_MISSING+neteaseFlagValue,
                    source(8),new NeteaseState(3,3,3,3));
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    /** Called after the original boolean assignment; it neither changes nor derives the OEM flag. */
    public static synchronized void neteaseHelper(boolean before,boolean after) {
        try {
            enqueue(NETEASE_HELPER,after?HELPER_ENABLED:HELPER_DISABLED,source(8),
                    new NeteaseState(before?1:0,after?1:0,3,3));
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    /** Diagnostic-only bounded read of the existing icon list; unknown never means absent. */
    public static int neteaseSource8(Object helper) {
        try {
            java.lang.reflect.Field field=helper.getClass().getDeclaredField("iconList"); field.setAccessible(true);
            Object value=field.get(helper); if(!(value instanceof java.util.List<?>)) return 2;
            java.util.List<?> list=(java.util.List<?>)value;
            if(list.size()>128) return 2;
            for(Object bean:list) if(bean!=null) {
                Object id=bean.getClass().getMethod("getMediaSource").invoke(bean);
                if(!(id instanceof Integer)) return 2;
                if(((Integer)id).intValue()==8) return 1;
            }
            return 0;
        } catch(Throwable ignored) { return 2; }
    }
    /** Observe a completed merge, including the explicit flag-filtered reason. */
    public static synchronized void neteaseDirectory(boolean flag,int before,boolean after) {
        try {
            int boundedBefore=before==0?0:before==1?1:2;
            enqueue(NETEASE_DIRECTORY,after?SOURCE8_PRESENT:flag?SOURCE8_MISSING:SOURCE8_FLAG_FILTERED,
                    source(8),new NeteaseState(3,flag?1:0,boundedBefore,after?1:0));
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    private static final String[] SEARCH_FIELDS={"title_chars","artist_chars","album_chars",
            "title_cf","artist_cf","album_cf","title_controls","artist_controls","album_controls",
            "title_edge_zwsp","artist_edge_zwsp","album_edge_zwsp","returned_bucket","examined",
            "title_pass","valid_pass","artist_pass","duration_pass","match_outcome"};
    private static final class SearchState {
        final int[] values;
        SearchState(int[] captured) { values=captured.clone(); }
        String fields() {
            StringBuilder text=new StringBuilder();
            for(int i=0;i<values.length;i++) text.append(' ').append(SEARCH_FIELDS[i]).append('=').append(values[i]);
            return text.toString();
        }
    }
    /** Observes one real search attempt with the caller's captured request identity. */
    public static void search(Trace trace,int[] values) {
        try {
            if(trace==null || trace.request<=0 || values==null || values.length!=SEARCH_FIELDS.length) return;
            SearchState snapshot=new SearchState(values);
            int[] v=snapshot.values;
            for(int i=0;i<12;i++) if(v[i]<0 || v[i]>512) return;
            for(int i=3;i<12;i++) if(v[i]>v[i%3]) return;
            if(v[12]<-1 || v[12]>4 || v[13]<0 || v[13]>10 || v[18]<0 || v[18]>3) return;
            if(v[12]<0 ? v[13]!=0 : v[12]<4 && v[13]>v[12]) return;
            for(int i=14;i<=17;i++) if(v[i]<0 || v[i]>v[i-1]) return;
            if((v[18]==2 || v[18]==3) && v[17]==0) return;
            enqueue(SEARCH_DIAGNOSTIC,OBSERVED,trace,null,snapshot);
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    /** One request-local numeric candidate snapshot; content and directory IDs are never accepted. */
    static void searchCandidates(Trace trace,int[] values) {
        try {
            if(trace==null || trace.request<=0 || !SearchCandidateDiagnostics.valid(values)) return;
            enqueue(SEARCH_CANDIDATES,OBSERVED,trace,null,null,new CandidateState(values));
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    private static final class CandidateState {
        final int[] values;
        CandidateState(int[] values) { this.values=values.clone(); }
        String fields() { return SearchCandidateDiagnostics.fields(values); }
    }
    /** One real request, fixed five-integer schema; old candidate projections stay unchanged. */
    static void albumTie(Trace trace,int[] values) {
        try {
            if(trace==null || trace.request<=0 || trace.flow<=0 || !AlbumTieDiagnostics.valid(values)) return;
            enqueue(ALBUM_TIE,OBSERVED,trace,null,null,null,null,null,new AlbumState(values));
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    private static final class AlbumState {
        final int[] values;
        AlbumState(int[] captured) { values=captured.clone(); }
        String fields() { return AlbumTieDiagnostics.fields(values); }
    }
    /** Fixed numeric failure boundary; no extra source reads and no change to lyric admission. */
    static void pauseRetirementBoundary(LyricProtocol.Track captured,int cause) {
        try { pauseBoundary(track(captured),3,cause); }
        catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    static void pauseBoundary(Trace trace,int phase,int cause) {
        try {
            if(trace==null || !PauseBoundaryDiagnostics.valid(phase,cause)) return;
            // Only the internal suppression key changes; public identity fields remain the original trace.
            Trace captured=new Trace(trace.slot,trace.selection,trace.connection,trace.flow,trace.request,
                    trace.desktop,trace.card,trace.observation,trace.observedTrack,phase*32+cause);
            enqueue(PAUSE_BOUNDARY,OBSERVED,captured,null,null,null,null,null,null,new PauseState(phase,cause));
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    private static final class PauseState {
        final int phase,cause;
        PauseState(int phase,int cause) { this.phase=phase;this.cause=cause; }
        String fields() { return PauseBoundaryDiagnostics.fields(phase,cause); }
    }
    private static final class OwnerState {
        final long revision,ticket;
        final int cause,route,record,pending;
        OwnerState(long revision,long ticket,int cause,int route,int record,int pending) {
            this.revision=revision; this.ticket=ticket; this.cause=cause;
            this.route=route; this.record=record; this.pending=pending;
        }
        String fields(Trace trace) {
            return " desktop_epoch="+trace.desktop+" card_epoch="+trace.card+" owner_revision="+revision
                    +" owner_ticket="+ticket+" owner_cause="+cause+" owner_route="+route
                    +" owner_record="+record+" owner_pending="+pending;
        }
    }
    private static final class FrameState {
        final long[] values;
        FrameState(long[] captured) { values=captured.clone(); }
        String fields() { return LyricFrame.fields(values); }
    }
    /** Numeric display evidence only; it never admits a document or changes playback authority. */
    static void lyricFrame(int stage,Trace source,long[] values) {
        try {
            if(stage<LYRIC_FRAME_DOCUMENT || stage>LYRIC_FRAME_DRAW || source==null || !LyricFrame.valid(values)) return;
            FrameState snapshot=new FrameState(values);
            Trace trace=new Trace(source.slot,source.selection,source.connection,source.flow,source.request,
                    values[0],values[1],values[18],0,0);
            enqueue(stage,OBSERVED,trace,null,null,null,null,snapshot);
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    /** v7 is deliberately anonymous: no dynamic source slot, package, token, UID or content. */
    public static void strictOwner(int stage,int cause,SelectionGuard.Stamp stamp,long desktop,long card,
                                  long revision,long ticket,int route,boolean record,boolean pending) {
        try {
            if(stage<STRICT_OWNER_BEGIN || stage>STRICT_OWNER_BOUNDARY || cause<0 || cause>55
                    || desktop<0 || card<0 || revision<0 || ticket<0 || route<0 || route>3) return;
            int reason=stage==STRICT_OWNER_BEGIN?OBSERVED:stage==STRICT_OWNER_REJECTED?REFUSED
                    :stage==STRICT_OWNER_ISSUED?OK:stage==STRICT_OWNER_RETIRED?STALE
                    :cause==49?FAILED:OBSERVED;
            // Existing finite Trace keys give distinct revisions/causes the usual suppression semantics.
            int fingerprint=cause+64*(route+4*((record?1:0)+2*(pending?1:0)));
            Trace trace=new Trace(0,stamp==null?0:stamp.selectionEpoch,stamp==null?0:stamp.connectionEpoch,
                    0,0,desktop,card,revision,ticket,fingerprint);
            enqueue(stage,reason,trace,null,null,null,new OwnerState(revision,ticket,cause,route,record?1:0,pending?1:0));
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    /** Fixed-field health rows share the existing bounded writer, and never retain a host. */
    static void health(Trace trace,final String fields) {
        try {
            if(!LyricDiagnosticStore.healthAdmission()) return;
            Trace selected=current();if(selected==null) return;
            final Trace captured=trace!=null && trace.slot==selected.slot && trace.selection==selected.selection
                    && trace.connection==selected.connection?trace:selected;
            final long wall=System.currentTimeMillis(),mono=SystemClock.elapsedRealtime();
            final long overflow=sourceOverflow;
            final String failure=failureFields(captured);
            Writer.QUEUE.execute(new Runnable() { public void run() {
                try {
                    long[] logical=LyricDiagnosticStore.counters();
                    String row="v=1 process="+PROCESS+" source="+KEYS[captured.slot]+" package="+PACKAGES[captured.slot]
                            +" selection="+captured.selection+" connection="+captured.connection+" flow="+captured.flow
                            +" request="+captured.request+" wall_ms="+wall+" mono_ms="+mono+fields+failure
                            +" queue_dropped="+DROPPED.get()+" source_overflow="+overflow
                            +" store_capture_or_worker_failures_before="+logical[0]+" store_budget_dropped_before="+logical[3]
                            +" health_budget_dropped_before="+logical[4]+" health_enqueued_before="+logical[5]
                            +" health_queue_rejected_before="+logical[6]+" event_queue_rejected_before="+logical[7]
                            +" health_logical_admission_calls_before="+logical[8]+" event_logical_admission_calls_before="+logical[9]
                            +" writer_enqueued_before="+logical[10]+" health_attempts_before="+logical[11]
                            +" logical_admission_calls_before="+logical[12]
                            +" store_event_suppressed_before="+RETAINED_SUPPRESSED.get();
                    LyricDiagnosticStore.write("lyric_health",row);
                    RoadTestLog.ssLog("lyric_health",row+" sink=logcat store_counters_scope=logical_admission store_counters_at=before_write_call store_snapshot=non_atomic file_io=false old_io_metrics_applicable=false logcat_delivery=unknown");
                } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED);LyricDiagnosticStore.workerFailure(); }
            }});
            LyricDiagnosticStore.enqueued(true);
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED);LyricDiagnosticStore.rejected(true); }
    }
    private static final long[][][] RETAINED_AT=new long[KEYS.length][STAGES.length][REASONS.length];
    private static final Trace[][][] RETAINED_TRACE=new Trace[KEYS.length][STAGES.length][REASONS.length];
    private static final AtomicLong RETAINED_SUPPRESSED=new AtomicLong();
    private static final class FailureObservation {
        Trace trace;long first,last,count;int stage,reason;
    }
    private static final FailureObservation[][][] FAILURES=new FailureObservation[KEYS.length][STAGES.length][REASONS.length];
    private static final FailureObservation[] LATEST_FAILURE=new FailureObservation[KEYS.length];
    private static boolean sameTrace(Trace a,Trace b) {
        return a!=null && b!=null && a.slot==b.slot && a.selection==b.selection && a.connection==b.connection
                && a.flow==b.flow && a.request==b.request && a.desktop==b.desktop && a.card==b.card
                && a.observation==b.observation && a.observedTrack==b.observedTrack && a.origin==b.origin;
    }
    private static boolean isFailure(int stage,int reason) {
        if (stage == 7 && reason == LYRIC_PLAIN) return false;
        if(stage==STRICT_OWNER_REJECTED || stage==STRICT_OWNER_BOUNDARY && reason==FAILED) return true;
        if(stage>=DESKTOP_OWNER_CREATED) {
            if(stage==SELECTED_OBSERVATION || stage==SELECTED_OBSERVATION_INVALIDATED)
                return reason==PERMISSION || reason==IDENTITY || reason==SIGNER || reason==FAILED || reason==SESSION_AMBIGUOUS;
            return stage==CARD_OBSERVATION_HANDOFF && reason==FAILED;
        }
        return stage!=PAUSE_DISPLAY_INVALIDATED && !(stage>=31 && stage<=34) && (reason>OK || stage==2 || stage==4 || stage==6 || stage==9 || stage==12 || stage==16 || stage==22);
    }
    private static void observeFailure(int stage,int reason,Trace trace,long now) {
        if(!isFailure(stage,reason)) return;
        FailureObservation f=FAILURES[trace.slot][stage][reason];
        if(f==null) { f=new FailureObservation();FAILURES[trace.slot][stage][reason]=f;f.stage=stage;f.reason=reason; }
        if(!sameTrace(f.trace,trace)) { f.trace=trace;f.first=now;f.count=0; }
        f.last=now;if(f.count<Long.MAX_VALUE) f.count++;
        LATEST_FAILURE[trace.slot]=f;
    }
    private static synchronized String failureFields(Trace trace) {
        FailureObservation f=LATEST_FAILURE[trace.slot];
        boolean current=f!=null && sameFailureScope(f.trace,trace);
        return " failure_stage="+(current?f.stage+1:0)+" failure_reason="+(current?f.reason+1:0)
                +" failure_first_mono_ms="+(current?f.first:0)+" failure_last_mono_ms="+(current?f.last:0)
                +" failure_count="+(current?f.count:0);
    }
    /** Legacy health has no observation epochs; v5 failure is correlated only to its exact selection/connection. */
    private static boolean sameFailureScope(Trace event,Trace sampled) {
        if(event==null || sampled==null) return false;
        if(event.desktop>0) return event.slot==sampled.slot && event.selection==sampled.selection
                && event.connection==sampled.connection;
        return sameTrace(event,sampled);
    }
    private static boolean retain(int stage,int reason,Trace trace,long now) {
        boolean failure=isFailure(stage,reason);
        boolean steady=stage<=1 || stage==10 || stage==11 || stage==13 || stage==14 || stage==15
                || stage==17 || stage==24 || stage==26 || stage==30;
        if(stage>=31 && stage<=34 || !failure && steady) {
            LyricDiagnosticStore.increment(RETAINED_SUPPRESSED);return false;
        }
        Trace before=RETAINED_TRACE[trace.slot][stage][reason];
        boolean same=sameTrace(before,trace);
        if(same && RETAINED_AT[trace.slot][stage][reason]!=0 && now-RETAINED_AT[trace.slot][stage][reason]<60000L) {
            LyricDiagnosticStore.increment(RETAINED_SUPPRESSED);return false;
        }
        if(!LyricDiagnosticStore.eventAdmission(failure)) return false;
        RETAINED_TRACE[trace.slot][stage][reason]=trace;RETAINED_AT[trace.slot][stage][reason]=now;
        return true;
    }
    /** v11 uses the same queue, health reserve and shared store budgets as existing diagnostics.
     * Per-lane phase deduplication has already occurred; no synthetic Trace bypasses old suppression. */
    static synchronized void follow(final Trace captured,final PlaybackFollowDiagnostics.Sample sample) {
        try {
            if(captured==null || sample==null) return;
            if(Writer.QUEUE.getQueue().remainingCapacity()<=8) {
                LyricDiagnosticStore.increment(DROPPED);LyricDiagnosticStore.rejected(false);return;
            }
            final long wall=System.currentTimeMillis(),mono=SystemClock.elapsedRealtime();
            final boolean retained=LyricDiagnosticStore.eventAdmission(sample.gate!=0);
            final long dropped=DROPPED.get();
            Writer.QUEUE.execute(new Runnable() { public void run() {
                try {
                    long[] logical=LyricDiagnosticStore.counters();
                    String row="v=11 process="+PROCESS+" source="+KEYS[captured.slot]+" package="+PACKAGES[captured.slot]
                            +" selection="+captured.selection+" connection="+captured.connection+" flow="+captured.flow
                            +" request="+captured.request+" wall_ms="+wall+" mono_ms="+mono
                            +" stage=playback_follow reason="+(sample.gate==0?"ok":"refused")
                            +" queue_dropped="+dropped+" store_admitted="+(retained?1:0)
                            +" store_capture_or_worker_failures_before="+logical[0]
                            +" store_budget_dropped_before="+logical[3]+" event_queue_rejected_before="+logical[7]
                            +sample.fields();
                    if(retained) LyricDiagnosticStore.write("music_diag",row);
                    RoadTestLog.ssLog("music_diag",row+" sink=logcat store_counters_scope=logical_admission store_counters_at=before_write_call store_snapshot=non_atomic file_io=false old_io_metrics_applicable=false logcat_delivery=unknown");
                } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED);LyricDiagnosticStore.workerFailure(); }
            }});
            LyricDiagnosticStore.enqueued(false);
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED);LyricDiagnosticStore.rejected(false); }
    }
    private static final class Writer {
        static final ThreadPoolExecutor QUEUE=new ThreadPoolExecutor(1,1,30L,TimeUnit.SECONDS,
                new ArrayBlockingQueue<Runnable>(128),new ThreadFactory() {
                    public Thread newThread(Runnable work) { Thread t=new Thread(work,"MusicDiagnostics"); t.setDaemon(true); return t; }
                },new ThreadPoolExecutor.AbortPolicy());
        static { QUEUE.allowCoreThreadTimeOut(true); }
    }
    private static boolean continuityReason(int stage,int reason) {
        if(stage==DESKTOP_OWNER_CREATED) return reason==OBSERVED;
        if(stage==DESKTOP_OWNER_CLOSED) return reason==DESTROYED || reason==STALE;
        if(stage==SELECTED_OBSERVATION) return reason==OBSERVED || reason==OK || reason==SESSION_MISSING
                || reason==SESSION_AMBIGUOUS || reason==PLAYBACK_MISSING || reason==METADATA_MISSING
                || reason==PERMISSION || reason==IDENTITY || reason==SIGNER || reason==FAILED;
        if(stage==SELECTED_OBSERVATION_INVALIDATED) return reason==STALE || reason==CANCELLED || reason==DESTROYED
                || reason==PERMISSION || reason==IDENTITY || reason==SIGNER;
        if(stage==CARD_OBSERVATION_HANDOFF) return reason==OBSERVED || reason==SESSION_MISSING || reason==OK || reason==STALE || reason==FAILED;
        return false;
    }
    /** Dedicated v5 schema: numeric generations and fixed enums only; no actual lyric request is implied. */
    public static void continuity(int stage,int reason,Trace trace,long desktop,long card,long observation,long observedTrack,int origin) {
        if(!continuityReason(stage,reason) || trace==null || desktop<=0 || card<0 || observation<0 || observedTrack<0 || origin<0 || origin>3) return;
        try { enqueue(stage,reason,new Trace(trace.slot,trace.selection,trace.connection,0,0,desktop,card,observation,observedTrack,origin)); }
        catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    /** Fixed repair observations only; no arbitrary fields, playback queries or control. */
    public static void repair(int stage,int reason,Trace trace) {
        if(stage<MANUAL_VETO_RETIRED || stage>PAUSE_DISPLAY_INVALIDATED || reason<0 || reason>DURATION_MISMATCH) return;
        try { enqueue(stage,reason,trace); } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    public static void record(int stage,int reason,Trace trace) {
        if(stage>=NETEASE_FLAG_INIT) return; // v3 stages are reserved for the fixed-field observers.
        if (reason >= LYRIC_UNCOLLECTED && !(stage == 6 && reason <= LYRIC_RATE_LIMIT
                || stage == 7 && reason == LYRIC_PLAIN)) return;
        try { enqueue(stage,reason,trace); } catch (Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    private static synchronized void enqueue(final int stage,final int reason,Trace trace) {
        enqueue(stage,reason,trace,null);
    }
    private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail) {
        enqueue(stage,reason,trace,detail,null);
    }
    private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search) {
        enqueue(stage,reason,trace,detail,search,null);
    }
    private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates) {
        enqueue(stage,reason,trace,detail,search,candidates,null);
    }
    private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates,final OwnerState owner) {
        enqueue(stage,reason,trace,detail,search,candidates,owner,null);
    }
    private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates,final OwnerState owner,final FrameState frame) {
        enqueue(stage,reason,trace,detail,search,candidates,owner,frame,null);
    }
    private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates,final OwnerState owner,final FrameState frame,final AlbumState album) {
        enqueue(stage,reason,trace,detail,search,candidates,owner,frame,album,null);
    }
    private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates,final OwnerState owner,final FrameState frame,final AlbumState album,final PauseState pause) {
        if(stage<0 || stage>=STAGES.length || reason<0 || reason>=REASONS.length) return;
        final Trace captured=trace==null ? current() : trace; if(captured==null) return;
        final long mono=SystemClock.elapsedRealtime(), wall=System.currentTimeMillis();
        observeFailure(stage,reason,captured,mono);
        long n=COUNTS[captured.slot][stage][reason];
        final long count=n==Long.MAX_VALUE ? n : n+1; COUNTS[captured.slot][stage][reason]=count;
        long last=LAST[captured.slot][stage][reason];
        long interval=(stage<=2 || (stage>=10 && stage<=17) || stage>=MANUAL_VETO_RETIRED) ? 5000L : 250L;
        Trace previous=LAST_TRACE[captured.slot][stage][reason];
        boolean same=sameTrace(previous,captured);
        if(detail!=null) same=same && NETEASE_LAST_STATE[stage-NETEASE_FLAG_INIT]==detail.fingerprint();
        if(same && last!=0 && mono-last<interval) return;
        if(detail!=null) NETEASE_LAST_STATE[stage-NETEASE_FLAG_INIT]=detail.fingerprint();
        LAST_TRACE[captured.slot][stage][reason]=captured;
        LAST[captured.slot][stage][reason]=mono;
        final long dropped=DROPPED.get();
        final long overflow=sourceOverflow;
        // Eight waiting slots are reserved for health; admission never waits for disk.
        if(Writer.QUEUE.getQueue().remainingCapacity()<=8) {
            LyricDiagnosticStore.increment(DROPPED);LyricDiagnosticStore.rejected(false);return;
        }
        final boolean retained=retain(stage,reason,captured,mono);
        try { Writer.QUEUE.execute(new Runnable() { public void run() {
            try {
                String sinkCounters=LyricSink.counters();
                String row="v="+(pause!=null?10:album!=null?9:frame!=null?8:owner!=null?7:candidates!=null?6:stage>=DESKTOP_OWNER_CREATED?5:search!=null?4:detail==null?2:3)+" process="+PROCESS+" source="+KEYS[captured.slot]
                        +" package="+PACKAGES[captured.slot]+" selection="+captured.selection+" connection="+captured.connection
                        +" flow="+captured.flow+" request="+captured.request+" wall_ms="+wall+" mono_ms="+mono
                        +sinkCounters
                        +" stage="+STAGES[stage]+" reason="+REASONS[reason]+" count="+count+" queue_dropped="+dropped
                        +" source_overflow="+overflow+(detail==null?"":detail.fields())+(search==null?"":search.fields())
                        +(candidates==null?"":candidates.fields())+(owner==null?"":owner.fields(captured))+(frame==null?"":frame.fields())+(album==null?"":album.fields())+(pause==null?"":pause.fields())
                        +(stage<DESKTOP_OWNER_CREATED || stage> CARD_OBSERVATION_HANDOFF?"":" desktop_epoch="+captured.desktop+" card_epoch="+captured.card
                        +" observation_epoch="+captured.observation+" observed_track_epoch="+captured.observedTrack+" intent_origin="+captured.origin);
                if(retained) LyricDiagnosticStore.write("music_diag",row);
                RoadTestLog.ssLog("music_diag",row+" sink=logcat file_io=false logcat_delivery=unknown");
            } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED);LyricDiagnosticStore.workerFailure(); }
        }});
        LyricDiagnosticStore.enqueued(false);
        } catch(RuntimeException rejected) { LyricDiagnosticStore.increment(DROPPED);LyricDiagnosticStore.rejected(false); }
    }
}
