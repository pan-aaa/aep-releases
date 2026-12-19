package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.content.pm.Signature;
import android.media.session.MediaController;
import android.media.session.MediaSessionManager;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Public package evidence and already authorized sessions for the calling Context user. */
final class SourceDiscovery {
    static final class Found {
        final String packageName, label, browser, signer, evidence;
        final SourceCatalog.Entry oem;
        Found(String pkg, String label, String browser, String signer, String evidence) {
            packageName=pkg; this.label=label; this.browser=browser; this.signer=signer; this.evidence=evidence; oem=null;
        }
        Found(SourceCatalog.Entry entry) {
            packageName=""; label=entry.label; browser=""; signer=""; evidence="原厂音源"; oem=entry;
        }
        SourceCatalog.Entry register() { return oem==null?SourceCatalog.register(packageName,label,browser,signer):oem; }
    }
    static final class Result {
        final List<Found> items; final String reason;
        Result(List<Found> items,String reason) { this.items=items; this.reason=reason; }
    }
    static Result scan(Context context) {
        PackageManager pm=context.getPackageManager();
        Map<String,String> reasons=new LinkedHashMap<String,String>();
        Map<String,List<ServiceInfo>> browsers=new LinkedHashMap<String,List<ServiceInfo>>();
        boolean restricted=false;
        try {
            for (String action:new String[]{"android.media.browse.MediaBrowserService",
                    "androidx.media3.session.MediaSessionService", "androidx.media3.session.MediaLibraryService"}) {
                List<ResolveInfo> services=pm.queryIntentServices(new Intent(action),PackageManager.MATCH_DISABLED_COMPONENTS);
                for (ResolveInfo value:services) if (value.serviceInfo!=null) {
                    ServiceInfo service=value.serviceInfo;
                    reasons.put(service.packageName,"公开媒体服务");
                    // Media3 service discovery is evidence, not a legacy MediaBrowser endpoint.
                    if (!"android.media.browse.MediaBrowserService".equals(action)) continue;
                    List<ServiceInfo> group=browsers.get(service.packageName);
                    if(group==null) { group=new ArrayList<ServiceInfo>(); browsers.put(service.packageName,group); }
                    group.add(service);
                }
            }
        } catch(SecurityException denied) { restricted=true; }
        if (context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL")==PackageManager.PERMISSION_GRANTED) {
            try {
                MediaSessionManager manager=(MediaSessionManager)context.getSystemService(Context.MEDIA_SESSION_SERVICE);
                List<MediaController> sessions=manager==null?null:manager.getActiveSessions(null);
                if(sessions!=null) for(MediaController session:sessions)
                    if(session!=null) reasons.put(session.getPackageName(),"已授权的系统播放会话");
            } catch(SecurityException denied) { restricted=true; }
        }
        try {
            Intent music=new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_APP_MUSIC);
            for(ResolveInfo value:pm.queryIntentActivities(music,PackageManager.MATCH_DISABLED_COMPONENTS))
                if(value.activityInfo!=null) reasons.put(value.activityInfo.packageName,"音乐启动入口");
        } catch(SecurityException denied) { restricted=true; }
        try {
            for(ApplicationInfo app:pm.getInstalledApplications(PackageManager.MATCH_DISABLED_COMPONENTS))
                if(app.category==ApplicationInfo.CATEGORY_AUDIO) reasons.put(app.packageName,"系统音频分类");
        } catch(SecurityException denied) { restricted=true; }
        reasons.put("com.luna.music","已知适配"); reasons.put("com.luna.music.car","已知适配");
        reasons.put("com.fenghuolun.audio.player","已知适配");
        reasons.put("com.tencent.qqmusiccar","原厂应用"); reasons.put("com.netease.cloudmusic.iot","原厂应用");
        ArrayList<Found> result=new ArrayList<Found>();
        for(Map.Entry<String,String> value:reasons.entrySet()) {
            if(context.getPackageName().equals(value.getKey())) continue;
            Found found=inspect(context,value.getKey(),browsers.get(value.getKey()),value.getValue());
            if(found!=null) result.add(found);
        }
        // A native route and an installed app are separate entries, never inferred from a label/package.
        for(SourceCatalog.Entry entry:SourceCatalog.entries()) if(!entry.external()) result.add(new Found(entry));
        Collections.sort(result,new Comparator<Found>() { @Override public int compare(Found a,Found b) {
            int order=a.label.compareToIgnoreCase(b.label); return order==0?a.packageName.compareTo(b.packageName):order;
        }});
        return new Result(result,restricted?"部分应用信息不可访问，仅显示当前用户可发现的音源":result.isEmpty()?"当前用户未发现可识别的音源应用":"按公开媒体服务、音乐入口、音频分类及已有授权的播放会话发现；添加后可用能力以实际连接为准");
    }
    static Found restore(Context context,String pkg) {
        return inspect(context,pkg,null,"已保存的用户音源");
    }
    private static Found inspect(Context context,String pkg,List<ServiceInfo> services,String evidence) {
        try {
            PackageManager pm=context.getPackageManager();
            ApplicationInfo app=pm.getApplicationInfo(pkg,PackageManager.MATCH_DISABLED_COMPONENTS);
            String label=String.valueOf(pm.getApplicationLabel(app));
            if(label.length()>120) label=label.substring(0,120);
            SourceCatalog.Entry known=SourceCatalog.byPackage(pkg);
            if(known!=null && (!known.external() || known.uiId>-2000))
                return new Found(pkg,label,known.browserClass,known.signerSha256,evidence);
            String browser=known==null?"":known.browserClass;
            if(services!=null) {
                ArrayList<String> legal=new ArrayList<String>();
                for(ServiceInfo service:services) if(service.exported && service.enabled
                        && (service.permission==null || context.checkSelfPermission(service.permission)==PackageManager.PERMISSION_GRANTED)) legal.add(service.name);
                if(legal.size()==1) browser=legal.get(0);
            }
            return new Found(pkg,label,browser,known==null?signer(pm,pkg):known.signerSha256,evidence);
        } catch(PackageManager.NameNotFoundException|SecurityException absent) { return null; }
    }
    static String signer(PackageManager pm,String pkg) {
        try {
            PackageInfo info=pm.getPackageInfo(pkg,PackageManager.GET_SIGNING_CERTIFICATES);
            if(info.signingInfo==null || info.signingInfo.hasMultipleSigners()) return "";
            Signature[] values=info.signingInfo.getApkContentsSigners();
            if(values==null || values.length!=1) return "";
            byte[] digest=MessageDigest.getInstance("SHA-256").digest(values[0].toByteArray());
            StringBuilder hex=new StringBuilder(64);
            for(byte b:digest) hex.append(Character.forDigit((b>>>4)&15,16)).append(Character.forDigit(b&15,16));
            return hex.toString();
        } catch(Exception denied) { return ""; }
    }
}
