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

*Click any preview image to jump straight to its section below.*

<p align="center">
  <a href="#1-fluid-segmented-bar-beautysegmentedbar">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/segmented_bar.gif" alt="BeautySegmentedBar Preview" width="23%" style="border-radius: 12px; margin: 3px;" />
  </a>
  <a href="#2-glassmorphic-modal-window-beautywindow--showbeautywindow">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/window.png" alt="BeautyWindow Preview" width="23%" style="border-radius: 12px; margin: 3px;" />
  </a>
  <a href="#3-draggable-floating-navigation-bar-beautynavbar">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/navBar.gif" alt="BeautyNavBar Preview" width="23%" style="border-radius: 12px; margin: 3px;" />
  </a>
  <a href="#4-apple-style-liquid-glass-pop-up-menu-glasspopupmenu--glasspopupmenubutton">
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

*(This automatically adds `beauty_is_now: ^1.5.2` to your `pubspec.yaml`)*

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
  <a href="#1-fluid-segmented-bar-beautysegmentedbar">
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
  <a href="#2-glassmorphic-modal-window-beautywindow--showbeautywindow">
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
  <a href="#3-draggable-floating-navigation-bar-beautynavbar">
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
  <a href="#4-apple-style-liquid-glass-pop-up-menu-glasspopupmenu--glasspopupmenubutton">
    <img src="https://raw.githubusercontent.com/ibrahim2906/beauty_is_now/main/assets/popup_menu.gif" alt="GlassPopupMenu GIF" width="460" style="border-radius: 14px;" />
  </a>
</p>

A button that lifts when pressed, morphs into a frosted-glass menu, and collapses back when you pick an item or tap outside. It adapts to light and dark mode automatically, flips upwards near the bottom of the screen, and always stays inside the screen edges.

#### 1. Copy-paste example

Drop this widget into your app — it is ready to run:

```dart
class MenuExample extends StatefulWidget {
  const MenuExample({super.key});

  @override
  State<MenuExample> createState() => _MenuExampleState();
}

class _MenuExampleState extends State<MenuExample> {
  String _selected = 'Nothing yet';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GlassPopupMenuButton(
              size: 52, // button diameter
              items: const [
                GlassMenuItem(
                  label: 'Heart',
                  icon: Icons.favorite,
                  iconColor: Colors.red,
                ),
                GlassMenuItem(label: 'Music', icon: Icons.music_note),
                GlassMenuDivider(),
                GlassMenuItem(
                  label: 'Trash',
                  icon: Icons.delete,
                  destructive: true,
                ),
              ],
              onSelected: (item) => setState(() => _selected = item.label),
            ),
            const SizedBox(height: 16),
            Text('Selected: $_selected'),
          ],
        ),
      ),
    );
  }
}
```

That's it! Tap the button to open the menu, tap an item to select it, and tap anywhere outside (or press Esc / back) to close it without selecting.

#### 2. Change the button (optional)

```dart
// A wider pill button with your own label
GlassPopupMenuButton(
  width: 170,
  height: 56,
  icon: const Text('Options'),
  items: const [
    GlassMenuItem(label: 'Edit', icon: Icons.edit),
    GlassMenuItem(label: 'Share', icon: Icons.share),
  ],
  onSelected: (item) => print(item.label),
)
```

#### Use any widget as the button

```dart
GlassPopupMenu(
  items: const [
    GlassMenuItem(label: 'Edit', icon: Icons.edit),
    GlassMenuItem(label: 'Delete', icon: Icons.delete, destructive: true),
  ],
  liftedChild: const Icon(Icons.add, color: Colors.white), // optional
  child: Container(
    width: 64,
    height: 64,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.deepPurple,
    ),
    child: const Icon(Icons.add, color: Colors.white),
  ),
  onSelected: (item) => print(item.label),
)
```

If your widget already handles taps (like `ElevatedButton` or `FloatingActionButton`), open the menu with a `GlassMenuController` instead:

```dart
final controller = GlassMenuController();

GlassPopupMenu(
  controller: controller,
  triggerOnTap: false,
  items: const [
    GlassMenuItem(label: 'Edit', icon: Icons.edit),
    GlassMenuItem(label: 'Delete', icon: Icons.delete, destructive: true),
  ],
  child: ElevatedButton(
    onPressed: controller.open,
    child: const Text('Open menu'),
  ),
)
```

Call `controller.open()` / `controller.close()` whenever you want, and dispose the controller in `State.dispose()`.

#### 3. Change the look (optional)

```dart
GlassPopupMenuButton(
  size: 52,
  style: const GlassMenuStyle(
    speed: 0.5, // slower animation
    menuWidth: 240, // menu width
    alignment: GlassMenuAlignment.right, // anchor menu to the right
  ),
  items: const [
    GlassMenuItem(label: 'Edit', icon: Icons.edit),
    GlassMenuItem(label: 'Delete', icon: Icons.delete, destructive: true),
  ],
  onSelected: (item) => print(item.label),
)
```

#### 4. Icon only, no glass circle (optional)

The frosted circle behind the trigger is on by default. Turn it off with `showBackground: false` and only your icon is drawn. The tap area keeps its full `size` / `width` x `height`, and the menu still lifts from the icon and morphs into the frosted menu.

```dart
// With the glass circle (default)
GlassPopupMenuButton(
  items: const [GlassMenuItem(label: 'Edit', icon: Icons.edit)],
)

// Icon only - no circle, blur, tint, border or shadow behind it
GlassPopupMenuButton(
  showBackground: false,
  size: 40, // tap area stays 40 x 40
  icon: const Icon(Icons.more_horiz, color: Colors.white),
  items: const [GlassMenuItem(label: 'Edit', icon: Icons.edit)],
)
```

Using `GlassPopupMenu` with your own trigger? Pass `showLiftedBackground: false` so no glass disc is drawn while the trigger is pressed or collapsing (if you give no `liftedChild`, the trigger itself is lifted):

```dart
GlassPopupMenu(
  showLiftedBackground: false,
  items: const [GlassMenuItem(label: 'Share', icon: Icons.ios_share)],
  child: const Icon(Icons.more_horiz, size: 24),
)
```

| Option | Where | Default | What it does |
| --- | --- | --- | --- |
| `showBackground` | `GlassPopupMenuButton`, `GlassMenuButton` | `true` | Draw (or hide) the glass circle / pill behind the icon. |
| `showLiftedBackground` | `GlassPopupMenuButton` (nullable), `GlassPopupMenu` | follows `showBackground` / `true` | Draw (or hide) the glass disc while the trigger is pressed, lifted and collapsing. |

| I want to... | Use |
| --- | --- |
| Change button size or shape | `GlassPopupMenuButton(size: 52)` or `width: 170, height: 56, borderRadius: 20` |
| Replace the three dots | `icon: Icon(Icons.more_horiz)` |
| Hide the glass circle behind the icon | `showBackground: false` |
| Change menu width, rows or radius | `GlassMenuStyle(menuWidth: 240, rowHeight: 44, menuRadius: 28)` |
| Change animation speed | Default is `0.7`; use `GlassMenuStyle(speed: 0.5)` for slower, `1.0` for the reference speed, `2.0` for faster |
| Change backdrop blur | `GlassMenuStyle(blurSigma: 10)` |
| Anchor the menu to a side | `GlassMenuStyle(alignment: GlassMenuAlignment.left)` |
| Use custom colours | `GlassMenuStyle(menuColor: ..., buttonColor: ..., labelColor: ...)` |
| Make it lighter on weak devices | `GlassMenuStyle(quality: GlassMenuQuality.low)` |
| Disable the button | `enabled: false` |
| Open / close from code | `GlassMenuController` |

#### Menu items

| Option | What it does |
| --- | --- |
| `label` | Text shown in the row (required). |
| `icon` / `iconColor` | Leading icon and its colour. |
| `leading` | Any widget to show instead of `icon`. |
| `destructive: true` | Shows the row label and icon in red. |
| `enabled: false` | Dims the row and disables tapping. |
| `onTap` | Runs when the row is tapped. |
| `value` | Any value you can read back in `onSelected`. |

Use `GlassMenuDivider()` for a faint separator line, or `GlassMenuDivider(showLine: false)` for a blank gap.

#### Custom menu content

Pass `menuBuilder` with `menuSize` to show anything you want inside the glass:

```dart
GlassPopupMenuButton(
  size: 52,
  menuSize: const Size(220, 140),
  menuBuilder: (context, close) => Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Custom menu content'),
        const SizedBox(height: 12),
        FilledButton(onPressed: close, child: const Text('Close')),
      ],
    ),
  ),
)
```

#### Good to know

- **Light & dark mode** work automatically, no configuration needed.
- **Always on screen**: the menu opens beside the button, flips upwards near the bottom, and shifts to stay inside the screen.
- **Dismiss** by tapping outside, pressing Esc, or using the Android back button.
- **Performance**: `quality: GlassMenuQuality.auto` (default) automatically lowers heavy effects if the device drops frames. Judge speed with `--profile` or `--release`; for very weak devices use `GlassMenuQuality.low` (same motion, no blur/shadows).
- **Also exported** for standalone use: `GlassMenuButton`, `GlassMenuDots` and `GlassSurface`.
- **Full API reference**: [beauty_is_now API docs](https://pub.dev/documentation/beauty_is_now/latest/).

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
