package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.media.MediaMetadata;
import android.media.session.PlaybackState;
import java.util.LinkedHashMap;

/** Runtime evidence for the picker. Discovery never upgrades a source to connected or lyrical. */
public final class SourceCapabilities {
    private static final LinkedHashMap<String, Facts> FACTS = new LinkedHashMap<String, Facts>();
    private static long nextHealthGeneration;
    private SourceCapabilities() { }
    private static final class Facts {
        final SelectionGuard.Stamp stamp;
        String media = "待选择验证", controls = "待连接", lyrics = "等待播放器连接";
        boolean nativeField;
        final long healthGeneration;
        long lyricGeneration;
        int healthState=1; // begin observed; does not prove Browser is currently connecting
        Facts(SelectionGuard.Stamp value) {
            stamp=value;healthGeneration=nextHealthGeneration==Long.MAX_VALUE?Long.MAX_VALUE:++nextHealthGeneration;
        }
    }
    public static synchronized void begin(SelectionGuard.Stamp stamp) {
        if (!SelectionGuard.accepts(stamp)) return;
        if (FACTS.size() >= 64 && !FACTS.containsKey(stamp.key)) FACTS.remove(FACTS.keySet().iterator().next());
        Facts facts = new Facts(stamp); facts.media = "连接中"; FACTS.put(stamp.key, facts);
        SourcePicker.refreshStatus();
    }
    private static Facts facts(SelectionGuard.Stamp stamp) {
        Facts value = stamp == null ? null : FACTS.get(stamp.key);
        return SelectionGuard.accepts(stamp) && value != null && value.stamp == stamp ? value : null;
    }
    static synchronized void connected(SelectionGuard.Stamp stamp, String route, MediaMetadata metadata, PlaybackState state) {
        Facts value = facts(stamp); if (value == null) return;
        value.healthState=2;
        value.media = route;
        long actions = state == null ? 0 : state.getActions();
        StringBuilder controls = new StringBuilder();
        add(controls, actions, PlaybackState.ACTION_PLAY, "播放");
        add(controls, actions, PlaybackState.ACTION_PAUSE, "暂停");
        add(controls, actions, PlaybackState.ACTION_SKIP_TO_PREVIOUS, "上一首");
        add(controls, actions, PlaybackState.ACTION_SKIP_TO_NEXT, "下一首");
        add(controls, actions, PlaybackState.ACTION_SEEK_TO, "进度");
        value.controls = controls.length() == 0 ? "未公布可用操作" : "公开能力：" + controls;
        // Presence is diagnostic only. No raw lyric is stored or displayed through this path.
        value.nativeField = metadata != null && (metadata.containsKey("android.media.metadata.LYRIC")
                || metadata.containsKey("android.media.metadata.LYRICS"));
        SourcePicker.refreshStatus();
    }
    private static void add(StringBuilder target, long actions, long required, String label) {
        if ((actions & required) != 0) { if (target.length() != 0) target.append('／'); target.append(label); }
    }
    static synchronized void failed(SelectionGuard.Stamp stamp, String reason) {
        Facts value = facts(stamp); if (value == null) return;
        value.healthState=3;
        value.media = reason; value.controls = "连接不可用"; value.lyrics = "等待播放器连接";
        value.nativeField = false;
        SourcePicker.refreshStatus();
    }
    public static synchronized void lyrics(SelectionGuard.Stamp stamp, String reason) {
        lyricStatus(stamp, reason);
    }
    /** Explicit origin: a current selected session document, never an atomic playback event claim. */
    public static synchronized void sessionLyrics(SelectionGuard.Stamp stamp, String reason) {
        lyricStatus(stamp, "音源歌词：" + reason);
    }
    private static void lyricStatus(SelectionGuard.Stamp stamp, String next) {
        Facts value = facts(stamp);
        if (value != null && !next.equals(value.lyrics)) {
            if(value.lyricGeneration<Long.MAX_VALUE) value.lyricGeneration++;
            value.lyrics = next; SourceRuntime.refreshExternalStatus();
        }
    }
    /** No strings or identity lookup. No matching Facts is precisely the default-text condition. */
    public static synchronized long[] diagnosticState(SelectionGuard.Stamp stamp) {
        Facts value=facts(stamp);
        return value==null?new long[]{0,0,0}:new long[]{value.healthState,value.healthGeneration,value.lyricGeneration};
    }
    public static synchronized String lyricStatus(SelectionGuard.Stamp stamp) {
        Facts value = facts(stamp);
        if(value==null) return "等待播放器连接";
        String reason=value.lyrics;
        if(reason.contains("文字歌词")) return "仅文字歌词";
        if(reason.contains("检索中") || reason.contains("补查") || reason.contains("等待卡内")) return "正在加载歌词";
        if(reason.contains("卡内已显示")) return "";
        if(reason.contains("等待") || reason.contains("连接")) return "等待播放";
        return "暂无歌词";
    }
    public static synchronized String describe(Context context, SourceCatalog.Entry entry) {
        if (!entry.external()) return "启动／媒体／控制／歌词：沿用原厂音源能力";
        SourceAvailability available = SourceAvailability.inspect(context, entry);
        Facts value = FACTS.get(entry.key);
        String identity = SourceAvailability.identityRejection(context, entry, available.uid);
        boolean usable = identity == null;
        return "启动：" + (available.launchable ? "入口可用" : available.reason)
                + "\n媒体：" + (!usable ? identity : value == null ? "待选择验证" : value.media)
                + "\n控制：" + (!usable || value == null ? "待连接验证" : value.controls)
                + "\n歌词：" + (!usable || value == null ? "经验匹配待验证，未声明原生供词" : value.lyrics)
                + (usable && value != null && value.nativeField ? "；有整词字段，源端身份未核对" : "");
    }
}
