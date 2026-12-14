import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'aac_cards_event.dart';
part 'aac_cards_state.dart';

class AacCardsBloc extends Bloc<AacCardsEvent, AacCardsState> {
  AacCardsBloc() : super(AacCardsInitial()) {
    on<AacCardsLoadData>(_onLoadData);
    on<AacCardsSelectCategory>(_onSelectCategory);
  }

  Future<void> _onLoadData(
    AacCardsLoadData event,
    Emitter<AacCardsState> emit,
  ) async {
    emit(AacCardsLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(AacCardsLoaded(
      categories: [
        AacCategory(id: '1', name: 'المشاعر', iconName: 'emotions'),
        AacCategory(id: '2', name: 'الطعام', iconName: 'food'),
        AacCategory(id: '3', name: 'النشاط', iconName: 'activity'),
        AacCategory(id: '4', name: 'الصحة', iconName: 'health'),
      ],
      cards: [
        AacCard(id: '1', text: 'عايز أشرب', iconName: 'water', categoryId: '1'),
        AacCard(id: '2', text: 'الحمام', iconName: 'bathroom', categoryId: '1'),
        AacCard(id: '3', text: 'كفاية / وقف', iconName: 'stop', categoryId: '1'),
        AacCard(id: '4', text: 'دوشة', iconName: 'noise', categoryId: '1'),
        AacCard(id: '5', text: 'جعان', iconName: 'food', categoryId: '2'),
        AacCard(id: '6', text: 'حضن', iconName: 'hug', categoryId: '1'),
        AacCard(id: '7', text: 'عايز ألعب', iconName: 'play', categoryId: '3'),
        AacCard(id: '8', text: 'بيوجعني', iconName: 'pain', categoryId: '4'),
        AacCard(id: '9', text: 'تعبان', iconName: 'tired', categoryId: '4'),
        AacCard(id: '10', text: 'لأ', iconName: 'no', categoryId: '1'),
        AacCard(id: '11', text: 'أيوه', iconName: 'yes', categoryId: '1'),
        AacCard(id: '12', text: 'عايز أروح', iconName: 'home', categoryId: '3'),
      ],
      selectedCategoryId: '1',
    ));
  }

  Future<void> _onSelectCategory(
    AacCardsSelectCategory event,
    Emitter<AacCardsState> emit,
  ) async {
    if (state is AacCardsLoaded) {
      final currentState = state as AacCardsLoaded;
      emit(currentState.copyWith(selectedCategoryId: event.categoryId));
    }
  }
}

class AacCategory {
  final String id;
  final String name;
  final String iconName;

  AacCategory({
    required this.id,
    required this.name,
    required this.iconName,
  });
}

class AacCard {
  final String id;
  final String text;
  final String iconName;
  final String categoryId;

  AacCard({
    required this.id,
    required this.text,
    required this.iconName,
    required this.categoryId,
  });
}
