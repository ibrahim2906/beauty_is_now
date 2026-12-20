import 'package:flutter/material.dart';

/// Where the menu is anchored relative to the button (physical sides).
enum GlassMenuAlignment {
  /// Picks left / right / center from where the button sits on the screen.
  auto,

  /// Menu's left edge follows the (lifted) button's left edge.
  left,

  /// Menu's right edge follows the (lifted) button's right edge.
  right,

  /// Menu is centred on the button.
  center,
}

/// Rendering cost. `auto` starts at `high` and silently drops to `balanced` /
/// `low` if it detects dropped frames while the menu animates (release/profile
/// builds only). Motion is identical in every level; only the effects change.
enum GlassMenuQuality {
  /// Detect slow devices at runtime (default).
  auto,

  /// Full blur, shadows and blur-in text.
  high,

  /// Lighter blur, one shadow, softer blur-in text.
  balanced,

  /// No backdrop blur, no animated shadows, fade-only text. Smooth on
  /// very weak devices.
  low,
}

/// Every visual / layout knob of the menu. All colours are optional: when
/// null a light/dark aware default (taken from the video) is used.
@immutable
class GlassMenuStyle {
  const GlassMenuStyle({
    this.menuWidth = 281,
    this.rowHeight = 47,
    this.menuRadius = 38,
    this.verticalPadding = 12,
    this.horizontalPadding = 31.5,
    this.iconSize = 19,
    this.iconGap = 17.5,
    this.groupGap = 23,
    this.fontSize = 17,
    this.blurSigma = 16,
    this.pressScale = 1.48,
    this.screenMargin = 8,
    this.speed = 0.7,
    this.alignment = GlassMenuAlignment.auto,
    this.quality = GlassMenuQuality.auto,
    this.menuColor,
    this.buttonColor,
    this.pressedButtonColor,
    this.labelColor,
    this.destructiveColor,
    this.iconColor,
    this.dividerColor,
    this.highlightColor,
    this.rimColor,
    this.dotsColor,
    this.menuShadows,
    this.buttonShadows,
    this.barrierColor,
    this.labelStyle,
  });

  // ---- layout -------------------------------------------------------------
  final double menuWidth;
  final double rowHeight;
  final double menuRadius;
  final double verticalPadding;
  final double horizontalPadding;
  final double iconSize;
  final double iconGap;

  /// Height of a [GlassMenuDivider] gap.
  final double groupGap;
  final double fontSize;

  /// Backdrop blur strength.
  final double blurSigma;

  /// How much the button grows when pressed (the menu hangs off this size).
  final double pressScale;

  /// Minimum distance between the menu and the screen edges.
  final double screenMargin;

  /// Animation speed. Defaults to 0.7; 1 = reference speed,
  /// 0.5 = twice as slow, 2 = twice as fast.
  final double speed;
  final GlassMenuAlignment alignment;

  /// Rendering cost / effects level (see [GlassMenuQuality]).
  final GlassMenuQuality quality;

  // ---- colours (null = automatic light/dark default) -----------------------
  final Color? menuColor;
  final Color? buttonColor;
  final Color? pressedButtonColor;
  final Color? labelColor;
  final Color? destructiveColor;
  final Color? iconColor;
  final Color? dividerColor;
  final Color? highlightColor;
  final Color? rimColor;
  final Color? dotsColor;
  final List<BoxShadow>? menuShadows;
  final List<BoxShadow>? buttonShadows;

  /// Colour of the invisible "tap outside to dismiss" layer.
  final Color? barrierColor;

  /// Merged on top of the default label style.
  final TextStyle? labelStyle;

  GlassMenuStyle copyWith({
    double? menuWidth,
    double? rowHeight,
    double? menuRadius,
    double? verticalPadding,
    double? horizontalPadding,
    double? iconSize,
    double? iconGap,
    double? groupGap,
    double? fontSize,
    double? blurSigma,
    double? pressScale,
    double? screenMargin,
    double? speed,
    GlassMenuAlignment? alignment,
    GlassMenuQuality? quality,
    Color? menuColor,
    Color? buttonColor,
    Color? pressedButtonColor,
    Color? labelColor,
    Color? destructiveColor,
    Color? iconColor,
    Color? dividerColor,
    Color? highlightColor,
    Color? rimColor,
    Color? dotsColor,
    List<BoxShadow>? menuShadows,
    List<BoxShadow>? buttonShadows,
    Color? barrierColor,
    TextStyle? labelStyle,
  }) {
    return GlassMenuStyle(
      menuWidth: menuWidth ?? this.menuWidth,
      rowHeight: rowHeight ?? this.rowHeight,
      menuRadius: menuRadius ?? this.menuRadius,
      verticalPadding: verticalPadding ?? this.verticalPadding,
      horizontalPadding: horizontalPadding ?? this.horizontalPadding,
      iconSize: iconSize ?? this.iconSize,
      iconGap: iconGap ?? this.iconGap,
      groupGap: groupGap ?? this.groupGap,
      fontSize: fontSize ?? this.fontSize,
      blurSigma: blurSigma ?? this.blurSigma,
      pressScale: pressScale ?? this.pressScale,
      screenMargin: screenMargin ?? this.screenMargin,
      speed: speed ?? this.speed,
      alignment: alignment ?? this.alignment,
      quality: quality ?? this.quality,
      menuColor: menuColor ?? this.menuColor,
      buttonColor: buttonColor ?? this.buttonColor,
      pressedButtonColor: pressedButtonColor ?? this.pressedButtonColor,
      labelColor: labelColor ?? this.labelColor,
      destructiveColor: destructiveColor ?? this.destructiveColor,
      iconColor: iconColor ?? this.iconColor,
      dividerColor: dividerColor ?? this.dividerColor,
      highlightColor: highlightColor ?? this.highlightColor,
      rimColor: rimColor ?? this.rimColor,
      dotsColor: dotsColor ?? this.dotsColor,
      menuShadows: menuShadows ?? this.menuShadows,
      buttonShadows: buttonShadows ?? this.buttonShadows,
      barrierColor: barrierColor ?? this.barrierColor,
      labelStyle: labelStyle ?? this.labelStyle,
    );
  }

  /// Fills every null colour with the light / dark default.
  ResolvedGlassStyle resolve(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    return ResolvedGlassStyle(
      style: this,
      // Dark: white 65% over black = the light-grey glass seen in the video.
      menuColor: menuColor ?? Color.fromRGBO(255, 255, 255, dark ? 0.65 : 0.78),
      buttonColor:
          buttonColor ?? Color.fromRGBO(255, 255, 255, dark ? 0.09 : 0.80),
      pressedButtonColor: pressedButtonColor ??
          Color.fromRGBO(255, 255, 255, dark ? 0.38 : 0.95),
      labelColor: labelColor ?? const Color(0xFF1C1C1E),
      destructiveColor: destructiveColor ?? const Color(0xFFE5342B),
      iconColor: iconColor ?? const Color(0xFF1C1C1E),
      dividerColor:
          dividerColor ?? Color.fromRGBO(255, 255, 255, dark ? 0.28 : 0.55),
      highlightColor:
          highlightColor ?? Color.fromRGBO(255, 255, 255, dark ? 0.32 : 0.55),
      rimColor: rimColor ?? Color.fromRGBO(255, 255, 255, dark ? 0.30 : 0.70),
      dotsColor: dotsColor ??
          (dark ? const Color(0xFFEDEDED) : const Color(0xFF2B2B33)),
      menuShadows: menuShadows ??
          [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, dark ? 0.35 : 0.16),
              blurRadius: 40,
              offset: const Offset(0, 14),
            ),
          ],
      // The soft shadow behind the button: a wide, faint one in light mode,
      // a faint glow in dark mode.
      buttonShadows: buttonShadows ??
          (dark
              ? [
                  const BoxShadow(
                    color: Color.fromRGBO(255, 255, 255, 0.06),
                    blurRadius: 16,
                  ),
                ]
              : [
                  const BoxShadow(
                    color: Color.fromRGBO(20, 20, 60, 0.10),
                    blurRadius: 24,
                    offset: Offset(0, 8),
                  ),
                  const BoxShadow(
                    color: Color.fromRGBO(20, 20, 60, 0.04),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ]),
      barrierColor: barrierColor ?? Colors.transparent,
    );
  }
}

/// [GlassMenuStyle] with all the colours filled in.
class ResolvedGlassStyle {
  const ResolvedGlassStyle({
    required this.style,
    required this.menuColor,
    required this.buttonColor,
    required this.pressedButtonColor,
    required this.labelColor,
    required this.destructiveColor,
    required this.iconColor,
    required this.dividerColor,
    required this.highlightColor,
    required this.rimColor,
    required this.dotsColor,
    required this.menuShadows,
    required this.buttonShadows,
    required this.barrierColor,
  });

  final GlassMenuStyle style;
  final Color menuColor;
  final Color buttonColor;
  final Color pressedButtonColor;
  final Color labelColor;
  final Color destructiveColor;
  final Color iconColor;
  final Color dividerColor;
  final Color highlightColor;
  final Color rimColor;
  final Color dotsColor;
  final List<BoxShadow> menuShadows;
  final List<BoxShadow> buttonShadows;
  final Color barrierColor;
}
