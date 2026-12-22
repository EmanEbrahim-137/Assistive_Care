import 'package:equatable/equatable.dart';

class CalmingSettingsModel extends Equatable {
  final bool enableSounds;
  final bool enableVibrations;
  final bool enableVisualAlerts;
  final double soundVolume;
  final double vibrationIntensity;
  final bool autoCalmingMode;
  final String? audioRecordingName;

  const CalmingSettingsModel({
    required this.enableSounds,
    required this.enableVibrations,
    required this.enableVisualAlerts,
    required this.soundVolume,
    required this.vibrationIntensity,
    required this.autoCalmingMode,
    this.audioRecordingName,
  });

  factory CalmingSettingsModel.fromJson(Map<String, dynamic> json) {
    return CalmingSettingsModel(
      enableSounds: json['enableSounds'] as bool? ?? false,
      enableVibrations: json['enableVibrations'] as bool? ?? false,
      enableVisualAlerts: json['enableVisualAlerts'] as bool? ?? true,
      soundVolume: (json['soundVolume'] as num?)?.toDouble() ?? 0.4,
      vibrationIntensity:
          (json['vibrationIntensity'] as num?)?.toDouble() ?? 0.5,
      autoCalmingMode: json['autoCalmingMode'] as bool? ?? false,
      audioRecordingName: json['audioRecordingName'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'enableSounds': enableSounds,
        'enableVibrations': enableVibrations,
        'enableVisualAlerts': enableVisualAlerts,
        'soundVolume': soundVolume,
        'vibrationIntensity': vibrationIntensity,
        'autoCalmingMode': autoCalmingMode,
        if (audioRecordingName != null)
          'audioRecordingName': audioRecordingName,
      };

  CalmingSettingsModel copyWith({
    bool? enableSounds,
    bool? enableVibrations,
    bool? enableVisualAlerts,
    double? soundVolume,
    double? vibrationIntensity,
    bool? autoCalmingMode,
    String? audioRecordingName,
    bool clearAudioRecording = false,
  }) {
    return CalmingSettingsModel(
      enableSounds: enableSounds ?? this.enableSounds,
      enableVibrations: enableVibrations ?? this.enableVibrations,
      enableVisualAlerts: enableVisualAlerts ?? this.enableVisualAlerts,
      soundVolume: soundVolume ?? this.soundVolume,
      vibrationIntensity: vibrationIntensity ?? this.vibrationIntensity,
      autoCalmingMode: autoCalmingMode ?? this.autoCalmingMode,
      audioRecordingName: clearAudioRecording
          ? null
          : (audioRecordingName ?? this.audioRecordingName),
    );
  }

  @override
  List<Object?> get props => [
        enableSounds,
        enableVibrations,
        enableVisualAlerts,
        soundVolume,
        vibrationIntensity,
        autoCalmingMode,
        audioRecordingName,
      ];
}
