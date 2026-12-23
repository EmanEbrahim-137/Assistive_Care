import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/fixtures/nutrition_fixture.dart';

part 'nutrition_event.dart';
part 'nutrition_state.dart';

class NutritionBloc extends Bloc<NutritionEvent, NutritionState> {
  NutritionBloc() : super(NutritionInitial()) {
    on<NutritionLoadData>(_onLoadData);
    on<NutritionMarkMealEaten>(_onMarkMealEaten);
  }

  Future<void> _onLoadData(
    NutritionLoadData event,
    Emitter<NutritionState> emit,
  ) async {
    emit(NutritionLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    
    final meals = NutritionFixture.mockMeals;
    final nutrients = NutritionFixture.mockNutrients;
    final eatenCalories = meals.where((m) => m.isEaten).fold<int>(
      0, (sum, m) => sum + m.calories,
    );
    
    emit(NutritionLoaded(
      dailyCalories: eatenCalories,
      targetCalories: NutritionFixture.targetCalories,
      meals: meals,
      waterIntake: 4,
      waterTarget: NutritionFixture.waterTarget,
      nutrients: nutrients,
    ));
  }

  Future<void> _onMarkMealEaten(
    NutritionMarkMealEaten event,
    Emitter<NutritionState> emit,
  ) async {
    if (state is NutritionLoaded) {
      final currentState = state as NutritionLoaded;
      final updatedMeals = currentState.meals.map((m) {
        if (m.id == event.mealId) {
          return m.copyWith(isEaten: true);
        }
        return m;
      }).toList();
      
      final eatenCalories = updatedMeals.where((m) => m.isEaten).fold<int>(
        0, (sum, m) => sum + m.calories,
      );
      
      emit(currentState.copyWith(
        meals: updatedMeals,
        dailyCalories: eatenCalories,
      ));
    }
  }
}

class Meal {
  final String id;
  final String name;
  final String time;
  final int calories;
  final bool isEaten;
  final List<String> items;

  Meal({
    required this.id,
    required this.name,
    required this.time,
    required this.calories,
    required this.isEaten,
    required this.items,
  });

  Meal copyWith({
    String? id,
    String? name,
    String? time,
    int? calories,
    bool? isEaten,
    List<String>? items,
  }) {
    return Meal(
      id: id ?? this.id,
      name: name ?? this.name,
      time: time ?? this.time,
      calories: calories ?? this.calories,
      isEaten: isEaten ?? this.isEaten,
      items: items ?? this.items,
    );
  }
}

class Nutrient {
  final String name;
  final int current;
  final int target;
  final String unit;

  Nutrient({
    required this.name,
    required this.current,
    required this.target,
    required this.unit,
  });
}
