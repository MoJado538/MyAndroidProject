import 'package:firstproject/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App loads and displays title',
          (WidgetTester tester) async {
        await tester.pumpWidget(const HealthyHabitsApp());

        expect(find.text('Healthy Habits Tracker'), findsOneWidget);
      });

  testWidgets('Add habit dialog appears',
          (WidgetTester tester) async {
        await tester.pumpWidget(const HealthyHabitsApp());

        // Tap +
        await tester.tap(find.byIcon(Icons.add));
        await tester.pumpAndSettle();

        // Dialog should appear
        expect(find.text('Add a new habit'), findsOneWidget);
      });
}
