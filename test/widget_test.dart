// Smoke tests for the Reading Book Viewer screen: the book list loads from
// data/books.json and the search box filters it.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:brillybee_project/main.dart';

void main() {
  testWidgets('Book list loads and search filters results', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Books are loaded asynchronously from the bundled JSON asset.
    await tester.pumpAndSettle();

    expect(find.text('Reading Book Viewer'), findsOneWidget);
    expect(find.byType(ListTile), findsWidgets);

    // Searching for something that matches nothing should show the
    // "no results" message instead of an empty, unexplained list.
    await tester.enterText(find.byType(TextField), 'zzz-not-a-real-category');
    await tester.pumpAndSettle();

    expect(find.byType(ListTile), findsNothing);
    expect(find.textContaining('No books match'), findsOneWidget);
  });
}
