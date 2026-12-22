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
  final PaginatedResponse<Alert> response;
  final List<Alert> allAlerts;
  final bool isLoadingMore;

  const AlertsLoaded({
    required this.response,
    required this.allAlerts,
    this.isLoadingMore = false,
  });

  AlertsLoaded copyWith({
    PaginatedResponse<Alert>? response,
    List<Alert>? allAlerts,
    bool? isLoadingMore,
  }) {
    return AlertsLoaded(
      response: response ?? this.response,
      allAlerts: allAlerts ?? this.allAlerts,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [response, allAlerts, isLoadingMore];
}

class AlertsError extends AlertsState {
  final String message;

  const AlertsError(this.message);

  @override
  List<Object?> get props => [message];
}
