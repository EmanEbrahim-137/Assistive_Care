part of 'analytics_bloc.dart';

abstract class AnalyticsEvent extends Equatable {
  const AnalyticsEvent();

  @override
  List<Object?> get props => [];
}

class AnalyticsLoadData extends AnalyticsEvent {
  final DateTime? fromDate;
  final DateTime? toDate;

  const AnalyticsLoadData({this.fromDate, this.toDate});

  @override
  List<Object?> get props => [fromDate, toDate];
}
