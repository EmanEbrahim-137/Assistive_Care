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
  final List<AacCategoryModel> categories;
  final List<AacCardModel> cards;
  final List<String> selectedCardIds;
  final String selectedCategoryId;
  final bool isSyncing;
  final bool syncSuccess;
  final bool isOffline;
  final bool isStale;
  final DateTime? lastUpdated;

  const AacCardsLoaded({
    required this.categories,
    required this.cards,
    this.selectedCardIds = const ['card_001', 'card_002', 'card_003', 'card_004'],
    required this.selectedCategoryId,
    this.isSyncing = false,
    this.syncSuccess = false,
    this.isOffline = false,
    this.isStale = false,
    this.lastUpdated,
  });

  AacCardsLoaded copyWith({
    List<AacCardModel>? cards,
    List<String>? selectedCardIds,
    String? selectedCategoryId,
    bool? isSyncing,
    bool? syncSuccess,
    bool? isOffline,
    bool? isStale,
    DateTime? lastUpdated,
  }) {
    return AacCardsLoaded(
      categories: categories,
      cards: cards ?? this.cards,
      selectedCardIds: selectedCardIds ?? this.selectedCardIds,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      isSyncing: isSyncing ?? this.isSyncing,
      syncSuccess: syncSuccess ?? this.syncSuccess,
      isOffline: isOffline ?? this.isOffline,
      isStale: isStale ?? this.isStale,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  List<AacCardModel> get filteredCards {
    return cards.where((card) => card.categoryId == selectedCategoryId).toList();
  }

  List<AacCardModel> get selectedCards {
    return selectedCardIds
        .map((id) => cards.where((c) => c.id == id).firstOrNull)
        .whereType<AacCardModel>()
        .toList();
  }

  @override
  List<Object?> get props => [
        categories,
        cards,
        selectedCardIds,
        selectedCategoryId,
        isSyncing,
        syncSuccess,
        isOffline,
        isStale,
        lastUpdated,
      ];
}

class AacCardsError extends AacCardsState {
  final String message;

  const AacCardsError(this.message);

  @override
  List<Object?> get props => [message];
}
