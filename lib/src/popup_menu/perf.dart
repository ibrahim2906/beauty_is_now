import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/scheduler.dart';

import 'style.dart';

/// The effect level actually used right now.
enum EffectiveQuality { high, balanced, low }

/// Watches frame times WHILE a menu animates and lowers the effect level
/// (never the motion) if the device can't keep up. Debug builds are always
/// slow, so the watcher is disabled there: test speed in profile / release.
class GlassPerf {
  GlassPerf._();

  /// Set by the menu while it is opening / closing.
  static bool active = false;

  static bool _listening = false;
  static int _score = 0;
  static int _level = 0; // 0 high, 1 balanced, 2 low (never goes back up)

  static void ensureStarted() {
    if (_listening || kDebugMode) return;
    _listening = true;
    SchedulerBinding.instance.addTimingsCallback(_onTimings);
  }

  static void _onTimings(List<FrameTiming> timings) {
    if (!active) return;
    for (final t in timings) {
      final ms = t.totalSpan.inMicroseconds / 1000.0;
      if (ms > 20.0) {
        _score += 2;
      } else if (ms < 14.0 && _score > 0) {
        _score -= 1;
      }
    }
    final lvl = _score >= 10 ? 2 : (_score >= 5 ? 1 : 0);
    if (lvl > _level) _level = lvl;
  }

  static EffectiveQuality resolve(GlassMenuQuality q) {
    if (q == GlassMenuQuality.high) return EffectiveQuality.high;
    if (q == GlassMenuQuality.balanced) return EffectiveQuality.balanced;
    if (q == GlassMenuQuality.low) return EffectiveQuality.low;
    if (_level >= 2) return EffectiveQuality.low;
    if (_level == 1) return EffectiveQuality.balanced;
    return EffectiveQuality.high;
  }

  /// Backdrop blur sigma for a quality level.
  static double blur(EffectiveQuality q, double sigma) {
    if (q == EffectiveQuality.low) return 0.0;
    if (q == EffectiveQuality.balanced) return sigma > 9.0 ? 9.0 : sigma;
    return sigma;
  }
}
