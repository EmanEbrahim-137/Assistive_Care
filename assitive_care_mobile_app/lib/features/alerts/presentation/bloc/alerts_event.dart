part of 'alerts_bloc.dart';

abstract class AlertsEvent extends Equatable {
  const AlertsEvent();

  @override
  List<Object?> get props => [];
}

class AlertsLoadData extends AlertsEvent {
  const AlertsLoadData();
}

class AlertsLoadMore extends AlertsEvent {
  const AlertsLoadMore();
}

class AlertsDismiss extends AlertsEvent {
  final String alertId;

  const AlertsDismiss(this.alertId);

  @override
  List<Object?> get props => [alertId];
}

class AlertsMarkAsRead extends AlertsEvent {
  final String alertId;

  const AlertsMarkAsRead(this.alertId);

  @override
  List<Object?> get props => [alertId];
}
