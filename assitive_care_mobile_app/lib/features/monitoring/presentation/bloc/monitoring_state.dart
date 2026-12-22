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
  final int hrvMs;
  final double gsrMicroSiemens;
  final int noiseDb;
  final String bloodPressure;
  final int oxygenLevel;
  final double temperature;
  final bool isMonitoring;
  final VitalThresholdsModel thresholds;
  final bool sosActive;
  final bool isOffline;
  final bool isStale;
  final DateTime? lastUpdated;

  const MonitoringLoaded({
    required this.heartRate,
    this.hrvMs = 38,
    this.gsrMicroSiemens = 6.8,
    this.noiseDb = 78,
    required this.bloodPressure,
    required this.oxygenLevel,
    required this.temperature,
    required this.isMonitoring,
    this.thresholds = const VitalThresholdsModel(),
    this.sosActive = false,
    this.isOffline = false,
    this.isStale = false,
    this.lastUpdated,
  });

  MonitoringLoaded copyWith({
    int? heartRate,
    int? hrvMs,
    double? gsrMicroSiemens,
    int? noiseDb,
    String? bloodPressure,
    int? oxygenLevel,
    double? temperature,
    bool? isMonitoring,
    VitalThresholdsModel? thresholds,
    bool? sosActive,
    bool? isOffline,
    bool? isStale,
    DateTime? lastUpdated,
  }) {
    return MonitoringLoaded(
      heartRate: heartRate ?? this.heartRate,
      hrvMs: hrvMs ?? this.hrvMs,
      gsrMicroSiemens: gsrMicroSiemens ?? this.gsrMicroSiemens,
      noiseDb: noiseDb ?? this.noiseDb,
      bloodPressure: bloodPressure ?? this.bloodPressure,
      oxygenLevel: oxygenLevel ?? this.oxygenLevel,
      temperature: temperature ?? this.temperature,
      isMonitoring: isMonitoring ?? this.isMonitoring,
      thresholds: thresholds ?? this.thresholds,
      sosActive: sosActive ?? this.sosActive,
      isOffline: isOffline ?? this.isOffline,
      isStale: isStale ?? this.isStale,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  List<Object?> get props => [
        heartRate,
        hrvMs,
        gsrMicroSiemens,
        noiseDb,
        bloodPressure,
        oxygenLevel,
        temperature,
        isMonitoring,
        thresholds,
        sosActive,
        isOffline,
        isStale,
        lastUpdated,
      ];
}

class MonitoringError extends MonitoringState {
  final String message;

  const MonitoringError(this.message);

  @override
  List<Object?> get props => [message];
}
