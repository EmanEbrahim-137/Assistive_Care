import 'package:equatable/equatable.dart';

class HomeSummaryModel extends Equatable {
  final String childId;
  final String childName;
  final String schoolName;
  final bool insideSafeZone;
  final String watchName;
  final int watchBattery;
  final bool watchConnected;
  final int heartRate;
  final int steps;
  final DateTime todayDate;

  const HomeSummaryModel({
    required this.childId,
    required this.childName,
    required this.schoolName,
    required this.insideSafeZone,
    required this.watchName,
    required this.watchBattery,
    required this.watchConnected,
    required this.heartRate,
    required this.steps,
    required this.todayDate,
  });

  factory HomeSummaryModel.fromJson(Map<String, dynamic> json) {
    return HomeSummaryModel(
      childId: json['childId'] as String? ?? 'child_ahmed_01',
      childName: json['childName'] as String? ?? 'أحمد',
      schoolName: json['schoolName'] as String? ?? 'مدرسة الرواد الابتدائية',
      insideSafeZone: json['insideSafeZone'] as bool? ?? true,
      watchName: json['watchName'] as String? ?? 'CareWatch v2',
      watchBattery: (json['watchBattery'] as num?)?.toInt() ?? 82,
      watchConnected: json['watchConnected'] as bool? ?? true,
      heartRate: (json['heartRate'] as num?)?.toInt() ?? 78,
      steps: (json['steps'] as num?)?.toInt() ?? 5420,
      todayDate: json['todayDate'] != null
          ? DateTime.parse(json['todayDate'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'childId': childId,
        'childName': childName,
        'schoolName': schoolName,
        'insideSafeZone': insideSafeZone,
        'watchName': watchName,
        'watchBattery': watchBattery,
        'watchConnected': watchConnected,
        'heartRate': heartRate,
        'steps': steps,
        'todayDate': todayDate.toIso8601String(),
      };

  @override
  List<Object?> get props => [
        childId,
        childName,
        schoolName,
        insideSafeZone,
        watchName,
        watchBattery,
        watchConnected,
        heartRate,
        steps,
        todayDate,
      ];
}
