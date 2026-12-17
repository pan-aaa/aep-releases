package com.hozonauto.systemui.sr;

/** Review candidate only. Raw values are never substituted with the OEM default zero. */
final class SrVehicleAdasMapping {
    static final int UNKNOWN = Integer.MIN_VALUE;
    static final int ACC = 0, ACC_SPEED = 1, CC = 2, CC_SPEED = 3;
    static final int PILOT = 4, NNP = 5, FAULT = 6, TSR = 7, LIMIT = 8;
    static final int[] PROPERTIES = {
        0x21400830, 0x21400836, 0x21400695, 0x21400696,
        0x214008f4, 0x21400844, 0x214009c9, 0x21400815, 0x21400814
    };

    static final class Icon {
        final String type, status;
        final int number;
        final boolean visible;
        Icon(String type, String status, int number, boolean visible) {
            this.type = type; this.status = status; this.number = number; this.visible = visible;
        }
    }

    static final class Frame {
        final Icon[] icons;
        final long arrowUntil;
        final boolean accCcConflict;
        final boolean noSpeedSign;
        Frame(Icon[] icons, long arrowUntil, boolean accCcConflict, boolean noSpeedSign) {
            this.icons = icons; this.arrowUntil = arrowUntil; this.accCcConflict = accCcConflict;
            this.noSpeedSign = noSpeedSign;
        }

        Frame withRoadLimit(int speed) {
            if (!noSpeedSign || speed <= 0) return this;
            Icon[] merged = icons.clone();
            for (int index = 0; index < merged.length; index++) {
                String type = merged[index].type;
                if ("type_speedlimit".equals(type)) merged[index] = new Icon(type, "sl1;c=u;e=u", speed, true);
                if ("container".equals(type)) merged[index] = new Icon(type, null, -1, true);
            }
            return new Frame(merged, arrowUntil, accCcConflict, false);
        }
    }

    // OEM121 HzVehiclePropertyIds.HZ_TSR_SPEED_SIGN + IntelliUtils.getTsrLimitSpeed.
    static int limitSpeed(int raw) {
        switch (raw) {
            case 1: return 5; case 2: return 10; case 3: return 15;
            case 4: return 20; case 5: return 30; case 6: return 35;
            case 7: return 40; case 8: return 50; case 9: return 60;
            case 10: return 70; case 11: return 80; case 12: return 90;
            case 13: return 100; case 14: return 110; case 15: return 120;
            default: return 0; // No measured limit for zero/unknown; withdraw.
        }
    }

    static int accState(int raw) {
        switch (raw) {
            case 0: case 6: case 7: return 0;
            case 1: return 1;
            case 2: case 3: case 4: case 5: return 2;
            default: return UNKNOWN;
        }
    }

    static int pilotState(int raw) {
        switch (raw) {
            case 0: case 4: return 0;
            case 1: return 1;
            case 2: return 2;
            case 3: return 3; // OEM suspend, NOT internal 4.
            case 5: return 4;
            default: return UNKNOWN;
        }
    }

    static int nnpState(int raw) {
        switch (raw) {
            case 0: case 6: return 0;
            case 1: return 1;
            case 2: case 3: return 2;
            case 4: return 3;
            case 5: return 4;
            default: return UNKNOWN;
        }
    }

    private static Icon hidden(String type) { return new Icon(type, null, -1, false); }

    // AdasNnpView.isPilotNnpAllClose + updateStateShow and the five nnp*State bodies.
    private static Icon pilotNnp(int p, int n) {
        if (p == UNKNOWN || n == UNKNOWN || p == 0
                || (p == 4 && (n == 0 || n == 4)) || (p == 1 && n == 4))
            return hidden("type_pilot");
        if (n == 2) return new Icon("type_nnp", "nnp_on", -1, true);
        if (n == 3) return new Icon("type_nnp", "nnp_stop", -1, true);
        if (p == 2) return new Icon("type_pilot", "pilot_on", -1, true);
        if (p == 3) return new Icon("type_pilot", "pilot_stop", -1, true);
        if (n == 1) return new Icon("type_nnp", "nnp_off", -1, true);
        if (n == 0 && p == 1) return new Icon("type_pilot", "pilot_off", -1, true);
        // The OEM unassigned branches keep a drawable; the independent candidate withdraws it.
        return hidden("type_pilot");
    }

    static Frame project(int[] raw, String arrow, long arrowUntil, long now) {
        int a = accState(raw[ACC]), p = pilotState(raw[PILOT]), n = nnpState(raw[NNP]);
        boolean combinedKnown = a != UNKNOWN && p != UNKNOWN && n != UNKNOWN;
        boolean maximum = combinedKnown && ((p == 2 && (n == 0 || n == 1 || n == 4))
                || (p != 0 && n == 2));
        String accStatus = !combinedKnown ? null : maximum ? "acc_max"
                : a == 1 ? "acc_off" : a == 2 ? "acc_on" : null;
        // Active numeric icons remain hidden until their own actual set-speed is known.
        boolean accVisible = accStatus != null && ("acc_off".equals(accStatus) || raw[ACC_SPEED] >= 0);
        int c = raw[CC];
        String ccStatus = c == 1 ? "cc_off" : c == 2 ? "cc_on" : c == 3 ? "cc_fault" : null;
        boolean ccVisible = ccStatus != null && (c != 2 || raw[CC_SPEED] >= 0);
        boolean conflict = accVisible && ccVisible;
        // No proven business priority for simultaneous ACC/CC; do not invent last-writer priority.
        if (conflict) { accVisible = false; ccVisible = false; }
        Icon acc = new Icon("type_acc", accStatus, raw[ACC_SPEED] >= 0 ? raw[ACC_SPEED] : -1, accVisible);
        Icon cc = new Icon("type_cc", ccStatus, raw[CC_SPEED] >= 0 ? raw[CC_SPEED] : -1, ccVisible);
        Icon lateral = pilotNnp(p, n);
        Icon fault = new Icon("type_adas", null, -1, raw[FAULT] != UNKNOWN && raw[FAULT] == 2);
        boolean arrowVisible = accVisible && a == 2 && now < arrowUntil
                && ("accarrow_up".equals(arrow) || "accarrow_down".equals(arrow));
        Icon direction = new Icon("type_accarrow", arrowVisible ? arrow : null, -1, arrowVisible);
        int sign = raw[TSR];
        boolean signKnown = sign >= 0 && sign <= 8;
        Icon tsr = new Icon("type_tsrprohibit", signKnown ? "tsr1;v=" + sign : "tsr1;v=u",
                -1, signKnown && sign > 0);
        int speed = limitSpeed(raw[LIMIT]);
        Icon limit = new Icon("type_speedlimit", "sl1;c=u;e=u", speed, speed > 0);
        boolean needed = acc.visible || cc.visible || lateral.visible || fault.visible || tsr.visible || limit.visible;
        // One lateral message only: pilot and NNP share the same OEM ImageView.
        return new Frame(new Icon[]{cc, acc, lateral, fault, direction, tsr, limit,
                new Icon("container", null, -1, needed)}, arrowVisible ? arrowUntil : 0, conflict, raw[LIMIT] == 0);
    }

    static Frame empty() {
        int[] unknown = new int[PROPERTIES.length];
        java.util.Arrays.fill(unknown, UNKNOWN);
        return project(unknown, null, 0, 0);
    }

    static boolean owns(String type) {
        return "type_acc".equals(type) || "type_cc".equals(type) || "type_pilot".equals(type)
                || "type_nnp".equals(type) || "type_adas".equals(type) || "container".equals(type)
                || "type_accarrow".equals(type) || "type_tsrprohibit".equals(type)
                || "type_speedlimit".equals(type);
    }
}
