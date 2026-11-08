package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Migrates order into a separate versioned store; legacy OEM state remains available to OEM code. */
public final class SourceDirectory {
    private static final String STORE = "music_sources_v1", ORDER = "ordered_keys", SELECTED = "selected_key";
    private SourceDirectory() { }
    static Object field(Object value, String name) throws ReflectiveOperationException {
        Field f = value.getClass().getDeclaredField(name); f.setAccessible(true); return f.get(value);
    }
    static void set(Object value, String name, Object data) throws ReflectiveOperationException {
        Field f = value.getClass().getDeclaredField(name); f.setAccessible(true); f.set(value, data);
    }
    static Object invoke(Object value, String method, Class<?>[] types, Object... args) throws ReflectiveOperationException {
        Method m = value.getClass().getMethod(method, types); m.setAccessible(true); return m.invoke(value, args);
    }
    static SharedPreferences preferences(Context context) { return context.getSharedPreferences(STORE, Context.MODE_PRIVATE); }
    /** Decode only the saved public Bean fields; malformed/null/unknown rows never reach the OEM loop. */
    public static ArrayList<Object> restoreLegacy(String value, Class<?> beanClass) {
        ArrayList<Object> result = new ArrayList<Object>();
        JSONArray rows;
        try { rows = new JSONArray(value); }
        catch (org.json.JSONException invalid) { return result; }
        try {
            Constructor<?> constructor = beanClass.getConstructor(int.class, String.class);
            LinkedHashSet<Integer> seen = new LinkedHashSet<Integer>();
            for (int i = 0; i < rows.length(); i++) {
                JSONObject row = rows.optJSONObject(i);
                SourceCatalog.Entry entry = row == null ? null : SourceCatalog.byUi(row.optInt("mediaSource", 0));
                if (entry != null && seen.add(entry.uiId)) result.add(constructor.newInstance(entry.uiId, entry.label));
            }
            // Keep short valid saved orders ahead of defaults; the OEM method otherwise resets lists under four.
            if (!result.isEmpty()) for (int id : new int[]{5, 10, 6, 1, 2}) {
                SourceCatalog.Entry entry = SourceCatalog.byUi(id);
                if (seen.add(id)) result.add(constructor.newInstance(id, entry.label));
            }
            return result;
        } catch (ReflectiveOperationException error) { throw new IllegalStateException("Saved Bean ABI mismatch", error); }
    }
    static boolean netease(Object helper) throws ReflectiveOperationException { return ((Boolean) field(helper, "hasNetEaseSource")).booleanValue(); }
    static boolean available(Context context, SourceCatalog.Entry entry, boolean netease) {
        if (entry == null) return false;
        if (entry.external()) return SourceAvailability.inspect(context, entry).installed;
        return entry.uiId != 8 || netease;
    }
    /** Called after OEM restoration, at package changes, and after the OEM NetEase condition changes. */
    public static void merge(Object helper) {
        SelectionGuard.main();
        try {
            Context context = (Context) field(helper, "mContext");
            if (context == null) return; // OEM constructor sets NetEase availability before helper.init(Context,...).
            boolean netease = netease(helper);
            List<?> legacy = (List<?>) field(helper, "iconList");
            LinkedHashSet<String> keys = new LinkedHashSet<String>();
            JSONArray saved;
            try { saved = new JSONArray(preferences(context).getString(ORDER, "[]")); }
            catch (Exception invalid) { saved = new JSONArray(); }
            for (int i = 0; i < saved.length(); i++) add(keys, context, SourceCatalog.byKey(saved.optString(i)), netease);
            for (Object bean : legacy == null ? java.util.Collections.emptyList() : legacy) {
                if (bean == null) continue;
                int id = ((Integer) invoke(bean, "getMediaSource", new Class<?>[0])).intValue();
                add(keys, context, SourceCatalog.byUi(id), netease);
            }
            for (int id : new int[]{5, 8, 10, 6, 1, 2}) add(keys, context, SourceCatalog.byUi(id), netease);
            add(keys, context, SourceCatalog.byUi(SourceCatalog.LUNA_UI), netease);
            add(keys, context, SourceCatalog.byUi(SourceCatalog.FHL_UI), netease);
            if (keys.isEmpty()) keys.add("oem:qq");
            String selected = preferences(context).getString(SELECTED, "");
            if (!selected.isEmpty() && keys.remove(selected)) {
                LinkedHashSet<String> ordered = new LinkedHashSet<String>(); ordered.add(selected); ordered.addAll(keys); keys = ordered;
            }
            Class<?> beanClass = Class.forName("com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconBean");
            Constructor<?> ctor = beanClass.getConstructor(int.class, String.class);
            ArrayList<Object> beans = new ArrayList<Object>();
            for (String key : keys) { SourceCatalog.Entry entry = SourceCatalog.byKey(key); beans.add(ctor.newInstance(entry.uiId, entry.label)); }
            set(helper, "iconList", beans);
            save(context, keys);
            SourceRuntime.directoryChanged(SourceCatalog.byKey(keys.iterator().next()), keys);
        } catch (ReflectiveOperationException | RuntimeException error) { throw new IllegalStateException("Source directory ABI mismatch", error); }
    }
    private static void add(LinkedHashSet<String> keys, Context context, SourceCatalog.Entry entry, boolean netease) {
        if (available(context, entry, netease)) keys.add(entry.key);
    }
    private static void save(Context context, Iterable<String> keys) {
        JSONArray data = new JSONArray(); for (String key : keys) data.put(key);
        preferences(context).edit().putString(ORDER, data.toString()).apply();
    }
    static void persist(Object helper, int selectedId) {
        try {
            Context context = (Context) field(helper, "mContext");
            List<?> beans = (List<?>) field(helper, "iconList");
            LinkedHashSet<String> keys = new LinkedHashSet<String>();
            for (Object bean : beans) {
                SourceCatalog.Entry entry = SourceCatalog.byUi(((Integer) invoke(bean, "getMediaSource", new Class<?>[0])).intValue());
                if (entry != null) keys.add(entry.key);
            }
            save(context, keys);
            SourceCatalog.Entry selected = SourceCatalog.byUi(selectedId);
            if (selected != null) preferences(context).edit().putString(SELECTED, selected.key).apply();
        } catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
    public static boolean bindIcon(ImageView image, int uiId) {
        SourceCatalog.Entry entry = SourceCatalog.byUi(uiId);
        if (entry == null || !entry.external()) return false;
        try { Drawable icon = image.getContext().getPackageManager().getApplicationIcon(entry.packageName); image.setImageDrawable(icon); }
        catch (Exception absent) { image.setImageResource(android.R.drawable.sym_def_app_icon); }
        image.setContentDescription(entry.label); return true;
    }
    public static String externalName(int uiId) {
        SourceCatalog.Entry entry = SourceCatalog.byUi(uiId); return entry != null && entry.external() ? entry.label : null;
    }
    public static int restoredId(Object h, int fallback) {
        try {
            Context c = (Context) field(h, "mContext");
            SourceCatalog.Entry saved = SourceCatalog.byKey(preferences(c).getString(SELECTED, ""));
            if (saved != null && available(c, saved, netease(h))) return saved.uiId;
            SourceCatalog.Entry original = SourceCatalog.byUi(fallback);
            if (original != null && available(c, original, netease(h))) return original.uiId;
            List<?> beans = (List<?>) field(h, "iconList");
            return beans.isEmpty() ? 5 : ((Integer) invoke(beans.get(0), "getMediaSource", new Class<?>[0])).intValue();
        } catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
}
