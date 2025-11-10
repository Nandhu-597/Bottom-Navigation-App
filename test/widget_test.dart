import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bottom_navigation_app/main.dart'; // change to your project name if needed

void main() {
  testWidgets('App loads and navigation works properly', (
    WidgetTester tester,
  ) async {
    // Load the app
    await tester.pumpWidget(const SimpleNavApp());

    // Verify Home screen
    expect(find.text('Welcome Home 🏠'), findsOneWidget);

    // Go to Tasks screen
    await tester.tap(find.byIcon(Icons.task));
    await tester.pumpAndSettle();
    expect(find.text('Tasks'), findsOneWidget);

    // Go to Profile screen
    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Ahmed Hussain'), findsOneWidget);

    // Go back to Home screen
    await tester.tap(find.byIcon(Icons.home));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Home 🏠'), findsOneWidget);
  });
}
