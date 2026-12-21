import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'color_utils.dart';
import 'entries.dart';
import 'glass_surface.dart';
import 'menu_button.dart';
import 'motion.dart';
import 'perf.dart';
import 'style.dart';

enum _Stage { idle, pressing, opening, open, closing }

/// Opens / closes a [GlassPopupMenu] from code.
class GlassMenuController extends ChangeNotifier {
  GlassPopupMenuState? _state;

  bool get isOpen => _state?.isOpen ?? false;

  Future<void> open() async {
    await _state?.open();
  }

  Future<void> close() async {
    await _state?.close();
  }

  void _ping() => notifyListeners();
}

/// Wraps ANY widget ([child]) and turns it into the trigger of a liquid-glass
/// menu: on press the widget lifts, on tap it morphs into the menu, and tapping
/// anywhere outside (or Esc / back) collapses it again.
///
/// If [child] has its own tap handling (e.g. an `ElevatedButton`), set
/// [triggerOnTap] to false and call `controller.open()` from its callback.
///
/// By default a frosted glass disc lifts from the trigger while it is pressed
/// and morphs into the menu. Set [showLiftedBackground] to `false` to skip the
/// disc: the trigger's icon (see [liftedChild]) still lifts, and the glass
/// only appears while it grows into the menu (and vanishes again while it
/// collapses), so no leftover disc is ever drawn behind the icon.
class GlassPopupMenu extends StatefulWidget {
  const GlassPopupMenu({
    super.key,
    required this.child,
    this.items = const <GlassMenuEntry>[],
    this.liftedChild,
    this.menuBuilder,
    this.menuSize,
    this.style = const GlassMenuStyle(),
    this.controller,
    this.triggerBorderRadius,
    this.triggerOnTap = true,
    this.enabled = true,
    this.showLiftedBackground = true,
    this.onOpened,
    this.onClosed,
    this.onSelected,
  }) : assert(
          menuBuilder == null || menuSize != null,
          'menuSize is required when menuBuilder is used',
        );

  /// The trigger (any widget).
  final Widget child;

  /// Menu rows.
  final List<GlassMenuEntry> items;

  /// Content drawn inside the lifted glass while it morphs (typically the
  /// icon of the button). Fades out as the menu grows.
  final Widget? liftedChild;

  /// Replace the default rows with your own widget.
  final Widget Function(BuildContext context, VoidCallback close)? menuBuilder;

  /// Size of the custom menu (required with [menuBuilder]).
  final Size? menuSize;

  final GlassMenuStyle style;
  final GlassMenuController? controller;

  /// Corner radius of the trigger. null = fully round (circle / pill).
  final double? triggerBorderRadius;

  /// false = don't attach a tap handler to [child]; use the [controller].
  final bool triggerOnTap;
  final bool enabled;

  /// Whether the frosted glass disc (blur, tint, rim, shadow) is drawn behind
  /// the trigger while it is pressed / lifted and while the menu collapses
  /// back. Defaults to `true` (unchanged behaviour).
  ///
  /// When `false`, no disc is drawn at rest, on press or at the end of the
  /// collapse; the glass fades in only as it grows into the menu. If
  /// [liftedChild] is null, [child] is lifted instead so the trigger never
  /// disappears while pressed.
  final bool showLiftedBackground;
  final VoidCallback? onOpened;
  final VoidCallback? onClosed;
  final ValueChanged<GlassMenuItem>? onSelected;

  @override
  State<GlassPopupMenu> createState() => GlassPopupMenuState();
}

class _Repaint extends ChangeNotifier {
  void ping() => notifyListeners();
}

class _Look {
  const _Look({
    required this.rect,
    required this.radius,
    required this.fill,
    required this.boost,
    required this.rim,
    required this.shadows,
    required this.contentAlpha,
    required this.contentBlur,
    required this.iconAlpha,
    required this.iconBlur,
    required this.iconScale,
    required this.glass,
  });

  final Rect rect;
  final double radius;
  final Color fill;
  final double boost;
  final Color rim;
  final List<BoxShadow> shadows;
  final double contentAlpha;
  final double contentBlur;
  final double iconAlpha;
  final double iconBlur;
  final double iconScale;

  /// 0..1 visibility of the glass (blur included). Always 1 unless
  /// `showLiftedBackground` is false.
  final double glass;
}

class GlassPopupMenuState extends State<GlassPopupMenu>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _press = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 110),
    reverseDuration: const Duration(milliseconds: 150),
  );
  late final AnimationController _anim = AnimationController(vsync: this);
  final _Repaint _repaint = _Repaint();
  final ValueNotifier<int> _hover = ValueNotifier<int>(-1);
  // _hover is NOT merged: rows listen to it themselves, so hovering never
  // rebuilds the whole overlay.
  late final Listenable _all = Listenable.merge([_press, _anim, _repaint]);

  _Stage _stage = _Stage.idle;
  OverlayEntry? _entry;
  bool _pendingClose = false;
  EffectiveQuality _q = EffectiveQuality.high;
  Widget? _bodyCache; // menu rows, built once per open

  // geometry (overlay coordinates)
  Rect _trigger = Rect.zero;
  Rect _menu = Rect.zero;
  Size _screen = Size.zero;
  EdgeInsets _safe = EdgeInsets.zero;
  late ResolvedGlassStyle _rs = widget.style.resolve(Brightness.light);

  // Inherited values are read ONLY in didChangeDependencies (never from a
  // gesture / animation callback), so this State registers its dependencies
  // at the one place Flutter expects it.
  Brightness _brightness = Brightness.light;
  EdgeInsets _mqPadding = EdgeInsets.zero;

  bool get isOpen => _stage == _Stage.open || _stage == _Stage.opening;

  // ------------------------------------------------------------------ life
  @override
  void initState() {
    super.initState();
    widget.controller?._state = this;
    _press.addStatusListener(_onPressStatus);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _brightness = Theme.of(context).brightness;
    _mqPadding = MediaQuery.maybeOf(context)?.padding ?? EdgeInsets.zero;
  }

  @override
  void didUpdateWidget(GlassPopupMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?._state = null;
      widget.controller?._state = this;
    }
  }

  @override
  void dispose() {
    widget.controller?._state = null;
    WidgetsBinding.instance.removeObserver(this);
    _removeOverlay();
    _press.dispose();
    _anim.dispose();
    _repaint.dispose();
    _hover.dispose();
    super.dispose();
  }

  @override
  Future<bool> didPopRoute() async {
    if (_stage == _Stage.open || _stage == _Stage.opening) {
      close();
      return true;
    }
    return false;
  }

  @override
  void didChangeMetrics() {
    // rotation / resize while open: collapse instead of mis-placing the menu
    if (_stage == _Stage.open) close();
  }

  // ------------------------------------------------------------- stage util
  void _setStage(_Stage s) {
    _stage = s;
    if (mounted) setState(() {});
    _repaint.ping();
  }

  void _onPressStatus(AnimationStatus s) {
    if (s == AnimationStatus.dismissed && _stage == _Stage.pressing) {
      _removeOverlay();
      _setStage(_Stage.idle);
    }
  }

  void _removeOverlay() {
    final e = _entry;
    _entry = null;
    _bodyCache = null;
    GlassPerf.active = false;
    if (e != null) {
      e.remove();
      e.dispose();
    }
    WidgetsBinding.instance.removeObserver(this);
  }

  // ---------------------------------------------------------------- opening
  bool _prepare() {
    if (!mounted) return false;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return false;
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return false;
    final overlayBox = overlay.context.findRenderObject();
    if (overlayBox is! RenderBox) return false;

    final topLeft = box.localToGlobal(Offset.zero, ancestor: overlayBox);
    _trigger = topLeft & box.size;
    _screen = overlayBox.size;
    _safe = _mqPadding;
    _rs = widget.style.resolve(_brightness);
    _menu = _computeMenuRect();
    GlassPerf.ensureStarted();
    _q = GlassPerf.resolve(widget.style.quality);
    _bodyCache = null;

    _entry = OverlayEntry(builder: _buildOverlay);
    overlay.insert(_entry!);
    WidgetsBinding.instance.addObserver(this);
    return true;
  }

  Size _menuSizeFor() {
    final s = widget.style;
    double w;
    double h;
    if (widget.menuBuilder != null) {
      w = widget.menuSize!.width;
      h = widget.menuSize!.height;
    } else {
      w = s.menuWidth;
      h = s.verticalPadding * 2;
      for (final e in widget.items) {
        if (e is GlassMenuItem) {
          h += s.rowHeight;
        } else if (e is GlassMenuDivider) {
          h += s.groupGap;
        }
      }
    }
    final maxW = _screen.width - _safe.horizontal - s.screenMargin * 2;
    final maxH = _screen.height - _safe.vertical - s.screenMargin * 2;
    return Size(
        math.min(w, math.max(120.0, maxW)), math.min(h, math.max(80.0, maxH)));
  }

  Rect _computeMenuRect() {
    final s = widget.style;
    final size = _menuSizeFor();
    final center = _trigger.center;
    final p = Rect.fromCenter(
      center: center,
      width: _trigger.width * s.pressScale,
      height: _trigger.height * s.pressScale,
    );

    var a = s.alignment;
    if (a == GlassMenuAlignment.auto) {
      final f = center.dx / math.max(1.0, _screen.width);
      if (f > 0.6) {
        a = GlassMenuAlignment.right;
      } else if (f < 0.4) {
        a = GlassMenuAlignment.left;
      } else {
        a = GlassMenuAlignment.center;
      }
    }

    double left;
    if (a == GlassMenuAlignment.right) {
      left = p.right - size.width;
    } else if (a == GlassMenuAlignment.left) {
      left = p.left;
    } else {
      left = center.dx - size.width / 2;
    }
    final minL = _safe.left + s.screenMargin;
    final maxL = _screen.width - _safe.right - s.screenMargin - size.width;
    left = left.clamp(minL, math.max(minL, maxL)).toDouble();

    final minT = _safe.top + s.screenMargin;
    final maxB = _screen.height - _safe.bottom - s.screenMargin;
    var top = p.top;
    if (top + size.height > maxB) {
      // not enough room below -> open upwards, hanging off the bottom corner
      final upTop = p.bottom - size.height;
      top = upTop >= minT ? upTop : maxB - size.height;
    }
    top = top.clamp(minT, math.max(minT, maxB - size.height)).toDouble();
    return Rect.fromLTWH(left, top, size.width, size.height);
  }

  bool _startPress() {
    if (!mounted || !widget.enabled || _stage != _Stage.idle) return false;
    if (!_prepare()) return false;
    _hover.value = -1;
    _pendingClose = false;
    _setStage(_Stage.pressing);
    _press.forward(from: 0.0);
    return true;
  }

  void _cancelPress() {
    if (_stage != _Stage.pressing) return;
    _press.reverse();
  }

  /// Opens the menu (runs the press-lift first if the user did not press).
  Future<void> open() async {
    if (!mounted || !widget.enabled) return;
    if (_stage == _Stage.idle) {
      if (!_startPress()) return;
    }
    if (_stage != _Stage.pressing) return;

    if (_press.value < 1.0) {
      final ms = ((1.0 - _press.value) * 90).round();
      await _press.animateTo(1.0, duration: Duration(milliseconds: ms));
    }
    if (!mounted || _stage != _Stage.pressing) return;

    _setStage(_Stage.opening);
    GlassPerf.active = true;
    widget.controller?._ping();
    widget.onOpened?.call();
    _anim.duration = Duration(
      milliseconds: (GlassMotion.openMs / widget.style.speed).round(),
    );
    await _anim.forward(from: 0.0);
    GlassPerf.active = false;
    if (!mounted || _stage != _Stage.opening) return;
    _setStage(_Stage.open);
    if (_pendingClose) {
      _pendingClose = false;
      close();
    }
  }

  // ---------------------------------------------------------------- closing
  Future<void> close() async {
    if (_stage == _Stage.opening || _stage == _Stage.pressing) {
      _pendingClose = true; // finish the morph first -> always smooth
      return;
    }
    if (_stage != _Stage.open) return;
    _setStage(_Stage.closing);
    GlassPerf.active = true;
    _anim.duration = Duration(
      milliseconds: (GlassMotion.closeMs / widget.style.speed).round(),
    );
    await _anim.forward(from: 0.0);
    if (!mounted) return;
    _removeOverlay();
    _press.value = 0.0;
    _hover.value = -1;
    _setStage(_Stage.idle);
    widget.controller?._ping();
    widget.onClosed?.call();
  }

  Future<void> _select(GlassMenuItem item, int index) async {
    if (_stage != _Stage.open || !item.enabled) return;
    _hover.value = index;
    HapticFeedback.selectionClick();
    item.onTap?.call();
    widget.onSelected?.call(item);
    await Future<void>.delayed(
      Duration(milliseconds: (120 / widget.style.speed).round()),
    );
    if (!mounted) return;
    await close();
  }

  // ------------------------------------------------------------ trigger tree
  double _childOpacity() {
    if (_stage == _Stage.idle) return 1.0;
    if (_stage == _Stage.pressing) return 1.0 - clamp01(_press.value * 3.0);
    if (_stage == _Stage.closing) {
      final ms = _anim.value * GlassMotion.closeMs;
      return clamp01((ms - (GlassMotion.closeMs - 60.0)) / 60.0);
    }
    return 0.0;
  }

  @override
  Widget build(BuildContext context) {
    Widget trigger = AnimatedBuilder(
      animation: _all,
      child: widget.child,
      builder: (context, child) =>
          Opacity(opacity: _childOpacity(), child: child),
    );
    if (widget.triggerOnTap) {
      trigger = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: widget.enabled ? (_) => _startPress() : null,
        onTapCancel: widget.enabled ? _cancelPress : null,
        onTap: widget.enabled ? open : null,
        child: trigger,
      );
    }
    return trigger;
  }

  // ----------------------------------------------------------------- overlay
  Widget _buildOverlay(BuildContext overlayContext) {
    return Material(
      type: MaterialType.transparency,
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.escape): () => close(),
        },
        child: Focus(
          autofocus: true,
          child: AnimatedBuilder(
            animation: _all,
            builder: (context, _) => _buildLayers(context),
          ),
        ),
      ),
    );
  }

  Rect _morph(Rect from, Rect to, MotionFrame f) {
    final w = from.width + (to.width - from.width) * f.wp;
    final h = from.height + (to.height - from.height) * f.hp;
    final cx = from.center.dx + (to.center.dx - from.center.dx) * f.cxp;
    final cy = from.center.dy + (to.center.dy - from.center.dy) * f.cyp;
    return Rect.fromCenter(
      center: Offset(cx, cy),
      width: math.max(1.0, w),
      height: math.max(1.0, h),
    );
  }

  _Look _look() {
    final s = widget.style;
    final rs = _rs;
    final r0 = widget.triggerBorderRadius ?? _trigger.shortestSide / 2;
    final menuR = s.menuRadius;
    final disc = 1.0 - _childOpacity();

    Rect rect;
    double radius;
    Color fill;
    double boost = 0.0;
    Color rim;
    List<BoxShadow> shadows;
    double contentAlpha = 0.0;
    double contentBlur = 0.0;
    double iconAlpha = 1.0;
    double iconBlur = 0.0;
    double iconScale = 1.0;
    // 1 = glass fully visible. Only lowered when showLiftedBackground is false.
    double glass = 1.0;
    final hideLifted = !widget.showLiftedBackground;

    if (_stage == _Stage.pressing) {
      final k = Curves.easeOutCubic.transform(clamp01(_press.value));
      final sc = 1.0 + (s.pressScale - 1.0) * k;
      rect = Rect.fromCenter(
        center: _trigger.center,
        width: _trigger.width * sc,
        height: _trigger.height * sc,
      );
      radius = r0 * sc;
      fill = Color.lerp(rs.buttonColor, rs.pressedButtonColor, k)!;
      shadows = rs.buttonShadows;
      rim = scaleAlpha(rs.rimColor, 0.0);
      iconScale = sc;
      if (hideLifted) glass = 0.0;
    } else if (_stage == _Stage.closing) {
      final f = GlassMotion.close(_anim.value * GlassMotion.closeMs);
      final to = _trigger;
      rect = _morph(_menu, to, f);
      radius = menuR + (r0 - menuR) * clamp01(f.wp);
      fill = Color.lerp(rs.buttonColor, rs.menuColor, clamp01(f.mix))!;
      boost = f.boost;
      shadows = BoxShadow.lerpList(
            rs.buttonShadows,
            rs.menuShadows,
            clamp01(f.mix),
          ) ??
          const <BoxShadow>[];
      rim = scaleAlpha(rs.rimColor, clamp01(f.mix));
      contentAlpha = f.contentAlpha;
      contentBlur = f.contentBlur;
      iconAlpha = f.iconAlpha;
      iconBlur = f.iconBlur;
      // glass shrinks away together with the menu: gone once it is button-sized
      if (hideLifted) glass = 1.0 - clamp01(f.wp);
    } else {
      // opening / open
      final f = GlassMotion.open(_anim.value * GlassMotion.openMs);
      final from = Rect.fromCenter(
        center: _trigger.center,
        width: _trigger.width * s.pressScale,
        height: _trigger.height * s.pressScale,
      );
      rect = _morph(from, _menu, f);
      final r1 = r0 * s.pressScale;
      radius = r1 + (menuR - r1) * clamp01(f.wp);
      final base = Color.lerp(
          rs.buttonColor, rs.pressedButtonColor, clamp01(f.pressBoost))!;
      fill = Color.lerp(base, rs.menuColor, clamp01(f.mix))!;
      boost = f.boost;
      shadows = BoxShadow.lerpList(
            rs.buttonShadows,
            rs.menuShadows,
            clamp01(f.mix),
          ) ??
          const <BoxShadow>[];
      rim = scaleAlpha(rs.rimColor, clamp01(f.mix));
      contentAlpha = f.contentAlpha;
      contentBlur = f.contentBlur;
      iconAlpha = f.iconAlpha;
      iconBlur = f.iconBlur;
      iconScale = s.pressScale;
      // glass grows out of the icon together with the menu
      if (hideLifted) glass = clamp01(f.wp);
    }

    radius = math.min(radius, rect.shortestSide / 2);
    // cheaper effects on weaker devices (motion stays identical)
    if (_q == EffectiveQuality.low) {
      shadows = const <BoxShadow>[];
      contentBlur = 0.0;
    } else if (_q == EffectiveQuality.balanced) {
      if (shadows.length > 1) shadows = <BoxShadow>[shadows.first];
      contentBlur = contentBlur * 0.5;
    }
    if (disc < 1.0) {
      fill = scaleAlpha(fill, disc);
      rim = scaleAlpha(rim, disc);
      shadows = scaleShadows(shadows, disc);
    }
    if (glass < 1.0) {
      fill = scaleAlpha(fill, glass);
      rim = scaleAlpha(rim, glass);
      shadows = scaleShadows(shadows, glass);
    }
    return _Look(
      rect: rect,
      radius: radius,
      fill: fill,
      glass: glass,
      boost: boost * disc * glass,
      rim: rim,
      shadows: shadows,
      contentAlpha: contentAlpha,
      contentBlur: contentBlur * 1.0,
      iconAlpha: iconAlpha,
      iconBlur: iconBlur,
      iconScale: iconScale,
    );
  }

  Widget _blur(double sigma, Widget child) {
    if (sigma < 0.05) return child;
    return ImageFiltered(
      imageFilter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
      child: child,
    );
  }

  Widget _buildLayers(BuildContext context) {
    final look = _look();
    final rs = _rs;
    // The widget that lifts with the glass. Without a glass disc the trigger
    // itself is lifted, so it never vanishes while pressed.
    final lifted = widget.liftedChild ??
        (widget.showLiftedBackground ? null : widget.child);

    return Stack(
      fit: StackFit.expand,
      children: [
        // tap on an empty place -> collapse
        if (_stage == _Stage.opening || _stage == _Stage.open)
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => close(),
              child: ColoredBox(color: rs.barrierColor),
            ),
          ),

        // the glass
        Positioned.fromRect(
          rect: look.rect,
          child: IgnorePointer(
            child: GlassSurface(
              borderRadius: look.radius,
              fill: look.fill,
              boost: clamp01(look.boost),
              rim: look.rim,
              shadows: look.shadows,
              blurSigma:
                  GlassPerf.blur(_q, widget.style.blurSigma) * look.glass,
            ),
          ),
        ),

        // the button's own icon, lifted with the glass
        if (look.iconAlpha > 0.01 && lifted != null)
          Positioned.fromRect(
            rect: Rect.fromCenter(
              center: look.rect.center,
              width: _trigger.width + 48,
              height: _trigger.height + 48,
            ),
            child: IgnorePointer(
              child: Center(
                child: _blur(
                  look.iconBlur,
                  Opacity(
                    opacity: clamp01(look.iconAlpha),
                    child: Transform.scale(
                      scale: look.iconScale,
                      child: SizedBox(
                        width: _trigger.width,
                        height: _trigger.height,
                        child: Center(child: lifted),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

        // the menu content, scaled into the glass
        if (look.contentAlpha > 0.004)
          Positioned.fromRect(
            rect: look.rect,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(look.radius),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: _menu.left - look.rect.left,
                    top: _menu.top - look.rect.top,
                    width: _menu.width,
                    height: _menu.height,
                    child: _buildContent(look),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  /// Rows are built and rasterised ONCE (RepaintBoundary); every frame only
  /// moves / scales / fades that cached layer on the GPU.
  Widget _makeBody() {
    return RepaintBoundary(
      child: SizedBox(
        width: _menu.width,
        height: _menu.height,
        child: Stack(
          children: [
            // swallow taps on the menu's empty padding
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {},
              ),
            ),
            Positioned.fill(child: _menuBody()),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(_Look look) {
    _bodyCache ??= _makeBody();
    Widget body = IgnorePointer(
      ignoring: _stage != _Stage.open,
      child: _bodyCache,
    );

    final sx = look.rect.width / _menu.width;
    final sy = look.rect.height / _menu.height;
    final d = look.rect.center - _menu.center;
    final m = Matrix4.translationValues(d.dx, d.dy, 0.0) *
        Matrix4.diagonal3Values(sx, sy, 1.0);
    body = Transform(alignment: Alignment.center, transform: m, child: body);
    body = _blur(look.contentBlur, body);
    return Opacity(opacity: clamp01(look.contentAlpha), child: body);
  }

  Widget _menuBody() {
    if (widget.menuBuilder != null) {
      return widget.menuBuilder!(context, () => close());
    }
    final s = widget.style;
    final rs = _rs;
    final hasIcons = widget.items.any(
      (e) => e is GlassMenuItem && (e.icon != null || e.leading != null),
    );
    final children = <Widget>[];
    var index = 0;
    for (final e in widget.items) {
      if (e is GlassMenuItem) {
        children.add(_buildRow(e, index, hasIcons));
        index++;
      } else if (e is GlassMenuDivider) {
        children.add(
          SizedBox(
            height: s.groupGap,
            child: e.showLine
                ? Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: s.horizontalPadding,
                      ),
                      child: SizedBox(
                        height: 1,
                        child: ColoredBox(color: rs.dividerColor),
                      ),
                    ),
                  )
                : null,
          ),
        );
      }
    }
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: s.verticalPadding),
      child: Column(mainAxisSize: MainAxisSize.min, children: children),
    );
  }

  Widget _buildRow(GlassMenuItem item, int index, bool hasIcons) {
    final s = widget.style;
    final rs = _rs;
    final color = item.destructive ? rs.destructiveColor : rs.labelColor;
    final iconColor = item.iconColor ??
        (item.destructive ? rs.destructiveColor : rs.iconColor);

    Widget? leading = item.leading;
    if (leading == null && item.icon != null) {
      leading = Icon(item.icon, size: s.iconSize, color: iconColor);
    }

    final label = Text(
      item.label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: s.fontSize,
        color: color,
        fontWeight: FontWeight.w400,
        decoration: TextDecoration.none,
      ).merge(s.labelStyle),
    );

    Widget row = SizedBox(
      height: s.rowHeight,
      child: Stack(
        children: [
          // highlight pill (hover / press)
          Positioned(
            left: 8,
            right: 8,
            top: 2,
            bottom: 2,
            child: ValueListenableBuilder<int>(
              valueListenable: _hover,
              builder: (context, v, _) => AnimatedOpacity(
                opacity: v == index ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 90),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: rs.highlightColor,
                    borderRadius: BorderRadius.circular(s.rowHeight / 2),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: s.horizontalPadding,
            ),
            child: Row(
              children: [
                if (hasIcons) ...[
                  SizedBox(
                    width: s.iconSize,
                    child: Center(child: leading),
                  ),
                  SizedBox(width: s.iconGap),
                ],
                Expanded(child: label),
              ],
            ),
          ),
        ],
      ),
    );

    if (!item.enabled) {
      return Opacity(opacity: 0.4, child: row);
    }
    row = MouseRegion(
      onEnter: (_) {
        if (_stage == _Stage.open) _hover.value = index;
      },
      onExit: (_) {
        if (_stage == _Stage.open && _hover.value == index) _hover.value = -1;
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) {
          if (_stage == _Stage.open) _hover.value = index;
        },
        onTapCancel: () {
          if (_stage == _Stage.open && _hover.value == index) _hover.value = -1;
        },
        onTap: () => _select(item, index),
        child: Semantics(button: true, label: item.label, child: row),
      ),
    );
    return row;
  }
}

/// Ready-made button + menu: a [GlassMenuButton] wrapped in a
/// [GlassPopupMenu]. [size], [width], [height] and [borderRadius] are free.
///
/// Pass `showBackground: false` for an icon-only trigger (no frosted circle):
///
/// ```dart
/// GlassPopupMenuButton(
///   showBackground: false,
///   icon: const Icon(Icons.more_horiz, color: Colors.white),
///   items: const [GlassMenuItem(label: 'Edit', icon: Icons.edit)],
/// )
/// ```
class GlassPopupMenuButton extends StatelessWidget {
  const GlassPopupMenuButton({
    super.key,
    this.items = const <GlassMenuEntry>[],
    this.size = 46,
    this.width,
    this.height,
    this.borderRadius,
    this.icon,
    this.style = const GlassMenuStyle(),
    this.controller,
    this.enabled = true,
    this.showBackground = true,
    this.showLiftedBackground,
    this.menuBuilder,
    this.menuSize,
    this.onOpened,
    this.onClosed,
    this.onSelected,
  });

  final List<GlassMenuEntry> items;
  final double size;
  final double? width;
  final double? height;
  final double? borderRadius;

  /// Replaces the three dots.
  final Widget? icon;
  final GlassMenuStyle style;
  final GlassMenuController? controller;
  final bool enabled;

  /// Whether the frosted glass circle / pill is drawn behind the icon.
  /// Defaults to `true`. With `false` only [icon] is shown (the full
  /// [size] / [width] x [height] box is still tappable), and no glass disc
  /// is drawn while pressing, lifting or collapsing either.
  final bool showBackground;

  /// Overrides [showBackground] for the lift / morph animation only.
  /// null (default) = follows [showBackground].
  final bool? showLiftedBackground;
  final Widget Function(BuildContext context, VoidCallback close)? menuBuilder;
  final Size? menuSize;
  final VoidCallback? onOpened;
  final VoidCallback? onClosed;
  final ValueChanged<GlassMenuItem>? onSelected;

  @override
  Widget build(BuildContext context) {
    final rs = style.resolve(Theme.of(context).brightness);
    final w = width ?? size;
    final h = height ?? size;
    final radius = borderRadius ?? math.min(w, h) / 2;
    final content =
        icon ?? GlassMenuDots(size: math.min(w, h), color: rs.dotsColor);

    return GlassPopupMenu(
      items: items,
      style: style,
      controller: controller,
      enabled: enabled,
      menuBuilder: menuBuilder,
      menuSize: menuSize,
      onOpened: onOpened,
      onClosed: onClosed,
      onSelected: onSelected,
      triggerBorderRadius: radius,
      showLiftedBackground: showLiftedBackground ?? showBackground,
      liftedChild: content,
      child: GlassMenuButton(
        width: w,
        height: h,
        borderRadius: radius,
        style: style,
        showBackground: showBackground,
        child: content,
      ),
    );
  }
}
