// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

double clamp01(double x) => x < 0.0 ? 0.0 : (x > 1.0 ? 1.0 : x);

/// Multiplies the alpha of [c] by [k] (0..1).
Color scaleAlpha(Color c, double k) {
  if (k >= 1.0) return c;
  return c.withOpacity(clamp01(c.opacity * k));
}

List<BoxShadow> scaleShadows(List<BoxShadow> list, double k) {
  if (k >= 1.0) return list;
  return [
    for (final s in list)
      BoxShadow(
        color: scaleAlpha(s.color, k),
        blurRadius: s.blurRadius,
        spreadRadius: s.spreadRadius,
        offset: s.offset,
      ),
  ];
}
