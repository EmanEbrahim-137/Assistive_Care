import 'package:assitive_care_mobile_app/features/smart_watch/presentation/bloc/smart_watch_event.dart';
import 'package:assitive_care_mobile_app/features/smart_watch/presentation/bloc/smart_watch_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class WatchBloc extends Bloc<WatchEvent, WatchState> {
  WatchBloc() : super(const WatchInitial()) {
    on<WatchLoadData>(_onLoad);
    on<WatchToggleChanged>(_onToggle);
    on<WatchSyncPressed>(_onSync);
  }

  static const Map<String, bool> _defaults = {
    'fallDetection': true,
    'unusualMotion': true,
    'calmAlerts': true,
    'continuousGps': true,
    'schoolMode': false,
  };

  Future<void> _onLoad(WatchLoadData event, Emitter<WatchState> emit) async {
    emit(const WatchLoading());
    await Future.delayed(const Duration(milliseconds: 400));
    emit(WatchLoaded(settings: Map<String, bool>.from(_defaults)));
  }

  void _onToggle(WatchToggleChanged event, Emitter<WatchState> emit) {
    final current = state;
    if (current is! WatchLoaded) return;

    final updated = Map<String, bool>.from(current.settings);
    updated[event.key] = event.value;
    emit(current.copyWith(settings: updated));
  }

  Future<void> _onSync(WatchSyncPressed event, Emitter<WatchState> emit) async {
    final current = state;
    if (current is! WatchLoaded || current.syncing) return;

    emit(current.copyWith(syncing: true));
    await Future.delayed(const Duration(seconds: 2));
    emit(current.copyWith(syncing: false));
  }
}
