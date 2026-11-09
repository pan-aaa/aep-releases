package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** User membership and order are stable strings. OEM entries remain present; installed apps never auto-join. */
public final class SourceDirectory {
    private static final String STORE="music_sources_v1", ORDER="ordered_keys", SELECTED="selected_key", MEMBERS="managed_apps_v2";
    private SourceDirectory() { }
    static Object field(Object value,String name) throws ReflectiveOperationException {
        Field f=value.getClass().getDeclaredField(name); f.setAccessible(true); return f.get(value);
    }
    static void set(Object value,String name,Object data) throws ReflectiveOperationException {
        Field f=value.getClass().getDeclaredField(name); f.setAccessible(true); f.set(value,data);
    }
    static Object invoke(Object value,String method,Class<?>[] types,Object... args) throws ReflectiveOperationException {
        Method m=value.getClass().getMethod(method,types); m.setAccessible(true); return m.invoke(value,args);
    }
    static SharedPreferences preferences(Context c) { return c.getSharedPreferences(STORE,Context.MODE_PRIVATE); }
    static boolean netease(Object helper) throws ReflectiveOperationException { return (Boolean)field(helper,"hasNetEaseSource"); }
    static JSONArray array(String value) { try { return new JSONArray(value); } catch(Exception bad) { return new JSONArray(); } }
    public static ArrayList<Object> restoreLegacy(String value,Class<?> beanClass) {
        ArrayList<Object> result=new ArrayList<Object>(); LinkedHashSet<Integer> seen=new LinkedHashSet<Integer>();
        try {
            Constructor<?> ctor=beanClass.getConstructor(int.class,String.class); JSONArray rows=array(value);
            for(int i=0;i<rows.length();i++) {
                JSONObject row=rows.optJSONObject(i); SourceCatalog.Entry e=row==null?null:SourceCatalog.byUi(row.optInt("mediaSource",0));
                // Process-local third-party integers are never restored from legacy JSON.
                if(e!=null && !e.external() && seen.add(e.uiId)) result.add(ctor.newInstance(e.uiId,e.label));
            }
            if(!result.isEmpty()) for(int id:new int[]{5,10,6,1,2}) if(seen.add(id)) {
                SourceCatalog.Entry e=SourceCatalog.byUi(id); result.add(ctor.newInstance(id,e.label));
            }
            return result;
        } catch(ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
    static boolean available(Context c,SourceCatalog.Entry e,boolean netease) {
        return e!=null && (e.external()?SourceAvailability.inspect(c,e).installed:e.uiId!=8 || netease);
    }
    static LinkedHashSet<String> members(Context c) {
        LinkedHashSet<String> result=new LinkedHashSet<String>();
        JSONArray rows=array(preferences(c).getString(MEMBERS,"[]")); JSONArray retained=new JSONArray();
        for(int i=0;i<rows.length();i++) {
            JSONObject row=rows.optJSONObject(i); if(row==null) continue;
            String pkg=row.optString("package",""); SourceDiscovery.Found found=SourceDiscovery.restore(c,pkg);
            if(found==null) continue;
            SourceCatalog.Entry e=SourceCatalog.byPackage(pkg);
            if(e==null) e=SourceCatalog.register(pkg,found.label,row.optString("service",""),row.optString("signer",""));
            if(e.external() && result.add(e.key)) retained.put(row);
        }
        if(retained.length()!=rows.length()) preferences(c).edit().putString(MEMBERS,retained.toString()).apply();
        return result;
    }
    static boolean joined(Context c,SourceCatalog.Entry entry) { return !entry.external() || members(c).contains(entry.key); }
    static void membership(Object helper,SourceCatalog.Entry entry,boolean join) {
        SelectionGuard.main(); if(!entry.external()) return;
        try {
            Context c=(Context)field(helper,"mContext"); JSONArray rows=array(preferences(c).getString(MEMBERS,"[]")), next=new JSONArray();
            boolean present=false;
            for(int i=0;i<rows.length();i++) { JSONObject row=rows.optJSONObject(i); if(row==null) continue;
                if(entry.packageName.equals(row.optString("package"))) { if(join && !present) {next.put(row);present=true;} }
                else next.put(row);
            }
            if(join && !present && SourceAvailability.inspect(c,entry).installed) {
                JSONObject row=new JSONObject(); row.put("package",entry.packageName); row.put("service",entry.browserClass); row.put("signer",entry.signerSha256); next.put(row);
            }
            preferences(c).edit().putString(MEMBERS,next.toString()).apply(); merge(helper); refreshView(helper);
        } catch(ReflectiveOperationException|org.json.JSONException error) { throw new IllegalStateException(error); }
    }
    public static void merge(Object helper) {
        SelectionGuard.main();
        try {
            Context c=(Context)field(helper,"mContext"); if(c==null) return;
            boolean netease=netease(helper); LinkedHashSet<String> joined=members(c), keys=new LinkedHashSet<String>();
            int neteaseBefore=OfflineMusicDiagnostics.neteaseSource8(helper);
            JSONArray saved=array(preferences(c).getString(ORDER,"[]"));
            for(int i=0;i<saved.length();i++) add(keys,c,SourceCatalog.byKey(saved.optString(i)),netease,joined);
            List<?> legacy=(List<?>)field(helper,"iconList");
            if(legacy!=null) for(Object bean:legacy) if(bean!=null) add(keys,c,SourceCatalog.byUi((Integer)invoke(bean,"getMediaSource",new Class<?>[0])),netease,joined);
            for(int id:new int[]{5,8,10,6,1,2}) add(keys,c,SourceCatalog.byUi(id),netease,joined);
            for(String key:joined) add(keys,c,SourceCatalog.byKey(key),netease,joined);
            String selected=preferences(c).getString(SELECTED,"");
            if(keys.remove(selected)) { LinkedHashSet<String> ordered=new LinkedHashSet<String>();ordered.add(selected);ordered.addAll(keys);keys=ordered; }
            Constructor<?> ctor=Class.forName("com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconBean").getConstructor(int.class,String.class);
            ArrayList<Object> beans=new ArrayList<Object>();
            for(String key:keys) {SourceCatalog.Entry e=SourceCatalog.byKey(key);beans.add(ctor.newInstance(e.uiId,e.label));}
            set(helper,"iconList",beans); save(c,keys);
            SourceRuntime.directoryChanged(SourceCatalog.byKey(keys.iterator().next()),keys);
            OfflineMusicDiagnostics.neteaseDirectory(netease,neteaseBefore,keys.contains("oem:netease"));
        } catch(ReflectiveOperationException error) {throw new IllegalStateException("Source directory ABI mismatch",error);}
    }
    private static void add(LinkedHashSet<String> keys,Context c,SourceCatalog.Entry e,boolean netease,LinkedHashSet<String> joined) {
        if(available(c,e,netease) && (!e.external() || joined.contains(e.key))) keys.add(e.key);
    }
    private static void save(Context c,Iterable<String> keys) {JSONArray rows=new JSONArray();for(String key:keys)rows.put(key);preferences(c).edit().putString(ORDER,rows.toString()).apply();}
    static void persist(Object helper,int selectedId) {
        try {
            Context c=(Context)field(helper,"mContext"); LinkedHashSet<String> keys=new LinkedHashSet<String>();
            for(Object bean:(List<?>)field(helper,"iconList")) {SourceCatalog.Entry e=SourceCatalog.byUi((Integer)invoke(bean,"getMediaSource",new Class<?>[0]));if(e!=null)keys.add(e.key);}
            save(c,keys);SourceCatalog.Entry selected=SourceCatalog.byUi(selectedId);
            if(selected!=null)preferences(c).edit().putString(SELECTED,selected.key).apply();
        }catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
    }
    public static boolean bindIcon(ImageView image,int uiId) {
        SourceCatalog.Entry e=SourceCatalog.byUi(uiId);if(e==null||!e.external())return false;
        try{Drawable icon=image.getContext().getPackageManager().getApplicationIcon(e.packageName);image.setImageDrawable(icon);}
        catch(Exception absent){image.setImageResource(android.R.drawable.sym_def_app_icon);}
        image.setContentDescription(e.label);return true;
    }
    public static String externalName(int id){SourceCatalog.Entry e=SourceCatalog.byUi(id);return e!=null&&e.external()?e.label:null;}
    public static int restoredId(Object helper,int fallback) {
        try{
            Context c=(Context)field(helper,"mContext");SourceCatalog.Entry saved=SourceCatalog.byKey(preferences(c).getString(SELECTED,""));
            if(saved!=null&&joined(c,saved)&&available(c,saved,netease(helper)))return saved.uiId;
            SourceCatalog.Entry e=SourceCatalog.byUi(fallback);
            if(e!=null&&!e.external()&&available(c,e,netease(helper)))return fallback;
            List<?> beans=(List<?>)field(helper,"iconList");return beans.isEmpty()?5:(Integer)invoke(beans.get(0),"getMediaSource",new Class<?>[0]);
        }catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
    }
    static void refreshView(Object helper) {
        try{
            if(field(helper,"soundIconViewAdapter")==null)return;
            boolean expanded=(Boolean)field(helper,"isIconExp");
            int selected=SelectionGuard.current().uiId;
            SourceCatalog.Entry e=SourceCatalog.byUi(selected);
            if(e!=null)invoke(helper,"showCurIcon",new Class<?>[]{int.class},selected);
            Method show=helper.getClass().getDeclaredMethod("showIconView",boolean.class,boolean.class,boolean.class);show.setAccessible(true);
            show.invoke(helper,true,expanded,false);
        }catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
    }
    /** OEM compatibility JSON never persists process-local external handles. */
    public static String legacyJson(Object value) {
        JSONArray rows=new JSONArray();
        try{
            for(Object bean:(List<?>)value){int id=(Integer)invoke(bean,"getMediaSource",new Class<?>[0]);
                SourceCatalog.Entry e=SourceCatalog.byUi(id);if(e==null||e.external())continue;
                JSONObject row=new JSONObject();row.put("mediaSource",id);row.put("sourceName",e.label);rows.put(row);}
            return rows.toString();
        }catch(ReflectiveOperationException|org.json.JSONException error){throw new IllegalStateException(error);}
    }
}
