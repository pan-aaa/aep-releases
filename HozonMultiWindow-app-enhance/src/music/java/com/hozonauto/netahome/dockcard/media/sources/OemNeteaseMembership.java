package com.hozonauto.netahome.dockcard.media.sources;

/** OEM availability is separate from explicit membership. No Settings writes. */
final class OemNeteaseMembership {
    private OemNeteaseMembership() { }
    static boolean include(boolean enabled, boolean member, int choice, boolean wasDisabled) {
        return enabled && choice != -1 && (choice == 1 || member || wasDisabled);
    }
}
