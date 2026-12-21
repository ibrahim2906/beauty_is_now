import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:beauty_is_now/beauty_is_now.dart';

void main() {
  group('BeautySegmentedBar Tests', () {
    testWidgets('renders all segment labels', (WidgetTester tester) async {
      int selected = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BeautySegmentedBar.fromStrings(
              items: const ['Tab 1', 'Tab 2', 'Tab 3'],
              currentIndex: selected,
              onChanged: (index) => selected = index,
            ),
          ),
        ),
      );

      expect(find.text('Tab 1'), findsOneWidget);
      expect(find.text('Tab 2'), findsOneWidget);
      expect(find.text('Tab 3'), findsOneWidget);

      await tester.tap(find.text('Tab 2'));
      await tester.pumpAndSettle();
      expect(selected, 1);
    });

    testWidgets('grows while dragging the pill and shrinks on release', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 320,
                child: BeautySegmentedBar.fromStrings(
                  items: const ['Tab 1', 'Tab 2', 'Tab 3'],
                  currentIndex: 0,
                  onChanged: (_) {},
                ),
              ),
            ),
          ),
        ),
      );

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(BeautySegmentedBar)),
      );
      await gesture.moveBy(const Offset(40, 0));
      await tester.pump(const Duration(milliseconds: 300));

      expect(
        tester
            .widgetList<AnimatedScale>(find.byType(AnimatedScale))
            .first
            .scale,
        1.03,
      );

      await gesture.up();
      await tester.pumpAndSettle();

      expect(
        tester
            .widgetList<AnimatedScale>(find.byType(AnimatedScale))
            .first
            .scale,
        1.0,
      );
    });
  });

  group('BeautyWindow Tests', () {
    testWidgets('renders title, close button and confirm button', (
      WidgetTester tester,
    ) async {
      bool confirmed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BeautyWindow(
              title: 'Test Window',
              onConfirm: () => confirmed = true,
              child: const Text('Dialog Content'),
            ),
          ),
        ),
      );

      expect(find.text('Test Window'), findsOneWidget);
      expect(find.text('Dialog Content'), findsOneWidget);
      expect(find.byType(BeautyCloseButton), findsOneWidget);
      expect(find.byType(BeautyConfirmButton), findsOneWidget);

      await tester.tap(find.byType(BeautyConfirmButton));
      await tester.pumpAndSettle();
      expect(confirmed, true);
    });
  });

  group('BeautyNavBar Tests', () {
    testWidgets('renders all nav items and triggers onChanged', (
      WidgetTester tester,
    ) async {
      int activeIndex = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BeautyNavBar(
              currentIndex: activeIndex,
              onChanged: (index) => activeIndex = index,
              items: const [
                BeautyNavItem(label: 'Home', icon: Icons.home),
                BeautyNavItem(label: 'Search', icon: Icons.search),
              ],
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.home), findsOneWidget);
      expect(find.byIcon(Icons.search), findsOneWidget);

      await tester.tap(find.byIcon(Icons.search));
      await tester.pumpAndSettle();
      expect(activeIndex, 1);
    });

    testWidgets('grows while dragging the pill and shrinks on release', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 320,
                child: BeautyNavBar(
                  currentIndex: 0,
                  onChanged: (_) {},
                  items: const [
                    BeautyNavItem(label: 'Home', icon: Icons.home),
                    BeautyNavItem(label: 'Search', icon: Icons.search),
                  ],
                ),
              ),
            ),
          ),
        ),
      );

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(BeautyNavBar)),
      );
      await gesture.moveBy(const Offset(40, 0));
      await tester.pump(const Duration(milliseconds: 300));

      expect(
        tester
            .widgetList<AnimatedScale>(find.byType(AnimatedScale))
            .first
            .scale,
        1.03,
      );

      await gesture.up();
      await tester.pumpAndSettle();

      expect(
        tester
            .widgetList<AnimatedScale>(find.byType(AnimatedScale))
            .first
            .scale,
        1.0,
      );
    });

    testWidgets('expands the pill horizontally while dragging', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 320,
                child: BeautyNavBar(
                  currentIndex: 0,
                  onChanged: (_) {},
                  items: const [
                    BeautyNavItem(label: 'Home', icon: Icons.home),
                    BeautyNavItem(label: 'Search', icon: Icons.search),
                  ],
                ),
              ),
            ),
          ),
        ),
      );

      final double restingWidth = tester
          .widget<AnimatedPositioned>(find.byType(AnimatedPositioned))
          .width!;
      expect(restingWidth, 160.0);

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(BeautyNavBar)),
      );
      await gesture.moveBy(const Offset(40, 0));
      await tester.pump();

      final double draggingWidth = tester
          .widget<AnimatedPositioned>(find.byType(AnimatedPositioned))
          .width!;
      expect(draggingWidth, greaterThan(restingWidth));

      await gesture.up();
      await tester.pumpAndSettle();

      final double releasedWidth = tester
          .widget<AnimatedPositioned>(find.byType(AnimatedPositioned))
          .width!;
      expect(releasedWidth, restingWidth);
    });
  });

  group('GlassPopupMenu Tests', () {
    const items = <GlassMenuEntry>[
      GlassMenuItem(label: 'Heart', icon: Icons.favorite),
      GlassMenuItem(label: 'Music', icon: Icons.music_note),
      GlassMenuDivider(),
      GlassMenuItem(label: 'Trash', icon: Icons.delete, destructive: true),
    ];

    testWidgets('opens on tap, selects an item and closes', (
      WidgetTester tester,
    ) async {
      GlassMenuItem? selected;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: GlassPopupMenuButton(
                items: items,
                onSelected: (item) => selected = item,
              ),
            ),
          ),
        ),
      );

      expect(find.byType(GlassMenuButton), findsOneWidget);
      expect(find.text('Heart'), findsNothing);

      await tester.tap(find.byType(GlassPopupMenuButton));
      await tester.pumpAndSettle();

      expect(find.text('Heart'), findsOneWidget);
      expect(find.text('Music'), findsOneWidget);
      expect(find.text('Trash'), findsOneWidget);

      await tester.tap(find.text('Music'));
      await tester.pumpAndSettle();

      expect(selected?.label, 'Music');
      expect(find.text('Music'), findsNothing);
    });

    testWidgets('opens and closes through GlassMenuController', (
      WidgetTester tester,
    ) async {
      final controller = GlassMenuController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: GlassPopupMenuButton(
                controller: controller,
                items: items,
              ),
            ),
          ),
        ),
      );

      expect(controller.isOpen, isFalse);

      final opening = controller.open();
      await tester.pumpAndSettle();
      await opening;

      expect(controller.isOpen, isTrue);
      expect(find.text('Heart'), findsOneWidget);

      final closing = controller.close();
      await tester.pumpAndSettle();
      await closing;

      expect(controller.isOpen, isFalse);
      expect(find.text('Heart'), findsNothing);
    });

    testWidgets('works with any widget as the trigger', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: GlassPopupMenu(
                items: items,
                liftedChild: const Icon(Icons.add),
                child: Container(
                  width: 64,
                  height: 64,
                  color: Colors.purple,
                  child: const Icon(Icons.add),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.byType(GlassPopupMenu));
      await tester.pumpAndSettle();

      expect(find.text('Heart'), findsOneWidget);
    });

    testWidgets('draws the glass circle by default', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(child: GlassPopupMenuButton(items: items)),
          ),
        ),
      );

      expect(
        find.descendant(
          of: find.byType(GlassMenuButton),
          matching: find.byType(GlassSurface),
        ),
        findsOneWidget,
      );
    });

    testWidgets(
        'showBackground: false draws no glass at rest and keeps the '
        'tap area', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: GlassPopupMenuButton(
                showBackground: false,
                size: 40,
                icon: const Icon(Icons.more_horiz),
                items: items,
              ),
            ),
          ),
        ),
      );

      expect(find.byType(GlassSurface), findsNothing);
      expect(find.byIcon(Icons.more_horiz), findsOneWidget);
      expect(tester.getSize(find.byType(GlassMenuButton)), const Size(40, 40));
    });

    testWidgets(
        'showBackground: false opens, selects and closes without a '
        'glass disc', (tester) async {
      GlassMenuItem? selected;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: GlassPopupMenuButton(
                showBackground: false,
                icon: const Icon(Icons.more_horiz),
                items: items,
                onSelected: (item) => selected = item,
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.byType(GlassPopupMenuButton));
      await tester.pumpAndSettle();

      expect(find.text('Heart'), findsOneWidget);
      // the menu itself is frosted glass
      expect(
        tester.widget<GlassSurface>(find.byType(GlassSurface)).fill.alpha,
        greaterThan(0),
      );

      await tester.tap(find.text('Music'));
      await tester.pumpAndSettle();

      expect(selected?.label, 'Music');
      expect(find.text('Music'), findsNothing);
      expect(find.byType(GlassSurface), findsNothing);
    });

    testWidgets(
        'showBackground: false never paints a disc while lifting or '
        'collapsing', (tester) async {
      final controller = GlassMenuController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: GlassPopupMenuButton(
                controller: controller,
                showBackground: false,
                icon: const Icon(Icons.more_horiz),
                items: items,
              ),
            ),
          ),
        ),
      );

      // pressing / lifting: the glass layer is fully transparent, no blur
      final opening = controller.open();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      final lifted = tester.widget<GlassSurface>(find.byType(GlassSurface));
      expect(lifted.fill.alpha, 0);
      expect(lifted.blurSigma, lessThanOrEqualTo(0.1));
      expect(
        lifted.shadows.every((s) => s.color.alpha == 0),
        isTrue,
      );
      await tester.pumpAndSettle();
      await opening;
      expect(controller.isOpen, isTrue);

      // collapsing: once it is button-sized again the glass is gone
      final closing = controller.close();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      final collapsed = tester.widget<GlassSurface>(find.byType(GlassSurface));
      expect(collapsed.fill.alpha, 0);
      expect(collapsed.blurSigma, lessThanOrEqualTo(0.1));
      await tester.pumpAndSettle();
      await closing;

      expect(controller.isOpen, isFalse);
      expect(find.byType(GlassSurface), findsNothing);
    });

    test('GlassMenuStyle resolves light/dark defaults and copies', () {
      const style = GlassMenuStyle(menuWidth: 240, speed: 0.5);
      final copy = style.copyWith(fontSize: 15);

      expect(copy.menuWidth, 240);
      expect(copy.speed, 0.5);
      expect(copy.fontSize, 15);

      expect(const GlassMenuStyle().speed, 0.7);

      final light = style.resolve(Brightness.light);
      final dark = style.resolve(Brightness.dark);
      expect(light.menuColor, isNot(dark.menuColor));
      expect(light.labelColor, const Color(0xFF1C1C1E));
      expect(light.dotsColor, const Color(0xFF2B2B33));
      expect(dark.dotsColor, const Color(0xFFEDEDED));
    });
  });
}
