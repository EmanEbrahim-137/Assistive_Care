import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/library_service.dart';
import 'library_event.dart';
import 'library_state.dart';

class LibraryBloc extends Bloc<LibraryEvent, LibraryState> {
  LibraryBloc() : super(const LibraryInitial()) {
    on<LibraryLoadData>(_onLoad);
    on<LibrarySearchChanged>(_onSearch);
    on<LibraryCategorySelected>(_onCategory);
  }

  final LibraryService _service = LibraryService();

  Future<void> _onLoad(LibraryLoadData event, Emitter<LibraryState> emit) async {
    emit(const LibraryLoading());
    try {
      final books = await _service.getBooks();
      emit(LibraryLoaded(books: books));
    } catch (e) {
      emit(LibraryError(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  void _onSearch(LibrarySearchChanged event, Emitter<LibraryState> emit) {
    final current = state;
    if (current is! LibraryLoaded) return;
    emit(current.copyWith(query: event.query));
  }

  void _onCategory(LibraryCategorySelected event, Emitter<LibraryState> emit) {
    final current = state;
    if (current is! LibraryLoaded) return;
    emit(current.copyWith(category: event.category));
  }
}
