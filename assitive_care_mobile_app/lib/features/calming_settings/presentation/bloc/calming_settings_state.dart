part of 'calming_settings_bloc.dart';

abstract class CalmingSettingsState extends Equatable {
  const CalmingSettingsState();

  @override
  List<Object?> get props => [];
}

class CalmingSettingsInitial extends CalmingSettingsState {
  const CalmingSettingsInitial();
}

class CalmingSettingsLoading extends CalmingSettingsState {
  const CalmingSettingsLoading();
}

class CalmingSettingsLoaded extends CalmingSettingsState {
  final bool enableSounds;
  final bool enableVibrations;
  final bool enableVisualAlerts;
  final double soundVolume;
  final double vibrationIntensity;
  final bool autoCalmingMode;

  const CalmingSettingsLoaded({
    required this.enableSounds,
    required this.enableVibrations,
    required this.enableVisualAlerts,
    required this.soundVolume,
    required this.vibrationIntensity,
    required this.autoCalmingMode,
  });

  CalmingSettingsLoaded copyWith({
    bool? enableSounds,
    bool? enableVibrations,
    bool? enableVisualAlerts,
    double? soundVolume,
    double? vibrationIntensity,
    bool? autoCalmingMode,
  }) {
    return CalmingSettingsLoaded(
      enableSounds: enableSounds ?? this.enableSounds,
      enableVibrations: enableVibrations ?? this.enableVibrations,
      enableVisualAlerts: enableVisualAlerts ?? this.enableVisualAlerts,
      soundVolume: soundVolume ?? this.soundVolume,
      vibrationIntensity: vibrationIntensity ?? this.vibrationIntensity,
      autoCalmingMode: autoCalmingMode ?? this.autoCalmingMode,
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
      ];
}

class CalmingSettingsError extends CalmingSettingsState {
  final String message;

  const CalmingSettingsError(this.message);

  @override
  List<Object?> get props => [message];
}
