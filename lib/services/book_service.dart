import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/book.dart';

class BookService {
  Future<List<Book>> loadBooks() async {
    try {
      final String response = await rootBundle.loadString('data/books.json');
      final List<dynamic> data = json.decode(response);
      return data.map((json) => Book.fromJson(json)).toList();
    } catch (e) {
      try {
        final String response = await rootBundle.loadString('assets/data/books.json');
        final List<dynamic> data = json.decode(response);
        return data.map((json) => Book.fromJson(json)).toList();
      } catch (err) {
        return [];
      }
    }
  }
}