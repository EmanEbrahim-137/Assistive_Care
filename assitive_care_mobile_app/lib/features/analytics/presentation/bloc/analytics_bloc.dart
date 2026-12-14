import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'analytics_event.dart';
part 'analytics_state.dart';

class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  AnalyticsBloc() : super(AnalyticsInitial()) {
    on<AnalyticsLoadData>(_onLoadData);
  }

  Future<void> _onLoadData(
    AnalyticsLoadData event,
    Emitter<AnalyticsState> emit,
  ) async {
    emit(AnalyticsLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(AnalyticsLoaded(
      weeklySteps: [5000, 6500, 4200, 7800, 5600, 8900, 7200],
      weeklySleep: [7, 6.5, 8, 7.5, 6, 8.5, 7],
      healthScore: 85,
      activityScore: 78,
      sleepScore: 82,
    ));
  }
}
