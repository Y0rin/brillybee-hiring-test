import 'package:flutter/material.dart';

import '../models/book.dart';
import '../services/book_repository.dart';
import '../utils/book_query.dart';
import 'pdf_viewer_screen.dart';

/// Main screen: lists the books from `data/books.json` with search + sort,
/// and opens the matching PDF (if any) when a book is tapped.
class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final _repository = const BookRepository();
  late Future<List<Book>> _futureBooks;

  String _query = '';
  BookSortOrder _sortOrder = BookSortOrder.titleAsc;

  @override
  void initState() {
    super.initState();
    _futureBooks = _repository.loadBooks();
  }

  void _retry() {
    setState(() {
      _futureBooks = _repository.loadBooks();
    });
  }

  List<Book> _visibleBooks(List<Book> allBooks) {
    return filterAndSortBooks(allBooks, query: _query, sortOrder: _sortOrder);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reading Book Viewer')),
      body: FutureBuilder<List<Book>>(
        future: _futureBooks,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 40),
                    const SizedBox(height: 12),
                    Text('Could not load the book list.\n${snapshot.error}',
                        textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    FilledButton(onPressed: _retry, child: const Text('Retry')),
                  ],
                ),
              ),
            );
          }

          final allBooks = snapshot.data ?? const [];
          final visibleBooks = _visibleBooks(allBooks);

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: 'Search by title or category',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        onChanged: (value) => setState(() => _query = value),
                      ),
                    ),
                    const SizedBox(width: 12),
                    PopupMenuButton<BookSortOrder>(
                      icon: const Icon(Icons.sort),
                      tooltip: 'Sort',
                      initialValue: _sortOrder,
                      onSelected: (order) =>
                          setState(() => _sortOrder = order),
                      itemBuilder: (context) => BookSortOrder.values
                          .map(
                            (order) => PopupMenuItem(
                              value: order,
                              child: Text(order.label),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: visibleBooks.isEmpty
                    ? Center(
                        child: Text(
                          allBooks.isEmpty
                              ? 'No books available.'
                              : 'No books match "$_query".',
                        ),
                      )
                    : ListView.separated(
                        itemCount: visibleBooks.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final book = visibleBooks[index];
                          return _BookListTile(book: book);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _BookListTile extends StatelessWidget {
  const _BookListTile({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.menu_book_outlined),
      title: Text(
        book.name,
        style: book.hasTitle
            ? null
            : TextStyle(
                fontStyle: FontStyle.italic,
                color: Theme.of(context).disabledColor,
              ),
      ),
      subtitle: Text(book.category),
      trailing: book.hasFile
          ? const Icon(Icons.chevron_right)
          : Tooltip(
              message: 'No PDF file listed for this book',
              child: Icon(
                Icons.warning_amber_outlined,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => PdfViewerScreen(book: book)),
        );
      },
    );
  }
}
