part of 'alerts_bloc.dart';

abstract class AlertsState extends Equatable {
  const AlertsState();

  @override
  List<Object?> get props => [];
}

class AlertsInitial extends AlertsState {
  const AlertsInitial();
}

class AlertsLoading extends AlertsState {
  const AlertsLoading();
}

class AlertsLoaded extends AlertsState {
  final List<Alert> alerts;

  const AlertsLoaded({required this.alerts});

  AlertsLoaded copyWith({List<Alert>? alerts}) {
    return AlertsLoaded(alerts: alerts ?? this.alerts);
  }

  @override
  List<Object?> get props => [alerts];
}

class AlertsError extends AlertsState {
  final String message;

  const AlertsError(this.message);

  @override
  List<Object?> get props => [message];
}
