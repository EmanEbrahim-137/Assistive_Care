import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/calming_settings_model.dart';
import '../../data/repositories/calming_settings_repository.dart';

part 'calming_settings_event.dart';
part 'calming_settings_state.dart';

class CalmingSettingsBloc
    extends Bloc<CalmingSettingsEvent, CalmingSettingsState> {
  final CalmingSettingsRepository _repository;

  CalmingSettingsBloc({CalmingSettingsRepository? repository})
      : _repository = repository ?? CalmingSettingsRepositoryImpl(),
        super(const CalmingSettingsInitial()) {
    on<CalmingSettingsLoadData>(_onLoadData);
    on<CalmingSettingsUpdate>(_onUpdate);
  }

  Future<void> _onLoadData(
    CalmingSettingsLoadData event,
    Emitter<CalmingSettingsState> emit,
  ) async {
    emit(const CalmingSettingsLoading());
    try {
      final result = await _repository.fetchSettings();
      final data = result.data;
      emit(CalmingSettingsLoaded(
        enableSounds: data.enableSounds,
        enableVibrations: data.enableVibrations,
        enableVisualAlerts: data.enableVisualAlerts,
        soundVolume: data.soundVolume,
        vibrationIntensity: data.vibrationIntensity,
        autoCalmingMode: data.autoCalmingMode,
        audioRecordingName: data.audioRecordingName,
        isOffline: result.isOffline,
        isStale: result.isStale,
        lastUpdated: result.lastUpdated,
      ));
    } catch (e) {
      emit(CalmingSettingsError('تعذر تحميل إعدادات التهدئة: $e'));
    }
  }

  Future<void> _onUpdate(
    CalmingSettingsUpdate event,
    Emitter<CalmingSettingsState> emit,
  ) async {
    if (state is CalmingSettingsLoaded) {
      final currentState = state as CalmingSettingsLoaded;
      final nextState = currentState.copyWith(
        enableSounds: event.enableSounds,
        enableVibrations: event.enableVibrations,
        enableVisualAlerts: event.enableVisualAlerts,
        soundVolume: event.soundVolume,
        vibrationIntensity: event.vibrationIntensity,
        autoCalmingMode: event.autoCalmingMode,
        audioRecordingName: event.audioRecordingName,
        clearAudioRecording: event.clearAudioRecording,
      );
      emit(nextState);
      await _repository.saveSettings(
        CalmingSettingsModel(
          enableSounds: nextState.enableSounds,
          enableVibrations: nextState.enableVibrations,
          enableVisualAlerts: nextState.enableVisualAlerts,
          soundVolume: nextState.soundVolume,
          vibrationIntensity: nextState.vibrationIntensity,
          autoCalmingMode: nextState.autoCalmingMode,
          audioRecordingName: nextState.audioRecordingName,
        ),
      );
    }
  }
}
