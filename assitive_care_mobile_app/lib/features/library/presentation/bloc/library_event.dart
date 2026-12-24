import 'package:equatable/equatable.dart';

abstract class LibraryEvent extends Equatable {
  const LibraryEvent();

  @override
  List<Object?> get props => [];
}

class LibraryLoadData extends LibraryEvent {
  const LibraryLoadData();
}

class LibrarySearchChanged extends LibraryEvent {
  final String query;

  const LibrarySearchChanged(this.query);

  @override
  List<Object?> get props => [query];
}

class LibraryCategorySelected extends LibraryEvent {
  final String category;

  const LibraryCategorySelected(this.category);

  @override
  List<Object?> get props => [category];
}
