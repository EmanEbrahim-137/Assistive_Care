import 'package:equatable/equatable.dart';

class TriggerBreakdownModel extends Equatable {
  final String label;
  final double ratio;
  final String category;

  const TriggerBreakdownModel({
    required this.label,
    required this.ratio,
    required this.category,
  });

  factory TriggerBreakdownModel.fromJson(Map<String, dynamic> json) {
    return TriggerBreakdownModel(
      label: json['label'] as String,
      ratio: (json['ratio'] as num).toDouble(),
      category: json['category'] as String? ?? 'noise',
    );
  }

  Map<String, dynamic> toJson() => {
        'label': label,
        'ratio': ratio,
        'category': category,
      };

  @override
  List<Object?> get props => [label, ratio, category];
}

class AnalyticsModel extends Equatable {
  final List<int> weeklySteps;
  final List<double> weeklySleep;
  final int healthScore;
  final int activityScore;
  final int sleepScore;
  final int seizureCountToday;
  final List<TriggerBreakdownModel> weeklyTriggers;

  const AnalyticsModel({
    required this.weeklySteps,
    required this.weeklySleep,
    required this.healthScore,
    required this.activityScore,
    required this.sleepScore,
    this.seizureCountToday = 3,
    this.weeklyTriggers = const [],
  });

  factory AnalyticsModel.fromJson(Map<String, dynamic> json) {
    return AnalyticsModel(
      weeklySteps: (json['weeklySteps'] as List<dynamic>? ?? const [])
          .map((e) => (e as num).toInt())
          .toList(),
      weeklySleep: (json['weeklySleep'] as List<dynamic>? ?? const [])
          .map((e) => (e as num).toDouble())
          .toList(),
      healthScore: (json['healthScore'] as num?)?.toInt() ?? 85,
      activityScore: (json['activityScore'] as num?)?.toInt() ?? 78,
      sleepScore: (json['sleepScore'] as num?)?.toInt() ?? 82,
      seizureCountToday: (json['seizureCountToday'] as num?)?.toInt() ?? 3,
      weeklyTriggers: (json['weeklyTriggers'] as List<dynamic>? ?? const [])
          .map(
            (e) => TriggerBreakdownModel.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'weeklySteps': weeklySteps,
        'weeklySleep': weeklySleep,
        'healthScore': healthScore,
        'activityScore': activityScore,
        'sleepScore': sleepScore,
        'seizureCountToday': seizureCountToday,
        'weeklyTriggers': weeklyTriggers.map((t) => t.toJson()).toList(),
      };

  @override
  List<Object?> get props => [
        weeklySteps,
        weeklySleep,
        healthScore,
        activityScore,
        sleepScore,
        seizureCountToday,
        weeklyTriggers,
      ];
}
