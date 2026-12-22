class LibraryBook {
  final String id;
  final String title;
  final String author;
  final String category;
  final int pages;
  final String level;
  final bool saved;

  const LibraryBook({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.pages,
    required this.level,
    this.saved = false,
  });
}
