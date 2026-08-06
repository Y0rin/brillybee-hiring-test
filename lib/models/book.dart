class Book {
  final String id;
  final String title;
  final String author;
  final String category;
  final String? fileName;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    this.fileName,
  });

  factory Book.fromJson(Map<String, dynamic> json, int fallbackIndex) {
    // Helper function to safely parse strings and prevent null crashes
    String parseString(dynamic val, String fallback) {
      if (val == null) return fallback;
      final str = val.toString().trim();
      return str.isNotEmpty ? str : fallback;
    }

    final parsedFile = json['file']?.toString().trim();

    return Book(
      id: json['id']?.toString() ?? 'book_$fallbackIndex',

      // TRAP
      title: parseString(json['name'] ?? json['title'], 'Untitled Book'),

      author: parseString(json['author'], 'Unknown Author'),

      category: parseString(json['category'], 'Uncategorized'),
      fileName: (parsedFile != null && parsedFile.isNotEmpty)
          ? parsedFile
          : null,
    );
  }

  // A quick check to see if we actually have a PDF file to open
  bool get hasValidPdfFile => fileName != null && fileName!.endsWith('.pdf');
}
