import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laba15/main.dart'; // заміни, якщо потрібно

void main() {
  testWidgets('Заголовок має бути CS-31: Diyana\'s last Flutter App',
          (WidgetTester tester) async {
        await tester.pumpWidget(const MyApp());
        expect(find.text("CS-31: Diyana's last Flutter App"), findsOneWidget);
      });

  testWidgets('FloatingActionButton має іконку Icons.pets',
          (WidgetTester tester) async {
        await tester.pumpWidget(const MyApp());

        final fab = find.byType(FloatingActionButton);
        expect(fab, findsOneWidget);

        final icon = tester.widget<Icon>(
            find.descendant(of: fab, matching: find.byType(Icon)));
        expect(icon.icon, Icons.pets);
      });

  testWidgets('Крок лічильника має бути 7', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Значення x: 0.0'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    expect(find.text('Значення x: 7.0'), findsOneWidget);
  });
}
