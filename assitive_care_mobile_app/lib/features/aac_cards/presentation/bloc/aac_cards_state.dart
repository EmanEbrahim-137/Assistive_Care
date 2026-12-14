part of 'aac_cards_bloc.dart';

abstract class AacCardsState extends Equatable {
  const AacCardsState();

  @override
  List<Object?> get props => [];
}

class AacCardsInitial extends AacCardsState {
  const AacCardsInitial();
}

class AacCardsLoading extends AacCardsState {
  const AacCardsLoading();
}

class AacCardsLoaded extends AacCardsState {
  final List<AacCategory> categories;
  final List<AacCard> cards;
  final String selectedCategoryId;

  const AacCardsLoaded({
    required this.categories,
    required this.cards,
    required this.selectedCategoryId,
  });

  AacCardsLoaded copyWith({String? selectedCategoryId}) {
    return AacCardsLoaded(
      categories: categories,
      cards: cards,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
    );
  }

  List<AacCard> get filteredCards {
    return cards.where((card) => card.categoryId == selectedCategoryId).toList();
  }

  @override
  List<Object?> get props => [categories, cards, selectedCategoryId];
}

class AacCardsError extends AacCardsState {
  final String message;

  const AacCardsError(this.message);

  @override
  List<Object?> get props => [message];
}
