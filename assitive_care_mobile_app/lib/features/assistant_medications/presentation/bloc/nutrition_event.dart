part of 'nutrition_bloc.dart';

abstract class NutritionEvent extends Equatable {
  const NutritionEvent();

  @override
  List<Object?> get props => [];
}

class NutritionLoadData extends NutritionEvent {
  const NutritionLoadData();
}

class NutritionMarkMealEaten extends NutritionEvent {
  final String mealId;

  const NutritionMarkMealEaten(this.mealId);

  @override
  List<Object?> get props => [mealId];
}

class NutritionAddWater extends NutritionEvent {
  final int cups;

  const NutritionAddWater({this.cups = 1});

  @override
  List<Object?> get props => [cups];
}
