import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

import '../models/book.dart';

/// Opens the PDF for a [Book], if one can be found.
///
/// Some entries in `data/books.json` are missing a `file` value, or list a
/// file name that doesn't match anything in `books/` — this screen treats
/// both cases the same way: a friendly "couldn't open this book" state
/// instead of letting the error bubble up and crash the app.
class PdfViewerScreen extends StatefulWidget {
  const PdfViewerScreen({super.key, required this.book});

  final Book book;

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  PdfControllerPinch? _controller;
  bool _loading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadPdf();
  }

  Future<void> _loadPdf() async {
    final assetPath = widget.book.assetPath;
    if (assetPath == null) {
      setState(() {
        _loading = false;
        _errorMessage = 'This book has no file listed in the catalogue.';
      });
      return;
    }

    try {
      final document = await PdfDocument.openAsset(assetPath);
      if (!mounted) return;
      setState(() {
        _controller = PdfControllerPinch(document: Future.value(document));
        _loading = false;
      });
    } catch (_) {
      // Covers the placeholder/incomplete entries in books.json, where the
      // referenced file simply doesn't exist among the bundled assets.
      if (!mounted) return;
      setState(() {
        _loading = false;
        _errorMessage = 'Couldn\'t find a matching PDF for this book.';
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.book.name)),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final controller = _controller;
    if (controller == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.picture_as_pdf_outlined,
                size: 40,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 12),
              Text(
                _errorMessage ?? 'Couldn\'t open this book.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return PdfViewPinch(controller: controller);
  }
}
