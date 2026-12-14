part of 'nutrition_bloc.dart';

abstract class NutritionState extends Equatable {
  const NutritionState();

  @override
  List<Object?> get props => [];
}

class NutritionInitial extends NutritionState {
  const NutritionInitial();
}

class NutritionLoading extends NutritionState {
  const NutritionLoading();
}

class NutritionLoaded extends NutritionState {
  final int dailyCalories;
  final int targetCalories;
  final List<Meal> meals;
  final int waterIntake;
  final int waterTarget;
  final List<Nutrient> nutrients;

  const NutritionLoaded({
    required this.dailyCalories,
    required this.targetCalories,
    required this.meals,
    required this.waterIntake,
    required this.waterTarget,
    required this.nutrients,
  });

  NutritionLoaded copyWith({
    int? dailyCalories,
    int? targetCalories,
    List<Meal>? meals,
    int? waterIntake,
    int? waterTarget,
    List<Nutrient>? nutrients,
  }) {
    return NutritionLoaded(
      dailyCalories: dailyCalories ?? this.dailyCalories,
      targetCalories: targetCalories ?? this.targetCalories,
      meals: meals ?? this.meals,
      waterIntake: waterIntake ?? this.waterIntake,
      waterTarget: waterTarget ?? this.waterTarget,
      nutrients: nutrients ?? this.nutrients,
    );
  }

  double get caloriesProgress => dailyCalories / targetCalories;
  double get waterProgress => waterIntake / waterTarget;

  @override
  List<Object?> get props => [
        dailyCalories,
        targetCalories,
        meals,
        waterIntake,
        waterTarget,
        nutrients,
      ];
}

class NutritionError extends NutritionState {
  final String message;

  const NutritionError(this.message);

  @override
  List<Object?> get props => [message];
}
