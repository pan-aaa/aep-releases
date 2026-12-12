# SR Naming Indicator and Button Row

This batch changes only the existing NNP indicator drawable and the original bottom-icon container. It does not replace the `ImageView`, its click listener, or OEM vehicle-state dispatch.

## Indicator caption

`SrNaming.applyIndicator` wraps the original `BitmapDrawable`. `NameDrawable` keeps the original drawable, intrinsic dimensions, alpha, and color filter, then clears only the fixed caption region scaled from the 96x96 OEM source: `[22,74) x [69,89)`. Day artwork pixels in that region become transparent. For the two frozen NNP night resources whose sampled backdrop is white, non-white caption pixels become the sampled backdrop and white background pixels are preserved. The replacement name is drawn inside the same bounds, centered at the caption baseline, with measured width and height limits.

The pixel audit used only the ten resources frozen in `implementation-r1/red-attempt5.json`. Their input hashes matched that list. Across all ten resources, the fixed original-caption sample was cleared, no simulated pixel changed outside the caption region, and the observed steering-wheel contour pixels at x=14..19 and x=76..81, y=66..70 were unchanged. The audit is a desktop pixel simulation of the current `NameDrawable` math, not Android rendering or vehicle validation. See `implementation-r1/implementation-pixel-audit.json` for per-resource counts and hashes.

`Diagnostic.Event.indicator_clean` records the source dimensions, caption-region bounds, changed-pixel count, backdrop mode, and the original bitmap CRC32 split across two bounded geometry fields. `ui_draw` records later when the replacement caption actually reaches drawing. These diagnostics distinguish cleanup construction from visible rendering; neither is proof of vehicle behavior.

## Bottom button row

`include_bottom_icon.xml` retains the OEM bottom container and all OEM child views, IDs, sources, and XML attributes. A custom non-clickable row owns those views and the existing `NamingButton`; it lays them out horizontally from measured child dimensions and OEM margins. The enhanced control is measured to the OEM icon diameter and drawn as a circle. Capacity is checked before it is shown. If there is insufficient width or height, only the enhanced control is made invisible and a bounded `layout_measure` event records the measured geometry and capacity result.

`SrButtonRow` centers the OEM views using only inter-item gaps; when there is no capacity for the enhancement, it does not reserve a trailing gap or shift the OEM row. Capacity visibility is decided during measurement. Drawing records whether the circle is fully visible without toggling child visibility during dispatch, avoiding a layout/draw visibility feedback loop. The row clips children to its own bounds. It is non-clickable and does not intercept touches, so row whitespace has no new click target. The naming control accepts touch only when ACTION_DOWN falls within the circle. Android event routing, actual available OEM space in each scene, and vehicle-side click behavior remain pending device verification.

## Verification boundary

The change has not been compiled or run on Android. No DEX/APK/AEP build, signing, install, ADB, vehicle test, or code issuance was run. Static review and the frozen-resource pixel simulation do not establish runtime layout, hit testing, rendering, or OEM behavior.
