import 'package:equatable/equatable.dart';

class ReportModel extends Equatable {
  final String id;
  final String title;
  final DateTime date;
  final String type;
  final String? downloadUrl;

  const ReportModel({
    required this.id,
    required this.title,
    required this.date,
    required this.type,
    this.downloadUrl,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      id: json['id'] as String,
      title: json['title'] as String,
      date: json['date'] != null
          ? DateTime.parse(json['date'] as String)
          : DateTime.now(),
      type: json['type'] as String? ?? 'health',
      downloadUrl: json['downloadUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'date': date.toIso8601String(),
        'type': type,
        if (downloadUrl != null) 'downloadUrl': downloadUrl,
      };

  @override
  List<Object?> get props => [id, title, date, type, downloadUrl];
}

class SeizureLogModel extends Equatable {
  final String id;
  final DateTime dateObj;
  final String date;
  final String time;
  final String level;
  final String trigger;
  final int pulse;
  final int noiseDb;
  final String duration;

  const SeizureLogModel({
    required this.id,
    required this.dateObj,
    required this.date,
    required this.time,
    required this.level,
    required this.trigger,
    required this.pulse,
    required this.noiseDb,
    required this.duration,
  });

  factory SeizureLogModel.fromJson(Map<String, dynamic> json) {
    final parsedDate = DateTime.parse(json['date'] as String);
    return SeizureLogModel(
      id: json['id'] as String,
      dateObj: parsedDate,
      date: json['dateLabel'] as String? ??
          '${parsedDate.year}-${parsedDate.month.toString().padLeft(2, '0')}-${parsedDate.day.toString().padLeft(2, '0')}',
      time: json['time'] as String,
      level: json['level'] as String,
      trigger: json['trigger'] as String,
      pulse: (json['pulse'] as num).toInt(),
      noiseDb: (json['noiseDb'] as num).toInt(),
      duration: json['duration'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': dateObj.toIso8601String(),
        'dateLabel': date,
        'time': time,
        'level': level,
        'trigger': trigger,
        'pulse': pulse,
        'noiseDb': noiseDb,
        'duration': duration,
      };

  @override
  List<Object?> get props => [
        id,
        dateObj,
        date,
        time,
        level,
        trigger,
        pulse,
        noiseDb,
        duration,
      ];
}
