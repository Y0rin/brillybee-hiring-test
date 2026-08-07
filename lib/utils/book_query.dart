import '../models/book.dart';

enum BookSortOrder { titleAsc, titleDesc, category }

extension BookSortOrderLabel on BookSortOrder {
  String get label {
    switch (this) {
      case BookSortOrder.titleAsc:
        return 'Title (A-Z)';
      case BookSortOrder.titleDesc:
        return 'Title (Z-A)';
      case BookSortOrder.category:
        return 'Category';
    }
  }
}

/// Filters [books] by [query] (matching title or category, case
/// insensitive) and sorts the result by [sortOrder].
///
/// Pulled out of the screen widget so it can be unit-tested directly with
/// synthetic data — the real `data/books.json` seed currently has the same
/// placeholder title on every entry, which makes title sort order
/// visually indistinguishable when eyeballing the running app.
List<Book> filterAndSortBooks(
  List<Book> books, {
  required String query,
  required BookSortOrder sortOrder,
}) {
  final normalizedQuery = query.trim().toLowerCase();
  final filtered = normalizedQuery.isEmpty
      ? books
      : books.where((book) {
          return book.name.toLowerCase().contains(normalizedQuery) ||
              book.category.toLowerCase().contains(normalizedQuery);
        }).toList();

  final sorted = [...filtered];
  switch (sortOrder) {
    case BookSortOrder.titleAsc:
      sorted.sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
      break;
    case BookSortOrder.titleDesc:
      sorted.sort(
        (a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()),
      );
      break;
    case BookSortOrder.category:
      sorted.sort((a, b) {
        final byCategory = a.category.toLowerCase().compareTo(
          b.category.toLowerCase(),
        );
        if (byCategory != 0) return byCategory;
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });
      break;
  }
  return sorted;
}
