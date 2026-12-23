import 'package:equatable/equatable.dart';

class ActivityHealthModel extends Equatable {
  final int steps;
  final int avgHeartRate;
  final int calories;
  final double distance;
  final int activeMinutes;
  final double sleepHours;
  final int waterIntake;
  final double temperature;
  final int oxygenLevel;
  final List<double> weeklyMovement;

  const ActivityHealthModel({
    required this.steps,
    required this.avgHeartRate,
    required this.calories,
    required this.distance,
    required this.activeMinutes,
    required this.sleepHours,
    required this.waterIntake,
    required this.temperature,
    required this.oxygenLevel,
    required this.weeklyMovement,
  });

  factory ActivityHealthModel.fromJson(Map<String, dynamic> json) {
    return ActivityHealthModel(
      steps: (json['steps'] as num).toInt(),
      avgHeartRate: (json['avgHeartRate'] as num?)?.toInt() ?? 78,
      calories: (json['calories'] as num?)?.toInt() ?? 320,
      distance: (json['distance'] as num?)?.toDouble() ?? 3.2,
      activeMinutes: (json['activeMinutes'] as num?)?.toInt() ?? 45,
      sleepHours: (json['sleepHours'] as num?)?.toDouble() ?? 7.5,
      waterIntake: (json['waterIntake'] as num?)?.toInt() ?? 6,
      temperature: (json['temperature'] as num?)?.toDouble() ?? 36.8,
      oxygenLevel: (json['oxygenLevel'] as num?)?.toInt() ?? 98,
      weeklyMovement: (json['weeklyMovement'] as List<dynamic>? ?? const [])
          .map((e) => (e as num).toDouble())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'steps': steps,
        'avgHeartRate': avgHeartRate,
        'calories': calories,
        'distance': distance,
        'activeMinutes': activeMinutes,
        'sleepHours': sleepHours,
        'waterIntake': waterIntake,
        'temperature': temperature,
        'oxygenLevel': oxygenLevel,
        'weeklyMovement': weeklyMovement,
      };

  @override
  List<Object?> get props => [
        steps,
        avgHeartRate,
        calories,
        distance,
        activeMinutes,
        sleepHours,
        waterIntake,
        temperature,
        oxygenLevel,
        weeklyMovement,
      ];
}
