// The animation, measured frame-by-frame from the reference recording.
//
// Every curve is a list of [milliseconds, value] samples. Between samples the
// values are joined with a cubic Hermite spline that is flat at local
// extremes (so it never overshoots by itself).
//
// The SHAPE is described relative to two anchor rectangles:
//   opening : from the lifted (pressed) button  ->  to the menu
//   closing : from the menu                     ->  to the resting button
// with four progress tracks (width, height, centre-x, centre-y).  0 = start
// rectangle, 1 = end rectangle.  Because they are normalised, the same
// numbers work for any button size / menu size / screen position.

class Track {
  Track(List<List<double>> pts)
      : t = [for (final p in pts) p[0]],
        v = [for (final p in pts) p[1]],
        m = _tangents(
          [for (final p in pts) p[0]],
          [for (final p in pts) p[1]],
        );

  final List<double> t;
  final List<double> v;
  final List<double> m;

  static List<double> _tangents(List<double> t, List<double> v) {
    final n = t.length;
    final m = List<double>.filled(n, 0.0);
    if (n < 2) return m;
    for (var i = 0; i < n; i++) {
      double d;
      if (i == 0) {
        d = (v[1] - v[0]) / (t[1] - t[0]);
      } else if (i == n - 1) {
        d = (v[n - 1] - v[n - 2]) / (t[n - 1] - t[n - 2]);
      } else {
        final a = (v[i] - v[i - 1]) / (t[i] - t[i - 1]);
        final b = (v[i + 1] - v[i]) / (t[i + 1] - t[i]);
        d = (a * b <= 0) ? 0.0 : (v[i + 1] - v[i - 1]) / (t[i + 1] - t[i - 1]);
      }
      m[i] = d;
    }
    return m;
  }

  double at(double x) {
    final n = t.length;
    if (x <= t.first) return v.first;
    if (x >= t.last) return v.last;
    var i = 0;
    while (i < n - 2 && x > t[i + 1]) {
      i++;
    }
    final h = t[i + 1] - t[i];
    final s = (x - t[i]) / h;
    final s2 = s * s;
    final s3 = s2 * s;
    return (2 * s3 - 3 * s2 + 1) * v[i] +
        (s3 - 2 * s2 + s) * h * m[i] +
        (-2 * s3 + 3 * s2) * v[i + 1] +
        (s3 - s2) * h * m[i + 1];
  }
}

/// Everything that animates, sampled at one instant.
class MotionFrame {
  const MotionFrame({
    required this.wp,
    required this.hp,
    required this.cxp,
    required this.cyp,
    required this.mix,
    required this.boost,
    required this.pressBoost,
    required this.contentAlpha,
    required this.contentBlur,
    required this.iconAlpha,
    required this.iconBlur,
  });

  /// Shape progress (width, height, centre x, centre y). 0..1 (+ tiny overshoot).
  final double wp, hp, cxp, cyp;

  /// 0 = button glass colour, 1 = menu glass colour.
  final double mix;

  /// Extra white flash over the glass (0..1).
  final double boost;

  /// 1 = button still shows its "pressed" brightness.
  final double pressBoost;

  /// Menu rows: opacity and blur (logical px).
  final double contentAlpha, contentBlur;

  /// The button's icon: opacity and blur (logical px).
  final double iconAlpha, iconBlur;
}

class GlassMotion {
  GlassMotion._();

  /// Length of the open morph (after the press), in ms at speed 1.
  static const double openMs = 366;

  /// Length of the close morph, in ms at speed 1.
  static const double closeMs = 463;

  // ------------------------------- OPEN -----------------------------------
  static final Track _oWp = Track(const [
    [0, 0],
    [33, 0.08],
    [66, 0.48],
    [133, 0.88],
    [233, 0.967],
    [266, 1.009],
    [366, 1],
  ]);
  static final Track _oHp = Track(const [
    [0, 0],
    [33, 0.138],
    [66, 0.617],
    [133, 0.893],
    [233, 0.973],
    [266, 1.004],
    [366, 1],
  ]);
  static final Track _oCx = Track(const [
    [0, 0],
    [33, 0.071],
    [66, 0.493],
    [133, 0.895],
    [233, 0.986],
    [266, 1.006],
    [366, 1],
  ]);
  static final Track _oCy = Track(const [
    [0, 0],
    [33, 0.178],
    [66, 0.722],
    [133, 0.977],
    [233, 1.004],
    [266, 1.004],
    [366, 1],
  ]);
  static final Track _oMix = Track(const [
    [0, 0],
    [33, 0.12],
    [66, 0.34],
    [133, 1],
    [366, 1],
  ]);
  static final Track _oBoost = Track(const [
    [0, 0],
    [66, 0],
    [133, 0.11],
    [233, 0.11],
    [266, 0.04],
    [366, 0],
  ]);
  static final Track _oPress = Track(const [
    [0, 1],
    [40, 0],
    [366, 0],
  ]);
  static final Track _oContentA = Track(const [
    [0, 0],
    [33, 0.08],
    [66, 0.4],
    [100, 0.8],
    [133, 1],
    [366, 1],
  ]);
  static final Track _oContentB = Track(const [
    [0, 6],
    [33, 5.5],
    [66, 3.5],
    [100, 1.2],
    [133, 0],
    [366, 0],
  ]);
  static final Track _oIconA = Track(const [
    [0, 1],
    [40, 0.35],
    [70, 0],
    [366, 0],
  ]);
  static final Track _oIconB = Track(const [
    [0, 0],
    [40, 3],
    [70, 5],
    [366, 5],
  ]);

  static MotionFrame open(double ms) => MotionFrame(
        wp: _oWp.at(ms),
        hp: _oHp.at(ms),
        cxp: _oCx.at(ms),
        cyp: _oCy.at(ms),
        mix: _oMix.at(ms),
        boost: _oBoost.at(ms),
        pressBoost: _oPress.at(ms),
        contentAlpha: _oContentA.at(ms),
        contentBlur: _oContentB.at(ms),
        iconAlpha: _oIconA.at(ms),
        iconBlur: _oIconB.at(ms),
      );

  // ------------------------------- CLOSE ----------------------------------
  // (the first 30 ms are the instant before the white flash starts)
  static final Track _cWp = Track(const [
    [0, 0],
    [30, 0],
    [97, 0.352],
    [163, 0.78],
    [197, 1],
    [463, 1],
  ]);
  static final Track _cHp = Track(const [
    [0, 0],
    [30, 0],
    [97, 0.364],
    [163, 0.795],
    [197, 1],
    [463, 1],
  ]);
  static final Track _cCx = Track(const [
    [0, 0],
    [30, 0],
    [97, 0.357],
    [163, 0.80],
    [197, 1],
    [463, 1],
  ]);
  static final Track _cCy = Track(const [
    [0, 0],
    [30, 0],
    [97, 0.05],
    [163, 0.59],
    [197, 1],
    [463, 1],
  ]);
  static final Track _cMix = Track(const [
    [0, 1],
    [163, 1],
    [197, 0.30],
    [263, 0.21],
    [330, 0.12],
    [430, 0.02],
    [463, 0],
  ]);
  static final Track _cBoost = Track(const [
    [0, 0],
    [30, 0.66],
    [63, 0.66],
    [97, 0.09],
    [163, 0.09],
    [197, 0],
    [463, 0],
  ]);
  static final Track _cContentA = Track(const [
    [0, 1],
    [63, 0.9],
    [97, 0],
    [463, 0],
  ]);
  static final Track _cContentB = Track(const [
    [0, 0],
    [63, 1],
    [97, 5],
    [463, 5],
  ]);
  static final Track _cIconA = Track(const [
    [0, 0],
    [130, 0],
    [163, 0.3],
    [197, 1],
    [463, 1],
  ]);
  static final Track _cIconB = Track(const [
    [0, 6],
    [130, 6],
    [163, 4],
    [197, 0],
    [463, 0],
  ]);

  static MotionFrame close(double ms) => MotionFrame(
        wp: _cWp.at(ms),
        hp: _cHp.at(ms),
        cxp: _cCx.at(ms),
        cyp: _cCy.at(ms),
        mix: _cMix.at(ms),
        boost: _cBoost.at(ms),
        pressBoost: 0.0,
        contentAlpha: _cContentA.at(ms),
        contentBlur: _cContentB.at(ms),
        iconAlpha: _cIconA.at(ms),
        iconBlur: _cIconB.at(ms),
      );
}
