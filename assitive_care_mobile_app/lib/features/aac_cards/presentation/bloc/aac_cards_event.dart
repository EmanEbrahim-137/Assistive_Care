part of 'aac_cards_bloc.dart';

abstract class AacCardsEvent extends Equatable {
  const AacCardsEvent();

  @override
  List<Object?> get props => [];
}

class AacCardsLoadData extends AacCardsEvent {
  const AacCardsLoadData();
}

class AacCardsSelectCategory extends AacCardsEvent {
  final String categoryId;

  const AacCardsSelectCategory(this.categoryId);

  @override
  List<Object?> get props => [categoryId];
}

class AacCardsToggleSelection extends AacCardsEvent {
  final String cardId;

  const AacCardsToggleSelection(this.cardId);

  @override
  List<Object?> get props => [cardId];
}

class AacCardsAddCard extends AacCardsEvent {
  final String text;
  final String iconName;

  const AacCardsAddCard({
    required this.text,
    this.iconName = 'custom',
  });

  @override
  List<Object?> get props => [text, iconName];
}

class AacCardsDeleteCard extends AacCardsEvent {
  final String cardId;

  const AacCardsDeleteCard(this.cardId);

  @override
  List<Object?> get props => [cardId];
}

class AacCardsSyncToWatch extends AacCardsEvent {
  const AacCardsSyncToWatch();
}
