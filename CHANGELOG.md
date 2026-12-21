# Changelog

All notable changes to this project will be documented in this file.

## 1.6.0

* Added `showBackground` (default `true`) to `GlassPopupMenuButton` and `GlassMenuButton`: set it to `false` for an icon-only trigger with no frosted circle, blur, tint, border or shadow. The full `size` / `width` x `height` tap area is kept.
* Added `showLiftedBackground` to `GlassPopupMenu` (default `true`) and `GlassPopupMenuButton` (nullable, follows `showBackground`): controls whether a glass disc is drawn while the trigger is pressed, lifted and collapsing. When hidden, the glass fades in only as it grows into the menu and fades out as it shrinks back, so no leftover disc flashes behind the icon. Without a `liftedChild` the trigger itself is lifted.
* Defaults are unchanged: existing code looks and behaves exactly as before.
* Hardened `GlassPopupMenu`: the theme brightness and screen padding are now read in `didChangeDependencies` instead of from gesture callbacks, and `open()` / press handling ignore calls on an unmounted state.

## 1.5.2

* Changed the default value of `GlassMenuStyle.speed` from `1.0` to `0.7` for a smoother pop-up menu animation. You can still pass `speed: 1.0` for the previous speed or any other positive value.

## 1.5.1

* Simplified the pop-up menu README guide with a ready-to-run copy-paste example, short customization steps and a compact options table.
* README preview images now jump to their widget sections inside the README instead of opening GitHub.

## 1.5.0

* Added the Apple-style liquid-glass pop-up menu:
  * `GlassPopupMenu` — turns any widget into a menu trigger that lifts on press, morphs into a frosted-glass menu with blur-in content and a white flash, then collapses back on dismiss.
  * `GlassPopupMenuButton` — ready-made frosted-glass trigger button (circle, pill or rounded rectangle, with optional custom icon/label).
  * `GlassMenuController` — open and close the menu from code.
  * `GlassMenuItem`, `GlassMenuDivider` and `GlassMenuEntry` — menu rows with icons, destructive styling, dividers and values.
  * `GlassMenuStyle`, `GlassMenuAlignment`, `GlassMenuQuality` and `ResolvedGlassStyle` — full layout, colour, motion and performance customisation.
  * `GlassMenuButton`, `GlassMenuDots` and `GlassSurface` — the underlying glass button and frosted surface, also exported for standalone use.
* Added the `assets/popup_menu.gif` preview and a "Liquid Glass Pop-up Menu" usage guide in the README.
* README preview images now link directly to the source code of each widget.
* Added a pop-up menu demo to the example app.

## 1.4.0

* `BeautyNavBar`'s active pill now grows horizontally as well as vertically while being dragged, then smoothly eases back to its resting size on release.
* Added `dragExpand` (default `8.0`) to `BeautyNavBar` to control how far the pill expands beyond its resting bounds in every direction. Set it to `0` to disable the expansion.

## 1.3.0

* `BeautyNavBar` and `BeautySegmentedBar` now smoothly grow while their pill is being dragged and ease back to their resting size on release.
* Added `dragBarScale` (default `1.03`) and `dragBarScaleDuration` (default `240ms`) to both widgets. Set `dragBarScale` to `1.0` to disable the effect.

## 1.2.0

* **BeautySegmentedBar is now fully customizable.** New properties:
  * Sizing: `maxWidth` (responsive upper bound next to `width`), fully configurable `pillPadding` and `segmentPadding`, plus `trackBorderWidth` / `pillBorderWidth`.
  * Typography: `textStyle` (base label style, color respected), `activeTextStyle` (selected label emphasis), `iconSize` and `iconSpacing`.
* Interaction: `enabled` (static/read-only bar), `dragEnabled` (tap-only mode), `dragExpand`, `dragScale` and `dragBorderRadius`.
* Motion: `animationDuration` and `animationCurve` for the pill snap animation.
* The dragged pill now keeps the resting corner radius by default instead of snapping to a hard-coded `30`; use `dragBorderRadius` to restore a custom drag shape.
* `BeautySegmentedBar.fromStrings` accepts every new property.
* README: new property reference tables and fully styled / read-only examples.

## 1.1.2

* Republish release with the configurable `width` and `alignment` support.

## 1.1.0

* Added a configurable `width` (and `alignment`) to `BeautyNavBar` and `BeautySegmentedBar`. When omitted, both widgets keep the previous behavior and expand to fill the available width.

## 1.0.2

* Cleaned up README documentation and user guides.

## 1.0.1

* Added interactive demo GIFs to README and documentation.
* Refined branding and component descriptions.

## 1.0.0

* Initial release of `beauty_is_now`.
* Added `BeautySegmentedBar`: Interactive fluid segmented bar with spring drag physics, dynamic scale expansion, adaptive light/dark mode, and RTL support.
* Added `BeautyWindow` and `showBeautyWindow`: Frosted glass modal window with swipe-to-dismiss handle, circular close 'X' button, vibrant blue checkmark button, and custom entry transitions.
* Added `BeautyNavBar`: Draggable floating pill navigation bar with spring physics, scale-up drag effect, active/inactive theme styling, and haptic feedback.
* Added `BeautyGlassPanel`, `BeautyCloseButton`, and `BeautyConfirmButton` utility components.
* Support for all platforms: Android, iOS, Web, macOS, Windows, Linux.
