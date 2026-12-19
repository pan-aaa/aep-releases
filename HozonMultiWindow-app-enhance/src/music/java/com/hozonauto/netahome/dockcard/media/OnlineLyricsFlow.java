package com.hozonauto.netahome.dockcard.media;

import android.os.SystemClock;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import static com.hozonauto.netahome.dockcard.media.HistoricalLyricsClient.*;
import static com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.*;

final class OnlineLyricsFlow {
    private static final int NET=1, LRC=2, SODA=3, QQ=4, KG=5, KUWO=6, MOBILE=9;
    private static final int THRESHOLD=100;
    private static final long ONLINE_MS=8000L;
    private static final String[] TAGS={"live","伴奏","翻唱","升调","降调","remix","dj","sped","slowed","ktv"};
    private static final Pattern MARK=Pattern.compile("\\[([0-9]{1,3}):([0-9]{1,2})(?:[.:]([0-9]{1,3}))?]");
    private static final Pattern WORD=Pattern.compile("</?[0-9]{1,3}:[0-9]{1,2}(?:[.:][0-9]{1,3})?>");
    private static final Pattern HEADER=Pattern.compile("(?im)^[ \\t]*\\[(ti|ar)\\s*:[ \\t]*([^\\r\\n\\]]*)]");
    private static final Pattern EMPTY=Pattern.compile("(?i)\\[(ti|ar|al|length)\\s*:\\s*]");
    private static final Pattern SKIP=Pattern.compile("暂无歌词|暂时没有歌词|暂无歌词请欣赏|纯音乐|纯音乐请您?欣赏|此歌曲为没有填词的纯音乐请您欣赏|instrumental|nolyrics?");
    private final LyricProtocol.Track track;
    private final Cancel cancel;
    private final String title,artist,direct;
    final int preferred;
    IOException failure;
    private long until;

    OnlineLyricsFlow(LyricProtocol.Track song,String player,Cancel request,OfflineMusicDiagnostics.Trace trace) {
        track=song; cancel=request;
        title=queryText(song.title); artist=queryText(song.artist);
        int platform=lyricPlatform(trace);
        String id=song.id;
        boolean net=song.source==8 || "com.netease.cloudmusic".equals(player) || "com.netease.cloudmusic.car".equals(player);
        boolean trustedSoda=sodaPlayer(player);
        boolean kuwo="cn.kuwo.player".equals(player) || "cn.kuwo.kwmusiccar".equals(player);
        if (NetaSessionLyrics.PACKAGE.equals(player) && id.indexOf(':')>0) {
            String source=id.substring(0,id.indexOf(':'));
            id=id.substring(id.indexOf(':')+1);
            net="netease".equals(source); kuwo="kuwo".equals(source); trustedSoda="soda".equals(source);
            platform=trustedSoda?SODA:kuwo?KUWO:"qq".equals(source)?QQ:"kugou".equals(source)?KG:NET;
        }
        preferred=trustedSoda?SODA:kuwo?KUWO:net?NET:platform;
        if(trustedSoda) direct=song.source==-1001?shareTrack(id):id.matches("[0-9]{6,24}")?id:null;
        else {
            if(id.startsWith("MUSIC_")) id=id.substring(6);
            direct=(net || kuwo) && id.matches("[1-9][0-9]{0,17}")?id:null;
        }
    }

    static boolean sodaPlayer(String player) {
        return "com.luna.music".equals(player) || "com.luna.music.car".equals(player);
    }

    private int[] priority() {
        switch(preferred) {
            case SODA: return new int[]{SODA,NET,QQ,KG,MOBILE,KUWO,LRC};
            case QQ: return new int[]{QQ,KG,MOBILE,NET,KUWO,LRC};
            case KG: return new int[]{KG,MOBILE,QQ,NET,KUWO,LRC};
            case KUWO: return new int[]{KUWO,KG,MOBILE,QQ,NET,LRC};
            default: return new int[]{NET,QQ,KG,MOBILE,KUWO,LRC};
        }
    }

    Document resolve() throws IOException {
        long start=SystemClock.elapsedRealtime();
        until=start+ONLINE_MS;
        int attempted=0, outcome=NO_LYRICS;
        try {
            for(int source:priority()) {
                cancel.check(Long.MAX_VALUE);
                long began=SystemClock.elapsedRealtime();
                if(began>=until) break;
                cancel.provider=source;
                cancel.event(0,OBSERVED,until-began,++attempted,4000,1);
                try {
                    String text=null;
                    if(source==preferred && (source==SODA || source==NET || source==KUWO)) {
                        cancel.event(11,direct==null?UNAVAILABLE:OBSERVED,direct==null?0:1,0,0,0);
                        if(direct!=null) {
                            try {
                                text=validate(detail(source,direct,""));
                                cancel.event(11,OK,1,0,0,0);
                            } catch(IOException error) {
                                cancel.event(11,failureReason(error),1,0,0,0);
                                cancel.check(until);
                                if(isServiceFailure(error)) throw error;
                                failure=preferredFailure(failure,error);
                            }
                        }
                    }
                    if(text==null) text=validate(search(source));
                    cancel.check(until);
                    Document answer=new Document(text,0);
                    answer.provider=source;
                    outcome=OK;
                    cancel.event(1,OK,SystemClock.elapsedRealtime()-began,1,0,0);
                    return answer;
                } catch(IOException | RuntimeException problem) {
                    IOException error=problem instanceof IOException?(IOException)problem:format();
                    FetchFailure detail=error instanceof FetchFailure?(FetchFailure)error:null;
                    if(detail!=null) protect(source==MOBILE?KG:source,detail);
                    cancel.event(1,failureReason(error),SystemClock.elapsedRealtime()-began,
                            detail==null?0:detail.httpStatus,detail==null?0:detail.businessCode,detail==null?0:detail.retryAfterMs);
                    cancel.check(Long.MAX_VALUE);
                    failure=preferredFailure(failure,error);
                }
            }
            outcome=SystemClock.elapsedRealtime()>=until?TIMEOUT:failure==null?NO_LYRICS:failureReason(failure);
            return null;
        } catch(IOException stopped) {
            outcome=failureReason(stopped);
            throw stopped;
        } finally {
            cancel.event(16,outcome,attempted,SystemClock.elapsedRealtime()-start,ONLINE_MS,0);
        }
    }

    private static String normalized(String value) {
        if(value==null) return "";
        return value.toLowerCase(Locale.ROOT).replaceAll("[\\s\\p{Z}\\p{P}\\p{Cf}]+","");
    }
    private static int tags(String value) {
        if(value==null) return 0;
        String lower=value.toLowerCase(Locale.ROOT);
        int flags=lower.contains("现场")?1:0;
        for(int index=0;index<TAGS.length;index++) if(lower.contains(TAGS[index])) flags|=1<<index;
        return flags;
    }
    private static boolean overlap(String left,String right) { return left.contains(right) || right.contains(left); }
    static boolean headers(String title,String artist,String text) {
        Matcher header=HEADER.matcher(text.replace("\uFEFF",""));
        while(header.find()) {
            String value=header.group(2).trim();
            if(value.isEmpty()) continue;
            String actual=normalized(value);
            if("ti".equalsIgnoreCase(header.group(1))) {
                if(actual.isEmpty() || !overlap(normalized(title),actual) || tags(value)!=0 && tags(value)!=tags(title)) return false;
            } else if(!overlap(normalized(artist),actual)) return false;
        }
        return true;
    }
    static String clean(String raw) {
        if(raw==null || raw.length()>LyricDocument.MAX_CHARS) return "";
        StringBuilder out=new StringBuilder();
        for(String part:raw.replace("\uFEFF","").split("\\r\\n?|\\n",LyricDocument.MAX_LINES+1)) {
            String line=part.trim();
            if(line.isEmpty() || EMPTY.matcher(line).matches()) continue;
            Matcher stamp=MARK.matcher(line);
            if(stamp.lookingAt()) {
                String content=WORD.matcher(stamp.replaceAll("")).replaceAll("").trim();
                String key=normalized(content);
                if(key.isEmpty() || SKIP.matcher(key).matches()) continue;
                stamp.reset();
                while(stamp.find()) {
                    int seconds=Integer.parseInt(stamp.group(2));
                    int minutes=Integer.parseInt(stamp.group(1))+seconds/60;
                    out.append('[').append(minutes).append(':');
                    if(seconds%60<10) out.append('0');
                    out.append(seconds%60);
                    if(stamp.group(3)!=null) out.append('.').append(stamp.group(3));
                    out.append(']');
                }
                out.append(content);
            } else {
                if(SKIP.matcher(normalized(line)).matches()) continue;
                out.append(line);
            }
            out.append('\n');
            if(out.length()>LyricDocument.MAX_CHARS) return "";
        }
        return out.toString().trim();
    }
    static boolean accepts(LyricProtocol.Track track,String text) {
        if(text==null || !headers(track.title,track.artist,text)) return false;
        LyricDocument document=LyricDocument.parseHistorical(clean(text));
        return document!=null && document.timed();
    }
    private String validate(String raw) throws IOException {
        String text=clean(raw);
        LyricDocument parsed=LyricDocument.parseHistorical(text);
        int reason=parsed==null?NO_LYRICS:parsed.plain()?LYRIC_PLAIN:!headers(title,artist,text)?IDENTITY:OK;
        cancel.event(20,reason,parsed==null?0:parsed.lines().size(),parsed!=null && parsed.timed()?1:0,0,0);
        if(reason!=OK) throw new MatchFailure("no_lyrics",reason);
        return text;
    }

    private static FetchFailure format() { return new FetchFailure(FetchFailure.FORMAT,200,0,0); }
    private static String field(JSONObject row,String key) {
        if(row==null || row.isNull(key)) return "";
        String value=row.optString(key,"");
        return value.length()<=512?value.trim():"";
    }
    private static String idField(JSONObject row,String key) {
        if(row==null) return "";
        Object value=row.opt(key);
        if(value instanceof String) return ((String)value).length()<=128?(String)value:"";
        if(value instanceof Number) {
            double number=((Number)value).doubleValue();
            if(!Double.isNaN(number) && !Double.isInfinite(number) && number>0
                    && number<=Long.MAX_VALUE && number==Math.rint(number)) return Long.toString(((Number)value).longValue());
        }
        return "";
    }
    private static String singers(JSONObject row,String key,boolean all) {
        JSONArray names=row.optJSONArray(key);
        if(names==null) return "";
        StringBuilder out=new StringBuilder();
        for(int index=0;index<Math.min(names.length(),all?16:1);index++) {
            String name=field(names.optJSONObject(index),"name");
            if(name.isEmpty()) continue;
            if(out.length()>0) out.append('/');
            out.append(name);
        }
        return out.toString();
    }
    private static JSONObject child(JSONObject row,String key) {
        JSONObject next=row.optJSONObject(key);
        return next==null?new JSONObject():next;
    }
    private static long millis(long raw) { return raw>0 && raw<10000?raw*1000:raw; }
    private static int points(String expected,String actual,int equal,int partial,int mismatch) {
        if(expected.isEmpty() || actual.isEmpty()) return 0;
        return expected.equals(actual)?equal:overlap(expected,actual)?partial:mismatch;
    }
    static boolean versionsMatch(String expected,String candidate) { return tags(expected)==tags(candidate); }
    static int candidateScore(String expectedTitle,String expectedArtist,long expectedDuration,
                              String candidateTitle,String candidateArtist,long candidateDuration) {
        int score=points(normalized(expectedTitle),normalized(candidateTitle),100,55,-80)
                +points(normalized(expectedArtist),normalized(candidateArtist),70,45,-45);
        if(expectedDuration>0 && candidateDuration>0) {
            long delta=Math.abs(expectedDuration-candidateDuration);if(delta<0) delta=Long.MAX_VALUE;
            score+=delta<=2000?35:delta<=5000?25:delta<=15000?5:-20;
        }
        return score;
    }
    private JSONObject select(JSONArray rows,int kind) throws IOException {
        cancel.scoreEvents=0;
        int count=rows==null?0:rows.length(), versions=0, invalid=0, below=0, best=-200, top=-200;
        int examined=Math.min(count,128);
        String wanted=normalized(title), singer=normalized(artist);
        JSONObject winner=null;
        for(int index=0;index<examined;index++) {
            cancel.check(until);
            JSONObject row=rows.optJSONObject(index);
            if(row==null) { invalid++; continue; }
            String name, performer;
            long duration=row.optLong("duration",0);
            switch(kind) {
                case NET: name=field(row,"name"); performer=singers(row,"artists",false); break;
                case QQ: name=field(row,"songname"); performer=singers(row,"singer",false);
                    duration=row.optLong("interval",0)*1000L; break;
                case SODA: name=field(row,"name"); performer=singers(row,"artists",true); break;
                case KG: name=field(row,"song"); performer=field(row,"singer"); break;
                case MOBILE: name=field(row,"songname"); performer=field(row,"singername");
                    duration=duration>0?millis(duration):row.optLong("timelength",0); break;
                case KUWO: name=field(row,"SONGNAME"); performer=field(row,"ARTIST"); duration=0; break;
                default:
                    name=field(row,"trackName"); if(name.isEmpty()) name=field(row,"name");
                    performer=field(row,"artistName"); if(performer.isEmpty()) performer=field(row,"artist");
                    duration=millis(duration);
                    if(row.optBoolean("instrumental") || LyricDocument.parse(clean(row.optString("syncedLyrics","")))==null) {
                        invalid++; continue;
                    }
            }
            if(!versionsMatch(title,name)) { versions++; continue; }
            String candidate=normalized(name);
            if(candidate.isEmpty() || wanted.isEmpty()) { invalid++; continue; }
            int score=candidateScore(title,artist,track.durationMs,name,performer,duration);
            if(cancel.scoreEvents<3) {
                cancel.contract(58,score>=THRESHOLD?OfflineMusicDiagnostics.OK:OfflineMusicDiagnostics.REFUSED,
                        index,score,THRESHOLD,1);cancel.scoreEvents++;
            }
            top=Math.max(top,score);
            if(score<THRESHOLD) { below++; continue; }
            if(score>best) { best=score; winner=row; }
        }
        cancel.event(2,count==0?SEARCH_EMPTY:winner==null?CANDIDATE_MISMATCH:OK,count,examined,invalid,kind);
        if(versions>0) cancel.event(15,REFUSED,versions,kind,0,0);
        cancel.event(14,winner==null?REFUSED:OK,top,THRESHOLD,below,kind);
        if(winner==null) throw new MatchFailure("candidate_mismatch",count==0?SEARCH_EMPTY:CANDIDATE_MISMATCH);
        return winner;
    }
    private String call(String host,String path,String form,int size) throws IOException {
        int source=cancel.provider==MOBILE?KG:cancel.provider;
        String referer=source==NET?"https://music.163.com/":source==SODA?"https://www.qishui.com/":
                source==QQ?"https://y.qq.com/":source==KUWO?"https://www.kuwo.cn/":null;
        String agent=source==LRC?LRCLIB_USER_AGENT:source==KG?"Mozilla/5.0":WEB_UA;
        String reply=requestProvider("https://"+host,host,referer,agent,path,
                form==null?null:form.getBytes(StandardCharsets.UTF_8),size,cancel,until,source);
        if(reply.trim().isEmpty()) throw new FetchFailure(FetchFailure.NO_LYRICS,200,0,0);
        return reply;
    }
    private JSONObject api(String host,String path,String form,int size) throws IOException {
        JSONObject result=json(call(host,path,form,size));
        int source=cancel.provider;
        String key=source==KG || source==MOBILE?"status":source==SODA?"status_code":"code";
        int expected=source==NET || source==KG?200:source==MOBILE && host.equals("lyrics.kugou.com")?200:source==MOBILE?1:0;
        int code=result.optInt(key,expected);
        if(code!=expected && !(source==KUWO && code==200))
            throw new FetchFailure(code==429 || code==503?FetchFailure.SERVICE:FetchFailure.BUSINESS,200,code,0);
        return result;
    }
    private String search(int source) throws IOException {
        String query=encode(title+" "+artist);
        JSONObject root,row;
        String id,access="";
        switch(source) {
            case NET:
                root=api("music.163.com","/api/search/get/web","s="+query+"&type=1&offset=0&limit=10",SEARCH_BYTES);
                row=select(child(root,"result").optJSONArray("songs"),NET);
                id=field(row,"id"); break;
            case QQ:
                root=api("c.y.qq.com","/soso/fcgi-bin/client_search_cp?format=json&n=6&w="+query,null,SEARCH_BYTES);
                row=select(child(child(root,"data"),"song").optJSONArray("list"),QQ);
                id=field(row,"songmid"); if(id.isEmpty()) id=field(row,"mid"); break;
            case SODA:
                root=api("api.qishui.com","/luna/pc/search/track?q="+query+"&cursor=0&search_method=input&aid=386088&device_platform=web&channel=pc_web",null,SEARCH_BYTES);
                JSONArray groups=root.optJSONArray("result_groups"), tracks=new JSONArray();
                if(groups!=null) for(int group=0;group<Math.min(16,groups.length());group++) {
                    JSONObject section=groups.optJSONObject(group);
                    JSONArray entries=section==null?null:section.optJSONArray("data");
                    if(entries==null) continue;
                    for(int index=0;index<entries.length() && tracks.length()<128;index++) {
                        JSONObject entry=entries.optJSONObject(index);
                        if(entry!=null) tracks.put(child(child(entry,"entity"),"track"));
                    }
                }
                row=select(tracks,SODA);id=idField(row,"id");if(id.isEmpty()) id=idField(row,"track_id");break;
            case KG: case MOBILE:
                String suffix="";
                if(source==MOBILE) {
                    root=api("mobilecdn.kugou.com","/api/v3/search/song?keyword="+query+"&page=1&pagesize=6&showtype=1",null,SEARCH_BYTES);
                    String hash=field(select(child(root,"data").optJSONArray("info"),MOBILE),"hash");
                    if(!hash.matches("[a-zA-Z0-9_-]{1,128}")) throw format();
                    suffix="&hash="+encode(hash);
                }
                String keyword=artist.isEmpty()?title:artist+" - "+title;
                root=api("lyrics.kugou.com","/search?ver=1&man=yes&client=pc&keyword="+encode(keyword)+"&duration="+Math.max(0,track.durationMs)+suffix,null,SEARCH_BYTES);
                row=select(root.optJSONArray("candidates"),KG);
                id=field(row,"id"); access=field(row,"accesskey"); break;
            case KUWO:
                root=api("search.kuwo.cn","/r.s?all="+query+"&ft=music&itemset=web_2013&client=kt&pn=0&rn=6&rformat=json",null,SEARCH_BYTES);
                id=field(select(root.optJSONArray("abslist"),KUWO),"MUSICRID").replaceFirst("^MUSIC_",""); break;
            default:
                try { return lrclib("track_name="+encode(title)+"&artist_name="+encode(artist)); }
                catch(MatchFailure unavailable) { return lrclib("q="+query); }
        }
        if(source==preferred && id.equals(direct)) {
            cancel.event(18,REFUSED,source,11,0,0);
            throw new MatchFailure("no_lyrics",NO_LYRICS);
        }
        return detail(source,id,access);
    }
    private String lrclib(String query) throws IOException {
        waitForLrclibSlot(cancel,until);
        String payload;
        try { payload=call("lrclib.net","/api/search?"+query,null,LRCLIB_BYTES); }
        finally { releaseLrclibSlot(); }
        try { return select(new JSONArray(payload),LRC).optString("syncedLyrics",""); }
        catch(JSONException malformed) { throw new MatchFailure("malformed_json",LYRIC_FORMAT); }
    }
    private static String decoded(JSONObject root,String key) {
        try { return base64(root,key); } catch(IOException invalid) { return ""; }
    }
    private static String layers(String original,String translation,String romaji) {
        String text=clean(original), extra=clean(translation), phonetic=clean(romaji);
        if(LyricDocument.parse(text)==null) return LyricDocument.parse(extra)!=null?extra:text;
        for(String layer:new String[]{phonetic,extra}) {
            if(layer.isEmpty() || layer.equals(text) || LyricDocument.parse(layer)==null) continue;
            StringBuilder merged=new StringBuilder(text);
            for(String line:layer.split("\n")) if(MARK.matcher(line).lookingAt()) merged.append('\n').append(line);
            if(merged.length()<=LyricDocument.MAX_CHARS && LyricDocument.parse(merged.toString())!=null) text=merged.toString();
        }
        return text;
    }
    private String detail(int source,String id,String access) throws IOException {
        if(!id.matches(source==QQ?"[A-Za-z0-9_-]{1,128}":source==SODA?"[0-9]{6,24}":"[0-9]{1,24}")) throw format();
        JSONObject root;
        switch(source) {
            case NET:
                root=api("music.163.com","/api/song/lyric?id="+id+"&lv=-1&kv=-1&tv=-1&rv=-1&yv=-1",null,LYRIC_BYTES);
                return layers(child(root,"lrc").optString("lyric",""),child(root,"tlyric").optString("lyric",""),child(root,"rlyric").optString("lyric",""));
            case QQ:
                root=api("c.y.qq.com","/lyric/fcgi-bin/fcg_query_lyric_new.fcg?songmid="+encode(id)
                        +"&g_tk=5381&format=json&loginUin=0&hostUin=0&inCharset=utf8&outCharset=utf-8&notice=0&platform=yqq.json&needNewCode=0",null,LYRIC_BYTES);
                return layers(decoded(root,"lyric"),decoded(root,"trans"),"");
            case SODA:
                return sodaPage(call("www.qishui.com","/share/track?track_id="+id,null,LRCLIB_BYTES),track,id,cancel);
            case KUWO:
                root=api("www.kuwo.cn","/openapi/v1/www/lyric/getlyric?musicId="+id,null,LYRIC_BYTES);
                JSONArray rows=child(root,"data").optJSONArray("lrclist");
                if(rows==null || rows.length()>LyricDocument.MAX_LINES) throw format();
                StringBuilder text=new StringBuilder();
                for(int index=0;index<rows.length();index++) {
                    JSONObject entry=rows.optJSONObject(index);
                    if(entry==null) continue;
                    double time=entry.optDouble("time",-1);
                    if(time>=0 && !appendLrc(text,Math.round(time*1000),entry.optString("lineLyric",""))) throw format();
                }
                return text.toString();
            default:
                if(!access.matches("[A-Za-z0-9_-]{1,128}")) throw format();
                root=api("lyrics.kugou.com","/download?ver=1&client=pc&id="+encode(id)+"&accesskey="+encode(access)+"&fmt=lrc&charset=utf8",null,LYRIC_BYTES);
                return base64(root,"content");
        }
    }
}
