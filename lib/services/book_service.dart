import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/book.dart';

class BookService {
  static Future<List<Book>> loadBooks() async {
    try {
      // Loads the JSON file we just fixed from the assets
      final String response = await rootBundle.loadString('data/books.json');
      final List<dynamic> jsonList = json.decode(response);

      // Converts the raw JSON into safe Book objects
      return jsonList.asMap().entries.map((entry) {
        if (entry.value is Map<String, dynamic>) {
          return Book.fromJson(entry.value, entry.key);
        }
        return Book(
          id: 'invalid_${entry.key}',
          title: 'Invalid Entry',
          author: 'Unknown',
          category: 'Uncategorized',
        );
      }).toList();
    } catch (e) {
      // If the JSON is completely broken, return an empty list instead of crashing
      return [];
    }
  }
}
