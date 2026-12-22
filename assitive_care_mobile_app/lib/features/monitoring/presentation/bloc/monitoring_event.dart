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

class MonitoringStartStream extends MonitoringEvent {
  const MonitoringStartStream();
}

class MonitoringVitalsReceived extends MonitoringEvent {
  final WatchVitalsPacket packet;

  const MonitoringVitalsReceived(this.packet);

  @override
  List<Object?> get props => [packet];
}

class MonitoringUpdateThresholds extends MonitoringEvent {
  final VitalThresholdsModel thresholds;

  const MonitoringUpdateThresholds(this.thresholds);

  @override
  List<Object?> get props => [thresholds];
}

class MonitoringTriggerSos extends MonitoringEvent {
  const MonitoringTriggerSos();
}
