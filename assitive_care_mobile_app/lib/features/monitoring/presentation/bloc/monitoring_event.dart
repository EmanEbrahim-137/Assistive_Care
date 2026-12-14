part of 'monitoring_bloc.dart';

abstract class MonitoringEvent extends Equatable {
  const MonitoringEvent();

  @override
  List<Object?> get props => [];
}

class MonitoringLoadData extends MonitoringEvent {
  const MonitoringLoadData();
}

class MonitoringUpdateStatus extends MonitoringEvent {
  final bool isMonitoring;

  const MonitoringUpdateStatus(this.isMonitoring);

  @override
  List<Object?> get props => [isMonitoring];
}
