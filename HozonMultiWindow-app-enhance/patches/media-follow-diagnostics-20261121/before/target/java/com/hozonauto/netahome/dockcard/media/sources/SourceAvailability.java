package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.content.pm.Signature;
import java.security.MessageDigest;

/** Uses the calling Context's Android user and existing grants only. No cross-user lookup or grants. */
public final class SourceAvailability {
    public final boolean installed, enabled, launchable;
    public final int uid;
    public final String reason;
    private final Intent launch;
    private SourceAvailability(boolean installed, boolean enabled, boolean launchable, int uid,
                               String reason, Intent launch) {
        this.installed = installed; this.enabled = enabled; this.launchable = launchable;
        this.uid = uid; this.reason = reason; this.launch = launch;
    }
    public static SourceAvailability inspect(Context context, SourceCatalog.Entry entry) {
        PackageManager pm = context.getPackageManager();
        try {
            ApplicationInfo app = pm.getApplicationInfo(entry.packageName, 0);
            int setting = pm.getApplicationEnabledSetting(entry.packageName);
            boolean enabled = app.enabled && (app.flags & ApplicationInfo.FLAG_SUSPENDED) == 0
                    && setting != PackageManager.COMPONENT_ENABLED_STATE_DISABLED
                    && setting != PackageManager.COMPONENT_ENABLED_STATE_DISABLED_USER
                    && setting != PackageManager.COMPONENT_ENABLED_STATE_DISABLED_UNTIL_USED;
            Intent intent = pm.getLaunchIntentForPackage(entry.packageName);
            ResolveInfo resolved = intent == null ? null : pm.resolveActivity(intent, 0);
            ActivityInfo activity = resolved == null ? null : resolved.activityInfo;
            boolean launchable = enabled && activity != null && activity.enabled && activity.exported
                    && componentEnabled(pm, new ComponentName(activity.packageName, activity.name))
                    && entry.packageName.equals(activity.packageName)
                    && (activity.permission == null || context.checkSelfPermission(activity.permission) == PackageManager.PERMISSION_GRANTED);
            if (launchable) intent = new Intent(intent).setComponent(new android.content.ComponentName(activity.packageName, activity.name));
            com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(19, !enabled ? 12 : launchable ? 1 : 13, com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.source(entry.uiId));
            return new SourceAvailability(true, enabled, launchable, app.uid,
                    !enabled ? "应用已停用" : launchable ? "可打开" : "没有获准的启动入口", launchable ? intent : null);
        } catch (PackageManager.NameNotFoundException | SecurityException | IllegalArgumentException error) {
            com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(19, 11, com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.source(entry.uiId));
            return new SourceAvailability(false, false, false, -1, "未安装或当前用户不可见", null);
        }
    }
    public Intent launchIntent() { return launch == null ? null : new Intent(launch).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK); }
    /** Package identity is shared by Browser and the already-authorized public session route. */
    public static String identityRejection(Context context, SourceCatalog.Entry entry, int expectedUid) {
        SourceAvailability available = inspect(context, entry);
        if (!available.installed || !available.enabled || available.uid != expectedUid) return "应用身份已变化";
        if (!knownSigner(context, entry)) return "应用签名与已核对版本不同";
        return null;
    }
    static String browserRejection(Context context, SourceCatalog.Entry entry, int expectedUid) {
        try {
            String rejected = identityRejection(context, entry, expectedUid);
            if (rejected != null) return rejected;
            if (entry.browserClass.isEmpty()) return "此音源未提供可访问的媒体服务，可打开应用播放";
            ServiceInfo service = context.getPackageManager().getServiceInfo(entry.browserComponent(), 0);
            if (!service.enabled || !service.exported || !componentEnabled(context.getPackageManager(), entry.browserComponent())
                    || !entry.packageName.equals(service.packageName)
                    || service.applicationInfo.uid != expectedUid) return "媒体服务不可用";
            if (service.permission != null && context.checkSelfPermission(service.permission) != PackageManager.PERMISSION_GRANTED)
                return "未获媒体服务权限";
            return null;
        } catch (PackageManager.NameNotFoundException | SecurityException | IllegalArgumentException error) { return "媒体服务不可访问"; }
    }
    private static boolean componentEnabled(PackageManager pm, ComponentName component) {
        int setting = pm.getComponentEnabledSetting(component);
        return setting == PackageManager.COMPONENT_ENABLED_STATE_DEFAULT || setting == PackageManager.COMPONENT_ENABLED_STATE_ENABLED;
    }
    static boolean knownSigner(Context context, SourceCatalog.Entry entry) {
        try {
            PackageInfo info = context.getPackageManager().getPackageInfo(entry.packageName, PackageManager.GET_SIGNING_CERTIFICATES);
            if (info.signingInfo == null || info.signingInfo.hasMultipleSigners()) return false;
            Signature[] signatures = info.signingInfo.getApkContentsSigners();
            if (signatures == null || signatures.length != 1) return false;
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(signatures[0].toByteArray());
            StringBuilder hex = new StringBuilder(64);
            for (byte value : digest) hex.append(Character.forDigit((value >>> 4) & 15, 16)).append(Character.forDigit(value & 15, 16));
            return entry.signerSha256.equals(hex.toString());
        } catch (Exception error) { return false; }
    }
}
