/// A single book entry loaded from `data/books.json`.
///
/// The source data is allowed to have missing or empty `name`/`category`/
/// `file` values (some entries are intentionally incomplete), so this model
/// never throws while parsing — it falls back to readable placeholders and
/// exposes `hasTitle`/`hasFile` flags so the UI can react appropriately
/// instead of guessing from the fallback text.
class Book {
  final String name;
  final String category;
  final String file;
  final bool hasTitle;
  final bool hasFile;

  const Book({
    required this.name,
    required this.category,
    required this.file,
    required this.hasTitle,
    required this.hasFile,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    final rawName = _cleanString(json['name']);
    final rawCategory = _cleanString(json['category']);
    final rawFile = _cleanString(json['file']);

    return Book(
      name: rawName ?? 'Untitled book',
      category: rawCategory ?? 'Uncategorised',
      file: rawFile ?? '',
      hasTitle: rawName != null,
      hasFile: rawFile != null,
    );
  }

  /// Best-effort path to the bundled PDF asset for this book, e.g.
  /// `books/fiction/My Book.pdf`. Returns null when there isn't enough
  /// information (no file name) to even attempt loading one.
  String? get assetPath {
    if (!hasFile) return null;
    final categorySlug = category.toLowerCase().replaceAll(' ', '-');
    return 'books/$categorySlug/$file';
  }

  static String? _cleanString(dynamic value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
