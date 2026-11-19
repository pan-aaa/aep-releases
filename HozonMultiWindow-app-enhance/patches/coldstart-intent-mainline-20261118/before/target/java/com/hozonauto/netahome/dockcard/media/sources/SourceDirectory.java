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

/** Actual host list determines membership; explicit OEM choices survive later host default restoration. */
public final class SourceDirectory {
    private static final String STORE="music_sources_v1", ORDER="ordered_keys", SELECTED="selected_key", MEMBERS="managed_apps_v2";
    private static final String OEM_MEMBERS="oem_members_v3";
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
                if(e!=null && !e.external() && seen.add(e.uiId)) result.add(ctor.newInstance(e.uiId,row.optString("sourceName",e.label)));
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
            // A failed restore does not revoke the user's saved membership intent.
            if(found==null) { retained.put(row); continue; }
            SourceCatalog.Entry e=SourceCatalog.byPackage(pkg);
            if(e==null) e=SourceCatalog.register(pkg,found.label,row.optString("service",""),row.optString("signer",""));
            if(!row.optString("signer","").equals(e.signerSha256)) { retained.put(row); continue; }
            if(e.external() && result.add(e.key)) retained.put(row);
        }
        if(retained.length()!=rows.length()) preferences(c).edit().putString(MEMBERS,retained.toString()).apply();
        return result;
    }
    private static LinkedHashSet<String> actual(Object helper) throws ReflectiveOperationException {
        LinkedHashSet<String> keys=new LinkedHashSet<String>();
        if(helper==null)return keys;
        List<?> rows=(List<?>)field(helper,"iconList");
        if(rows!=null) for(Object bean:rows) if(bean!=null) {
            SourceCatalog.Entry entry=SourceCatalog.byUi((Integer)invoke(bean,"getMediaSource",new Class<?>[0]));
            if(entry!=null)keys.add(entry.key);
        }
        return keys;
    }
    public static boolean joined(Object helper,SourceCatalog.Entry entry) {
        try { return actual(helper).contains(entry.key); }
        catch(ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
    static void membership(Object helper,SourceCatalog.Entry entry,boolean join) {
        SelectionGuard.main(); if(!SourceRuntime.directoryCurrent(helper,SourceRuntime.captureHelperLease(helper))) return;
        try {
            Context c=(Context)field(helper,"mContext");
            LinkedHashSet<String> current=actual(helper);
            if(!join && entry.key.equals(SelectionGuard.current().key)) StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.DIRECTORY);
            if(!entry.external()) {
                LinkedHashSet<String> nativeKeys=new LinkedHashSet<String>();
                for(String key:current) { SourceCatalog.Entry value=SourceCatalog.byKey(key);if(value!=null&&!value.external())nativeKeys.add(key); }
                if(join)nativeKeys.add(entry.key);else nativeKeys.remove(entry.key);
                JSONArray nativeRows=new JSONArray();for(String key:nativeKeys)nativeRows.put(key);
                preferences(c).edit().putString(OEM_MEMBERS,nativeRows.toString()).apply();
                merge(helper);refreshView(helper);return;
            }
            JSONArray rows=array(preferences(c).getString(MEMBERS,"[]")), next=new JSONArray();
            boolean present=false;
            for(int i=0;i<rows.length();i++) { JSONObject row=rows.optJSONObject(i); if(row==null) continue;
                if(entry.packageName.equals(row.optString("package"))) { if(join && !present && entry.signerSha256.equals(row.optString("signer",""))) {next.put(row);present=true;} }
                else next.put(row);
            }
            if(join && !present) {
                if(!SourceAvailability.inspect(c,entry).installed) return;
                JSONObject row=new JSONObject(); row.put("package",entry.packageName); row.put("service",entry.browserClass); row.put("signer",entry.signerSha256); next.put(row);
            }
            preferences(c).edit().putString(MEMBERS,next.toString()).apply(); merge(helper); refreshView(helper);
        } catch(ReflectiveOperationException|org.json.JSONException error) { throw new IllegalStateException(error); }
    }
    public static void merge(Object helper) {
        SelectionGuard.main();
        Object lease=SourceRuntime.captureHelperLease(helper);
        if(!SourceRuntime.directoryCurrent(helper,lease)) return;
        try {
            Context c=(Context)field(helper,"mContext"); if(c==null) return;
            boolean netease=netease(helper); LinkedHashSet<String> joined=members(c), keys=new LinkedHashSet<String>();
            LinkedHashSet<String> nativeKeys=new LinkedHashSet<String>();
            if(preferences(c).contains(OEM_MEMBERS)) {
                JSONArray choices=array(preferences(c).getString(OEM_MEMBERS,"[]"));
                for(int i=0;i<choices.length();i++)nativeKeys.add(choices.optString(i));
            } else for(String key:actual(helper)) {
                SourceCatalog.Entry entry=SourceCatalog.byKey(key);if(entry!=null&&!entry.external())nativeKeys.add(key);
            }
            if(!preferences(c).contains(OEM_MEMBERS)) {
                JSONArray initial=new JSONArray();for(String key:nativeKeys)initial.put(key);
                preferences(c).edit().putString(OEM_MEMBERS,initial.toString()).apply();
            }
            int neteaseBefore=OfflineMusicDiagnostics.neteaseSource8(helper);
            JSONArray saved=array(preferences(c).getString(ORDER,"[]"));
            for(int i=0;i<saved.length();i++) add(keys,c,SourceCatalog.byKey(saved.optString(i)),netease,joined,nativeKeys);
            java.util.LinkedHashMap<String,String> names=new java.util.LinkedHashMap<String,String>();
            List<?> legacy=(List<?>)field(helper,"iconList");
            if(legacy!=null)for(Object bean:legacy)if(bean!=null) {
                SourceCatalog.Entry e=SourceCatalog.byUi((Integer)invoke(bean,"getMediaSource",new Class<?>[0]));
                if(e!=null)names.put(e.key,(String)invoke(bean,"getSourceName",new Class<?>[0]));
            }
            if(legacy!=null) for(Object bean:legacy) if(bean!=null) add(keys,c,SourceCatalog.byUi((Integer)invoke(bean,"getMediaSource",new Class<?>[0])),netease,joined,nativeKeys);
            for(String key:nativeKeys) add(keys,c,SourceCatalog.byKey(key),netease,joined,nativeKeys);
            for(String key:joined) add(keys,c,SourceCatalog.byKey(key),netease,joined,nativeKeys);
            String selected=preferences(c).getString(SELECTED,"");
            if(keys.remove(selected)) { LinkedHashSet<String> ordered=new LinkedHashSet<String>();ordered.add(selected);ordered.addAll(keys);keys=ordered; }
            Constructor<?> ctor=Class.forName("com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconBean").getConstructor(int.class,String.class);
            ArrayList<Object> beans=new ArrayList<Object>();
            for(String key:keys) {SourceCatalog.Entry e=SourceCatalog.byKey(key);beans.add(ctor.newInstance(e.uiId,names.containsKey(key)?names.get(key):e.label));}
            if(!keys.contains(SelectionGuard.current().key)) StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.DIRECTORY);
            set(helper,"iconList",beans); save(c,keys);
            SourceRuntime.directoryChanged(helper,lease,keys.isEmpty()?null:SourceCatalog.byKey(keys.iterator().next()),keys);
            OfflineMusicDiagnostics.neteaseDirectory(netease,neteaseBefore,keys.contains("oem:netease"));
        } catch(ReflectiveOperationException error) {throw new IllegalStateException("Source directory ABI mismatch",error);}
    }
    private static void add(LinkedHashSet<String> keys,Context c,SourceCatalog.Entry e,boolean netease,LinkedHashSet<String> joined,LinkedHashSet<String> nativeKeys) {
        if(available(c,e,netease) && (e.external()?joined.contains(e.key):nativeKeys.contains(e.key))) keys.add(e.key);
    }
    private static void save(Context c,Iterable<String> keys) {JSONArray rows=new JSONArray();for(String key:keys)rows.put(key);preferences(c).edit().putString(ORDER,rows.toString()).apply();}
    static void persist(Object helper,int selectedId) {
        try {
            Context c=(Context)field(helper,"mContext"); LinkedHashSet<String> keys=new LinkedHashSet<String>();
            for(Object bean:(List<?>)field(helper,"iconList")) {SourceCatalog.Entry e=SourceCatalog.byUi((Integer)invoke(bean,"getMediaSource",new Class<?>[0]));if(e!=null)keys.add(e.key);}
            save(c,keys);SourceCatalog.Entry selected=SourceCatalog.byUi(selectedId);
            preferences(c).edit().putString(SELECTED,selected==null?"":selected.key).apply();
        }catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
    }
    public static boolean bindIcon(ImageView image,int uiId) {
        SourceCatalog.Entry e=SourceCatalog.byUi(uiId);if(e==null||!e.external())return false;
        try{Drawable icon=image.getContext().getPackageManager().getApplicationIcon(e.packageName);image.setImageDrawable(icon);}
        catch(Exception absent){image.setImageResource(android.R.drawable.sym_def_app_icon);}
        image.setContentDescription(e.label);return true;
    }
    /** Compact host supports zero or one actual member without inventing rows. */
    public static List<?> compact(Object value) { List<?> rows=(List<?>)value;return rows.subList(0,Math.min(2,rows.size())); }
    public static String externalName(int id){SourceCatalog.Entry e=SourceCatalog.byUi(id);return e!=null&&e.external()?e.label:null;}
    public static int restoredId(Object helper,int fallback) {
        try{
            Context c=(Context)field(helper,"mContext");SourceCatalog.Entry saved=SourceCatalog.byKey(preferences(c).getString(SELECTED,""));
            if(saved!=null&&joined(helper,saved)&&available(c,saved,netease(helper)))return saved.uiId;
            SourceCatalog.Entry e=SourceCatalog.byUi(fallback);
            if(e!=null&&joined(helper,e)&&available(c,e,netease(helper)))return fallback;
            List<?> beans=(List<?>)field(helper,"iconList");return beans.isEmpty()?0:(Integer)invoke(beans.get(0),"getMediaSource",new Class<?>[0]);
        }catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
    }
    public static void refreshView(Object helper) {
        if(!SourceRuntime.directoryCurrent(helper,SourceRuntime.captureHelperLease(helper))) return;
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
                JSONObject row=new JSONObject();row.put("mediaSource",id);row.put("sourceName",invoke(bean,"getSourceName",new Class<?>[0]));rows.put(row);}
            return rows.toString();
        }catch(ReflectiveOperationException|org.json.JSONException error){throw new IllegalStateException(error);}
    }
}
