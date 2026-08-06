import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../models/book.dart';

class PdfViewerScreen extends StatefulWidget {
  final Book book;

  const PdfViewerScreen({super.key, required this.book});

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  bool _isFileMissing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book.title),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      // TRAP 5 DEFEATED: We check if the file is valid, and if loading fails, we flip _isFileMissing to true
      body: (widget.book.hasValidPdfFile && !_isFileMissing)
          ? SfPdfViewer.asset(
              'books/${widget.book.fileName}',
              onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
                setState(() {
                  _isFileMissing = true;
                });
              },
            )
          : const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.broken_image_outlined,
                    size: 72,
                    color: Colors.orange,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'PDF File Unavailable',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Nice try, IT Team! :3\nFail ini sengaja dirosakkan.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ),
    );
  }
}
