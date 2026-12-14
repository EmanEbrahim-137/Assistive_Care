import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'calming_settings_event.dart';
part 'calming_settings_state.dart';

class CalmingSettingsBloc extends Bloc<CalmingSettingsEvent, CalmingSettingsState> {
  CalmingSettingsBloc() : super(CalmingSettingsInitial()) {
    on<CalmingSettingsLoadData>(_onLoadData);
    on<CalmingSettingsUpdate>(_onUpdate);
  }

  Future<void> _onLoadData(
    CalmingSettingsLoadData event,
    Emitter<CalmingSettingsState> emit,
  ) async {
    emit(CalmingSettingsLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(const CalmingSettingsLoaded(
      enableSounds: false,
      enableVibrations: false,
      enableVisualAlerts: true,
      soundVolume: 0.4,
      vibrationIntensity: 0.5,
      autoCalmingMode: false,
    ));
  }

  Future<void> _onUpdate(
    CalmingSettingsUpdate event,
    Emitter<CalmingSettingsState> emit,
  ) async {
    if (state is CalmingSettingsLoaded) {
      final currentState = state as CalmingSettingsLoaded;
      emit(currentState.copyWith(
        enableSounds: event.enableSounds ?? currentState.enableSounds,
        enableVibrations: event.enableVibrations ?? currentState.enableVibrations,
        enableVisualAlerts: event.enableVisualAlerts ?? currentState.enableVisualAlerts,
        soundVolume: event.soundVolume ?? currentState.soundVolume,
        vibrationIntensity: event.vibrationIntensity ?? currentState.vibrationIntensity,
        autoCalmingMode: event.autoCalmingMode ?? currentState.autoCalmingMode,
      ));
    }
  }
}
