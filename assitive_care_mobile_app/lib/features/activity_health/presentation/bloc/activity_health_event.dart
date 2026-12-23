part of 'activity_health_bloc.dart';

abstract class ActivityHealthEvent extends Equatable {
  const ActivityHealthEvent();

  @override
  List<Object?> get props => [];
}

class ActivityHealthLoadData extends ActivityHealthEvent {
  final String period;
  final DateTime? fromDate;
  final DateTime? toDate;

  const ActivityHealthLoadData({
    this.period = 'day',
    this.fromDate,
    this.toDate,
  });

  @override
  List<Object?> get props => [period, fromDate, toDate];
}
