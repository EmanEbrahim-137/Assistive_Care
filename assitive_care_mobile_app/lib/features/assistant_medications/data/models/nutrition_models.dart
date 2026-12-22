import 'package:equatable/equatable.dart';

class MealModel extends Equatable {
  final String id;
  final String name;
  final String time;
  final int calories;
  final bool isEaten;
  final List<String> items;

  const MealModel({
    required this.id,
    required this.name,
    required this.time,
    required this.calories,
    required this.isEaten,
    required this.items,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['id'] as String,
      name: json['name'] as String,
      time: json['time'] as String,
      calories: (json['calories'] as num).toInt(),
      isEaten: json['isEaten'] as bool? ?? false,
      items: List<String>.from(json['items'] as List? ?? const []),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'time': time,
        'calories': calories,
        'isEaten': isEaten,
        'items': items,
      };

  MealModel copyWith({
    String? id,
    String? name,
    String? time,
    int? calories,
    bool? isEaten,
    List<String>? items,
  }) {
    return MealModel(
      id: id ?? this.id,
      name: name ?? this.name,
      time: time ?? this.time,
      calories: calories ?? this.calories,
      isEaten: isEaten ?? this.isEaten,
      items: items ?? this.items,
    );
  }

  @override
  List<Object?> get props => [id, name, time, calories, isEaten, items];
}

class NutrientModel extends Equatable {
  final String name;
  final int current;
  final int target;
  final String unit;

  const NutrientModel({
    required this.name,
    required this.current,
    required this.target,
    required this.unit,
  });

  factory NutrientModel.fromJson(Map<String, dynamic> json) {
    return NutrientModel(
      name: json['name'] as String,
      current: (json['current'] as num).toInt(),
      target: (json['target'] as num).toInt(),
      unit: json['unit'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'current': current,
        'target': target,
        'unit': unit,
      };

  @override
  List<Object?> get props => [name, current, target, unit];
}

class NutritionSnapshotModel extends Equatable {
  final int dailyCalories;
  final int targetCalories;
  final List<MealModel> meals;
  final int waterIntake;
  final int waterTarget;
  final List<NutrientModel> nutrients;

  const NutritionSnapshotModel({
    required this.dailyCalories,
    required this.targetCalories,
    required this.meals,
    required this.waterIntake,
    required this.waterTarget,
    required this.nutrients,
  });

  factory NutritionSnapshotModel.fromJson(Map<String, dynamic> json) {
    return NutritionSnapshotModel(
      dailyCalories: (json['dailyCalories'] as num).toInt(),
      targetCalories: (json['targetCalories'] as num).toInt(),
      meals: (json['meals'] as List<dynamic>? ?? const [])
          .map((e) => MealModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      waterIntake: (json['waterIntake'] as num).toInt(),
      waterTarget: (json['waterTarget'] as num).toInt(),
      nutrients: (json['nutrients'] as List<dynamic>? ?? const [])
          .map(
            (e) => NutrientModel.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'dailyCalories': dailyCalories,
        'targetCalories': targetCalories,
        'meals': meals.map((m) => m.toJson()).toList(),
        'waterIntake': waterIntake,
        'waterTarget': waterTarget,
        'nutrients': nutrients.map((n) => n.toJson()).toList(),
      };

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
