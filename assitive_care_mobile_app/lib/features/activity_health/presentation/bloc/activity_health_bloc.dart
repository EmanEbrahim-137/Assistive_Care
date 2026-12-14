import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'activity_health_event.dart';
part 'activity_health_state.dart';

class ActivityHealthBloc extends Bloc<ActivityHealthEvent, ActivityHealthState> {
  ActivityHealthBloc() : super(ActivityHealthInitial()) {
    on<ActivityHealthLoadData>(_onLoadData);
  }

  Future<void> _onLoadData(
    ActivityHealthLoadData event,
    Emitter<ActivityHealthState> emit,
  ) async {
    emit(ActivityHealthLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(ActivityHealthLoaded(
      steps: 5432,
      calories: 320,
      distance: 3.2,
      activeMinutes: 45,
      sleepHours: 7.5,
      waterIntake: 6,
      temperature: 36.8,
      oxygenLevel: 98,
    ));
  }
}
