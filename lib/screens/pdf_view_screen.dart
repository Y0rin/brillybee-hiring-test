import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../models/book.dart';

class PdfViewScreen extends StatelessWidget {
  final Book book;

  const PdfViewScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    if (book.file.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(book.name)),
        body: const Center(
          child: Text("PDF file path is empty"),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(book.name),
      ),
      body: SfPdfViewer.asset(
        book.file,
        onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
          debugPrint('PDF Load Failed: ${details.error}');
          debugPrint('Description: ${details.description}');
        },
      ),
    );
  }
}