package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Binder;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;
import org.json.JSONArray;
import org.json.JSONObject;

/** Diagnostic facts only. No output of this class is used by a routing predicate. */
final class OemPackageDiagnostics {
    private static final Handler MAIN=new Handler(Looper.getMainLooper());
    private static final AtomicLong DROPPED=new AtomicLong(), SUPPRESSED=new AtomicLong(), COALESCED=new AtomicLong();
    private static final ThreadPoolExecutor WORK=new ThreadPoolExecutor(1,1,30L,TimeUnit.SECONDS,
            new ArrayBlockingQueue<Runnable>(2),new ThreadFactory(){@Override public Thread newThread(Runnable task){
                Thread t=new Thread(task,"MusicOemPackageFacts");t.setDaemon(true);return t;
            }},new ThreadPoolExecutor.AbortPolicy());
    static { WORK.allowCoreThreadTimeOut(true); }
    private static final long[] LAST=new long[22];
    private static long window; private static int windowRows;
    private static boolean warming, posted;
    private static final Event[] PENDING=new Event[2];
    private static volatile Access access;
    private static volatile Candidate candidate;
    private static volatile WeakReference<Context> application=new WeakReference<Context>(null);
    // Worker-only, at most eight package identities; never a persisted permission or mapping.
    private static final LinkedHashMap<String,String[]> SIGNERS=new LinkedHashMap<String,String[]>();
    private OemPackageDiagnostics() { }

    /** Called with the existing application Context. All reflection lookup stays off Main/Binder. */
    static void warm(Context app) {
        try {
            application=new WeakReference<Context>(app);
            synchronized(OemPackageDiagnostics.class) { if(warming || access!=null)return; warming=true; }
            WORK.execute(new Runnable(){@Override public void run(){
                try { access=new Access(); } catch(Throwable ignored) { DROPPED.incrementAndGet(); }
            }});
        } catch(Throwable ignored) { DROPPED.incrementAndGet(); }
    }
    private static final class Access {
        Class<?> metadata, helper, icon; Field pkg, play, newPlay, icons; Method id;
        int packageLookup=2; volatile boolean packageReadFailed;
        Access() {
            try {
                metadata=Class.forName("of.mediaserver.hz.HzMediaInfo",false,OemPackageDiagnostics.class.getClassLoader());
                pkg=metadata.getDeclaredField("packageName");
                if(pkg.getType()!=String.class){pkg=null;packageLookup=4;}
                else {pkg.setAccessible(true);packageLookup=9;}
            } catch(SecurityException denied){pkg=null;packageLookup=3;}
            catch(Throwable absent){pkg=null;packageLookup=2;}
            try {play=metadata.getDeclaredField("playState");if(play.getType()!=boolean.class)play=null;else play.setAccessible(true);} catch(Throwable unknown){play=null;}
            try {newPlay=metadata.getDeclaredField("newPlayState");if(newPlay.getType()!=int.class)newPlay=null;else newPlay.setAccessible(true);} catch(Throwable unknown){newPlay=null;}
            try {
                helper=Class.forName("com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper",false,OemPackageDiagnostics.class.getClassLoader());
                icons=helper.getDeclaredField("iconList");icons.setAccessible(true);
                icon=Class.forName("com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconBean",false,OemPackageDiagnostics.class.getClassLoader());
                id=icon.getMethod("getMediaSource");if(id.getReturnType()!=int.class)id=null;
            } catch(Throwable unknown){icons=null;id=null;}
        }
    }
    private static boolean packageString(String value) {
        if(value==null || value.length()==0 || value.length()>255)return false;
        boolean dot=false;for(int i=0;i<value.length();i++){
            char c=value.charAt(i);if(c=='.'){dot=true;continue;}
            if(!(c>='a'&&c<='z'||c>='A'&&c<='Z'||c>='0'&&c<='9'||c=='_'))return false;
        }
        return dot;
    }
    private static synchronized boolean budget(int kind,int source) {
        if(source<1 || source>10)return false;
        long now=SystemClock.elapsedRealtime();int key=kind*11+source;
        if(LAST[key]!=0 && now-LAST[key]<5000L){SUPPRESSED.incrementAndGet();return false;}
        if(window==0 || now-window>=10000L){window=now;windowRows=0;}
        if(windowRows>=4){SUPPRESSED.incrementAndGet();return false;}
        LAST[key]=now;windowRows++;return true;
    }
    static void source(int source,long sequence) { capture(0,source,null,sequence); }
    static void metadata(int source,Object value,long sequence) { capture(1,source,value,sequence); }
    private static void capture(int kind,int source,Object value,long sequence) {
        try {
            if(!budget(kind,source))return;
            long at=SystemClock.elapsedRealtime(),started=SystemClock.elapsedRealtimeNanos();
            String pkg="unknown";int state=kind==0?0:1,playing=-1,newState=-1;
            Access a=access;
            if(kind==1 && a!=null) {
                state=a.packageLookup;
                if(a.metadata==null || value==null || value.getClass()!=a.metadata)state=7;
                else {
                    if(a.packageReadFailed)state=8;
                    else if(a.pkg!=null)try{
                        Object raw=a.pkg.get(value);
                        if(raw==null || "".equals(raw))state=5;
                        else if(raw instanceof String && packageString((String)raw)){pkg=(String)raw;state=9;}
                        else state=6;
                    }catch(Throwable unreadable){a.packageReadFailed=true;state=8;}
                    try{if(a.play!=null)playing=a.play.getBoolean(value)?1:0;}catch(Throwable unknown){playing=-1;}
                    try{if(a.newPlay!=null)newState=a.newPlay.getInt(value);}catch(Throwable unknown){newState=-1;}
                }
            }
            Event event=new Event(kind,source,sequence,at,pkg,state,playing,newState,
                    Binder.getCallingUid(),Looper.myLooper()==Looper.getMainLooper()?1:0,
                    (SystemClock.elapsedRealtimeNanos()-started)/1000L,SelectionGuard.current());
            synchronized(OemPackageDiagnostics.class){
                if(PENDING[kind]!=null)COALESCED.incrementAndGet();PENDING[kind]=event;
                if(!posted){posted=true;if(!MAIN.post(DRAIN)){posted=false;PENDING[0]=null;PENDING[1]=null;DROPPED.incrementAndGet();}}
            }
        }catch(Throwable ignored){DROPPED.incrementAndGet();}
    }
    /** Copies an already observed sample; never re-reads MediaController or asks for a session. */
    static void candidate(int origin,int reason,int sessions,int playing,int tokens,String pkg,int uid,long updated,long installed,
                          long wallMs,long monoMs,SelectionGuard.Stamp stamp) {
        try {candidate=new Candidate(origin,reason,sessions,playing,tokens,packageString(pkg)?pkg:"unknown",uid,updated,installed,
                wallMs,monoMs,stamp);}catch(Throwable ignored){DROPPED.incrementAndGet();}
    }
    private static final class Candidate {
        final int origin,reason,sessions,playing,tokens,uid;final String pkg;final long updated,installed,wall,at;final SelectionGuard.Stamp stamp;
        Candidate(int o,int r,int s,int p,int t,String name,int u,long up,long in,long wallTime,long time,SelectionGuard.Stamp selected){
            origin=o;reason=r;sessions=s;playing=p;tokens=t;pkg=name;uid=u;updated=up;installed=in;wall=wallTime;at=time;stamp=selected;
        }
    }
    private static final class Event {
        final int kind,source,pkgState,playing,newState,caller,onMain;final long seq,at,readUs;final String pkg;final SelectionGuard.Stamp stamp;
        Event(int k,int s,long q,long time,String name,int ps,int p,int n,int uid,int main,long cost,SelectionGuard.Stamp selected){
            kind=k;source=s;seq=q;at=time;pkg=name;pkgState=ps;playing=p;newState=n;caller=uid;onMain=main;readUs=cost;stamp=selected;
        }
    }
    private static final Runnable DRAIN=new Runnable(){@Override public void run(){
        Event[] values; synchronized(OemPackageDiagnostics.class){values=PENDING.clone();PENDING[0]=null;PENDING[1]=null;posted=false;}
        for(Event event:values)if(event!=null)try{snapshot(event);}catch(Throwable ignored){DROPPED.incrementAndGet();}
    }};
    private static void snapshot(final Event event) {
        if(Looper.myLooper()!=Looper.getMainLooper()){DROPPED.incrementAndGet();return;}
        long now=SystemClock.elapsedRealtime();SelectionGuard.Stamp live=SelectionGuard.current();Candidate sample=candidate;
        int rows=-1,oem=-1,app=-1,helperPresent=0;
        Access a=access;Object helper=SourceRuntime.diagnosticHelper();
        if(helper!=null)helperPresent=1;
        if(a!=null && a.icons!=null && a.id!=null && helper!=null && helper.getClass()==a.helper)try{
            Object raw=a.icons.get(helper);
            if(raw instanceof List<?>){List<?> list=(List<?>)raw;int size=list.size();
                if(size<=128){rows=size;oem=0;app=event.pkgState==9?0:-1;for(int i=0;i<size;i++){
                    Object bean=list.get(i);if(bean==null || bean.getClass()!=a.icon){oem=-1;app=-1;break;}
                    int id=((Integer)a.id.invoke(bean)).intValue();if(id==event.source)oem=1;
                    SourceCatalog.Entry entry=SourceCatalog.byUi(id);
                    if(event.pkgState==9 && entry!=null && !entry.packageName.isEmpty() && entry.packageName.equals(event.pkg))app=1;
                }}
            }
        }catch(Throwable unknown){rows=-1;oem=-1;app=-1;}
        SourceCatalog.Entry known=event.pkgState==9?SourceCatalog.byPackage(event.pkg):null;
        final String expectedSigner=known!=null&&known.external()?known.signerSha256:"";
        SourceCatalog.Entry nativeEntry=SourceCatalog.byUi(event.source);
        final String nativeKey=nativeEntry==null?"":nativeEntry.key;
        String row="v=2 pid="+android.os.Process.myPid()+" kind="+event.kind+" seq="+event.seq+" source="+event.source+" event_ms="+event.at+" main_ms="+now
                +" field_state="+event.pkgState+" pkg="+event.pkg+" meta_playing="+event.playing+" meta_new_state="+event.newState
                +" caller_uid="+event.caller+" callback_main="+event.onMain+" read_us="+event.readUs
                +" captured_selected="+event.stamp.uiId+" captured_selection="+event.stamp.selectionEpoch+" captured_connection="+event.stamp.connectionEpoch
                +" selected="+live.uiId+" selection="+live.selectionEpoch+" connection="+live.connectionEpoch+" stamp_same="+(live==event.stamp?1:0)
                +" card="+SourceRuntime.cardEpoch()+" helper="+helperPresent+" rows="+rows+" oem_member="+oem+" app_member="+app
                +" catalog="+(event.pkgState!=9?-1:known==null?0:1);
        if(sample==null)row+=" candidate=0";
        else row+=" candidate=1 candidate_wall_ms="+sample.wall+" candidate_ms="+sample.at+" delta_ms="+(sample.at<0?-1:event.at-sample.at)+" candidate_origin="+sample.origin
                +" candidate_reason="+sample.reason+" sessions="+sample.sessions+" playing="+sample.playing+" tokens="+sample.tokens
                +" candidate_pkg="+sample.pkg+" candidate_uid="+sample.uid+" candidate_updated="+sample.updated+" candidate_installed="+sample.installed
                +" candidate_selection="+(sample.stamp==null?-1:sample.stamp.selectionEpoch)+" candidate_connection="+(sample.stamp==null?-1:sample.stamp.connectionEpoch)
                +" candidate_stamp_same="+(sample.stamp==null?-1:sample.stamp==live?1:0)+" package_equal="+(event.pkgState!=9||"unknown".equals(sample.pkg)?-1:event.pkg.equals(sample.pkg)?1:0);
        final String prefix=row;final Candidate captured=sample;
        try{WORK.execute(new Runnable(){@Override public void run(){write(event,prefix,nativeKey,expectedSigner,captured);}});}
        catch(Throwable busy){DROPPED.incrementAndGet();}
    }
    private static void write(Event event,String prefix,String nativeKey,String expectedSigner,Candidate sample) {
        try {
            Context app=application.get();int savedOem=-1,savedApp=-1,oemSet=-1,oemState=-1,appState=-1,pm=-1,uid=-1,enabled=-1,signerReadable=-1,signerMatch=-1;
            long updated=-1,installed=-1;
            if(app!=null){
                int[] nativeRead=membership(app,"oem_members_v3",nativeKey,false);
                int[] appRead=membership(app,"managed_apps_v2",event.pkgState==9?event.pkg:null,true);
                oemSet=nativeRead[0];oemState=nativeRead[1];savedOem=nativeRead[2];
                appState=appRead[1];savedApp=appRead[2];
                if(event.pkgState==9)try{
                    PackageInfo info=app.getPackageManager().getPackageInfo(event.pkg,PackageManager.GET_SIGNING_CERTIFICATES);
                    pm=1;updated=info.lastUpdateTime;installed=info.firstInstallTime;ApplicationInfo ai=info.applicationInfo;
                    if(ai!=null){uid=ai.uid;enabled=ai.enabled&&(ai.flags&ApplicationInfo.FLAG_SUSPENDED)==0?1:0;}
                    String identity=uid+":"+updated+":"+installed;String[] cached=SIGNERS.get(event.pkg);String digest;
                    if(cached!=null && identity.equals(cached[0]))digest=cached[1];
                    else{
                        digest="";
                        if(info.signingInfo!=null && !info.signingInfo.hasMultipleSigners()){
                            android.content.pm.Signature[] signers=info.signingInfo.getApkContentsSigners();
                            if(signers!=null && signers.length==1){byte[] bytes=MessageDigest.getInstance("SHA-256").digest(signers[0].toByteArray());
                                StringBuilder hex=new StringBuilder(64);for(byte b:bytes)hex.append(Character.forDigit((b>>>4)&15,16)).append(Character.forDigit(b&15,16));digest=hex.toString();}
                        }
                        if(SIGNERS.size()>=8&&!SIGNERS.containsKey(event.pkg))SIGNERS.remove(SIGNERS.keySet().iterator().next());
                        SIGNERS.put(event.pkg,new String[]{identity,digest});
                    }
                    signerReadable=digest.isEmpty()?0:1;if(!expectedSigner.isEmpty()&&!digest.isEmpty())signerMatch=expectedSigner.equals(digest)?1:0;
                }catch(PackageManager.NameNotFoundException missing){pm=0;}
                catch(Throwable unknown){pm=-1;}
            }
            boolean same=sample!=null&&event.pkgState==9&&event.pkg.equals(sample.pkg);
            String row=prefix+" worker_ms="+SystemClock.elapsedRealtime()+" stored_oem_set="+oemSet+" stored_oem_state="+oemState+" stored_oem_member="+savedOem+" stored_app_state="+appState+" stored_app_member="+savedApp
                    +" pm="+pm+" pm_uid="+uid+" pm_enabled="+enabled+" pm_updated="+updated+" pm_installed="+installed
                    +" uid_equal="+(!same||pm!=1||uid<0||sample.uid<0?-1:uid==sample.uid?1:0)+" updated_equal="+(!same||pm!=1||updated<0||sample.updated<0?-1:updated==sample.updated?1:0)
                    +" installed_equal="+(!same||pm!=1||installed<0||sample.installed<0?-1:installed==sample.installed?1:0)+" signer_readable="+signerReadable+" signer_match="+signerMatch
                    +" authority=-1 suppressed="+SUPPRESSED.get()+" coalesced="+COALESCED.get()+" dropped="+DROPPED.get();
            if(row.length()>2048){DROPPED.incrementAndGet();return;}RoadTestLog.ssLog("music_oem_package",row);
        }catch(Throwable ignored){DROPPED.incrementAndGet();}
    }
    /** Worker-only syntax gate. Full JSON grammar consumption, not JSONTokener's lenient prefix parse. */
    private static boolean strictArray(String text) {
        int start=jsonSpace(text,0);
        if(start==text.length() || text.charAt(start)!='[')return false;
        int end=jsonValue(text,start,0);
        return end>=0 && jsonSpace(text,end)==text.length();
    }
    private static int jsonSpace(String text,int at) {
        while(at<text.length()) {
            char c=text.charAt(at);
            if(c!=' ' && c!='\t' && c!='\r' && c!='\n')break;
            at++;
        }
        return at;
    }
    private static boolean jsonDigit(char c) { return c>='0' && c<='9'; }
    private static int jsonString(String text,int at) {
        if(at>=text.length() || text.charAt(at)!='"')return -1;
        for(int i=at+1;i<text.length();) {
            char c=text.charAt(i++);
            if(c=='"')return i;
            if(c<0x20)return -1;
            if(c=='\\') {
                if(i==text.length())return -1;
                char escaped=text.charAt(i++);
                if(escaped=='u') {
                    if(text.length()-i<4)return -1;
                    for(int end=i+4;i<end;i++) {
                        char hex=text.charAt(i);
                        if(!(jsonDigit(hex)||hex>='a'&&hex<='f'||hex>='A'&&hex<='F'))return -1;
                    }
                } else if(escaped!='"' && escaped!='\\' && escaped!='/' && escaped!='b'
                        && escaped!='f' && escaped!='n' && escaped!='r' && escaped!='t')return -1;
            }
        }
        return -1;
    }
    private static int jsonNumber(String text,int at) {
        int i=at;
        if(text.charAt(i)=='-')i++;
        if(i==text.length())return -1;
        char first=text.charAt(i++);
        if(first!='0') {
            if(first<'1' || first>'9')return -1;
            while(i<text.length() && jsonDigit(text.charAt(i)))i++;
        }
        if(i<text.length() && text.charAt(i)=='.') {
            int begin=++i;
            while(i<text.length() && jsonDigit(text.charAt(i)))i++;
            if(i==begin)return -1;
        }
        if(i<text.length() && (text.charAt(i)=='e' || text.charAt(i)=='E')) {
            i++;
            if(i<text.length() && (text.charAt(i)=='+' || text.charAt(i)=='-'))i++;
            int begin=i;
            while(i<text.length() && jsonDigit(text.charAt(i)))i++;
            if(i==begin)return -1;
        }
        return i;
    }
    private static int jsonValue(String text,int at,int containers) {
        if(at<0 || at>=text.length())return -1;
        char first=text.charAt(at);
        if(first=='"')return jsonString(text,at);
        if(first=='-' || jsonDigit(first))return jsonNumber(text,at);
        if(first=='t' && text.startsWith("true",at))return at+4;
        if(first=='f' && text.startsWith("false",at))return at+5;
        if(first=='n' && text.startsWith("null",at))return at+4;
        if(first!='[' && first!='{')return -1;
        // Ancestor containers only: root is layer 1; scalar leaves add no layer.
        if(containers>=16)return -1;
        boolean object=first=='{';char close=object?'}':']';
        int next=jsonSpace(text,at+1);
        if(next<text.length() && text.charAt(next)==close)return next+1;
        for(int count=0;count<128;count++) {
            if(object) {
                next=jsonString(text,next);if(next<0)return -1;
                next=jsonSpace(text,next);
                if(next==text.length() || text.charAt(next)!=':')return -1;
                next=jsonSpace(text,next+1);
            }
            next=jsonValue(text,next,containers+1);if(next<0)return -1;
            next=jsonSpace(text,next);
            if(next==text.length())return -1;
            char delimiter=text.charAt(next++);
            if(delimiter==close)return next;
            if(delimiter!=',')return -1;
            next=jsonSpace(text,next);
        }
        return -1;
    }
    // [key exists (-1/0/1), state (-1 unavailable/0 absent/1 read failure/2 invalid/3 valid), membership (-1/0/1)].
    private static int[] membership(Context app,String preference,String key,boolean apps) {
        int[] result=new int[]{-1,1,-1};String text;
        try {
            SharedPreferences prefs=app.getSharedPreferences("music_sources_v1",Context.MODE_PRIVATE);
            result[0]=prefs.contains(preference)?1:0;
            if(result[0]==0){result[1]=0;return result;}
            text=prefs.getString(preference,null);
        } catch(ClassCastException malformed) { result[1]=2;return result; }
        catch(Throwable unreadable) { return result; }
        result[1]=2;
        if(text==null || text.length()>32768)return result;
        try {
            if(!strictArray(text))return result;
            JSONArray rows=new JSONArray(text);if(rows.length()>128)return result;
            boolean found=false;
            for(int i=0;i<rows.length();i++) {
                Object raw=rows.get(i);String value;
                if(apps) {
                    if(!(raw instanceof JSONObject))return result;
                    Object pkg=((JSONObject)raw).opt("package");
                    if(!(pkg instanceof String) || !packageString((String)pkg))return result;
                    value=(String)pkg;
                } else {
                    if(!(raw instanceof String) || ((String)raw).isEmpty())return result;
                    value=(String)raw;
                }
                if(key!=null && key.equals(value))found=true;
            }
            result[1]=3;
            if(key!=null && !key.isEmpty())result[2]=found?1:0;
        } catch(Throwable malformed) { result[1]=2;result[2]=-1; }
        return result;
    }
}
