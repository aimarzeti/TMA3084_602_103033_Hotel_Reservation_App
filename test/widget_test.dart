// Smoke test for the menu app (lib/main.dart). Run it with: flutter test
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lesson_08_widgets/main.dart';
import 'package:lesson_08_widgets/theme/maroon_themed.dart';

void main() {
  testWidgets('menu shows the title and the first demo', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MenuApp());

    expect(find.text('Lab 06 Lesson 08: slide demos'), findsOneWidget);
    expect(
      find.text('TextField: controller, decoration, keyboard, password'),
      findsOneWidget,
    );
  });

  testWidgets('theme components render with the old-money palette', (
    WidgetTester tester,
  ) async {
    final theme = OldMoneyMaroonTheme.themeData();

    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Column(
            children: [
              const HeritageSuiteHeader(
                title: 'Grand Suite',
                subtitle: 'A heritage stay',
              ),
              SuiteSelectionTile(
                selected: true,
                onTap: () {},
                child: const Text('Selected suite'),
              ),
              const ReservationStatusSwitcher(child: Text('Confirmed')),
            ],
          ),
        ),
      ),
    );

    expect(theme.colorScheme.primary, OldMoneyMaroonTheme.burgundy);
    expect(find.text('GRAND ESTATE RESERVATIONS'), findsOneWidget);
    expect(find.text('Selected suite'), findsOneWidget);
    expect(find.text('Confirmed'), findsOneWidget);
  });

  testWidgets('every slide demo entry point renders', (
    WidgetTester tester,
  ) async {
    for (final group in demoGroups) {
      for (final demo in group.demos) {
        demo.run();
        await tester.pump();
        expect(find.byType(Scaffold), findsOneWidget);
      }
    }
  });
}
