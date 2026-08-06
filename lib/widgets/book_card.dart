import 'package:flutter/material.dart';
import '../models/book.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  const BookCard({
    super.key,
    required this.book,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(
          book.name, // Display the book name here
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(book.category),
        onTap: onTap,
      ),
    );
  }
}