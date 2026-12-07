package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.content.ComponentName;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ServiceInfo;
import static com.hozonauto.multiwindow.fresh.Diagnostic.*;

/** Read-only facts for the fixed public research target, not a product candidate/identity policy.
 * No connection, controller, token, launch, transport command, or persistence is created here.
 * Not wired into the card until the discovery/addition contract is frozen.
 */
public final class MusicDiscovery {
    public static final String RESEARCH_COMMIT = "7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5";
    public static final String PACKAGE = "io.neta.music";
    public static final String SERVICE = "io.neta.music.playback.PlaybackService";
    public enum Availability { visible, absent_or_hidden, denied, failed }
    public static final class Snapshot {
        public final Availability availability;
        public final boolean applicationEnabled;
        public final boolean serviceDeclared;
        public final boolean serviceEnabled;
        public final boolean serviceExported;
        public final boolean requiresPermission;
        // Discovery never establishes the installed signing identity or a control capability.
        public final boolean identityVerified = false;
        public final boolean connected = false;
        private Snapshot(Availability availability, boolean appEnabled, boolean declared,
                boolean enabled, boolean exported, boolean permission) {
            this.availability = availability;
            this.applicationEnabled = appEnabled;
            this.serviceDeclared = declared;
            this.serviceEnabled = enabled;
            this.serviceExported = exported;
            this.requiresPermission = permission;
        }
    }

    private MusicDiscovery() {}

    /** Must be called by a future explicit discovery operation, never an autoplay probe. */
    public static Snapshot inspect(Context context) {
        record(Module.music_source, Feature.directory, Event.discovery_start, Result.requested,
                Reason.none, Source.music, -1, -1, -1, -1, 0);
        try {
            PackageManager manager = context.getPackageManager();
            PackageInfo info = manager.getPackageInfo(PACKAGE, PackageManager.GET_SERVICES);
            ApplicationInfo app = info.applicationInfo;
            boolean enabled = app != null && app.enabled;
            ServiceInfo target = null;
            if (info.services != null) for (ServiceInfo service : info.services) {
                if (SERVICE.equals(service.name) && PACKAGE.equals(service.packageName)) target = service;
            }
            boolean componentEnabled = false;
            if (target != null) {
                int state = manager.getComponentEnabledSetting(new ComponentName(PACKAGE, SERVICE));
                componentEnabled = state == PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                        || (state == PackageManager.COMPONENT_ENABLED_STATE_DEFAULT && target.enabled);
            }
            Snapshot snapshot = new Snapshot(Availability.visible, enabled, target != null,
                    componentEnabled, target != null && target.exported,
                    target != null && target.permission != null);
            record(Module.music_source, Feature.directory, Event.discovery_end, Result.observed,
                    Reason.contract_pending, Source.music, -1, -1, -1, -1, 1);
            return snapshot;
        } catch (PackageManager.NameNotFoundException absentOrHidden) {
            return missing(Availability.absent_or_hidden, Reason.package_unavailable);
        } catch (SecurityException denied) {
            return missing(Availability.denied, Reason.permission_denied);
        } catch (RuntimeException failed) {
            return missing(Availability.failed, Reason.component_unavailable);
        }
    }

    private static Snapshot missing(Availability availability, Reason reason) {
        record(Module.music_source, Feature.directory, Event.discovery_end, Result.unknown,
                reason, Source.music, -1, -1, -1, -1, 0);
        return new Snapshot(availability, false, false, false, false, false);
    }
}
