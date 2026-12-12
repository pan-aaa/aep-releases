package com.hozonauto.systemui.sr;

import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.text.TextUtils;
import android.widget.ImageView;
import java.util.WeakHashMap;

/** 131 named-drawable protocol on the existing 121 tips window; no window or priority owner. */
public final class SrNamedTips {
    private static final WeakHashMap<ImageView, Source> SOURCES = new WeakHashMap<ImageView, Source>();
    private SrNamedTips() {}

    // Named payload wins over bitmaps, as in OEM131. The original receiver still owns all
    // type/priority/hide/duration/window operations. Preserve its bitmap path byte-for-byte.
    public static Intent nativeIntent(Intent input) {
        if (input == null || TextUtils.isEmpty(input.getStringExtra("resName"))) return input;
        Intent copy = new Intent(input);
        copy.putExtra("bitmaps", new Bitmap[0]);
        return copy;
    }

    // This seam runs only after the OEM priority gate has accepted a request and
    // before setBitmaps. The saved original Intent supplies an optional genuine bitmap fallback.
    public static void bind(ImageView icon, Intent input) {
        String name = input.getStringExtra("resName");
        if (TextUtils.isEmpty(name)) {
            if (SOURCES.remove(icon) != null) icon.setImageDrawable(null);
            return;
        }
        Source source = new Source(name, input.getStringExtra("packageName"), fallback(input));
        SOURCES.put(icon, source);
    }

    // True means this icon belongs to the named protocol, including a failed resolution.
    // A missing drawable must never resurrect an earlier unrelated bitmap on a skin event.
    public static boolean apply(ImageView icon) {
        Source source = SOURCES.get(icon);
        if (source == null) return false;
        Drawable drawable = null;
        String outcome = "resolved";
        try {
            if (TextUtils.isEmpty(source.owner)) throw new IllegalArgumentException("missing packageName");
            Context app = icon.getContext().createPackageContext(source.owner, 0);
            Configuration config = new Configuration(icon.getResources().getConfiguration());
            Resources resources = app.createConfigurationContext(config).getResources();
            int id = resources.getIdentifier(source.name, "drawable", source.owner);
            if (id == 0) throw new Resources.NotFoundException("named drawable missing");
            drawable = resources.getDrawable(id, null);
        } catch (android.content.pm.PackageManager.NameNotFoundException | RuntimeException error) {
            outcome = error.getClass().getSimpleName();
        }
        if (drawable != null) {
            icon.setImageDrawable(drawable);
        } else {
            Bitmap bitmap = null;
            if (source.bitmaps.length > 0) {
                boolean night = (icon.getResources().getConfiguration().uiMode
                        & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
                bitmap = source.bitmaps.length == 2 && night ? source.bitmaps[1] : source.bitmaps[0];
            }
            // Null deliberately clears this request: retain current text and OEM duration,
            // not the previous request image. No synthetic icon or vehicle state.
            icon.setImageBitmap(bitmap);
            outcome += bitmap == null ? ":text_only" : ":bitmap_fallback";
        }
        try {
            SrStatusBarLog.event("application.tips.named:" + System.identityHashCode(icon),
                    "result=" + outcome + " night=" + (icon.getResources().getConfiguration().uiMode & 48));
        } catch (RuntimeException ignored) { /* diagnostics cannot alter the native window */ }
        return true;
    }

    public static void configuration(ImageView icon) {
        apply(icon);
    }

    private static Bitmap[] fallback(Intent input) {
        try {
            Parcelable[] values = input.getParcelableArrayExtra("bitmaps");
            if (values == null || values.length < 1 || values.length > 2) return new Bitmap[0];
            Bitmap[] result = new Bitmap[values.length];
            for (int i = 0; i < values.length; i++) {
                if (values[i] != null && !(values[i] instanceof Bitmap)) return new Bitmap[0];
                result[i] = (Bitmap) values[i];
            }
            return result;
        } catch (RuntimeException malformed) { return new Bitmap[0]; }
    }

    private static final class Source {
        final String name, owner;
        final Bitmap[] bitmaps;
        Source(String name, String owner, Bitmap[] bitmaps) {
            this.name = name; this.owner = owner; this.bitmaps = bitmaps;
        }
    }
}
