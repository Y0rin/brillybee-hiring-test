import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/book_service.dart';
import 'pdf_viewer_screen.dart';

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  List<Book> _allBooks = [];
  List<Book> _filteredBooks = [];
  bool _isLoading = true;
  String _searchQuery = '';
  bool _sortAscending = true;

  @override
  void initState() {
    super.initState();
    _fetchBooks();
  }

  Future<void> _fetchBooks() async {
    final books = await BookService.loadBooks();
    setState(() {
      _allBooks = books;
      _isLoading = false;
      _applyFilterAndSort();
    });
  }

  void _applyFilterAndSort() {
    List<Book> result = List.from(_allBooks);

    // Filter by Search Query
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      result = result
          .where(
            (book) =>
                book.title.toLowerCase().contains(query) ||
                book.category.toLowerCase().contains(query),
          )
          .toList();
    }

    // Sort Alphabetically
    result.sort(
      (a, b) => _sortAscending
          ? a.title.toLowerCase().compareTo(b.title.toLowerCase())
          : b.title.toLowerCase().compareTo(a.title.toLowerCase()),
    );

    setState(() {
      _filteredBooks = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalam Khalifah Books'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            hintText: 'Search title or category...',
                            prefixIcon: Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(vertical: 0),
                          ),
                          onChanged: (value) {
                            _searchQuery = value;
                            _applyFilterAndSort();
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: Icon(
                          _sortAscending ? Icons.sort_by_alpha : Icons.sort,
                        ),
                        tooltip: 'Sort List',
                        onPressed: () {
                          setState(() {
                            _sortAscending = !_sortAscending;
                            _applyFilterAndSort();
                          });
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _filteredBooks.isEmpty
                      ? const Center(child: Text('Tiada buku dijumpai.'))
                      : ListView.builder(
                          itemCount: _filteredBooks.length,
                          itemBuilder: (context, index) {
                            final book = _filteredBooks[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              elevation: 2,
                              child: ListTile(
                                leading: Icon(
                                  book.hasValidPdfFile
                                      ? Icons.menu_book
                                      : Icons.warning_amber_rounded,
                                  color: book.hasValidPdfFile
                                      ? Colors.blueAccent
                                      : Colors.orange,
                                  size: 32,
                                ),
                                title: Text(
                                  book.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  '${book.author} • ${book.category}',
                                ),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        PdfViewerScreen(book: book),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
