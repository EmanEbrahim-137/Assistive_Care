part of 'calming_settings_bloc.dart';

abstract class CalmingSettingsEvent extends Equatable {
  const CalmingSettingsEvent();

  @override
  List<Object?> get props => [];
}

class CalmingSettingsLoadData extends CalmingSettingsEvent {
  const CalmingSettingsLoadData();
}

class CalmingSettingsUpdate extends CalmingSettingsEvent {
  final bool? enableSounds;
  final bool? enableVibrations;
  final bool? enableVisualAlerts;
  final double? soundVolume;
  final double? vibrationIntensity;
  final bool? autoCalmingMode;
  final String? audioRecordingName;
  final bool clearAudioRecording;

  const CalmingSettingsUpdate({
    this.enableSounds,
    this.enableVibrations,
    this.enableVisualAlerts,
    this.soundVolume,
    this.vibrationIntensity,
    this.autoCalmingMode,
    this.audioRecordingName,
    this.clearAudioRecording = false,
  });

  @override
  List<Object?> get props => [
        enableSounds,
        enableVibrations,
        enableVisualAlerts,
        soundVolume,
        vibrationIntensity,
        autoCalmingMode,
        audioRecordingName,
        clearAudioRecording,
      ];
}
