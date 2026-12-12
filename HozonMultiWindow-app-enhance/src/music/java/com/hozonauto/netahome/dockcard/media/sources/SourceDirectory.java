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
    private static final String OEM_MEMBERS="oem_members_v3", SELECTED_IDENTITY="selected_identity_v1";
    private static final String NETEASE_CHOICE="netease_explicit_v4", NETEASE_ENABLED="netease_enabled_v4";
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
    private static boolean legacyOpenHost() {
        try {
            Class<?> abi=Class.forName("com.hozonauto.netahome.dockcard.media.sources.MusicHostAbi",false,SourceDirectory.class.getClassLoader());
            Field enabled=abi.getDeclaredField("LEGACY_OPEN"); enabled.setAccessible(true);
            return enabled.getBoolean(null);
        } catch(ReflectiveOperationException|RuntimeException unavailable) { return false; }
    }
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
                if(preferences(c).contains(OEM_MEMBERS)) {
                    JSONArray savedNative=array(preferences(c).getString(OEM_MEMBERS,"[]"));
                    for(int i=0;i<savedNative.length();i++)nativeKeys.add(savedNative.optString(i));
                } else for(String key:current) { SourceCatalog.Entry value=SourceCatalog.byKey(key);if(value!=null&&!value.external())nativeKeys.add(key); }
                if(join)nativeKeys.add(entry.key);else nativeKeys.remove(entry.key);
                JSONArray nativeRows=new JSONArray();for(String key:nativeKeys)nativeRows.put(key);
                SharedPreferences.Editor edit=preferences(c).edit().putString(OEM_MEMBERS,nativeRows.toString());
                if(legacyOpenHost() && entry.uiId==8) edit.putInt(NETEASE_CHOICE,join?1:-1);
                edit.apply();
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
            pinSelectionIdentity(c);
            boolean netease=netease(helper); LinkedHashSet<String> joined=members(c), keys=new LinkedHashSet<String>();
            LinkedHashSet<String> nativeKeys=new LinkedHashSet<String>();
            if(preferences(c).contains(OEM_MEMBERS)) {
                JSONArray choices=array(preferences(c).getString(OEM_MEMBERS,"[]"));
                for(int i=0;i<choices.length();i++)nativeKeys.add(choices.optString(i));
            } else for(String key:actual(helper)) {
                SourceCatalog.Entry entry=SourceCatalog.byKey(key);if(entry!=null&&!entry.external())nativeKeys.add(key);
            }
            // Old OEM enabled transitions used to restore source8. Keep explicit
            // v4 hides; a legacy absence with no observed transition stays unknown.
            if(legacyOpenHost()) {
                SharedPreferences p=preferences(c);
                boolean wasDisabled=p.contains(NETEASE_ENABLED) && !p.getBoolean(NETEASE_ENABLED,false);
                boolean include=OemNeteaseMembership.include(netease,nativeKeys.contains("oem:netease"),
                        p.getInt(NETEASE_CHOICE,0),wasDisabled);
                if(include) nativeKeys.add("oem:netease");
                // Availability filtering must not erase membership intent when disabled.
                if(netease && !include) nativeKeys.remove("oem:netease");
                JSONArray saved=new JSONArray();for(String key:nativeKeys)saved.put(key);
                p.edit().putString(OEM_MEMBERS,saved.toString()).putBoolean(NETEASE_ENABLED,netease).apply();
            }
            if(!preferences(c).contains(OEM_MEMBERS)) {
                JSONArray initial=new JSONArray();for(String key:nativeKeys)initial.put(key);
                preferences(c).edit().putString(OEM_MEMBERS,initial.toString()).apply();
            }
            int neteaseBefore=OfflineMusicDiagnostics.neteaseSource8(helper);
            LinkedHashSet<String> intent=orderedIntent(c);
            for(String key:intent) add(keys,c,SourceCatalog.byKey(key),netease,joined,nativeKeys);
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
            set(helper,"iconList",beans); save(c,intent);
            FollowDiagnostics.intent(1,0,0,SelectionGuard.current().uiId,intent.size(),keys.size(),suspended(intent,keys));
            SourceRuntime.directoryChanged(helper,lease,keys.isEmpty()?null:SourceCatalog.byKey(keys.iterator().next()),keys);
            OfflineMusicDiagnostics.neteaseDirectory(netease,neteaseBefore,keys.contains("oem:netease"));
        } catch(ReflectiveOperationException error) {throw new IllegalStateException("Source directory ABI mismatch",error);}
    }
    private static void add(LinkedHashSet<String> keys,Context c,SourceCatalog.Entry e,boolean netease,LinkedHashSet<String> joined,LinkedHashSet<String> nativeKeys) {
        if(available(c,e,netease) && (e.external()?joined.contains(e.key):nativeKeys.contains(e.key))) keys.add(e.key);
    }
    private static void save(Context c,Iterable<String> keys) {JSONArray rows=new JSONArray();for(String key:keys)rows.put(key);preferences(c).edit().putString(ORDER,rows.toString()).apply();}
    /** Saved declarations retain invisible members; this set never grants runtime membership. */
    private static LinkedHashSet<String> declared(Context c) {
        LinkedHashSet<String> keys=new LinkedHashSet<String>();
        JSONArray nativeRows=array(preferences(c).getString(OEM_MEMBERS,"[]"));
        for(int i=0;i<nativeRows.length();i++) {
            SourceCatalog.Entry e=SourceCatalog.byKey(nativeRows.optString(i));
            if(e!=null && !e.external()) keys.add(e.key);
        }
        JSONArray rows=array(preferences(c).getString(MEMBERS,"[]"));
        for(int i=0;i<rows.length();i++) {
            JSONObject row=rows.optJSONObject(i); if(row==null) continue;
            String pkg=row.optString("package",""); if(!pkg.isEmpty()) keys.add("app:"+pkg);
        }
        return keys;
    }
    private static LinkedHashSet<String> orderedIntent(Context c) {
        LinkedHashSet<String> allowed=declared(c), keys=new LinkedHashSet<String>();
        JSONArray rows=array(preferences(c).getString(ORDER,"[]"));
        for(int i=0;i<rows.length();i++) {String key=rows.optString(i);if(allowed.contains(key))keys.add(key);}
        keys.addAll(allowed); return keys;
    }
    private static int suspended(Iterable<String> intent,java.util.Set<String> visible) {
        int count=0;for(String key:intent)if(!visible.contains(key))count++;return count;
    }
    /** Migrate from saved membership only, never from discovery or the currently installed signer. */
    private static void pinSelectionIdentity(Context c) {
        SharedPreferences p=preferences(c);String key=p.getString(SELECTED,"");
        if(!key.startsWith("app:") || p.contains(SELECTED_IDENTITY))return;
        String signer=null;JSONArray rows=array(p.getString(MEMBERS,"[]"));
        for(int i=0;i<rows.length();i++) {
            JSONObject row=rows.optJSONObject(i);if(row==null || !key.equals("app:"+row.optString("package","")))continue;
            String value=row.optString("signer","");
            if(signer!=null && !signer.equals(value)) {signer="";break;} signer=value;
        }
        p.edit().putString(SELECTED_IDENTITY,new JSONArray().put(key).put(signer==null?"":signer).toString()).apply();
    }
    private static boolean selectionIdentity(Context c,SourceCatalog.Entry entry) {
        if(!entry.external())return true;
        JSONArray identity=array(preferences(c).getString(SELECTED_IDENTITY,"[]"));
        return entry.key.equals(identity.optString(0)) && !entry.signerSha256.isEmpty()
                && entry.signerSha256.equals(identity.optString(1));
    }
    /** Only an actual explicit selection or an already qualified automatic follow may replace saved intent. */
    static void persist(Object helper,int selectedId,int origin) {
        SelectionGuard.main();
        if(origin!=SelectedObservationOwner.EXPLICIT && origin!=SelectedObservationOwner.AUTOMATIC)
            throw new IllegalArgumentException("Selection persistence requires a committed origin");
        try {
            Context c=(Context)field(helper,"mContext");LinkedHashSet<String> intent=orderedIntent(c), visible=actual(helper);
            SourceCatalog.Entry selected=SourceCatalog.byUi(selectedId);
            if(selectedId!=0 && (selected==null || !visible.contains(selected.key) || !intent.contains(selected.key))
                    || selectedId==0 && origin!=SelectedObservationOwner.EXPLICIT) {
                FollowDiagnostics.intent(3,9,selectedId,selectedId,intent.size(),visible.size(),suspended(intent,visible));return;
            }
            LinkedHashSet<String> ordered=new LinkedHashSet<String>();
            if(selected!=null)ordered.add(selected.key);ordered.addAll(intent);
            JSONArray rows=new JSONArray();for(String key:ordered)rows.put(key);
            JSONArray identity=new JSONArray();if(selected!=null && selected.external())identity.put(selected.key).put(selected.signerSha256);
            preferences(c).edit().putString(ORDER,rows.toString()).putString(SELECTED,selected==null?"":selected.key)
                    .putString(SELECTED_IDENTITY,identity.toString()).apply();
            FollowDiagnostics.intent(3,origin==SelectedObservationOwner.EXPLICIT?7:8,selectedId,selectedId,
                    ordered.size(),visible.size(),suspended(ordered,visible));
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
    private static int resolved(Object helper,Context c,String key,int result,int next) throws ReflectiveOperationException {
        LinkedHashSet<String> intent=orderedIntent(c), visible=actual(helper);
        SourceCatalog.Entry desired=SourceCatalog.byKey(key);
        FollowDiagnostics.intent(2,result,desired==null?0:desired.uiId,next,intent.size(),visible.size(),suspended(intent,visible));
        return next;
    }
    public static int restoredId(Object helper,int fallback) {
        try{
            Context c=(Context)field(helper,"mContext");SharedPreferences p=preferences(c);pinSelectionIdentity(c);
            String key=p.getString(SELECTED,"");
            if(p.contains(SELECTED)) {
                if(key.isEmpty())return resolved(helper,c,key,2,0);
                if(!declared(c).contains(key)) {
                    p.edit().putString(SELECTED,"").putString(SELECTED_IDENTITY,"[]").apply();
                    return resolved(helper,c,key,6,0);
                }
                SourceCatalog.Entry saved=SourceCatalog.byKey(key);
                if(saved==null)return resolved(helper,c,key,4,0);
                if(!selectionIdentity(c,saved))return resolved(helper,c,key,5,0);
                if(joined(helper,saved)&&available(c,saved,netease(helper)))return resolved(helper,c,key,3,saved.uiId);
                return resolved(helper,c,key,4,0);
            }
            SourceCatalog.Entry e=SourceCatalog.byUi(fallback);
            if(e!=null&&joined(helper,e)&&available(c,e,netease(helper)))return resolved(helper,c,"",1,fallback);
            List<?> beans=(List<?>)field(helper,"iconList");
            return resolved(helper,c,"",1,beans.isEmpty()?0:(Integer)invoke(beans.get(0),"getMediaSource",new Class<?>[0]));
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
