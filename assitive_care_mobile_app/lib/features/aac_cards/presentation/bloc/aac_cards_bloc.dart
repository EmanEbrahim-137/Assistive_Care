import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/aac_card_model.dart';
import '../../data/repositories/aac_cards_repository.dart';

export '../../data/models/aac_card_model.dart';

part 'aac_cards_event.dart';
part 'aac_cards_state.dart';

typedef AacCategory = AacCategoryModel;
typedef AacCard = AacCardModel;

class AacCardsBloc extends Bloc<AacCardsEvent, AacCardsState> {
  final AacCardsRepository _repository;

  AacCardsBloc({AacCardsRepository? repository})
      : _repository = repository ?? AacCardsRepositoryImpl(),
        super(const AacCardsInitial()) {
    on<AacCardsLoadData>(_onLoadData);
    on<AacCardsSelectCategory>(_onSelectCategory);
    on<AacCardsToggleSelection>(_onToggleSelection);
    on<AacCardsAddCard>(_onAddCard);
    on<AacCardsDeleteCard>(_onDeleteCard);
    on<AacCardsSyncToWatch>(_onSyncToWatch);
  }

  Future<void> _onLoadData(
    AacCardsLoadData event,
    Emitter<AacCardsState> emit,
  ) async {
    emit(const AacCardsLoading());
    try {
      final result = await _repository.fetchCards();
      emit(AacCardsLoaded(
        categories: result.data.categories,
        cards: result.data.cards,
        selectedCardIds: result.data.selectedIds,
        selectedCategoryId: result.data.categories.isNotEmpty
            ? result.data.categories.first.id
            : 'cat_001',
        isOffline: result.isOffline,
        isStale: result.isStale,
        lastUpdated: result.lastUpdated,
      ));
    } catch (e) {
      emit(AacCardsError('تعذر تحميل كروت التواصل: $e'));
    }
  }

  void _onSelectCategory(
    AacCardsSelectCategory event,
    Emitter<AacCardsState> emit,
  ) {
    if (state is AacCardsLoaded) {
      emit((state as AacCardsLoaded).copyWith(
        selectedCategoryId: event.categoryId,
      ));
    }
  }

  void _onToggleSelection(
    AacCardsToggleSelection event,
    Emitter<AacCardsState> emit,
  ) {
    if (state is! AacCardsLoaded) return;
    final current = state as AacCardsLoaded;
    final nextSelected = List<String>.from(current.selectedCardIds);
    if (nextSelected.contains(event.cardId)) {
      nextSelected.remove(event.cardId);
    } else if (nextSelected.length < 4) {
      nextSelected.add(event.cardId);
    } else {
      return;
    }
    emit(current.copyWith(selectedCardIds: nextSelected, syncSuccess: false));
  }

  Future<void> _onAddCard(
    AacCardsAddCard event,
    Emitter<AacCardsState> emit,
  ) async {
    if (state is! AacCardsLoaded) return;
    final current = state as AacCardsLoaded;
    final newCard = AacCardModel(
      id: 'card_${DateTime.now().millisecondsSinceEpoch}',
      text: event.text,
      iconName: event.iconName,
      categoryId: current.selectedCategoryId,
      isCustom: true,
    );
    final saved = await _repository.addCard(newCard);
    emit(current.copyWith(cards: [...current.cards, saved]));
  }

  Future<void> _onDeleteCard(
    AacCardsDeleteCard event,
    Emitter<AacCardsState> emit,
  ) async {
    if (state is! AacCardsLoaded) return;
    final current = state as AacCardsLoaded;
    await _repository.deleteCard(event.cardId);
    final nextCards =
        current.cards.where((c) => c.id != event.cardId).toList();
    final nextSelected =
        current.selectedCardIds.where((id) => id != event.cardId).toList();
    emit(current.copyWith(cards: nextCards, selectedCardIds: nextSelected));
  }

  Future<void> _onSyncToWatch(
    AacCardsSyncToWatch event,
    Emitter<AacCardsState> emit,
  ) async {
    if (state is! AacCardsLoaded) return;
    final current = state as AacCardsLoaded;
    emit(current.copyWith(isSyncing: true, syncSuccess: false));
    await _repository.syncSelectedCards(current.selectedCardIds);
    emit(current.copyWith(isSyncing: false, syncSuccess: true));
  }
}
