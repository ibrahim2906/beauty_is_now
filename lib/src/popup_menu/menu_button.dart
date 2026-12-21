import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'glass_surface.dart';
import 'perf.dart';
import 'style.dart';

/// The glass button from the video: a frosted disc (or pill / rounded
/// rectangle) with a soft shadow behind it and a "•••" icon.
///
/// Size and shape are completely free: pass [size] for a circle, or
/// [width] / [height] / [borderRadius] for anything else. Put any widget in
/// [child] to replace the dots.
///
/// Set [showBackground] to `false` for an icon-only button: no frosted disc,
/// blur, tint, rim or shadow is drawn, but the button keeps its full
/// [size] / [width] x [height] tap area.
class GlassMenuButton extends StatelessWidget {
  const GlassMenuButton({
    super.key,
    this.size = 46,
    this.width,
    this.height,
    this.borderRadius,
    this.child,
    this.style = const GlassMenuStyle(),
    this.showBackground = true,
  });

  /// Diameter when [width]/[height] are not given.
  final double size;
  final double? width;
  final double? height;

  /// null = fully round (circle / pill).
  final double? borderRadius;

  /// Replaces the three dots.
  final Widget? child;
  final GlassMenuStyle style;

  /// Whether the frosted glass (blur, tint, rim and shadow) is drawn behind
  /// the content. Defaults to `true`. When `false` only the content is shown;
  /// the widget still occupies the full [size] / [width] x [height] box so the
  /// tap target does not shrink.
  final bool showBackground;

  @override
  Widget build(BuildContext context) {
    final rs = style.resolve(Theme.of(context).brightness);
    final w = width ?? size;
    final h = height ?? size;
    final radius = borderRadius ?? math.min(w, h) / 2;
    if (!showBackground) {
      return SizedBox(
        width: w,
        height: h,
        child: Center(
          child:
              child ?? GlassMenuDots(size: math.min(w, h), color: rs.dotsColor),
        ),
      );
    }
    return SizedBox(
      width: w,
      height: h,
      child: GlassSurface(
        borderRadius: radius,
        fill: rs.buttonColor,
        shadows: rs.buttonShadows,
        blurSigma:
            GlassPerf.blur(GlassPerf.resolve(style.quality), style.blurSigma),
        child:
            child ?? GlassMenuDots(size: math.min(w, h), color: rs.dotsColor),
      ),
    );
  }
}

/// Three dots that scale with [size] (designed for a 46 px button).
class GlassMenuDots extends StatelessWidget {
  const GlassMenuDots({super.key, required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _DotsPainter(color, size / 46.0),
    );
  }
}

class _DotsPainter extends CustomPainter {
  _DotsPainter(this.color, this.k);
  final Color color;
  final double k;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final c = size.center(Offset.zero);
    final gap = 8.3 * k;
    final r = 2.4 * k;
    canvas.drawCircle(c + Offset(-gap, 0), r, paint);
    canvas.drawCircle(c, r, paint);
    canvas.drawCircle(c + Offset(gap, 0), r, paint);
  }

  @override
  bool shouldRepaint(_DotsPainter old) => old.color != color || old.k != k;
}
