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
  final String period;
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
  final bool isOffline;
  final bool isStale;
  final DateTime? lastUpdated;

  const ActivityHealthLoaded({
    this.period = 'day',
    required this.steps,
    this.avgHeartRate = 78,
    required this.calories,
    required this.distance,
    required this.activeMinutes,
    required this.sleepHours,
    required this.waterIntake,
    required this.temperature,
    required this.oxygenLevel,
    this.weeklyMovement = const [0.55, 0.65, 0.48, 0.78, 0.72, 0.88, 0.60],
    this.isOffline = false,
    this.isStale = false,
    this.lastUpdated,
  });

  @override
  List<Object?> get props => [
        period,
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
        isOffline,
        isStale,
        lastUpdated,
      ];
}

class ActivityHealthError extends ActivityHealthState {
  final String message;

  const ActivityHealthError(this.message);

  @override
  List<Object?> get props => [message];
}
