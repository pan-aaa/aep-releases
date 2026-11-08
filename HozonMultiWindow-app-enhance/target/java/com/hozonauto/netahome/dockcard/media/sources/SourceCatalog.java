package com.hozonauto.netahome.dockcard.media.sources;

import android.content.ComponentName;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** UI handles are local to this adapter. Only oemId may cross the OEM command boundary. */
public final class SourceCatalog {
    public static final int LUNA_UI = -1001, FHL_UI = -1002;
    public static final class Entry {
        public final String key, label, packageName, browserClass, signerSha256;
        public final int uiId, oemId;
        Entry(String key, String label, int ui, int oem, String pkg, String service, String signer) {
            this.key = key; this.label = label; uiId = ui; oemId = oem;
            packageName = pkg; browserClass = service; signerSha256 = signer;
        }
        public boolean external() { return oemId == 0; }
        public ComponentName browserComponent() { return new ComponentName(packageName, browserClass); }
    }
    private static volatile List<Entry> ENTRIES;
    private static int nextHandle = -2000;
    static {
        ArrayList<Entry> entries = new ArrayList<Entry>();
        oem(entries, 1, "bluetooth", "蓝牙音乐"); oem(entries, 2, "usb", "USB音乐");
        oem(entries, 3, "fm", "FM"); oem(entries, 4, "mini", "小程序");
        oem(entries, 5, "qq", "QQ音乐"); oem(entries, 6, "ximalaya", "喜马拉雅");
        oem(entries, 7, "vohico", "火山车娱"); oem(entries, 8, "netease", "网易云音乐");
        oem(entries, 9, "bilibili", "哔哩哔哩"); oem(entries, 10, "yunting", "云听");
        entries.add(new Entry("app:com.luna.music.car", "汽水音乐", LUNA_UI, 0,
                "com.luna.music.car", "com.luna.player.impl.playerservice.MediaBrowserPlayerService",
                "0456117a562ec5251548638f3acfdcde89ab352fd0446ba188294f72a9b4d72a"));
        entries.add(new Entry("app:com.fenghuolun.audio.player", "风火轮", FHL_UI, 0,
                "com.fenghuolun.audio.player", "com.fenghuolun.audio.player.service.MusicMediaService",
                "4bfcd17697aa2325a65270e609520fa7b1976e748c7433a47cf307cbeb8d042c"));
        ENTRIES = Collections.unmodifiableList(entries);
    }
    /** Only package strings are persisted. Negative handles are process-local and never hash-derived. */
    static Entry register(String packageName, String label, String service, String signer) {
        SelectionGuard.main();
        if (packageName == null || packageName.isEmpty()) throw new IllegalArgumentException("Empty package");
        Entry existing = byPackage(packageName);
        if (existing != null) {
            if (existing.external() && existing.uiId <= -2000 && existing.browserClass.isEmpty() && !service.isEmpty()) {
                Entry updated=new Entry(existing.key,label,existing.uiId,0,packageName,service,existing.signerSha256);
                ArrayList<Entry> values=new ArrayList<Entry>(ENTRIES);values.set(values.indexOf(existing),updated);ENTRIES=Collections.unmodifiableList(values);return updated;
            }
            return existing;
        }
        Entry value = new Entry("app:" + packageName, label, nextHandle--, 0, packageName, service, signer);
        ArrayList<Entry> values = new ArrayList<Entry>(ENTRIES); values.add(value);
        ENTRIES = Collections.unmodifiableList(values); return value;
    }
    public static Entry byPackage(String packageName) {
        for (Entry e : ENTRIES) if (!e.packageName.isEmpty() && e.packageName.equals(packageName)) return e;
        // Exact QQ package is confirmed by the archived per-package API evidence. No label guessing.
        if ("com.tencent.qqmusiccar".equals(packageName)) return byUi(5);
        if ("com.netease.cloudmusic.iot".equals(packageName)) return byUi(8);
        return null;
    }
    private SourceCatalog() { }
    private static void oem(List<Entry> entries, int id, String key, String label) {
        entries.add(new Entry("oem:" + key, label, id, id, "", "", ""));
    }
    public static boolean isOem(int id) { return id >= 1 && id <= 10; }
    public static Entry byUi(int id) { for (Entry e : ENTRIES) if (e.uiId == id) return e; return null; }
    public static Entry byKey(String key) { for (Entry e : ENTRIES) if (e.key.equals(key)) return e; return null; }
    public static List<Entry> entries() { return ENTRIES; }
}
