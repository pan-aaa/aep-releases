package com.hozonauto.multiwindow.fresh;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.content.pm.Signature;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.TreeSet;

/** Passive package facts. Signer continuity is not publisher authentication or control authority. */
public final class MusicDiscovery {
    public static final String RESEARCH_COMMIT = "7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5";
    public static final String PACKAGE = "io.neta.music";
    public static final String SERVICE = "io.neta.music.playback.PlaybackService";
    public static final int MAX_CANDIDATES = 32;
    private static final int MAX_QUERY_ITEMS = 128;
    public enum Origin { research, media3, browser }
    public enum Availability { visible, disabled, unavailable, absent_or_hidden, denied, failed }
    public static final class Candidate {
        public final String packageName, service, label, signers;
        public final Origin origin;
        public final Availability availability;
        public final boolean exported, permissionRequired;
        Candidate(String pkg, String service, String label, String signers, Origin origin,
                Availability availability, boolean exported, boolean permissionRequired) {
            this.packageName = pkg; this.service = service; this.label = label;
            this.signers = signers; this.origin = origin; this.availability = availability;
            this.exported = exported; this.permissionRequired = permissionRequired;
        }
        public String key() { return packageName + "/" + service; }
    }
    public static final class Scan {
        public final List<Candidate> candidates;
        public final int channelsSucceeded, channelsDenied, channelsFailed;
        public final boolean truncated;
        Scan(List<Candidate> candidates, int succeeded, int denied, int failed, boolean truncated) {
            this.candidates = Collections.unmodifiableList(candidates);
            this.channelsSucceeded = succeeded; this.channelsDenied = denied;
            this.channelsFailed = failed; this.truncated = truncated;
        }
    }
    private MusicDiscovery() {}
    public static Scan scan(Context context) {
        PackageManager manager = context.getPackageManager();
        LinkedHashMap<String, Candidate> found = new LinkedHashMap<>();
        int succeeded = 0, denied = 0, failed = 0;
        boolean truncated = false;
        Candidate research = inspect(context, PACKAGE, SERVICE, Origin.research);
        if (research.availability == Availability.denied) denied++;
        else if (research.availability == Availability.failed) failed++;
        else succeeded++;
        if (research.availability != Availability.absent_or_hidden) found.put(research.key(), research);
        String[] actions = { "androidx.media3.session.MediaSessionService", "android.media.browse.MediaBrowserService" };
        Origin[] origins = { Origin.media3, Origin.browser };
        for (int channel = 0; channel < actions.length; channel++) {
            try {
                List<ResolveInfo> services = manager.queryIntentServices(new Intent(actions[channel]), 0);
                succeeded++;
                if (services == null) continue;
                int read = 0;
                for (ResolveInfo info : services) {
                    if (read++ >= MAX_QUERY_ITEMS) { truncated = true; break; }
                    ServiceInfo service = info.serviceInfo;
                    if (service == null || context.getPackageName().equals(service.packageName)
                            || !validName(service.packageName, 255) || !validName(service.name, 512)) continue;
                    String key = service.packageName + "/" + service.name;
                    if (found.containsKey(key)) continue;
                    if (found.size() >= MAX_CANDIDATES) { truncated = true; continue; }
                    found.put(key, inspect(context, service.packageName, service.name, origins[channel]));
                }
            } catch (SecurityException refusal) { denied++; }
            catch (RuntimeException failure) { failed++; }
        }
        return new Scan(new ArrayList<>(found.values()), succeeded, denied, failed, truncated);
    }
    public static Candidate inspect(Context context, String pkg, String service, Origin origin) {
        try {
            PackageManager manager = context.getPackageManager();
            PackageInfo info = manager.getPackageInfo(pkg,
                    PackageManager.GET_SERVICES | PackageManager.GET_SIGNING_CERTIFICATES);
            ApplicationInfo app = info.applicationInfo;
            ServiceInfo target = null;
            if (info.services != null) for (ServiceInfo item : info.services)
                if (service.equals(item.name) && pkg.equals(item.packageName)) target = item;
            int appState = manager.getApplicationEnabledSetting(pkg);
            boolean appEnabled = appState == PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                    || (appState == PackageManager.COMPONENT_ENABLED_STATE_DEFAULT && app != null && app.enabled);
            boolean serviceEnabled = false;
            if (target != null) {
                int state = manager.getComponentEnabledSetting(new ComponentName(pkg, service));
                serviceEnabled = state == PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                        || (state == PackageManager.COMPONENT_ENABLED_STATE_DEFAULT && target.enabled);
            }
            String label = app == null ? pkg : String.valueOf(manager.getApplicationLabel(app));
            if (label.length() > 80) label = label.substring(0, 80);
            Availability availability = target == null ? Availability.unavailable
                    : appEnabled && serviceEnabled ? Availability.visible : Availability.disabled;
            return new Candidate(pkg, service, label, signerSnapshot(info), origin,
                    availability, target != null && target.exported, target != null && target.permission != null);
        } catch (PackageManager.NameNotFoundException missing) {
            return missing(pkg, service, origin, Availability.absent_or_hidden);
        } catch (SecurityException refusal) {
            return missing(pkg, service, origin, Availability.denied);
        } catch (RuntimeException failure) {
            return missing(pkg, service, origin, Availability.failed);
        }
    }
    private static Candidate missing(String pkg, String service, Origin origin, Availability state) {
        return new Candidate(pkg, service, pkg, "", origin, state, false, false);
    }
    private static String signerSnapshot(PackageInfo info) {
        if (info.signingInfo == null) return "";
        Signature[] current = info.signingInfo.getApkContentsSigners();
        if (current == null || current.length == 0 || current.length > 8) return "";
        TreeSet<String> digests = new TreeSet<>();
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            for (Signature signature : current) {
                StringBuilder hex = new StringBuilder(64);
                for (byte value : digest.digest(signature.toByteArray())) {
                    hex.append(Character.forDigit((value >>> 4) & 15, 16));
                    hex.append(Character.forDigit(value & 15, 16));
                }
                digests.add(hex.toString());
            }
        } catch (NoSuchAlgorithmException unavailable) { return ""; }
        StringBuilder snapshot = new StringBuilder();
        for (String digest : digests) { if (snapshot.length() != 0) snapshot.append(','); snapshot.append(digest); }
        return snapshot.toString();
    }
    public static boolean validName(String value, int maximum) {
        return value != null && !value.isEmpty() && value.length() <= maximum && value.matches("[A-Za-z0-9_.$]+");
    }
    public static boolean validSigners(String value) {
        return value != null && value.matches("[0-9a-f]{64}(,[0-9a-f]{64}){0,7}");
    }
}
