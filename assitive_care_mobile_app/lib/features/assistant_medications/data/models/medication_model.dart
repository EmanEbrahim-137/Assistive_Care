import 'package:equatable/equatable.dart';

class MedicationModel extends Equatable {
  final String id;
  final String name;
  final String dosage;
  final String time;
  final bool isTaken;
  final String? notes;

  const MedicationModel({
    required this.id,
    required this.name,
    required this.dosage,
    required this.time,
    required this.isTaken,
    this.notes,
  });

  factory MedicationModel.fromJson(Map<String, dynamic> json) {
    return MedicationModel(
      id: json['id'] as String,
      name: json['name'] as String,
      dosage: json['dosage'] as String,
      time: json['time'] as String,
      isTaken: json['isTaken'] as bool? ?? false,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'dosage': dosage,
        'time': time,
        'isTaken': isTaken,
        if (notes != null) 'notes': notes,
      };

  MedicationModel copyWith({
    String? id,
    String? name,
    String? dosage,
    String? time,
    bool? isTaken,
    String? notes,
  }) {
    return MedicationModel(
      id: id ?? this.id,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      time: time ?? this.time,
      isTaken: isTaken ?? this.isTaken,
      notes: notes ?? this.notes,
    );
  }

  @override
  List<Object?> get props => [id, name, dosage, time, isTaken, notes];
}
