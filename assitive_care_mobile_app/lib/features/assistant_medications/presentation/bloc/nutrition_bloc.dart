import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'nutrition_event.dart';
part 'nutrition_state.dart';

class NutritionBloc extends Bloc<NutritionEvent, NutritionState> {
  NutritionBloc() : super(NutritionInitial()) {
    on<NutritionLoadData>(_onLoadData);
    on<NutritionMarkMealEaten>(_onMarkMealEaten);
    on<NutritionAddWater>(_onAddWater);
  }

  Future<void> _onLoadData(
    NutritionLoadData event,
    Emitter<NutritionState> emit,
  ) async {
    emit(NutritionLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(NutritionLoaded(
      dailyCalories: 900,
      targetCalories: 1800,
      meals: [
        Meal(
          id: '1',
          name: 'الإفطار',
          time: '8:00 ص',
          calories: 350,
          isEaten: true,
          items: ['شوفان بالحليب', 'موز', 'بيضة'],
        ),
        Meal(
          id: '2',
          name: 'الغداء',
          time: '1:00 م',
          calories: 550,
          isEaten: true,
          items: ['دجاج مشوي', 'أرز', 'خضار'],
        ),
        Meal(
          id: '3',
          name: 'الوجبة الخفيفة',
          time: '4:00 م',
          calories: 200,
          isEaten: false,
          items: ['زبادي', 'تفاح'],
        ),
        Meal(
          id: '4',
          name: 'العشاء',
          time: '8:00 م',
          calories: 700,
          isEaten: false,
          items: ['سمك', 'سلطة', 'بطاطس'],
        ),
      ],
      waterIntake: 4,
      waterTarget: 8,
      nutrients: [
        Nutrient(name: 'بروتين', current: 45, target: 60, unit: 'g'),
        Nutrient(name: 'كربوهيدرات', current: 180, target: 250, unit: 'g'),
        Nutrient(name: 'دهون', current: 35, target: 50, unit: 'g'),
        Nutrient(name: 'ألياف', current: 12, target: 20, unit: 'g'),
      ],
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
        0,
        (sum, m) => sum + m.calories,
      );

      emit(currentState.copyWith(
        meals: updatedMeals,
        dailyCalories: eatenCalories,
      ));
    }
  }

  Future<void> _onAddWater(
    NutritionAddWater event,
    Emitter<NutritionState> emit,
  ) async {
    if (state is NutritionLoaded) {
      final currentState = state as NutritionLoaded;
      final nextIntake =
          (currentState.waterIntake + event.cups).clamp(0, currentState.waterTarget + 4);
      emit(currentState.copyWith(waterIntake: nextIntake));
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
