class Book {
  final String name;
  final String category;
  final String file;

  Book({
    required this.name,
    required this.category,
    required this.file,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      // Ensure key is 'name', NOT 'title' or falling back to 'PLACEHOLDER'
      name: json['name'] as String? ?? 'Unknown Title',
      category: json['category'] as String? ?? 'General',
      // Ensure key is 'path', NOT 'file' or falling back to 'PLACEHOLDER.pdf'
      file: json['path'] as String? ?? '',
    );
  }
}
