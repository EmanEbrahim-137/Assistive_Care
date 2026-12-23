import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/models/paginated_response.dart';
import '../../data/repositories/activity_health_repository.dart';

part 'activity_health_event.dart';
part 'activity_health_state.dart';

class ActivityHealthBloc
    extends Bloc<ActivityHealthEvent, ActivityHealthState> {
  final ActivityHealthRepository _repository;

  ActivityHealthBloc({ActivityHealthRepository? repository})
      : _repository = repository ?? ActivityHealthRepositoryImpl(),
        super(const ActivityHealthInitial()) {
    on<ActivityHealthLoadData>(_onLoadData);
  }

  Future<void> _onLoadData(
    ActivityHealthLoadData event,
    Emitter<ActivityHealthState> emit,
  ) async {
    emit(const ActivityHealthLoading());
    try {
      final result = await _repository.fetchSummary(
        period: event.period,
        range: DateRangeQuery(
          fromDate: event.fromDate,
          toDate: event.toDate,
        ),
      );
      final d = result.data;
      emit(ActivityHealthLoaded(
        period: event.period,
        steps: d.steps,
        avgHeartRate: d.avgHeartRate,
        calories: d.calories,
        distance: d.distance,
        activeMinutes: d.activeMinutes,
        sleepHours: d.sleepHours,
        waterIntake: d.waterIntake,
        temperature: d.temperature,
        oxygenLevel: d.oxygenLevel,
        weeklyMovement: d.weeklyMovement,
        isOffline: result.isOffline,
        isStale: result.isStale,
        lastUpdated: result.lastUpdated,
      ));
    } catch (e) {
      emit(ActivityHealthError('تعذر تحميل النشاط والصحة: $e'));
    }
  }
}
