// Unit tests for the search/sort logic, using synthetic titles instead of
// the real data/books.json seed — every entry there currently shares the
// same placeholder title, which makes title sort order impossible to see
// just by eyeballing the running app.

import 'package:flutter_test/flutter_test.dart';
import 'package:brillybee_project/models/book.dart';
import 'package:brillybee_project/utils/book_query.dart';

Book _book(String name, String category) {
  return Book(
    name: name,
    category: category,
    file: '$name.pdf',
    hasTitle: true,
    hasFile: true,
  );
}

void main() {
  final books = [
    _book('Zebra Stories', 'Fiction'),
    _book('Apple Tales', 'Fiction'),
    _book('Mango Facts', 'Non-Fiction'),
  ];

  test('titleAsc sorts A to Z', () {
    final result = filterAndSortBooks(
      books,
      query: '',
      sortOrder: BookSortOrder.titleAsc,
    );
    expect(result.map((b) => b.name).toList(), [
      'Apple Tales',
      'Mango Facts',
      'Zebra Stories',
    ]);
  });

  test('titleDesc sorts Z to A', () {
    final result = filterAndSortBooks(
      books,
      query: '',
      sortOrder: BookSortOrder.titleDesc,
    );
    expect(result.map((b) => b.name).toList(), [
      'Zebra Stories',
      'Mango Facts',
      'Apple Tales',
    ]);
  });

  test('category sort groups by category, then title', () {
    final result = filterAndSortBooks(
      books,
      query: '',
      sortOrder: BookSortOrder.category,
    );
    expect(result.map((b) => b.name).toList(), [
      'Apple Tales', // Fiction, A
      'Zebra Stories', // Fiction, Z
      'Mango Facts', // Non-Fiction
    ]);
  });

  test('search filters by title or category, case-insensitively', () {
    final result = filterAndSortBooks(
      books,
      query: 'mango',
      sortOrder: BookSortOrder.titleAsc,
    );
    expect(result.map((b) => b.name).toList(), ['Mango Facts']);

    // Substring match, so "fiction" also matches "Non-Fiction" — all 3
    // books qualify here, not just the two tagged "Fiction".
    final byCategory = filterAndSortBooks(
      books,
      query: 'fiction',
      sortOrder: BookSortOrder.titleAsc,
    );
    expect(byCategory.length, 3);
  });
}
