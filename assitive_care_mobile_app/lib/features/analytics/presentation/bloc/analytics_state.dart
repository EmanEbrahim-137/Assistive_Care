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
  final int seizureCountToday;
  final List<TriggerBreakdownModel> weeklyTriggers;
  final bool isOffline;
  final bool isStale;
  final DateTime? lastUpdated;

  const AnalyticsLoaded({
    required this.weeklySteps,
    required this.weeklySleep,
    required this.healthScore,
    required this.activityScore,
    required this.sleepScore,
    this.seizureCountToday = 3,
    this.weeklyTriggers = const [],
    this.isOffline = false,
    this.isStale = false,
    this.lastUpdated,
  });

  @override
  List<Object?> get props => [
        weeklySteps,
        weeklySleep,
        healthScore,
        activityScore,
        sleepScore,
        seizureCountToday,
        weeklyTriggers,
        isOffline,
        isStale,
        lastUpdated,
      ];
}

class AnalyticsError extends AnalyticsState {
  final String message;

  const AnalyticsError(this.message);

  @override
  List<Object?> get props => [message];
}
