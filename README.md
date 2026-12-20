# 🌟 beauty_is_now

[![pub package](https://img.shields.io/pub/v/beauty_is_now.svg?color=blue)](https://pub.dev/packages/beauty_is_now)
[![likes](https://img.shields.io/pub/likes/beauty_is_now)](https://pub.dev/packages/beauty_is_now/score)
[![popularity](https://img.shields.io/pub/popularity/beauty_is_now)](https://pub.dev/packages/beauty_is_now/score)
[![license](https://img.shields.io/badge/license-MIT-purple.svg)](LICENSE)
[![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20macOS%20%7C%20Windows%20%7C%20Linux-teal.svg)](https://flutter.dev)

A modern, high-polish Flutter UI package featuring fluid segmented bars, frosted glass modal windows with drag-to-dismiss gestures, spring-physics draggable navigation bars, and an Apple-style liquid-glass pop-up menu.

Engineered with zero third-party dependencies, 100% pure Flutter, full Light & Dark mode adaptation, and cross-platform compatibility out-of-the-box.

---

## ✨ Features

- 🎛️ **BeautySegmentedBar**: Interactive fluid segmented bar with spring drag physics, touch scale expansion, whole-bar growth while dragging, adaptive light/dark theming, and full RTL (Right-to-Left) support.
- 🎚️ **Deep Customization**: Control every dimension (width, maxWidth, height, pill padding, segment padding, corner radius, border widths), typography (text styles, icon size and spacing), drag physics and animation timing.
- 🪟 **BeautyWindow & showBeautyWindow**: Glassmorphic modal window with a swipe-down-to-dismiss handle, circular close 'X' button, vibrant blue checkmark button, and smooth entrance transitions.
- 🧭 **BeautyNavBar**: Sleek draggable floating navigation bar with spring physics, active pill expansion in both axes, a subtle whole-bar scale-up during gestures, and haptic feedback.
- 🍎 **GlassPopupMenu & GlassPopupMenuButton**: Apple-style liquid-glass pop-up menu. Any button lifts when pressed, morphs into a frosted-glass menu with a springy grow, blur-in rows and a white flash on dismiss. Auto-flips near screen edges, light/dark aware, works with any trigger widget, and supports custom menu content.
- 🌓 **Adaptive Theming**: Automatically adapts to Light and Dark modes without any extra configuration.
- ⚡ **Zero External Dependencies**: Pure Flutter framework widgets with Cupertino icons and Material Design.
- 📱 **All Platforms Supported**: Android, iOS, Web, Windows, macOS, Linux.

---

## 📸 Preview

*Click any preview image to open the widget's source code on GitHub.*

<p align="center">
  <a href="https://github.com/ibrahim2906/beauty_is_now/blob/main/lib/src/segmented_bar/beauty_segmented_bar.dart">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/segmented_bar.gif" alt="BeautySegmentedBar Preview" width="23%" style="border-radius: 12px; margin: 3px;" />
  </a>
  <a href="https://github.com/ibrahim2906/beauty_is_now/blob/main/lib/src/window/beauty_window.dart">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/window.png" alt="BeautyWindow Preview" width="23%" style="border-radius: 12px; margin: 3px;" />
  </a>
  <a href="https://github.com/ibrahim2906/beauty_is_now/blob/main/lib/src/nav_bar/beauty_nav_bar.dart">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/navBar.gif" alt="BeautyNavBar Preview" width="23%" style="border-radius: 12px; margin: 3px;" />
  </a>
  <a href="https://github.com/ibrahim2906/beauty_is_now/blob/main/lib/src/popup_menu/popup_menu.dart">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/popup_menu.gif" alt="GlassPopupMenu Preview" width="23%" style="border-radius: 12px; margin: 3px;" />
  </a>
</p>

---

## 🚀 How to Install & Use (Step-by-Step)

### Step 1: Add to your Flutter project

Open your project's terminal and run:

```bash
flutter pub add beauty_is_now
```

*(This automatically adds `beauty_is_now: ^1.5.0` to your `pubspec.yaml`)*

---

### Step 2: Import the package

In any Dart file where you want to use the widgets (e.g. `main.dart` or your screen file):

```dart
import 'package:beauty_is_now/beauty_is_now.dart';
```

---

## 📖 Complete Copy-Paste Examples

### 1. Fluid Segmented Bar (`BeautySegmentedBar`)

<p align="center">
  <a href="https://github.com/ibrahim2906/beauty_is_now/blob/main/lib/src/segmented_bar/beauty_segmented_bar.dart">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/segmented_bar.gif" alt="BeautySegmentedBar GIF" width="460" style="border-radius: 14px;" />
  </a>
</p>

Use this inside any `StatefulWidget`:

```dart
class SegmentedDemo extends StatefulWidget {
  const SegmentedDemo({super.key});

  @override
  State<SegmentedDemo> createState() => _SegmentedDemoState();
}

class _SegmentedDemoState extends State<SegmentedDemo> {
  // Store the active index
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BeautySegmentedBar.fromStrings(
            items: const ['Overview', 'Analytics', 'Settings'],
            currentIndex: _selectedIndex,
            onChanged: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }
}
```

#### With Custom Icons:
```dart
BeautySegmentedBar(
  currentIndex: _selectedIndex,
  onChanged: (index) => setState(() => _selectedIndex = index),
  items: const [
    BeautySegmentedItem(label: 'Day', icon: Icons.wb_sunny_rounded),
    BeautySegmentedItem(label: 'Week', icon: Icons.calendar_view_week_rounded),
    BeautySegmentedItem(label: 'Month', icon: Icons.calendar_month_rounded),
  ],
)
```

---

### 2. Glassmorphic Modal Window (`BeautyWindow` & `showBeautyWindow`)

<p align="center">
  <a href="https://github.com/ibrahim2906/beauty_is_now/blob/main/lib/src/window/beauty_window.dart">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/window.png" alt="BeautyWindow Preview" width="380" style="border-radius: 14px;" />
  </a>
</p>

To show the modal window from any button click:

```dart
ElevatedButton(
  onPressed: () {
    showBeautyWindow(
      context,
      title: 'New Task',
      onConfirm: () {
        // Triggered when the blue checkmark button is tapped
        print('Confirmed!');
        Navigator.of(context).pop();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: 'Task Title',
              hintText: 'e.g. Design Landing Page',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Swipe down or tap outside to close.'),
        ],
      ),
    );
  },
  child: const Text('Open Modal Window'),
)
```

---

### 3. Draggable Floating Navigation Bar (`BeautyNavBar`)

<p align="center">
  <a href="https://github.com/ibrahim2906/beauty_is_now/blob/main/lib/src/nav_bar/beauty_nav_bar.dart">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/navBar.gif" alt="BeautyNavBar GIF" width="460" style="border-radius: 14px;" />
  </a>
</p>

Place `BeautyNavBar` directly in your `Scaffold.bottomNavigationBar`:

```dart
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Selected Tab: $_currentNavIndex'),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BeautyNavBar(
          currentIndex: _currentNavIndex,
          onChanged: (index) {
            setState(() {
              _currentNavIndex = index;
            });
          },
          items: const [
            BeautyNavItem(label: 'Home', icon: Icons.home_rounded),
            BeautyNavItem(label: 'Search', icon: Icons.search_rounded),
            BeautyNavItem(label: 'Tasks', icon: Icons.check_circle_outline_rounded, badge: '3'),
            BeautyNavItem(label: 'Profile', icon: Icons.person_rounded),
          ],
        ),
      ),
    );
  }
}
```

While you pull the pill, it expands in every direction and the whole bar smoothly grows by a few percent, then both ease back to their resting sizes on release. Tune the pill expansion with `dragExpand` (default `8.0`, set `0` to disable) and the bar scale with `dragBarScale` (default `1.03`) and `dragBarScaleDuration` (default `240ms`), or disable the bar scale with `dragBarScale: 1.0`.

### `BeautyNavBar` property reference

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `List<BeautyNavItem>` | — | Navigation destinations. |
| `currentIndex` | `int` | — | Index of the selected item. |
| `onChanged` | `ValueChanged<int>` | — | Fired on tap or drag drop. |
| `height` | `double` | `64.0` | Height of the bar. |
| `containerRadius` / `pillRadius` | `double` | `28.0` / `22.0` | Corner radii of the track and pill. |
| `dragExpand` | `double` | `8.0` | How far the pill expands in every direction while dragging (`0` disables it). |
| `dragBarScale` | `double` | `1.03` | Scale of the whole bar while dragging (`1.0` disables it). |
| `dragBarScaleDuration` | `Duration` | `240ms` | Duration of the bar grow/shrink animation. |
| `width` / `alignment` | `double?` / `AlignmentGeometry` | `null` / `Alignment.center` | Optional fixed width and alignment. |
| `backgroundColor` / `borderColor` | `Color?` | theme adaptive | Track background and border. |
| `pillColor` / `activeColor` / `inactiveColor` | `Color?` | theme adaptive | Pill and icon colors. |
| `pillShadow` / `containerShadow` | `List<BoxShadow>?` | theme adaptive | Custom elevation for the pill and track. |
| `customIconBuilder` | `Widget? Function(...)` | `null` | Custom icon/badge rendering. |
| `enableHaptics` | `bool` | `true` | Haptic feedback on taps and drag transitions. |
| `margin` | `EdgeInsetsGeometry?` | `null` | Optional outer margin. |

---

### 4. Apple-Style Liquid Glass Pop-Up Menu (`GlassPopupMenu` & `GlassPopupMenuButton`)

<p align="center">
  <a href="https://github.com/ibrahim2906/beauty_is_now/blob/main/lib/src/popup_menu/popup_menu.dart">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/popup_menu.gif" alt="GlassPopupMenu GIF" width="460" style="border-radius: 14px;" />
  </a>
</p>

Any button lifts when pressed, morphs into a frosted-glass menu (springy grow, blur-in content, white flash) and collapses back when you tap an item or an empty place. The menu anchors to the button's corner, flips upwards near the bottom and always stays inside the screen. Fully light/dark aware with no extra configuration.

#### Quick start

```dart
GlassPopupMenuButton(
  size: 46, // any size — width / height / borderRadius also work
  items: const [
    GlassMenuItem(label: 'Heart', icon: Icons.favorite, iconColor: Colors.red),
    GlassMenuItem(label: 'Flame', icon: Icons.local_fire_department),
    GlassMenuItem(label: 'Music', icon: Icons.music_note),
    GlassMenuDivider(),
    GlassMenuItem(label: 'Trash', icon: Icons.delete, destructive: true),
    GlassMenuItem(label: 'Flag', icon: Icons.flag, iconColor: Colors.orange),
  ],
  onSelected: (item) => print(item.label),
)
```

Put it wherever you like (AppBar actions, a `Stack`, a list row...). Prefer a pill with text or custom size? Use `width`, `height`, `borderRadius` and `icon`:

```dart
GlassPopupMenuButton(
  width: 170,
  height: 56,
  icon: const Text('Options', style: TextStyle(fontSize: 17)),
  items: items,
  onSelected: (item) => print(item.label),
)
```

#### Use it on ANY widget

```dart
GlassPopupMenu(
  items: items,
  liftedChild: const Icon(Icons.add), // optional: shown inside the lifted glass
  child: MyFancyButton(),             // any widget
)
```

If `child` already handles taps itself (e.g. `ElevatedButton`), set `triggerOnTap: false` and open the menu from a `GlassMenuController`:

```dart
class MenuDemo extends StatefulWidget {
  const MenuDemo({super.key});

  @override
  State<MenuDemo> createState() => _MenuDemoState();
}

class _MenuDemoState extends State<MenuDemo> {
  final GlassMenuController _controller = GlassMenuController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassPopupMenu(
      controller: _controller,
      triggerOnTap: false,
      items: items,
      child: ElevatedButton(
        onPressed: _controller.open,
        child: const Text('Menu'),
      ),
    );
  }
}
```

#### Open / close from code

```dart
final controller = GlassMenuController(); // usually kept in State

GlassPopupMenuButton(
  controller: controller,
  items: items,
  onSelected: (item) => print(item.label),
)

// Later:
controller.open();
controller.close();
print(controller.isOpen);
```

#### Custom menu content

Pass `menuBuilder` together with `menuSize` to replace the default rows with your own widget. Call `close()` to dismiss the menu:

```dart
GlassPopupMenuButton(
  size: 46,
  menuSize: const Size(240, 260),
  menuBuilder: (context, close) => Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      children: [
        const Text('Custom content'),
        const Spacer(),
        FilledButton(onPressed: close, child: const Text('Done')),
      ],
    ),
  ),
)
```

The same works for `GlassPopupMenu` with any trigger widget:

```dart
GlassPopupMenu(
  menuSize: const Size(240, 260),
  menuBuilder: (context, close) => const Center(child: Text('Custom content')),
  child: const Icon(Icons.tune),
)
```

#### Customise (all optional)

| What | How |
| --- | --- |
| Button size / shape | `GlassPopupMenuButton(size:, width:, height:, borderRadius:, icon:)` |
| Menu size, rows, fonts | `GlassMenuStyle(menuWidth:, rowHeight:, menuRadius:, fontSize:, iconSize:, iconGap:, ...)` |
| Colours (glass, text, icons, shadows) | `GlassMenuStyle(menuColor:, buttonColor:, labelColor:, buttonShadows:, ...)` |
| Speed | `GlassMenuStyle(speed: 0.5)` (2x slower) |
| Blur | `GlassMenuStyle(blurSigma: 24)` |
| Anchor side | `GlassMenuStyle(alignment: GlassMenuAlignment.left)` |
| Your own menu content | `menuBuilder: (context, close) => ..., menuSize: Size(240, 300)` |
| Open / close from code | `GlassMenuController` |
| Performance level | `GlassMenuStyle(quality: GlassMenuQuality.low)` |

Example with a custom style:

```dart
GlassPopupMenuButton(
  controller: _controller,
  size: 52,
  items: items,
  style: const GlassMenuStyle(
    speed: 0.5,
    menuWidth: 240,
    menuColor: Color.fromRGBO(255, 255, 255, 0.78),
    labelColor: Color(0xFF1C1C1E),
    alignment: GlassMenuAlignment.right,
  ),
  onSelected: (item) => print(item.label),
)
```

Dismiss: tap outside, Esc key, or the Android back button. Taps during the opening animation are queued so the menu always stays smooth.

#### Performance on weak devices

- The menu rows are built and rasterised **once** per open; each frame only moves / scales / fades that cached layer on the GPU. Hovering never rebuilds the overlay.
- `GlassMenuStyle(quality: ...)`:
  - `auto` (default): starts at `high`, and if it sees dropped frames while the menu animates it silently drops to `balanced`, then `low` (the motion never changes, only the effects).
  - `high` / `balanced` / `low`: force a level. `low` = no backdrop blur, no animated shadows, fade-only text.
- Debug builds are always slow and the auto-detector is disabled there. Judge speed with `flutter run --profile` or `--release`.
- Extra tips: lower `blurSigma` (e.g. `10`), keep few rows, and avoid many buttons with high `blurSigma` inside a scrolling list.

#### `GlassPopupMenuButton` property reference

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `List<GlassMenuEntry>` | `const []` | Menu rows and dividers. |
| `size` | `double` | `46` | Button diameter when `width` / `height` are not set. |
| `width` / `height` | `double?` | `null` | Custom trigger dimensions (pills, rounded rectangles, etc.). |
| `borderRadius` | `double?` | `min(w, h) / 2` | Trigger corner radius; default is fully round. |
| `icon` | `Widget?` | three dots | Replaces the default `•••` icon. |
| `style` | `GlassMenuStyle` | `const GlassMenuStyle()` | Visual, layout and motion configuration. |
| `controller` | `GlassMenuController?` | `null` | Open / close the menu programmatically. |
| `enabled` | `bool` | `true` | Disables the trigger when `false`. |
| `menuBuilder` | `Widget Function(BuildContext, VoidCallback close)?` | `null` | Replaces the default rows with custom content (requires `menuSize`). |
| `menuSize` | `Size?` | `null` | Size of the custom menu content. |
| `onOpened` / `onClosed` | `VoidCallback?` | `null` | Called when the menu finishes opening / closing. |
| `onSelected` | `ValueChanged<GlassMenuItem>?` | `null` | Called when a row is selected. |

#### `GlassPopupMenu` property reference

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `child` | `Widget` | — | Any widget used as the trigger. |
| `items` | `List<GlassMenuEntry>` | `const []` | Menu rows and dividers. |
| `liftedChild` | `Widget?` | `null` | Content drawn inside the lifted glass while it morphs (usually the trigger icon). |
| `menuBuilder` | `Widget Function(BuildContext, VoidCallback close)?` | `null` | Replace the default rows with custom content. |
| `menuSize` | `Size?` | `null` | Size of the custom menu (required with `menuBuilder`). |
| `style` | `GlassMenuStyle` | `const GlassMenuStyle()` | Visual, layout and motion configuration. |
| `controller` | `GlassMenuController?` | `null` | Open / close the menu programmatically. |
| `triggerBorderRadius` | `double?` | `null` | Corner radius of the trigger; `null` = fully round. |
| `triggerOnTap` | `bool` | `true` | `false` = don't attach a tap handler to `child`; open through the controller instead. |
| `enabled` | `bool` | `true` | Disables the trigger when `false`. |
| `onOpened` / `onClosed` | `VoidCallback?` | `null` | Called when the menu finishes opening / closing. |
| `onSelected` | `ValueChanged<GlassMenuItem>?` | `null` | Called when a row is selected. |

#### `GlassMenuStyle` property reference

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `menuWidth` | `double` | `281` | Width of the default menu. |
| `rowHeight` | `double` | `47` | Height of each menu row. |
| `menuRadius` | `double` | `38` | Corner radius of the glass menu. |
| `verticalPadding` | `double` | `12` | Padding above and below the rows. |
| `horizontalPadding` | `double` | `31.5` | Padding on the left and right of row content. |
| `iconSize` | `double` | `19` | Leading icon size. |
| `iconGap` | `double` | `17.5` | Gap between the icon and the label. |
| `groupGap` | `double` | `23` | Height of a `GlassMenuDivider` gap. |
| `fontSize` | `double` | `17` | Label font size. |
| `blurSigma` | `double` | `16` | Backdrop blur strength. |
| `pressScale` | `double` | `1.48` | How much the trigger grows when pressed (the menu grows out of this size). |
| `screenMargin` | `double` | `8` | Minimum distance between the menu and the screen edges. |
| `speed` | `double` | `1.0` | Animation speed: `1` = normal, `0.5` = twice as slow, `2` = twice as fast. |
| `alignment` | `GlassMenuAlignment` | `auto` | Menu anchor: `auto`, `left`, `right` or `center`. |
| `quality` | `GlassMenuQuality` | `auto` | Effects level: `auto`, `high`, `balanced` or `low`. |
| `menuColor` | `Color?` | light/dark adaptive | Menu glass tint. |
| `buttonColor` | `Color?` | light/dark adaptive | Trigger glass tint. |
| `pressedButtonColor` | `Color?` | light/dark adaptive | Trigger tint while pressed. |
| `labelColor` | `Color?` | `0xFF1C1C1E` | Row label colour. |
| `destructiveColor` | `Color?` | `0xFFE5342B` | Label and icon colour for destructive rows. |
| `iconColor` | `Color?` | `0xFF1C1C1E` | Default row icon colour. |
| `dividerColor` | `Color?` | light/dark adaptive | Colour of the faint divider line. |
| `highlightColor` | `Color?` | light/dark adaptive | Hover / press highlight pill. |
| `rimColor` | `Color?` | light/dark adaptive | Glass border colour. |
| `dotsColor` | `Color?` | light/dark adaptive | Colour of the default three-dots icon. |
| `menuShadows` / `buttonShadows` | `List<BoxShadow>?` | light/dark adaptive | Custom shadows for the menu and trigger. |
| `barrierColor` | `Color?` | `transparent` | Colour of the tap-outside-to-dismiss layer. |
| `labelStyle` | `TextStyle?` | `null` | Merged on top of the default label style. |

#### Menu entries

```dart
GlassMenuItem(
  label: 'Delete',           // required
  icon: Icons.delete,        // optional leading icon
  iconColor: Colors.red,     // optional icon colour
  leading: null,             // optional custom leading widget (replaces icon)
  destructive: true,         // draws label + icon in red
  enabled: true,             // false = dimmed, not tappable
  onTap: () {},              // called as soon as the row is tapped
  value: 'delete',           // any value you want back in onSelected
)

const GlassMenuDivider(showLine: true) // gap with a faint line; false = gap only
```

#### `GlassMenuController`

| Member | Description |
| --- | --- |
| `isOpen` | `true` while the menu is open (or opening). |
| `open()` | Opens the menu (runs the press-lift first if needed). |
| `close()` | Closes the menu. |

#### Standalone building blocks

The package also exports the pieces used by the menu so you can reuse them on their own:

```dart
// Frosted glass trigger button with default three dots
GlassMenuButton(size: 46, child: Icon(Icons.more_horiz))

// Just the three-dots icon, scaled to any size
GlassMenuDots(size: 46, color: Colors.black)

// Frosted glass surface: backdrop blur + tint + rim + outside-only shadow
GlassSurface(
  borderRadius: 24,
  fill: Color.fromRGBO(255, 255, 255, 0.6),
  blurSigma: 16,
  child: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Frosted glass'),
  ),
)
```

---

## 📐 Sizing & Full Customization

### Width, max width, height & alignment

Both `BeautyNavBar` and `BeautySegmentedBar` expand to fill the available width by default.
Pass a `width` to lock them to an exact size, or `maxWidth` to keep a responsive bar from
growing too wide on tablets and desktop. A fixed bar is aligned horizontally according to
`alignment` (defaults to `Alignment.center`).

```dart
// Segmented bar locked to 340 x 52, centered.
BeautySegmentedBar.fromStrings(
  items: const ['Overview', 'Analytics', 'Settings'],
  width: 340,
  height: 52,
  currentIndex: _selectedIndex,
  onChanged: (index) => setState(() => _selectedIndex = index),
)

// Responsive, but never wider than 420px and left aligned.
BeautySegmentedBar.fromStrings(
  items: const ['Day', 'Week', 'Month'],
  maxWidth: 420,
  alignment: Alignment.centerLeft,
  currentIndex: _selectedIndex,
  onChanged: (index) => setState(() => _selectedIndex = index),
)

// Navigation bar constrained to 320px, centered.
BeautyNavBar(
  currentIndex: _currentNavIndex,
  onChanged: (index) => setState(() => _currentNavIndex = index),
  width: 320,
  // alignment: Alignment.centerLeft, // optional
  items: const [
    BeautyNavItem(label: 'Home', icon: Icons.home_rounded),
    BeautyNavItem(label: 'Search', icon: Icons.search_rounded),
    BeautyNavItem(label: 'Profile', icon: Icons.person_rounded),
  ],
)
```

Omit `width` and `maxWidth` (or pass `null`) to keep the responsive, full-width behavior.

---

### `BeautySegmentedBar` property reference

**Size & layout**

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `width` | `double?` | `null` | Exact bar width. `null` = fill available width. |
| `maxWidth` | `double?` | `null` | Upper bound used when `width` is `null`. |
| `height` | `double` | `46.0` | Total bar height. |
| `alignment` | `AlignmentGeometry` | `Alignment.center` | Alignment when `width`/`maxWidth` is applied. |
| `padding` | `EdgeInsetsGeometry` | `EdgeInsets.zero` | Padding around the whole bar. |
| `borderRadius` | `double` | `100.0` | Corner radius of track and pill. |
| `pillPadding` | `EdgeInsetsGeometry` | `symmetric(horizontal: 3, vertical: 4)` | Inset of the sliding pill inside the track. |
| `segmentPadding` | `EdgeInsetsGeometry` | `symmetric(horizontal: 4)` | Padding inside each segment around its label/icon. |

**Typography**

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `textStyle` | `TextStyle?` | `13.5px`, `w500`, `-0.2` spacing | Base label style. Its `color` wins over the active/inactive colors when set. |
| `activeTextStyle` | `TextStyle?` | `null` | Extra style merged over `textStyle` for the selected segment only. |
| `iconSize` | `double` | `17.0` | Leading icon size. |
| `iconSpacing` | `double` | `6.0` | Gap between icon and label. |

**Colors**

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `trackColor` | `Color?` | theme adaptive | Background of the track. |
| `trackBorderColor` / `trackBorderWidth` | `Color?` / `double` | `null` / `1.0` | Optional track border. |
| `pillColor` | `Color?` | theme adaptive | Color of the active pill. |
| `pillBorderColor` / `pillBorderWidth` | `Color?` / `double` | `null` / `1.0` | Optional pill border. |
| `pillShadows` | `List<BoxShadow>?` | soft adaptive shadow | Custom elevation for the pill. |
| `activeColor` / `inactiveColor` | `Color?` | theme adaptive | Label/icon colors for each state. |

**Interaction & animation**

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `enabled` | `bool` | `true` | When `false`, the bar is a static, non-interactive display. |
| `dragEnabled` | `bool` | `true` | Allow dragging the pill; taps still work when `false`. |
| `enableHaptics` | `bool` | `true` | Haptic feedback on taps and drag transitions. |
| `dragExpand` | `double` | `4.0` | How far the pill overflows the track while dragging (`0` keeps it inside). |
| `dragScale` | `double` | `1.08` | Pill scale while dragging. |
| `dragBarScale` | `double` | `1.03` | Scale of the whole bar while the pill is being dragged (`1.0` disables it). |
| `dragBarScaleDuration` | `Duration` | `240ms` | Duration of the smooth bar grow/shrink animation. |
| `dragBorderRadius` | `double?` | `borderRadius` | Corner radius while dragging. |
| `animationDuration` | `Duration` | `320ms` | Snap animation duration. |
| `animationCurve` | `Curve` | spring `Cubic` | Snap animation curve. |
| `onChanged` | `ValueChanged<int>` | — | Fired on tap or drag drop. |

### Fully styled example

```dart
BeautySegmentedBar.fromStrings(
  items: const ['Overview', 'Analytics', 'Settings'],
  currentIndex: _selectedIndex,
  onChanged: (index) => setState(() => _selectedIndex = index),
  // Size
  width: 380,
  height: 56,
  borderRadius: 16,
  pillPadding: const EdgeInsets.all(6),
  segmentPadding: const EdgeInsets.symmetric(horizontal: 8),
  // Typography
  textStyle: const TextStyle(fontSize: 15, letterSpacing: 0),
  activeTextStyle: const TextStyle(fontWeight: FontWeight.w800),
  iconSize: 18,
  iconSpacing: 8,
  // Colors
  trackColor: const Color(0xFFF1F5F9),
  pillColor: const Color(0xFF0EA5E9),
  activeColor: Colors.white,
  inactiveColor: const Color(0xFF64748B),
  // Motion
  animationDuration: const Duration(milliseconds: 260),
  animationCurve: Curves.easeOutBack,
  dragExpand: 0,
  dragScale: 1.04,
  dragBarScale: 1.02,
)
```

### Static badge / read-only display

```dart
BeautySegmentedBar.fromStrings(
  items: const ['Draft', 'Review', 'Published'],
  currentIndex: 2,
  onChanged: (_) {},
  enabled: false,   // no taps, no drag
  dragEnabled: false,
  height: 36,
)
```

---

## 🎨 Dark & Light Mode Customization

Every widget in `beauty_is_now` automatically detects whether your app is currently in Light Mode or Dark Mode (`Theme.of(context).brightness`).

You can also pass custom colors directly:

```dart
BeautySegmentedBar(
  trackColor: isDark ? const Color(0xFF1E222D) : const Color(0xFFE2E8F0),
  pillColor: Colors.blueAccent,
  activeColor: Colors.white,
  inactiveColor: Colors.grey,
  items: ...,
  currentIndex: ...,
  onChanged: ...,
)
```

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
