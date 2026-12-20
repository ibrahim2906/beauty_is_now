import 'package:flutter/widgets.dart';

/// Base class of everything that can be put in `GlassPopupMenu.items`.
abstract class GlassMenuEntry {
  const GlassMenuEntry();
}

/// One tappable row.
class GlassMenuItem extends GlassMenuEntry {
  const GlassMenuItem({
    required this.label,
    this.icon,
    this.iconColor,
    this.leading,
    this.destructive = false,
    this.enabled = true,
    this.onTap,
    this.value,
  });

  final String label;

  /// Leading icon (ignored when [leading] is given).
  final IconData? icon;

  /// Colour of [icon]. Defaults to the style's icon colour
  /// (red when [destructive]).
  final Color? iconColor;

  /// Any widget to show instead of [icon].
  final Widget? leading;

  /// Draws label + icon in the destructive (red) colour.
  final bool destructive;
  final bool enabled;

  /// Called as soon as the row is tapped (the menu closes right after).
  final VoidCallback? onTap;

  /// Free value you can read back in `onSelected`.
  final Object? value;
}

/// A gap between two groups of rows (with an optional faint line).
class GlassMenuDivider extends GlassMenuEntry {
  const GlassMenuDivider({this.showLine = true});
  final bool showLine;
}
