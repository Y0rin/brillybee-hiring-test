import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/book_service.dart';
import '../widgets/book_card.dart';
import 'pdf_view_screen.dart';

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final BookService service = BookService();
  final TextEditingController searchController = TextEditingController();

  List<Book> books = [];
  List<Book> filteredBooks = [];

  String selectedCategory = "All";

  final List<String> categories = [
    "All",
    "fiction",
    "non-fiction",
    "sirah",
  ];

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  Future<void> loadBooks() async {
    final result = await service.loadBooks();

    setState(() {
      books = result;
      filteredBooks = result;
    });
  }

  void filterBooks() {
    final keyword = searchController.text.toLowerCase();

    setState(() {
      filteredBooks = books.where((book) {
        final matchesSearch =
            book.name.toLowerCase().contains(keyword) ||
            book.category.toLowerCase().contains(keyword);

        final matchesCategory = selectedCategory == "All"
            ? true
            : book.category.toLowerCase() ==
                selectedCategory.toLowerCase();

        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  void sortBook() {
    setState(() {
      filteredBooks.sort(
        (a, b) => a.name.compareTo(b.name),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reading Book Viewer"),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort_by_alpha),
            tooltip: "Sort A-Z",
            onPressed: sortBook,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search title or category",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                filterBooks();
              },
            ),
          ),

          // Category Filter
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemBuilder: (context, index) {
                final category = categories[index];

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: selectedCategory == category,
                    selectedColor: Colors.blue.shade200,
                    checkmarkColor: Colors.white,
                    onSelected: (selected) {
                      setState(() {
                        selectedCategory = category;
                      });
                      filterBooks();
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: filteredBooks.isEmpty
                ? const Center(
                    child: Text(
                      "No books found",
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredBooks.length,
                    itemBuilder: (context, index) {
                      final book = filteredBooks[index];

                      return BookCard(
                        book: book,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PdfViewScreen(
                                book: book,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
