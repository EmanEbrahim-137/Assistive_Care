import 'package:equatable/equatable.dart';

import '../../data/library_book.dart';

abstract class LibraryState extends Equatable {
  const LibraryState();

  @override
  List<Object?> get props => [];
}

class LibraryInitial extends LibraryState {
  const LibraryInitial();
}

class LibraryLoading extends LibraryState {
  const LibraryLoading();
}

class LibraryLoaded extends LibraryState {
  final List<LibraryBook> books;
  final String query;
  final String category;

  const LibraryLoaded({
    required this.books,
    this.query = '',
    this.category = 'الكل',
  });

  List<LibraryBook> get visibleBooks {
    final trimmed = query.trim();
    return books.where((book) {
      final bool matchesCategory;
      if (category == 'الكل') {
        matchesCategory = true;
      }else if (category == 'المحفوظة') {
        matchesCategory = book.saved;
      } else {
        matchesCategory = book.category == category;
      }
      final matchesQuery =
          trimmed.isEmpty ||
          book.title.contains(trimmed) ||
          book.author.contains(trimmed);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  LibraryLoaded copyWith({
    List<LibraryBook>? books,
    String? query,
    String? category,
  }) {
    return LibraryLoaded(
      books: books ?? this.books,
      query: query ?? this.query,
      category: category ?? this.category,
    );
  }

  @override
  List<Object?> get props => [books, query, category];
}

class LibraryError extends LibraryState {
  final String message;

  const LibraryError(this.message);

  @override
  List<Object?> get props => [message];
}
