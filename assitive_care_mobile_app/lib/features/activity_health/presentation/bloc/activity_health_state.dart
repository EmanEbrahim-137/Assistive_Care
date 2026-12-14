part of 'activity_health_bloc.dart';

abstract class ActivityHealthState extends Equatable {
  const ActivityHealthState();

  @override
  List<Object?> get props => [];
}

class ActivityHealthInitial extends ActivityHealthState {
  const ActivityHealthInitial();
}

class ActivityHealthLoading extends ActivityHealthState {
  const ActivityHealthLoading();
}

class ActivityHealthLoaded extends ActivityHealthState {
  final int steps;
  final int calories;
  final double distance;
  final int activeMinutes;
  final double sleepHours;
  final int waterIntake;
  final double temperature;
  final int oxygenLevel;

  const ActivityHealthLoaded({
    required this.steps,
    required this.calories,
    required this.distance,
    required this.activeMinutes,
    required this.sleepHours,
    required this.waterIntake,
    required this.temperature,
    required this.oxygenLevel,
  });

  @override
  List<Object?> get props => [
        steps,
        calories,
        distance,
        activeMinutes,
        sleepHours,
        waterIntake,
        temperature,
        oxygenLevel,
      ];
}

class ActivityHealthError extends ActivityHealthState {
  final String message;

  const ActivityHealthError(this.message);

  @override
  List<Object?> get props => [message];
}
