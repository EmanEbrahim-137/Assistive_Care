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
