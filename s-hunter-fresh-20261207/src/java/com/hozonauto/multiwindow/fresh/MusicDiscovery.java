package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.content.Intent;
import android.content.ComponentName;
import android.content.pm.PackageManager;
import android.content.pm.PackageInfo;
import android.content.pm.ServiceInfo;
import android.content.pm.ResolveInfo;
import android.content.pm.Signature;
import android.media.session.MediaSessionManager;
import android.media.session.MediaController;
import android.os.Handler;
import android.os.Looper;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.lang.reflect.Field;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.Callable;
import java.security.MessageDigest;
import java.util.TreeSet;
import java.util.LinkedHashMap;

/** Read-only view of the OEM media chain used by route A. */
public final class MusicDiscovery {
    public static final String RESEARCH_COMMIT = "route-a-oem-media-chain";
    public static final String PACKAGE = "oem";
    public static final String SERVICE = "com.hozonauto.netahome.dockcard.media.MediaManager";
    private static final String OEM_SIGNER = "oem";
    public static final int MAX_CANDIDATES = 64;
    public static final String SYSTEM_SESSION = "@system-session";
    private static final String HELPER = "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper";

    public enum Origin { oem, media3, legacy, system }
    public enum Availability { visible, disabled, unavailable, absent_or_hidden, denied, failed }

    public static final class Candidate {
        public final String packageName, service, label, signers;
        public final Origin origin;
        public final Availability availability;
        public final boolean exported, permissionRequired;

        Candidate(String pkg, String service, String label, String signers, Origin origin,
                Availability availability, boolean exported, boolean permissionRequired) {
            this.packageName = pkg;
            this.service = service;
            this.label = label;
            this.signers = signers;
            this.origin = origin;
            this.availability = availability;
            this.exported = exported;
            this.permissionRequired = permissionRequired;
        }

        public String key() { return packageName + "/" + service; }
    }

    public static final class Scan {
        public final List<Candidate> candidates;
        public final int channelsSucceeded, channelsDenied, channelsFailed;
        public final boolean truncated;

        Scan(List<Candidate> candidates, int succeeded, int denied, int failed, boolean truncated) {
            this.candidates = Collections.unmodifiableList(candidates);
            this.channelsSucceeded = succeeded;
            this.channelsDenied = denied;
            this.channelsFailed = failed;
            this.truncated = truncated;
        }
    }

    private MusicDiscovery() {}

    private static Scan scanOem(Context context) {
        FutureTask<List<Candidate>> task = new FutureTask<>(new Callable<List<Candidate>>() {
            public List<Candidate> call() throws Exception {
            ArrayList<Candidate> candidates = new ArrayList<>();
            Object helper = Class.forName(HELPER).getMethod("getInstance").invoke(null);
            Field field = helper.getClass().getDeclaredField("iconList");
            field.setAccessible(true);
            Object value = field.get(helper);
            if (!(value instanceof List)) throw new IllegalStateException("source list");
            for (Object bean : (List<?>) value) {
                int source = ((Number) bean.getClass().getMethod("getMediaSource").invoke(bean)).intValue();
                if (source < 1 || source > 8) continue;
                String label = String.valueOf(bean.getClass().getMethod("getSourceName").invoke(bean));
                candidates.add(new Candidate(PACKAGE, SERVICE + "#" + source, label, OEM_SIGNER,
                        Origin.oem, Availability.visible, true, false));
            }
            return candidates;
            }
        });
        try {
            if (Looper.myLooper() == Looper.getMainLooper()) task.run();
            else if (!new Handler(Looper.getMainLooper()).post(task))
                return new Scan(new ArrayList<>(), 0, 0, 1, false);
            return new Scan(task.get(2, TimeUnit.SECONDS), 1, 0, 0, false);
        } catch (Exception failure) {
            task.cancel(false);
            return new Scan(new ArrayList<>(), 0, 0, 1, false);
        }
    }

    public static Scan scan(Context context) {
        Scan oem = scanOem(context);
        LinkedHashMap<String, Candidate> found = new LinkedHashMap<>();
        for (Candidate candidate : oem.candidates) found.put(candidate.key(), candidate);
        int succeeded = oem.channelsSucceeded, denied = oem.channelsDenied, failed = oem.channelsFailed;
        boolean truncated = false;
        try {
            List<ResolveInfo> services = context.getPackageManager().queryIntentServices(
                    new Intent("android.media.browse.MediaBrowserService"), PackageManager.MATCH_DISABLED_COMPONENTS);
            for (ResolveInfo value : services) {
                ServiceInfo service = value.serviceInfo;
                if (service == null || context.getPackageName().equals(service.packageName)) continue;
                if (found.size() >= MAX_CANDIDATES) { truncated = true; break; }
                Candidate candidate = inspect(context, service.packageName, service.name, Origin.legacy);
                found.put(candidate.key(), candidate);
            }
            succeeded++;
        } catch (SecurityException unavailable) { denied++; }
        catch (RuntimeException unavailable) { failed++; }
        if (context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL") == PackageManager.PERMISSION_GRANTED) {
            try {
                MediaSessionManager manager = (MediaSessionManager) context.getSystemService(Context.MEDIA_SESSION_SERVICE);
                if (manager != null) for (MediaController session : manager.getActiveSessions(null)) {
                    if (context.getPackageName().equals(session.getPackageName())) continue;
                    if (found.size() >= MAX_CANDIDATES) { truncated = true; break; }
                    Candidate candidate = inspect(context, session.getPackageName(), SYSTEM_SESSION, Origin.system);
                    found.put(candidate.key(), candidate);
                }
                succeeded++;
            } catch (SecurityException unavailable) { denied++; }
            catch (RuntimeException unavailable) { failed++; }
        } else denied++;
        return new Scan(new ArrayList<>(found.values()), succeeded, denied, failed, truncated);
    }

    public static Origin protocol(Context context, Candidate candidate) {
        return candidate != null && candidate.origin == Origin.oem ? Origin.oem : null;
    }

    public static Candidate inspect(Context context, String pkg, String service, Origin origin) {
        if (origin == Origin.oem && PACKAGE.equals(pkg)) {
            for (Candidate candidate : scanOem(context).candidates)
                if (candidate.service.equals(service)) return candidate;
        } else if (origin == Origin.legacy || origin == Origin.system) {
            try {
                PackageManager manager = context.getPackageManager();
                PackageInfo info = manager.getPackageInfo(pkg, PackageManager.GET_SIGNING_CERTIFICATES);
                String signers = signers(context, pkg);
                String label = String.valueOf(manager.getApplicationLabel(info.applicationInfo));
                boolean exported = true, permission = false;
                Availability state = info.applicationInfo.enabled ? Availability.visible : Availability.disabled;
                if (origin == Origin.legacy) {
                    ServiceInfo declared = manager.getServiceInfo(new ComponentName(pkg, service), PackageManager.MATCH_DISABLED_COMPONENTS);
                    boolean browser = false;
                    for (ResolveInfo item : manager.queryIntentServices(new Intent("android.media.browse.MediaBrowserService")
                            .setPackage(pkg), PackageManager.MATCH_DISABLED_COMPONENTS))
                        if (item.serviceInfo != null && service.equals(item.serviceInfo.name)) browser = true;
                    exported = declared.exported;
                    permission = declared.permission != null && !declared.permission.isEmpty();
                    if (!browser || !exported) state = Availability.unavailable;
                    else if (!declared.enabled) state = Availability.disabled;
                    else if (permission && context.checkSelfPermission(declared.permission) != PackageManager.PERMISSION_GRANTED)
                        state = Availability.denied;
                } else if (!SYSTEM_SESSION.equals(service)) state = Availability.unavailable;
                else if (context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL") != PackageManager.PERMISSION_GRANTED)
                    state = Availability.denied;
                if (signers.isEmpty()) state = Availability.unavailable;
                return new Candidate(pkg, service, label.length() > 120 ? label.substring(0, 120) : label,
                        signers, origin, state, exported, permission);
            } catch (PackageManager.NameNotFoundException absent) {
                return missing(pkg, service, Availability.absent_or_hidden);
            } catch (SecurityException denied) { return missing(pkg, service, Availability.denied); }
            catch (RuntimeException failed) { return missing(pkg, service, Availability.failed); }
        }
        return missing(pkg, service, Availability.unavailable);
    }

    private static Candidate missing(String pkg, String service, Availability state) {
        return new Candidate(pkg == null ? PACKAGE : pkg, service == null ? SERVICE : service,
                PACKAGE.equals(pkg) ? "旧音源记录（请重新选择具体音源）" : pkg,
                "", Origin.oem, state, false, false);
    }

    public static boolean validName(String value, int maximum) {
        return value != null && !value.isEmpty() && value.length() <= maximum;
    }

    public static int source(Candidate candidate) {
        if (candidate == null || candidate.origin != Origin.oem || !PACKAGE.equals(candidate.packageName)
                || !candidate.service.startsWith(SERVICE + "#")) return -1;
        try {
            int source = Integer.parseInt(candidate.service.substring(SERVICE.length() + 1));
            return source >= 1 && source <= 8 ? source : -1;
        } catch (NumberFormatException invalid) { return -1; }
    }

    public static boolean validSigners(String value) {
        return OEM_SIGNER.equals(value) || value != null && value.matches("(?i)[0-9a-f]{64}([,;][0-9a-f]{64})*");
    }

    public static String signers(Context context, String pkg) {
        try {
            PackageInfo info = context.getPackageManager().getPackageInfo(pkg, PackageManager.GET_SIGNING_CERTIFICATES);
            if (info.signingInfo == null) return "";
            Signature[] values = info.signingInfo.getApkContentsSigners();
            if (values == null || values.length == 0) return "";
            TreeSet<String> fingerprints = new TreeSet<>();
            for (Signature signature : values) {
                byte[] digest = MessageDigest.getInstance("SHA-256").digest(signature.toByteArray());
                StringBuilder text = new StringBuilder();
                for (byte value : digest) text.append(String.format(java.util.Locale.ROOT, "%02x", value & 255));
                fingerprints.add(text.toString());
            }
            StringBuilder result = new StringBuilder();
            for (String fingerprint : fingerprints) {
                if (result.length() > 0) result.append(';');
                result.append(fingerprint);
            }
            return result.toString();
        } catch (Exception unavailable) { return ""; }
    }
}
