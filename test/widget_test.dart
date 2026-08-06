import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:brillybee_project/main.dart';

void main() {
  testWidgets('App loads and displays search field', (WidgetTester tester) async {
    // Build the main app widget
    await tester.pumpWidget(const BrillyBeeApp()); // Ensure this matches your main App widget class name

    // Allow async operations (like loading JSON) to complete
    await tester.pumpAndSettle();

    // Verify the App Bar title is visible
    expect(find.text('Reading Book Viewer'), findsOneWidget);

    // Verify the search input field is visible
    expect(find.byType(TextField), findsOneWidget);
  });
}