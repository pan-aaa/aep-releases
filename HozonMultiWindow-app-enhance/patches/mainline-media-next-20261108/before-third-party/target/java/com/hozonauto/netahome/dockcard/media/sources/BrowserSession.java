package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.media.MediaMetadata;
import android.media.browse.MediaBrowser;
import android.media.session.MediaController;
import android.media.session.PlaybackState;
import android.os.Handler;
import android.os.Looper;

/** One explicit selected service. No notification access, active-session scan, permission changes or lyric reads. */
final class BrowserSession {
    interface Sink { void changed(SelectionGuard.Stamp stamp, MediaMetadata metadata, PlaybackState state, String status); }
    private final Context context;
    private final SourceCatalog.Entry entry;
    private final SelectionGuard.Stamp stamp;
    private final Sink sink;
    private final int expectedUid;
    private final Handler main = new Handler(Looper.getMainLooper());
    private MediaBrowser browser;
    private MediaController controller;
    private MediaMetadata metadata;
    private PlaybackState state;
    private boolean closed;
    private final com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.Trace diagnosticTrace;
    private void log(int stage,int reason) { com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(stage,reason,diagnosticTrace); }
    private final Runnable timeout = new Runnable() {
        @Override public void run() { if (!closed && controller == null) fail("媒体连接超时，可打开应用后重试"); }
    };
    private final MediaController.Callback callback = new MediaController.Callback() {
        @Override public void onMetadataChanged(MediaMetadata value) { if (valid()) { metadata = value; log(25,value==null?11:1); publish("已连接"); } }
        @Override public void onPlaybackStateChanged(PlaybackState value) { if (valid()) { state = value; log(26,value==null?11:1); publish("已连接"); } }
        @Override public void onSessionDestroyed() { fail("播放会话已关闭，可打开应用后重试"); }
    };
    BrowserSession(Context context, SourceCatalog.Entry entry, SelectionGuard.Stamp stamp, Sink sink) {
        this.context = context; this.entry = entry; this.stamp = stamp; this.sink = sink;
        diagnosticTrace=com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.capture(stamp);
        expectedUid = SourceAvailability.inspect(context, entry).uid;
    }
    void connect() {
        SelectionGuard.main(); log(20,0);
        String rejection = SourceAvailability.browserRejection(context, entry, expectedUid);
        if (rejection != null) { fail(rejection); return; }
        try {
            browser = new MediaBrowser(context, entry.browserComponent(), new MediaBrowser.ConnectionCallback() {
                @Override public void onConnected() {
                    if (!valid()) return;
                    try {
                        if (!entry.browserComponent().equals(browser.getServiceComponent())) { fail("媒体服务身份不符"); return; }
                        MediaController next = new MediaController(context, browser.getSessionToken());
                        if (!entry.packageName.equals(next.getPackageName())) { fail("播放会话包名不符"); return; }
                        controller = next; controller.registerCallback(callback, main);
                        metadata = controller.getMetadata(); state = controller.getPlaybackState();
                        main.removeCallbacks(timeout); log(20,1); log(25,metadata==null?11:1); log(26,state==null?11:1); publish("已连接");
                    } catch (RuntimeException error) { fail("会话不可读取"); }
                }
                @Override public void onConnectionFailed() { fail("媒体服务拒绝连接"); }
                @Override public void onConnectionSuspended() { fail("媒体服务连接中断"); }
            }, null);
            browser.connect(); main.postDelayed(timeout, 10000L);
        } catch (RuntimeException error) { fail("媒体服务不可连接"); }
    }
    private boolean valid() {
        if (closed || !SelectionGuard.accepts(stamp)) { log(22,10); return false; }
        String rejected = SourceAvailability.browserRejection(context, entry, expectedUid);
        if (rejected != null) { fail(rejected); return false; }
        return true;
    }
    private void publish(String status) { if (valid()) sink.changed(stamp, metadata, state, status); }
    private void fail(String reason) {
        if (closed) { log(22,10); return; }
        log(20,diagnosticReason(reason)); close(); if (SelectionGuard.accepts(stamp)) sink.changed(stamp, null, null, reason);
    }
    boolean command(int command, long position) {
        SelectionGuard.main();
        if (!valid() || controller == null) return false;
        try {
            PlaybackState live = controller.getPlaybackState();
            long actions = live == null ? 0 : live.getActions();
            long required = command == SourceRuntime.PLAY ? PlaybackState.ACTION_PLAY
                    : command == SourceRuntime.PAUSE ? PlaybackState.ACTION_PAUSE
                    : command == SourceRuntime.NEXT ? PlaybackState.ACTION_SKIP_TO_NEXT
                    : command == SourceRuntime.PREVIOUS ? PlaybackState.ACTION_SKIP_TO_PREVIOUS
                    : command == SourceRuntime.SEEK ? PlaybackState.ACTION_SEEK_TO : 0;
            if (required == 0 || (actions & required) == 0) return false;
            MediaController.TransportControls controls = controller.getTransportControls();
            if (command == SourceRuntime.PLAY) controls.play();
            else if (command == SourceRuntime.PAUSE) controls.pause();
            else if (command == SourceRuntime.NEXT) controls.skipToNext();
            else if (command == SourceRuntime.PREVIOUS) controls.skipToPrevious();
            else if (command == SourceRuntime.SEEK && position >= 0) controls.seekTo(position);
            else return false;
            return true; // Command dispatched. UI waits for callbacks; this is not playback acknowledgement.
        } catch (RuntimeException error) { fail("控制已断开"); return false; }
    }
    void close() {
        SelectionGuard.main(); if (!closed) log(21,0); closed = true; main.removeCallbacks(timeout);
        if (controller != null) { controller.unregisterCallback(callback); controller = null; }
        if (browser != null) { browser.disconnect(); browser = null; }
        metadata = null; state = null;
    }
    private static int diagnosticReason(String reason) {
        if ("媒体连接超时，可打开应用后重试".equals(reason)) return 2;
        if ("未获媒体服务权限".equals(reason)) return 3;
        if ("应用身份已变化".equals(reason) || "媒体服务身份不符".equals(reason) || "播放会话包名不符".equals(reason)) return 4;
        if ("应用签名与已核对版本不同".equals(reason)) return 5;
        if ("媒体服务不可用".equals(reason) || "媒体服务不可访问".equals(reason)) return 6;
        if ("此音源未提供可访问的媒体服务，可打开应用播放".equals(reason)) return 11;
        if ("媒体服务拒绝连接".equals(reason)) return 7;
        if ("媒体服务连接中断".equals(reason)) return 8;
        if ("播放会话已关闭，可打开应用后重试".equals(reason)) return 9;
        return 15;
    }
    boolean closed() { return closed; }
}
