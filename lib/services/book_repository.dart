import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/book.dart';

/// Loads the book catalogue bundled with the app (`data/books.json`).
class BookRepository {
  const BookRepository();

  static const String dataAssetPath = 'data/books.json';

  Future<List<Book>> loadBooks() async {
    final raw = await rootBundle.loadString(dataAssetPath);
    final decoded = jsonDecode(raw);

    if (decoded is! List) {
      // Defensive: if the data file itself is malformed, fail with a clear
      // message rather than a confusing type-cast error deeper in the UI.
      throw const FormatException(
        'Expected $dataAssetPath to contain a JSON array of books.',
      );
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Book.fromJson)
        .toList();
  }
}
