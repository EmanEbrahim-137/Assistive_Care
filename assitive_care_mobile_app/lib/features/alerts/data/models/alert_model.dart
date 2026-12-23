import 'package:equatable/equatable.dart';

class AlertModel extends Equatable {
  final String id;
  final String title;
  final String message;
  final String time;
  final String type;
  final bool isRead;
  final bool isAcknowledged;
  final bool? isAccurate;
  final String? actualChildState;
  final DateTime createdAt;

  const AlertModel({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    required this.isRead,
    this.isAcknowledged = false,
    this.isAccurate,
    this.actualChildState,
    required this.createdAt,
  });

  factory AlertModel.fromJson(Map<String, dynamic> json) {
    return AlertModel(
      id: json['id'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      time: json['time'] as String,
      type: json['type'] as String? ?? 'info',
      isRead: json['isRead'] as bool? ?? false,
      isAcknowledged: json['isAcknowledged'] as bool? ?? false,
      isAccurate: json['isAccurate'] as bool?,
      actualChildState: json['actualChildState'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'message': message,
        'time': time,
        'type': type,
        'isRead': isRead,
        'isAcknowledged': isAcknowledged,
        'isAccurate': isAccurate,
        'actualChildState': actualChildState,
        'createdAt': createdAt.toIso8601String(),
      };

  AlertModel copyWith({
    String? id,
    String? title,
    String? message,
    String? time,
    String? type,
    bool? isRead,
    bool? isAcknowledged,
    bool? isAccurate,
    String? actualChildState,
    DateTime? createdAt,
  }) {
    return AlertModel(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      time: time ?? this.time,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
      isAcknowledged: isAcknowledged ?? this.isAcknowledged,
      isAccurate: isAccurate ?? this.isAccurate,
      actualChildState: actualChildState ?? this.actualChildState,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        message,
        time,
        type,
        isRead,
        isAcknowledged,
        isAccurate,
        actualChildState,
        createdAt,
      ];
}
