import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Frosted glass: backdrop blur + tint + rim + soft shadow.
///
/// The shadow is painted only OUTSIDE the shape so it never shows through
/// the translucent glass.
class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.borderRadius,
    required this.fill,
    this.boost = 0.0,
    this.rim = const Color(0x00FFFFFF),
    this.shadows = const <BoxShadow>[],
    this.blurSigma = 16.0,
    this.child,
  });

  final double borderRadius;

  /// Glass tint (usually white with some alpha).
  final Color fill;

  /// Extra white "flash" on top of [fill], 0..1.
  final double boost;
  final Color rim;
  final List<BoxShadow> shadows;
  final double blurSigma;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final br = BorderRadius.circular(borderRadius);
    final inner = Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: fill),
        if (boost > 0.003)
          ColoredBox(color: Color.fromRGBO(255, 255, 255, boost)),
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: br,
            border: Border.all(color: rim, width: 1),
          ),
        ),
        if (child != null) Center(child: child),
      ],
    );
    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (shadows.isNotEmpty)
          Positioned.fill(
            child: CustomPaint(painter: _ShadowPainter(borderRadius, shadows)),
          ),
        Positioned.fill(
          child: ClipRRect(
            borderRadius: br,
            // sigma <= 0.1 -> no BackdropFilter at all (the expensive part)
            child: blurSigma > 0.1
                ? BackdropFilter(
                    filter: ui.ImageFilter.blur(
                        sigmaX: blurSigma, sigmaY: blurSigma),
                    child: inner,
                  )
                : inner,
          ),
        ),
      ],
    );
  }
}

class _ShadowPainter extends CustomPainter {
  _ShadowPainter(this.radius, this.shadows);
  final double radius;
  final List<BoxShadow> shadows;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final outside = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Rect.fromLTWH(-400, -400, size.width + 800, size.height + 800))
      ..addRRect(rrect);
    canvas.save();
    canvas.clipPath(outside);
    for (final s in shadows) {
      canvas.drawRRect(
        rrect.shift(s.offset).inflate(s.spreadRadius),
        s.toPaint(),
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ShadowPainter old) => true;
}
