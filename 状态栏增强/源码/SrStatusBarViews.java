package com.hozonauto.systemui.sr;

import android.content.Context;
import android.content.res.Configuration;
import android.database.ContentObserver;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/** EP32/121 hierarchy and layout policy; the OEM four-argument callback stays intact. */
public final class SrStatusBarViews {
    private static final String TAG = "SREp32Views";
    private static final String PRIMARY = "primaryShowing";
    private static final int CONTAINER = 0x7f0a0045;
    private static final int ACC = 0x7f0a0159;
    private static final int CC = 0x7f0a0160;
    private static final int PILOT = 0x7f0a016f;
    private static final int ADAS = 0x7f0a015b;
    private static final int CLOCK = 0x7f0a0161;
    private static final int LEFT = 0x7f0a01e9;
    private static final int DRIVE = 0x7f0a0165;
    private static final int BATTERY = 0x7f0a015e;
    private static final int SPEED_LIMIT = View.generateViewId();
    private static final int ACC_ARROW = View.generateViewId();
    private static final int TSR_SIGN = View.generateViewId();
    // Weak values also matter: an owner holds its clock, so a strong value would keep the weak key alive.
    private static final WeakHashMap<View, WeakReference<ObservedContainer>> CLOCK_OWNERS = new WeakHashMap<>();

    private SrStatusBarViews() {}

    /** Only our landscape ACC uses the OEM131 54px reference text geometry. */
    public static void drawAccText(View view, Canvas canvas, String text, Paint paint) {
        float scale = 0f;
        ObservedContainer owned = null;
        int width = view.getWidth(), height = view.getHeight();
        if (view.getParent() instanceof ObservedContainer) {
            ObservedContainer owner = (ObservedContainer) view.getParent();
            if (owner.acc == view && owner.ready && !owner.failed
                    && view.getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE
                    && width > 0 && height > 0) {
                scale = Math.min(width, height) / 54f;
                owned = owner;
            }
        }
        if (scale <= 0f) {
            noteAccDraw(view, text, paint, 0f, 42f, 54f, Float.NaN);
            canvas.drawText(text, 42f, 54f, paint);
            return;
        }
        paint = srAccPaint(owned, paint);
        float originalTextSize = paint.getTextSize();
        int originalColor = paint.getColor();
        try {
            paint.setTextSize(31.5f * scale);
            if (owned.accColorValid) paint.setColor(owned.accTextColor);
            float baseline = srAccBaseline(owned, paint, height, Math.min(width, height), scale,
                    (height - Math.min(width, height)) / 2f + 30f * scale);
            noteAccDraw(view, text, paint, scale, width / 2f, baseline, originalTextSize);
            canvas.drawText(text, width / 2f, baseline, paint);
        } finally {
            paint.setTextSize(originalTextSize);
            paint.setColor(originalColor);
        }
    }

    // Separate Paint: never change the OEM font, weight or portrait rendering.
    private static Paint srAccPaint(ObservedContainer owner, Paint original) {
        if (owner.srAccTypeface == null) return original;
        if (owner.srAccDigits == null) owner.srAccDigits = new Paint(original);
        else owner.srAccDigits.set(original);
        Paint digits = owner.srAccDigits;
        digits.setTypeface(owner.srAccTypeface);
        digits.setFakeBoldText(false);
        digits.setAntiAlias(true);
        digits.setSubpixelText(true);
        digits.setTextSkewX(0f);
        digits.setTextScaleX(1f);
        digits.setTextAlign(Paint.Align.CENTER);
        return digits;
    }

    private static float srAccBaseline(ObservedContainer owner, Paint digits,
                                       int height, int side, float scale, float fallback) {
        if (owner.srAccTypeface == null) return fallback;
        Paint.FontMetrics metrics = digits.getFontMetrics();
        // SR: center/noFontPadding, 54px digit row in a 72px block. Scale by 54/72.
        // Row=40.5px; font=42*0.75=31.5px. Slot/battery geometry stays unchanged.
        return (height - side) / 2f + 20.25f * scale - (metrics.ascent + metrics.descent) / 2f;
    }


    /** Read the temporary Paint before its finally restoration; diagnostics never own UI state. */
    private static void noteAccDraw(View view, String text, Paint paint, float scale,
                                    float x, float baseline, float originalTextSize) {
        try {
            ObservedContainer owner = view.getParent() instanceof ObservedContainer
                    ? (ObservedContainer) view.getParent() : null;
            SrStatusBarLog.accDraw(view, text, paint, owner, owner == null ? null : owner.acc,
                    owner != null && owner.ready, owner != null && owner.failed,
                    originalTextSize, scale, x, baseline);
        } catch (Throwable error) { SrStatusBarLog.failure("ACC_DRAW_DIAGNOSTIC", error); }
    }

    public static void ensure(ViewGroup root) {
        ObservedContainer added = null;
        try {
            SrStatusBarLog.event("ensure.enter:" + System.identityHashCode(root),
                    "root=" + SrStatusBarLog.view(root));
            Class<?> props = Class.forName("android.os.SystemProperties");
            String code = (String) props.getMethod("get", String.class)
                    .invoke(null, "ro.hozon.car.code");
            if (!"5".equals(code)) {
                SrStatusBarLog.event("ensure.skip:" + System.identityHashCode(root), "reason=car-code-not-5");
                return;
            }
            View existing = root.findViewById(CONTAINER);
            if (existing != null) {
                SrStatusBarLog.event("ensure.existing:" + System.identityHashCode(root),
                        "ours=" + (existing instanceof ObservedContainer) + " view=" + SrStatusBarLog.view(existing));
                if (existing instanceof ObservedContainer) ((ObservedContainer) existing).refresh();
                return;
            }
            for (int id : new int[]{ACC, CC, PILOT, ADAS}) {
                if (root.findViewById(id) != null)
                    throw new IllegalStateException("partial OEM hierarchy id=" + id);
            }
            View left = root.findViewById(LEFT);
            View drive = root.findViewById(DRIVE);
            View battery = root.findViewById(BATTERY);
            View clock = root.findViewById(CLOCK);
            SrStatusBarLog.event("ensure.left:" + System.identityHashCode(root), SrStatusBarLog.view(left));
            SrStatusBarLog.event("ensure.drive:" + System.identityHashCode(root), SrStatusBarLog.view(drive));
            SrStatusBarLog.event("ensure.battery:" + System.identityHashCode(root), SrStatusBarLog.view(battery));
            if (!(left instanceof LinearLayout) || drive == null || battery == null || clock == null
                    || drive.getParent() != left || battery.getParent() != left
                    || ((LinearLayout) left).getOrientation() != LinearLayout.HORIZONTAL
                    || !(drive.getLayoutParams() instanceof LinearLayout.LayoutParams)
                    || !(battery.getLayoutParams() instanceof LinearLayout.LayoutParams))
                throw new IllegalStateException("unsupported EP32 left hierarchy");
            added = new ObservedContainer((LinearLayout) left, drive, battery, clock);
            added.install();
            SrStatusBarLog.event("ensure.installed:" + System.identityHashCode(root), SrStatusBarLog.view(added));
            SrStatusBarLog.ssSystemLog(Log.INFO, "sr", TAG, "INSERTED build=ep32-left-layout-r2 slots=speedlimit,acc,accarrow,cc,pilot,adas initially=hidden", null);
        } catch (Throwable error) {
            SrStatusBarLog.failure("INSERT_FAILED", error);
            if (added != null) {
                try { added.rollback(); }
                catch (Throwable rollbackError) {
                    SrStatusBarLog.failure("ROLLBACK_FAILED", rollbackError);
                    SrStatusBarLog.ssSystemLog(Log.ERROR, "sr", TAG, "ROLLBACK_FAILED", rollbackError);
                }
            }
            SrStatusBarLog.ssSystemLog(Log.ERROR, "sr", TAG, "INSERT_FAILED; no layout policy installed", error);
        }
    }

    /** The ten legacy ADAS calls retain their source even while the clock/root is temporarily detached. */
    public static void setAdasClockVisibility(View clock, int visibility) {
        ObservedContainer container = clockOwner(clock);
        if (container == null) {
            clock.setVisibility(visibility);
            return;
        }
        container.recordClockRequest(true, visibility);
        if (!container.clockPolicyActive || !container.ready || container.failed)
            container.writeClock(visibility, "legacy.inactive");
        // Active ADAS policy is applied once at the runnable's exit, from the final slot visibilities.
    }

    /** The OEM Clock override calls this exactly once, then calls its original superclass setter. */
    public static int resolveOemClockVisibility(View clock, int visibility) {
        ObservedContainer owner = clockOwner(clock);
        if (owner == null || owner.clockInternalWrite) return visibility;
        owner.recordClockRequest(false, visibility);
        boolean hide = owner.wantsClockHidden() && visibility == View.VISIBLE;
        owner.clockHiddenByEnhancement = hide;
        // Preserve GONE, INVISIBLE and unrecognised raw API values; never promote them to INVISIBLE.
        return hide ? View.INVISIBLE : visibility;
    }

    private static ObservedContainer clockOwner(View clock) {
        synchronized (CLOCK_OWNERS) {
            WeakReference<ObservedContainer> reference = CLOCK_OWNERS.get(clock);
            ObservedContainer owner = reference == null ? null : reference.get();
            if (reference != null && owner == null) CLOCK_OWNERS.remove(clock);
            return owner;
        }
    }

    private static void registerClock(ObservedContainer owner) {
        synchronized (CLOCK_OWNERS) {
            WeakReference<ObservedContainer> reference = CLOCK_OWNERS.get(owner.clock);
            ObservedContainer previous = reference == null ? null : reference.get();
            if (previous != null && previous != owner)
                throw new IllegalStateException("clock already owned");
            CLOCK_OWNERS.put(owner.clock, new WeakReference<>(owner));
        }
    }

    private static void unregisterClock(ObservedContainer owner) {
        synchronized (CLOCK_OWNERS) {
            WeakReference<ObservedContainer> reference = CLOCK_OWNERS.get(owner.clock);
            if (reference != null && reference.get() == owner) CLOCK_OWNERS.remove(owner.clock);
        }
    }

    /** The producer replays the real frame only after this same effective eligibility is projected. */
    public static void onDisplayPermissionChanged(ViewGroup root) {
        ObservedContainer owner = find(root);
        if (owner == null || !owner.ready || owner.failed) return;
        owner.readPrimary();
        owner.refresh();
    }

    public static void refresh(ViewGroup root) {
        if (SrVehicleAdasProducer.currentVersion() >= 0) return;
        ObservedContainer container = find(root);
        if (container != null) container.refresh();
        else SrStatusBarLog.event("refresh.missing:" + System.identityHashCode(root),
                "container=" + SrStatusBarLog.view(root.findViewById(CONTAINER)));
    }

    public static void onAdasReceived(ViewGroup root, String type, String status, int speed, Boolean visible) {
        SrVehicleAdasProducer.observeRoadLimit(root, type, status, speed, visible);
        SrStatusBarLog.adas("window.received", root, type, status, speed, visible);
    }

    public static void onAdasDispatched(ViewGroup root, boolean posted) {
        SrStatusBarLog.event("window.dispatch:" + System.identityHashCode(root), "handlerPosted=" + posted);
    }

    static void signDrawn(ImageView sign, String type, int value) {
        try {
            if (!(sign.getParent() instanceof ObservedContainer)) return;
            ObservedContainer owner = (ObservedContainer) sign.getParent();
            android.graphics.Rect bounds = new android.graphics.Rect();
            boolean visible = sign.getLocalVisibleRect(bounds);
            long version = sign == owner.tsr ? owner.prohibitVersion : owner.speedVersion;
            owner.note("sign.draw." + type, "version=" + version + " generation=" + owner.layoutGeneration
                    + " value=" + value + " drawable=" + (sign.getDrawable() != null)
                    + " width=" + sign.getWidth() + " height=" + sign.getHeight() + " shown=" + sign.isShown()
                    + " clipped=" + (!visible || bounds.width() < sign.getWidth() || bounds.height() < sign.getHeight()));
        } catch (Throwable error) { SrStatusBarLog.failure("SIGN_DRAW_OBSERVATION", error); }
    }

    public static boolean isIndependentUiReady(ViewGroup root) {
        ObservedContainer owner = find(root);
        return owner != null && owner.ready && !owner.failed;
    }

    public static void onWindowReady(ViewGroup root) {
        try {
            SrStatusBarLog.event("window.ready:" + System.identityHashCode(root),
                    "onFinishInflateExit container=" + SrStatusBarLog.view(root.findViewById(CONTAINER)));
            SrVehicleAdasProducer.onUiReady(root);
        } catch (Throwable error) { SrStatusBarLog.failure("READY_DIAGNOSTIC", error); }
    }

    public static void onAdasApplied(ViewGroup root, String type, String status, int speed, Boolean visible) {
        try {
            ObservedContainer owner = find(root);
            if (owner != null) {
                if ("container".equals(type) && SrVehicleAdasProducer.currentVersion() >= 0) owner.refresh();
                owner.onOemApplied(type, status);
            }
            SrStatusBarLog.adas("window.applied", root, type, status, speed, visible);
            SrStatusBarLog.event("window.slots:" + System.identityHashCode(root),
                    "container=" + SrStatusBarLog.view(root.findViewById(CONTAINER))
                    + " slots(acc,cc,pilot,adas)=" + visibility(root, ACC) + "," + visibility(root, CC)
                    + "," + visibility(root, PILOT) + "," + visibility(root, ADAS));
        } catch (Throwable error) { SrStatusBarLog.failure("APPLIED_DIAGNOSTIC", error); }
    }

    /** Called exactly once inside the existing OEM runnable, before its old type dispatch. */
    public static boolean applyExtendedSnapshot(ViewGroup root, String type, String status, int speed, Boolean visible) {
        if ("type_tsrprohibit".equals(type)) {
            ObservedContainer tsrOwner = find(root);
            if (tsrOwner != null && tsrOwner.ready && !tsrOwner.failed) {
                try {
                    long version = SrVehicleAdasProducer.currentVersion();
                    boolean accepted = tsrOwner.tsr.applySnapshot(status, speed, visible);
                    if (accepted) tsrOwner.prohibitVersion = version;
                    tsrOwner.note(accepted ? "tsr.accept" : "tsr.reject", "status=" + status + " speed=" + speed
                            + " visible=" + visible + " version=" + version);
                } catch (RuntimeException error) {
                    tsrOwner.prohibitVersion = -1;
                    tsrOwner.tsr.applySnapshot("tsr1;v=u", -1, Boolean.FALSE);
                    SrStatusBarLog.failure("TSR_APPLY_FAILED", error);
                }
            } else {
                SrStatusBarLog.event("tsr.skip:" + System.identityHashCode(root), "reason=no-active-owner version="
                        + SrVehicleAdasProducer.currentVersion());
            }
            return true;
        }
        ObservedContainer ccOwner = find(root);
        if (ccOwner != null && ccOwner.ready && !ccOwner.failed) {
            if ("type_acc".equals(type) && Boolean.TRUE.equals(visible)) ccOwner.ccRequestedVisible = false;
            if ("type_cc".equals(type)) {
                ccOwner.rememberCc(status, speed, visible);
                if (root.getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE) {
                    ccOwner.projectCcOrientation();
                    return true; // OEM131 ignores CC in landscape; do not mutate the ACC slot.
                }
            }
        }
        if (!"type_speedlimit".equals(type) && !"type_accarrow".equals(type)) return false;
        ObservedContainer owner = find(root);
        if (owner == null || !owner.ready || owner.failed) {
            SrStatusBarLog.event("extended.skip:" + System.identityHashCode(root), "type=" + type + " reason=no-active-owner");
            return true;
        }
        try {
            owner.deliveryVersion = SrVehicleAdasProducer.currentVersion();
            boolean accepted;
            if ("type_speedlimit".equals(type)) {
                accepted = owner.speedLimit.applySnapshot(status, speed, visible);
                if (accepted) owner.speedVersion = owner.deliveryVersion;
            } else {
                boolean direction = "accarrow_up".equals(status) || "accarrow_down".equals(status);
                accepted = speed == -1 && visible != null
                        && (direction || (!visible.booleanValue() && status == null));
                if (accepted) {
                    owner.arrowStatus = status;
                    owner.arrowRequestedVisible = visible.booleanValue();
                    owner.projectExtendedVisibility();
                    owner.applyOwnedVisuals();
                }
            }
            owner.note(accepted ? "extended.accept" : "extended.reject", "type=" + type
                    + " status=" + status + " speed=" + speed + " visible=" + visible
                    + " limit=" + owner.speedLimit.limitSpeed + " camera=" + owner.speedLimit.camera
                    + " exceed=" + owner.speedLimit.exceed + " version=" + owner.deliveryVersion);
        } catch (RuntimeException error) { owner.disable("EXTENDED_APPLY_FAILED", error); }
        return true;
    }

    public static void onSkinApplied(ViewGroup root) {
        ObservedContainer owner = find(root);
        if (owner == null || !owner.ready || owner.failed) return;
        try { owner.reloadVisuals(); owner.firstFrame(); }
        catch (RuntimeException error) { owner.disable("SKIN_APPLY_FAILED", error); }
    }

    static Drawable visualDrawable(Context context, String name) {
        int id = context.getResources().getIdentifier(name, "drawable", context.getPackageName());
        if (id == 0) throw new IllegalStateException("missing owned drawable " + name);
        return context.getDrawable(id);
    }

    private static Drawable oemDrawable(Context context, String name) {
        int id = context.getResources().getIdentifier(name, "mipmap", context.getPackageName());
        if (id == 0) throw new IllegalStateException("missing OEM drawable " + name);
        try {
            return (Drawable) Class.forName("skin.support.content.res.SkinCompatResources")
                    .getMethod("getDrawable", Context.class, int.class).invoke(null, context, id);
        } catch (Exception error) { throw new IllegalStateException("OEM skin drawable", error); }
    }

    private static int visibility(View root, int id) {
        View view = root.findViewById(id);
        return view == null ? -1 : view.getVisibility();
    }

    private static ObservedContainer find(View root) {
        View view = root.findViewById(CONTAINER);
        return view instanceof ObservedContainer ? (ObservedContainer) view : null;
    }

    private static ImageView createOemImage(Context context, String name) throws Exception {
        return (ImageView) Class.forName(name).getConstructor(Context.class).newInstance(context);
    }

    private static int dimen(Context context, String name) {
        int id = context.getResources().getIdentifier(name, "dimen", context.getPackageName());
        if (id == 0) throw new IllegalStateException("missing target dimension " + name);
        return context.getResources().getDimensionPixelSize(id);
    }

    private static final class ObservedContainer extends RelativeLayout implements Runnable, ViewTreeObserver.OnPreDrawListener {
        final LinearLayout left, driveContainer;
        final ImageView acc;
        final ImageView arrow, pilot, fault;
        final SrSpeedLimitView speedLimit;
        final SrTsrSignView tsr;
        Context visualContext;
        Context srVisualContext;
        String srBuiltInSuffix;
        Typeface srAccTypeface;
        Paint srAccDigits;
        int srAccIdleColor, srAccActiveColor;
        boolean night, accColorValid;
        boolean arrowRequestedVisible;
        boolean ccLandscape;
        Boolean ccRequestedVisible;
        String ccStatus;
        int ccSpeed = -1;
        int accTextColor;
        String accStatus, pilotStatus, arrowStatus;
        final View drive, battery, clock;
        final int driveIndex, driveVisibility;
        int latestNormalClockVisibility, latestLegacyClockVisibility, latestOemClockVisibility;
        boolean hasNormalClockRequest, hasLegacyClockRequest, hasOemClockRequest;
        boolean latestOemWasLegacy, clockHiddenByEnhancement, clockPolicyActive, clockInternalWrite;
        long clockRequestSequence, normalClockSequence, legacyClockSequence;
        final LinearLayout.LayoutParams originalDrive, originalBattery;
        LinearLayout.LayoutParams normalBattery;
        final ContentObserver primaryObserver;
        boolean ready, registered, failed;
        boolean primaryShowing;
        int primaryRaw = -1;
        boolean containerRequested;
        long layoutGeneration;
        long deliveryVersion = -1;
        long speedVersion = -1, prohibitVersion = -1;
        ViewTreeObserver pendingFrame;

        void note(String phase, String detail) {
            SrStatusBarLog.event(phase + ":" + System.identityHashCode(this), detail);
        }

        void firstFrame() {
            try {
                if (!ready || failed || !isAttachedToWindow()) return;
                ViewTreeObserver observer = getViewTreeObserver();
                if (pendingFrame == observer || !observer.isAlive()) return;
                cancelFrame();
                observer.addOnPreDrawListener(this);
                pendingFrame = observer;
            } catch (Throwable error) { SrStatusBarLog.failure("BOUNDS_SCHEDULE", error); }
        }

        void cancelFrame() {
            ViewTreeObserver observer = pendingFrame;
            pendingFrame = null;
            if (observer != null && observer.isAlive()) observer.removeOnPreDrawListener(this);
        }

        @Override public boolean onPreDraw() {
            cancelFrame();
            run();
            return true;
        }

        @Override public void run() {
            try {
                if (!ready || failed || !isAttachedToWindow()) return;
                note("sign.layout", "version=" + deliveryVersion + " generation=" + layoutGeneration
                        + " speedVersion=" + speedVersion + " prohibitVersion=" + prohibitVersion
                        + " stage=pre-draw strip=" + getVisibility() + " speed=" + speedLimit.limitSpeed
                        + " speedVis=" + speedLimit.getVisibility() + " speedSize=" + speedLimit.getWidth() + "x" + speedLimit.getHeight()
                        + " prohibit=" + tsr.signCode() + " prohibitVis=" + tsr.getVisibility()
                        + " prohibitSize=" + tsr.getWidth() + "x" + tsr.getHeight() + " night=" + night);
                note("frame.container", SrStatusBarLog.view(this));
                note("frame.left", SrStatusBarLog.view(left));
                note("frame.drive", SrStatusBarLog.view(driveContainer));
                note("frame.battery", SrStatusBarLog.view(battery));
                note("frame.clock", SrStatusBarLog.view(clock));
                note("frame.acc", SrStatusBarLog.view(acc));
                note("frame.cc", SrStatusBarLog.view(findViewById(CC)));
                note("frame.speedlimit", SrStatusBarLog.view(speedLimit));
                note("frame.accarrow", SrStatusBarLog.view(arrow));
                captureFinalLayout();
            } catch (Throwable error) { SrStatusBarLog.failure("BOUNDS_CAPTURE", error); }
        }

        void captureFinalLayout() {
            note("frame.final", "generation=" + layoutGeneration + " raw=" + primaryRaw + " effectiveAdas=" + primaryShowing
                    + " requested=" + containerRequested + " effective=" + getVisibility()
                    + " validSlotCount=" + (getVisibility() == VISIBLE ? visibleSlotCount() : 0)
                    + " childOrder(battery,strip)=" + left.indexOfChild(battery) + "," + left.indexOfChild(this)
                    + " battery=" + SrStatusBarLog.view(battery)
                    + " pilot=" + SrStatusBarLog.view(pilot)
                    + " adas=" + SrStatusBarLog.view(fault)
                    + " tsr=" + SrStatusBarLog.view(tsr));
        }

        ObservedContainer(LinearLayout left, View drive, View battery, View clock) throws Exception {
            super(left.getContext());
            this.left = left;
            this.drive = drive;
            this.battery = battery;
            this.clock = clock;
            driveIndex = left.indexOfChild(drive);
            if (driveIndex >= left.indexOfChild(battery))
                throw new IllegalStateException("unsupported left child order");
            driveVisibility = drive.getVisibility();
            latestNormalClockVisibility = latestLegacyClockVisibility = latestOemClockVisibility = clock.getVisibility();
            originalDrive = new LinearLayout.LayoutParams((LinearLayout.LayoutParams) drive.getLayoutParams());
            originalBattery = new LinearLayout.LayoutParams((LinearLayout.LayoutParams) battery.getLayoutParams());
            normalBattery = new LinearLayout.LayoutParams(originalBattery);
            driveContainer = new LinearLayout(getContext());
            primaryObserver = new PrimaryObserver(this);
            setId(CONTAINER);
            setVisibility(GONE);
            setClickable(false);
            setFocusable(false);
            speedLimit = new SrSpeedLimitView(getContext());
            addSlot(speedLimit, SPEED_LIMIT);
            acc = createOemImage(getContext(), "com.hozonauto.systemui.statusbar.AccView");
            addSlot(acc, ACC);
            arrow = createOemImage(getContext(), "androidx.appcompat.widget.AppCompatImageView");
            addSlot(arrow, ACC_ARROW);
            arrow.setVisibility(GONE);
            addSlot(createOemImage(getContext(), "com.hozonauto.systemui.statusbar.CcView"), CC);
            pilot = createOemImage(getContext(), "androidx.appcompat.widget.AppCompatImageView");
            addSlot(pilot, PILOT);
            fault = createOemImage(getContext(), "androidx.appcompat.widget.AppCompatImageView");
            addSlot(fault, ADAS);
            tsr = new SrTsrSignView(getContext());
            addSlot(tsr, TSR_SIGN);
            tsr.projectVisibility();
            configureSlots();
            reloadVisuals();
            // Validate every resource before moving any OEM view.
            dimen(getContext(), "px_42");
            dimen(getContext(), "px_6");
        }

        void addSlot(ImageView view, int id) {
            view.setId(id);
            view.setScaleType(ImageView.ScaleType.FIT_CENTER);
            view.setVisibility(INVISIBLE);
            view.setClickable(false);
            view.setFocusable(false);
            addView(view);
        }

        void configureSlots() {
            int size = dimen(getContext(), "px_18"), gap = dimen(getContext(), "px_3");
            int lead = dimen(getContext(), "px_4");
            int normalStart = dimen(getContext(), "px_26"), normalTop = dimen(getContext(), "px_8");
            for (int id : new int[]{SPEED_LIMIT, ACC, CC, ACC_ARROW, PILOT, ADAS, TSR_SIGN}) {
                RelativeLayout.LayoutParams params = new RelativeLayout.LayoutParams(
                        id == ACC_ARROW ? dimen(getContext(), "px_7_5") : size, size);
                if (id == SPEED_LIMIT) params.addRule(ALIGN_PARENT_LEFT);
                else {
                    int previous = id == ACC || id == CC ? SPEED_LIMIT
                            : id == ACC_ARROW ? ACC : id == PILOT ? ACC_ARROW : id == TSR_SIGN ? ADAS : PILOT;
                    params.addRule(RIGHT_OF, previous);
                    params.leftMargin = id == ACC_ARROW ? dimen(getContext(), "px_1") : gap;
                }
                findViewById(id).setLayoutParams(params);
            }
            LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            params.leftMargin = lead;
            params.topMargin = gap;
            setLayoutParams(params);
            normalBattery = new LinearLayout.LayoutParams(originalBattery);
            normalBattery.leftMargin = normalStart;
            normalBattery.setMarginStart(normalStart);
            normalBattery.topMargin = normalTop;
        }

        void reloadVisuals() {
            try {
                night = (Boolean) Class.forName("skin.support.utils.ThemesUtil")
                        .getMethod("shouldLoadNightMode", Context.class).invoke(null, getContext());
            } catch (Exception error) { throw new IllegalStateException("OEM night-mode source", error); }
            Configuration config = new Configuration(getResources().getConfiguration());
            config.uiMode = (config.uiMode & ~Configuration.UI_MODE_NIGHT_MASK)
                    | (night ? Configuration.UI_MODE_NIGHT_YES : Configuration.UI_MODE_NIGHT_NO);
            visualContext = getContext().createConfigurationContext(config);
            reloadSrVisuals(config);
            speedLimit.reload(visualContext);
            tsr.reload(visualContext);
            // Validate the complete owned visual closure before install moves any OEM view.
            for (String name : new String[]{"acc_max", "acc_off", "acc_on", "pilot_off",
                    "pilot_on", "pilot_stop", "nnp_off", "nnp_on", "nnp_stop", "adas_fault", "accarrow_up", "accarrow_down"})
                visualDrawable(visualContext, "sr131_" + name);
            ownedColor("sr131_acc_normal");
            ownedColor("sr131_function_color_link_default");
            ownedColor("sr131_function_color_warning_default");
            projectExtendedVisibility();
            applyOwnedVisuals();
            note("skin.applied", "night=" + night + " orientation=" + config.orientation);
        }

        void reloadSrVisuals(Configuration config) {
            srVisualContext = null;
            srBuiltInSuffix = null;
            srAccTypeface = null;
            srAccDigits = null;
            try {
                srBuiltInSuffix = srSourceSuffix();
                // Flags=0: resource-only access, never load desktop code.
                Context source = getContext().createPackageContext("com.hozonauto.multiwindow", 0)
                        .createConfigurationContext(config);
                int font = srResource(source, "font", "jakarta_sans_semibold");
                Typeface typeface = source.getResources().getFont(font);
                int idle = srColor(source, "public_nav_lane_gray_text");
                int active = srColor(source, "public_nav_blue_text");
                srValue(source, "drawable", "adas_icon_pilot_suspend");
                srValue(source, "drawable", "adas_icon_nnp_suspend");
                android.content.pm.PackageInfo info = getContext().getPackageManager()
                        .getPackageInfo("com.hozonauto.multiwindow", 0);
                android.util.TypedValue value = new android.util.TypedValue();
                source.getResources().getValue(font, value, true);
                srVisualContext = source;
                srAccTypeface = typeface;
                srAccIdleColor = idle;
                srAccActiveColor = active;
                note("sr.visual.source", "package=" + source.getPackageName()
                        + " version=" + info.versionName + " versionCode=" + info.getLongVersionCode()
                        + " lastUpdateTime=" + info.lastUpdateTime + " fontId=" + font
                        + " fontPath=" + value.string + " weight=source-semibold fakeBold=false"
                        + " center=true includeFontPadding=false config=" + config
                        + " idle=" + Integer.toHexString(idle) + " active=" + Integer.toHexString(active)
                        + " skin=SR-built-in-source-name-map suffix=" + srBuiltInSuffix
                        + " resourceOnly=true userThemeCache=not-shared"
                        + " desktopProcessSkinParity=unverified");
            } catch (Exception error) {
                // Keep command/battery/music behavior even if visual source is unavailable.
                SrStatusBarLog.failure("SR_VISUAL_SOURCE_UNAVAILABLE_KEEP_R6", error);
                note("sr.visual.source", "available=false fallback=R6 visual-only");
            }
        }

        int srResource(Context source, String kind, String name) {
            int id = source.getResources().getIdentifier(name, kind, source.getPackageName());
            if (id == 0) throw new IllegalStateException("missing SR " + kind + "/" + name);
            return id;
        }

        int srColor(Context source, String name) throws Exception {
            return (Integer) srValue(source, "color", name);
        }

        String srSourceSuffix() throws Exception {
            // SR ThemesUtil.updateTheme: only these built-in names have proved branches.
            String theme = (String) Class.forName("android.os.SystemProperties")
                    .getMethod("get", String.class).invoke(null, "persist.sys.theme_name");
            if (theme == null || theme.isEmpty() || "default".equals(theme))
                return night ? "comfort_night" : "";
            if ("lassie".equals(theme) || "lite".equals(theme) || "lite_lassie".equals(theme))
                return night ? theme + "_night" : theme;
            // An external skin is a different Resources owner, not a guessed suffix.
            throw new IllegalStateException("unsupported SR external/unknown theme=" + theme);
        }

        Object srValue(Context source, String kind, String name) throws Exception {
            android.content.res.Resources resources = source.getResources();
            int id = srResource(source, kind, name);
            String selected = name, reason = "built-in-base";
            if (srBuiltInSuffix == null) throw new IllegalStateException("SR built-in theme unavailable");
            if (!srBuiltInSuffix.isEmpty()) {
                String suffixed = name + "_" + srBuiltInSuffix;
                int target = resources.getIdentifier(suffixed, kind, source.getPackageName());
                if (target != 0) {
                    id = target;
                    selected = suffixed;
                    reason = "built-in-suffix-hit";
                } else reason = "built-in-suffix-absent-use-base";
            }
            if (!source.getPackageName().equals(resources.getResourcePackageName(id))
                    || !kind.equals(resources.getResourceTypeName(id))
                    || !selected.equals(resources.getResourceEntryName(id)))
                throw new IllegalStateException("SR source resource name/type/owner mismatch");
            android.util.TypedValue value = new android.util.TypedValue();
            resources.getValue(id, value, true);
            note("sr.visual.resource:" + kind + "/" + name,
                    "name=" + resources.getResourceName(id) + " id=" + id
                    + " suffix=" + srBuiltInSuffix + " reason=" + reason
                    + " value=" + value + " config=" + resources.getConfiguration());
            return "color".equals(kind) ? Integer.valueOf(resources.getColor(id, null))
                    : resources.getDrawable(id, null);
        }

        Drawable srPauseDrawable(String status) {
            String name = "pilot_stop".equals(status) ? "adas_icon_pilot_suspend" : "adas_icon_nnp_suspend";
            Drawable drawable = null;
            if (srVisualContext != null) {
                try { drawable = (Drawable) srValue(srVisualContext, "drawable", name); }
                catch (Exception error) { SrStatusBarLog.failure("SR_PAUSE_SOURCE_UNAVAILABLE_KEEP_R6", error); }
            }
            if (drawable != null) {
                // Diagnostics must never discard a successfully resolved source drawable.
                try {
                    note("sr.visual.pause", "status=" + status + " baseResource=" + name
                            + " suffix=" + srBuiltInSuffix
                            + " warning=" + Integer.toHexString(srColor(srVisualContext, "function_color_warning_default"))
                            + " drawable=" + drawable.getClass().getName()
                            + " drawableAlpha=" + drawable.getAlpha() + " imageAlpha=" + pilot.getImageAlpha()
                            + " viewAlpha=" + pilot.getAlpha() + " tint=" + pilot.getImageTintList()
                            + " night=" + night + " config=" + srVisualContext.getResources().getConfiguration());
                } catch (Exception error) { SrStatusBarLog.failure("SR_PAUSE_DIAGNOSTIC_ONLY", error); }
                return drawable;
            }
            return visualDrawable(visualContext, "sr131_" + status);
        }

        // Keep requests separate from View visibility: portrait hides, landscape replays the same snapshot.
        void rememberCc(String status, int speed, Boolean visible) {
            if (status != null) ccStatus = status;
            if (speed >= 0) ccSpeed = speed;
            if (visible != null) ccRequestedVisible = visible;
        }

        void projectCcOrientation() {
            boolean landscape = getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE;
            com.hozonauto.systemui.statusbar.CcView cc =
                    (com.hozonauto.systemui.statusbar.CcView) findViewById(CC);
            if (landscape) {
                if (!ccLandscape && ccRequestedVisible == null) ccRequestedVisible = cc.getVisibility() == VISIBLE;
                cc.setVisibility(INVISIBLE);
            } else if (ccLandscape && ccRequestedVisible != null) {
                if (ccStatus != null) cc.setStatus(ccStatus);
                if (ccSpeed >= 0) cc.setCcSpeed(ccSpeed);
                cc.setVisibility(ccRequestedVisible.booleanValue() ? VISIBLE : INVISIBLE);
                if (ccRequestedVisible.booleanValue()) acc.setVisibility(INVISIBLE);
            }
            ccLandscape = landscape;
        }

        void projectExtendedVisibility() {
            speedLimit.projectVisibility();
            tsr.projectVisibility();
            boolean landscape = getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE;
            boolean direction = "accarrow_up".equals(arrowStatus) || "accarrow_down".equals(arrowStatus);
            arrow.setVisibility(landscape && arrowRequestedVisible && direction ? VISIBLE : GONE);
        }

        int ownedColor(String name) {
            int id = visualContext.getResources().getIdentifier(name, "color", getContext().getPackageName());
            if (id == 0) throw new IllegalStateException("missing owned color " + name);
            return visualContext.getColor(id);
        }

        void onOemApplied(String type, String status) {
            try {
                if ("type_acc".equals(type))
                    accStatus = (String) acc.getClass().getMethod("getStatus").invoke(acc);
                if (status != null && (("type_pilot".equals(type)
                        && (status.equals("pilot_off") || status.equals("pilot_on") || status.equals("pilot_stop")))
                        || ("type_nnp".equals(type)
                        && (status.equals("nnp_off") || status.equals("nnp_on") || status.equals("nnp_stop")))))
                    pilotStatus = status;
                if ("type_acc".equals(type) || "type_pilot".equals(type)
                        || "type_nnp".equals(type) || "type_adas".equals(type)) applyOwnedVisuals();
            } catch (Exception error) { disable("OWNED_VISUAL_FAILED", new IllegalStateException(error)); }
        }

        void applyOwnedVisuals() {
            boolean landscape = getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE;
            boolean knownAcc = "acc_off".equals(accStatus) || "acc_on".equals(accStatus) || "acc_max".equals(accStatus);
            accColorValid = landscape && knownAcc;
            if (knownAcc) {
                acc.setImageDrawable(landscape ? visualDrawable(visualContext, "sr131_" + accStatus)
                        : oemDrawable(getContext(), "ic_statusbar_" + accStatus));
                if (accColorValid) accTextColor = srVisualContext != null
                        ? ("acc_off".equals(accStatus) ? srAccIdleColor : srAccActiveColor)
                        : ownedColor("acc_off".equals(accStatus)
                                ? "sr131_acc_normal" : "sr131_function_color_link_default");
                acc.invalidate();
            }
            if (pilotStatus != null) {
                String oem = "ic_statusbar_" + pilotStatus;
                if (landscape)
                    pilot.setImageDrawable("pilot_stop".equals(pilotStatus) || "nnp_stop".equals(pilotStatus)
                            ? srPauseDrawable(pilotStatus) : visualDrawable(visualContext, "sr131_" + pilotStatus));
                else {
                    if ("nnp_off".equals(pilotStatus) && night) oem += "_comfort_night";
                    pilot.setImageDrawable(oemDrawable(getContext(), oem));
                }
            }
            fault.setImageDrawable(landscape ? visualDrawable(visualContext, "sr131_adas_fault")
                    : oemDrawable(getContext(), "ic_statusbar_adas_fault"));
            if (arrowStatus != null) arrow.setImageDrawable(visualDrawable(visualContext, "sr131_" + arrowStatus));
        }

        void install() {
            // All hierarchy/resources are validated in the constructor, before registering or moving OEM views.
            registerClock(this);
            LinearLayout.LayoutParams outer = new LinearLayout.LayoutParams(originalDrive);
            outer.width = outer.height = ViewGroup.LayoutParams.WRAP_CONTENT;
            LinearLayout.LayoutParams inner = new LinearLayout.LayoutParams(originalDrive);
            inner.setMargins(0, 0, 0, 0);
            inner.setMarginStart(0);
            inner.setMarginEnd(0);
            left.removeView(drive);
            driveContainer.addView(drive, inner);
            left.addView(driveContainer, driveIndex, outer);
            // Battery is the first visible child when the drive label yields.
            left.addView(this, left.indexOfChild(battery) + 1);
            ready = true;
            firstFrame();
            if (isAttachedToWindow()) start();
        }

        void readPrimary() {
            try {
                int rawPrimary = Settings.Global.getInt(getContext().getContentResolver(), PRIMARY, -1);
                boolean before = primaryShowing;
                boolean effective = SrVehicleAdasProducer.effectiveAdasVisible(rawPrimary);
                boolean changed = primaryRaw != rawPrimary || before != effective;
                primaryRaw = rawPrimary;
                primaryShowing = effective;
                if (changed) {
                    // A command transition cannot reveal a previous generation's slots.
                    // The replay's final container callback commits the current real frame.
                    containerRequested = false;
                    super.setVisibility(GONE);
                }
                note("primary", "source=Settings.Global property=primaryShowing raw=" + rawPrimary
                        + " before=" + before + " effectiveShowing=" + primaryShowing
                        + " unavailable=-1 policy=explicit-user-otherwise-raw0 musicRawUnchanged=true");
                SrVehicleAdasProducer.onPrimaryChanged(rawPrimary);
            } catch (RuntimeException error) {
                SrStatusBarLog.failure("PRIMARY_READ_FAILED", error);
                primaryRaw = -1;
                primaryShowing = SrVehicleAdasProducer.effectiveAdasVisible(-1);
                containerRequested = false;
                super.setVisibility(GONE);
                SrVehicleAdasProducer.onPrimaryChanged(-1);
                SrStatusBarLog.ssSystemLog(Log.ERROR, "sr", TAG, "PRIMARY_READ_FAILED; command unavailable; explicit permission or UNKNOWN fallback", error);
            }
        }

        void start() {
            note("observer.start", "ready=" + ready + " failed=" + failed + " registered=" + registered);
            if (!ready || failed) return;
            if (!registered) {
                getContext().getContentResolver().registerContentObserver(
                        Settings.Global.getUriFor(PRIMARY), false, primaryObserver);
                registered = true;
            }
            readPrimary();
            clockPolicyActive = true;
            refresh();
        }

        void stop() {
            note("observer.stop", "registered=" + registered);
            if (registered) {
                registered = false;
                try { getContext().getContentResolver().unregisterContentObserver(primaryObserver); }
                catch (RuntimeException error) {
                    SrStatusBarLog.failure("PRIMARY_UNREGISTER_FAILED", error);
                    SrStatusBarLog.ssSystemLog(Log.ERROR, "sr", TAG, "PRIMARY_UNREGISTER_FAILED", error);
                }
            }
        }

        /* Clock source/order examples (source audit, not device or unit-test results):
         * seed 0 -> active legacy 4 -> permanent exit: replay legacy 4, not the ordinary seed 0.
         * ordinary 8 -> non-landscape ADAS demand: keep 8; only an actual VISIBLE is compressed to 4.
         * detach -> legacy 4 -> ordinary 8 -> legacy 0: each passes through in order; latest-any=0,
         * normal=8. Reattach never replays the seed/ordinary snapshot when no hide was held.
         * A new ordinary 0 while ADAS demands hiding becomes 4; OFF releases to that ordinary 0.
         * Permanent exit replays latest-any by arrival order, unlike active OFF/landscape release.
         */
        void recordClockRequest(boolean legacy, int visibility) {
            boolean changed = !hasOemClockRequest || latestOemWasLegacy != legacy
                    || latestOemClockVisibility != visibility;
            long sequence = ++clockRequestSequence;
            if (legacy) {
                hasLegacyClockRequest = true;
                latestLegacyClockVisibility = visibility;
                legacyClockSequence = sequence;
            } else {
                hasNormalClockRequest = true;
                latestNormalClockVisibility = visibility;
                normalClockSequence = sequence;
            }
            hasOemClockRequest = true;
            latestOemWasLegacy = legacy;
            latestOemClockVisibility = visibility;
            if (changed) note("clock.request", "source=" + (legacy ? "legacy" : "ordinary")
                    + " requested=" + visibility + " sequence=" + sequence
                    + " active=" + clockPolicyActive + " held=" + clockHiddenByEnhancement);
        }

        boolean adasNeeded() {
            return getVisibility() == VISIBLE && visibleSlotCount() > 0;
        }

        int visibleSlotCount() {
            int count = 0;
            for (int id : new int[]{SPEED_LIMIT, ACC, ACC_ARROW, CC, PILOT, ADAS, TSR_SIGN})
                if (findViewById(id).getVisibility() == VISIBLE) count++;
            return count;
        }

        boolean wantsClockHidden() {
            return clockPolicyActive && ready && !failed && isAttachedToWindow()
                    && getResources().getConfiguration().orientation != Configuration.ORIENTATION_LANDSCAPE
                    && adasNeeded();
        }

        void writeClock(int visibility, String reason) {
            if (clock.getVisibility() == visibility) return;
            boolean previous = clockInternalWrite;
            clockInternalWrite = true;
            try { clock.setVisibility(visibility); }
            finally { clockInternalWrite = previous; }
            note("clock.apply", "reason=" + reason + " requested=" + visibility
                    + " actual=" + clock.getVisibility() + " held=" + clockHiddenByEnhancement);
        }

        void releaseClock() {
            if (!clockHiddenByEnhancement) return;
            clockHiddenByEnhancement = false;
            writeClock(latestNormalClockVisibility, "policy.release");
        }

        void updateClockPolicy() {
            if (!wantsClockHidden()) {
                releaseClock();
            } else if (!clockHiddenByEnhancement && clock.getVisibility() == VISIBLE) {
                clockHiddenByEnhancement = true;
                writeClock(INVISIBLE, "policy.acquire");
            }
        }

        void exitClockPolicy() {
            clockPolicyActive = false;
            boolean held = clockHiddenByEnhancement;
            clockHiddenByEnhancement = false;
            try {
                if (hasOemClockRequest || held) writeClock(latestOemClockVisibility, "policy.permanent-exit");
            } finally { unregisterClock(this); }
        }

        void releaseBattery() {
            // The enhanced status strip must always leave the actual top-bar battery visible.
            if (battery.getVisibility() != VISIBLE) battery.setVisibility(VISIBLE);
        }

        // Keep OEM battery; pack visible slots within the fixed left region.
        void packStatusSlots(boolean active) {
            if (!active) { configureSlots(); return; }
            int size = dimen(getContext(), "px_18"), gap = dimen(getContext(), "px_3");
            int available = (left.getWidth() > 0 ? left.getWidth() : dimen(getContext(), "px_200"))
                    - left.getPaddingLeft() - left.getPaddingRight() - dimen(getContext(), "px_42")
                    - (originalBattery.width > 0 ? originalBattery.width : dimen(getContext(), "px_24")) - gap;
            int wanted = 0, count = 0;
            for (int id : new int[]{SPEED_LIMIT, ACC, CC, ACC_ARROW, PILOT, ADAS, TSR_SIGN})
                if (findViewById(id).getVisibility() == VISIBLE) {
                    wanted += id == ACC_ARROW ? dimen(getContext(), "px_7_5") : size; count++;
                }
            float scale = Math.min(1f, Math.max(0, available) / (float) Math.max(1, wanted + Math.max(0, count - 1) * gap));
            gap = (int) (gap * scale);
            int cursor = 0;
            for (int id : new int[]{SPEED_LIMIT, ACC, CC, ACC_ARROW, PILOT, ADAS, TSR_SIGN}) {
                View slot = findViewById(id);
                boolean shown = slot.getVisibility() == VISIBLE;
                int width = (int) ((id == ACC_ARROW ? dimen(getContext(), "px_7_5") : size) * scale);
                if (shown && cursor > 0) cursor += gap;
                RelativeLayout.LayoutParams item = new RelativeLayout.LayoutParams(shown ? width : 0, shown ? size : 0);
                item.addRule(ALIGN_PARENT_LEFT);
                item.leftMargin = shown ? cursor : 0;
                slot.setLayoutParams(item);
                if (shown) cursor += width;
            }
            LinearLayout.LayoutParams outer = new LinearLayout.LayoutParams(cursor, size);
            outer.setMarginStart(dimen(getContext(), "px_3"));
            outer.leftMargin = dimen(getContext(), "px_3");
            outer.topMargin = dimen(getContext(), "px_3");
            setLayoutParams(outer);
            note("layout.status-slot", "generation=" + layoutGeneration + " batteryVisibility=" + battery.getVisibility()
                    + " budget=" + available + " scale=" + scale + " stripWidth=" + cursor
                    + " start=" + outer.leftMargin + " leftWidth=" + left.getWidth());
        }

        void restoreLayout() {
            releaseBattery();
            battery.setLayoutParams(new LinearLayout.LayoutParams(originalBattery));
            driveContainer.setVisibility(driveVisibility);
            note("layout.restore", "battery=" + SrStatusBarLog.view(battery));
        }

        void rollback() {
            cancelFrame();
            SrVehicleAdasProducer.onUiUnavailable(this);
            speedLimit.stopAnimation();
            note("layout.rollback", SrStatusBarLog.view(this));
            ready = false;
            clockPolicyActive = false;
            try { stop(); }
            finally { exitClockPolicy(); }
            restoreLayout();
            battery.setLayoutParams(new LinearLayout.LayoutParams(originalBattery));
            if (getParent() instanceof ViewGroup) ((ViewGroup) getParent()).removeView(this);
            if (drive.getParent() == driveContainer) driveContainer.removeView(drive);
            if (driveContainer.getParent() == left) left.removeView(driveContainer);
            if (drive.getParent() == null) left.addView(drive, driveIndex, originalDrive);
            drive.setVisibility(driveVisibility);
        }

        void refresh() {
            if (!ready || failed || !isAttachedToWindow()) {
                note("refresh.skip", "ready=" + ready + " failed=" + failed + " attached=" + isAttachedToWindow());
                return;
            }
            try {
                ++layoutGeneration;
                projectCcOrientation();
                super.setVisibility(primaryShowing && containerRequested ? VISIBLE : GONE);
                boolean adas = adasNeeded();
                boolean landscape = getResources().getConfiguration().orientation
                        == Configuration.ORIENTATION_LANDSCAPE;
                // The same effective ADAS decision controls the icon gate and enhanced layout.
                // Explicit user permission wins; UNKNOWN falls back to raw0/1. Music remains separate.
                boolean yield = landscape && primaryShowing;
                driveContainer.setVisibility(yield ? GONE : driveVisibility);
                boolean statusOwnsBattery = yield;
                // Icons yield inside left_layout; enhancement never hides the OEM battery.
                releaseBattery();
                packStatusSlots(statusOwnsBattery);
                LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(originalBattery);
                if (yield) {
                    // OEM131 126/18 and normal 78/24 are pixels, not dp. Resolve the
                    // corresponding px_42/px_6 (normal px_26/px_8) in target121 config.
                    params.leftMargin = dimen(getContext(), "px_42");
                    params.setMarginStart(params.leftMargin);
                    params.topMargin = dimen(getContext(), "px_6");
                }
                battery.setLayoutParams(params);
                updateClockPolicy();
                note("layout.state", "orientation=" + getResources().getConfiguration().orientation
                        + " adas=" + adas + " raw=" + primaryRaw + " primary=" + primaryShowing + " yield=" + yield
                        + " requested=" + containerRequested + " effective=" + getVisibility()
                        + " validSlotCount=" + (adas ? visibleSlotCount() : 0)
                        + " reason=" + (!primaryShowing ? "effective-eligibility-clear" : adas ? "valid-state-show" : "no-valid-state")
                        + " policy=" + (yield ? "enhanced-battery-first" : "oem")
                        + " childOrder(battery,strip)=" + left.indexOfChild(battery) + "," + left.indexOfChild(this)
                        + " batteryMargin=" + params.leftMargin + "," + params.topMargin
                        + " generation=" + layoutGeneration + " batteryVisibility=" + battery.getVisibility()
                        + " batteryBounds=" + SrStatusBarLog.view(battery)
                        + " driveVis=" + driveContainer.getVisibility() + " clockVis=" + clock.getVisibility());
                firstFrame();
            } catch (RuntimeException error) {
                disable("LAYOUT_FAILED", error);
            }
        }

        void disable(String stage, RuntimeException error) {
            cancelFrame();
            SrVehicleAdasProducer.onUiUnavailable(this);
            speedLimit.stopAnimation();
            SrStatusBarLog.failure(stage, error);
            failed = true;
            clockPolicyActive = false;
            try { stop(); }
            finally { exitClockPolicy(); }
            restoreLayout();
            setVisibility(GONE);
            SrStatusBarLog.ssSystemLog(Log.ERROR, "sr", TAG, stage + "; restored OEM battery/clock; enhanced slots disabled", error);
        }

        @Override public void setVisibility(int visibility) {
            note("container.visibility", "raw=" + primaryRaw + " requested=" + visibility
                    + " effective=" + (failed || !primaryShowing ? GONE : visibility));
            int previousVisibility = getVisibility();
            containerRequested = visibility == VISIBLE;
            super.setVisibility(failed || !primaryShowing ? GONE : visibility);
            if (speedLimit != null) speedLimit.syncAnimation();
            if (ready && previousVisibility != getVisibility()) firstFrame();
        }

        @Override protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            note("lifecycle.attach", SrStatusBarLog.view(this));
            firstFrame();
            try { if (ready) reloadVisuals(); start(); }
            catch (RuntimeException error) {
                disable("ATTACH_FAILED", error);
            }
        }

        @Override protected void onDetachedFromWindow() {
            try {
                note("lifecycle.detach", SrStatusBarLog.view(this));
                clockPolicyActive = false;
                containerRequested = false;
                super.setVisibility(GONE);
                cancelFrame();
                speedLimit.stopAnimation();
                try { stop(); }
                finally { releaseClock(); }
                restoreLayout();
            } finally { super.onDetachedFromWindow(); }
        }

        @Override protected void onVisibilityChanged(View changedView, int visibility) {
            super.onVisibilityChanged(changedView, visibility);
            if (changedView == this && SrVehicleAdasProducer.currentVersion() < 0) refresh();
        }

        @Override protected void onConfigurationChanged(Configuration configuration) {
            super.onConfigurationChanged(configuration);
            note("lifecycle.configuration", "orientation=" + configuration.orientation + " uiMode=" + configuration.uiMode);
            firstFrame();
            if (!ready || failed) return;
            try {
                // Hide/stop new landscape-only slots before layout/clock computes its next demand.
                projectExtendedVisibility();
                configureSlots();
                reloadVisuals();
                readPrimary();
                refresh();
            } catch (RuntimeException error) {
                disable("CONFIGURATION_FAILED", error);
            }
        }
    }

    private static final class PrimaryObserver extends ContentObserver {
        final ObservedContainer owner;
        PrimaryObserver(ObservedContainer owner) {
            super(new Handler(Looper.getMainLooper()));
            this.owner = owner;
        }
        @Override public void onChange(boolean selfChange) {
            try { owner.note("observer.change", "selfChange=" + selfChange + " registered=" + owner.registered
                    + " attached=" + owner.isAttachedToWindow()); } catch (Throwable ignored) {}
            if (!owner.registered || !owner.isAttachedToWindow()) {
                owner.note("observer.skip", "registered=" + owner.registered + " attached=" + owner.isAttachedToWindow());
                return;
            }
            owner.readPrimary();
            owner.refresh();
        }
    }
}
