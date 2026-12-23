import 'package:equatable/equatable.dart';

class VitalThresholdsModel extends Equatable {
  final int maxHeartRate;
  final int minHrvMs;
  final double maxGsrMicroSiemens;
  final int maxNoiseDb;

  const VitalThresholdsModel({
    this.maxHeartRate = 110,
    this.minHrvMs = 45,
    this.maxGsrMicroSiemens = 5.5,
    this.maxNoiseDb = 70,
  });

  factory VitalThresholdsModel.fromJson(Map<String, dynamic> json) {
    return VitalThresholdsModel(
      maxHeartRate: (json['maxHeartRate'] as num?)?.toInt() ?? 110,
      minHrvMs: (json['minHrvMs'] as num?)?.toInt() ?? 45,
      maxGsrMicroSiemens:
          (json['maxGsrMicroSiemens'] as num?)?.toDouble() ?? 5.5,
      maxNoiseDb: (json['maxNoiseDb'] as num?)?.toInt() ?? 70,
    );
  }

  Map<String, dynamic> toJson() => {
        'maxHeartRate': maxHeartRate,
        'minHrvMs': minHrvMs,
        'maxGsrMicroSiemens': maxGsrMicroSiemens,
        'maxNoiseDb': maxNoiseDb,
      };

  VitalThresholdsModel copyWith({
    int? maxHeartRate,
    int? minHrvMs,
    double? maxGsrMicroSiemens,
    int? maxNoiseDb,
  }) {
    return VitalThresholdsModel(
      maxHeartRate: maxHeartRate ?? this.maxHeartRate,
      minHrvMs: minHrvMs ?? this.minHrvMs,
      maxGsrMicroSiemens: maxGsrMicroSiemens ?? this.maxGsrMicroSiemens,
      maxNoiseDb: maxNoiseDb ?? this.maxNoiseDb,
    );
  }

  @override
  List<Object?> get props => [
        maxHeartRate,
        minHrvMs,
        maxGsrMicroSiemens,
        maxNoiseDb,
      ];
}
