part of 'monitoring_bloc.dart';

abstract class MonitoringState extends Equatable {
  const MonitoringState();

  @override
  List<Object?> get props => [];
}

class MonitoringInitial extends MonitoringState {
  const MonitoringInitial();
}

class MonitoringLoading extends MonitoringState {
  const MonitoringLoading();
}

class MonitoringLoaded extends MonitoringState {
  final int heartRate;
  final String bloodPressure;
  final int oxygenLevel;
  final double temperature;
  final bool isMonitoring;

  const MonitoringLoaded({
    required this.heartRate,
    required this.bloodPressure,
    required this.oxygenLevel,
    required this.temperature,
    required this.isMonitoring,
  });

  MonitoringLoaded copyWith({
    int? heartRate,
    String? bloodPressure,
    int? oxygenLevel,
    double? temperature,
    bool? isMonitoring,
  }) {
    return MonitoringLoaded(
      heartRate: heartRate ?? this.heartRate,
      bloodPressure: bloodPressure ?? this.bloodPressure,
      oxygenLevel: oxygenLevel ?? this.oxygenLevel,
      temperature: temperature ?? this.temperature,
      isMonitoring: isMonitoring ?? this.isMonitoring,
    );
  }

  @override
  List<Object?> get props => [
        heartRate,
        bloodPressure,
        oxygenLevel,
        temperature,
        isMonitoring,
      ];
}

class MonitoringError extends MonitoringState {
  final String message;

  const MonitoringError(this.message);

  @override
  List<Object?> get props => [message];
}
