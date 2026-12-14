part of 'analytics_bloc.dart';

abstract class AnalyticsState extends Equatable {
  const AnalyticsState();

  @override
  List<Object?> get props => [];
}

class AnalyticsInitial extends AnalyticsState {
  const AnalyticsInitial();
}

class AnalyticsLoading extends AnalyticsState {
  const AnalyticsLoading();
}

class AnalyticsLoaded extends AnalyticsState {
  final List<int> weeklySteps;
  final List<double> weeklySleep;
  final int healthScore;
  final int activityScore;
  final int sleepScore;

  const AnalyticsLoaded({
    required this.weeklySteps,
    required this.weeklySleep,
    required this.healthScore,
    required this.activityScore,
    required this.sleepScore,
  });

  @override
  List<Object?> get props => [
        weeklySteps,
        weeklySleep,
        healthScore,
        activityScore,
        sleepScore,
      ];
}

class AnalyticsError extends AnalyticsState {
  final String message;

  const AnalyticsError(this.message);

  @override
  List<Object?> get props => [message];
}
