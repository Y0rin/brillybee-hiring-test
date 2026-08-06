import 'package:flutter/material.dart';
import 'screens/book_list_screen.dart';

void main() {
  runApp(const ReadingBookApp());
}

class ReadingBookApp extends StatelessWidget {
  const ReadingBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BrillyBee Assessment',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const BookListScreen(),
    );
  }
}
