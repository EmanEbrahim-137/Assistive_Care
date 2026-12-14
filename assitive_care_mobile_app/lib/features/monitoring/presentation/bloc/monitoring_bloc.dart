import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'monitoring_event.dart';
part 'monitoring_state.dart';

class MonitoringBloc extends Bloc<MonitoringEvent, MonitoringState> {
  MonitoringBloc() : super(MonitoringInitial()) {
    on<MonitoringLoadData>(_onLoadData);
    on<MonitoringUpdateStatus>(_onUpdateStatus);
  }

  Future<void> _onLoadData(
    MonitoringLoadData event,
    Emitter<MonitoringState> emit,
  ) async {
    emit(MonitoringLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(MonitoringLoaded(
      heartRate: 72,
      bloodPressure: '120/80',
      oxygenLevel: 98,
      temperature: 36.5,
      isMonitoring: true,
    ));
  }

  Future<void> _onUpdateStatus(
    MonitoringUpdateStatus event,
    Emitter<MonitoringState> emit,
  ) async {
    if (state is MonitoringLoaded) {
      final currentState = state as MonitoringLoaded;
      emit(currentState.copyWith(isMonitoring: event.isMonitoring));
    }
  }
}
