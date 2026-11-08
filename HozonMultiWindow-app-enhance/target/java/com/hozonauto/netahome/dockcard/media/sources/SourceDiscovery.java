package com.hozonauto.netahome.dockcard.media.sources;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.content.pm.Signature;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Public PackageManager evidence for the calling Context user. No active-session or private-data discovery. */
final class SourceDiscovery {
    static final class Found {
        final String packageName, label, browser, signer, evidence;
        Found(String pkg, String label, String browser, String signer, String evidence) {
            packageName=pkg; this.label=label; this.browser=browser; this.signer=signer; this.evidence=evidence;
        }
        SourceCatalog.Entry register() { return SourceCatalog.register(packageName,label,browser,signer); }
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
            List<ResolveInfo> services=pm.queryIntentServices(new Intent("android.media.browse.MediaBrowserService"),PackageManager.MATCH_DISABLED_COMPONENTS);
            for (ResolveInfo value:services) if (value.serviceInfo!=null) {
                ServiceInfo service=value.serviceInfo;
                reasons.put(service.packageName,"公开媒体服务");
                List<ServiceInfo> group=browsers.get(service.packageName);
                if(group==null) { group=new ArrayList<ServiceInfo>(); browsers.put(service.packageName,group); }
                group.add(service);
            }
        } catch(SecurityException denied) { restricted=true; }
        try {
            Intent music=new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_APP_MUSIC);
            for(ResolveInfo value:pm.queryIntentActivities(music,PackageManager.MATCH_DISABLED_COMPONENTS))
                if(value.activityInfo!=null) reasons.put(value.activityInfo.packageName,"音乐启动入口");
        } catch(SecurityException denied) { restricted=true; }
        try {
            for(ApplicationInfo app:pm.getInstalledApplications(PackageManager.MATCH_DISABLED_COMPONENTS))
                if(app.category==ApplicationInfo.CATEGORY_AUDIO) reasons.put(app.packageName,"系统音频分类");
        } catch(SecurityException denied) { restricted=true; }
        reasons.put("com.luna.music.car","已知适配"); reasons.put("com.fenghuolun.audio.player","已知适配");
        reasons.put("com.tencent.qqmusiccar","原厂应用"); reasons.put("com.netease.cloudmusic.iot","原厂应用");
        ArrayList<Found> result=new ArrayList<Found>();
        for(Map.Entry<String,String> value:reasons.entrySet()) {
            if(context.getPackageName().equals(value.getKey())) continue;
            Found found=inspect(context,value.getKey(),browsers.get(value.getKey()),value.getValue());
            if(found!=null) result.add(found);
        }
        Collections.sort(result,new Comparator<Found>() { @Override public int compare(Found a,Found b) {
            int order=a.label.compareToIgnoreCase(b.label); return order==0?a.packageName.compareTo(b.packageName):order;
        }});
        return new Result(result,restricted?"部分应用信息不可访问，仅显示当前用户可发现的音源":result.isEmpty()?"当前用户未发现可识别的音源应用":"按公开媒体服务、音乐入口和系统音频分类发现；可用控制以实际连接为准");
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
