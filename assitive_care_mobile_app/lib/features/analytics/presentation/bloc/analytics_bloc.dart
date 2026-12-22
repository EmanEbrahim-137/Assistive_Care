import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/models/paginated_response.dart';
import '../../data/models/analytics_model.dart';
import '../../data/repositories/analytics_repository.dart';

part 'analytics_event.dart';
part 'analytics_state.dart';

class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  final AnalyticsRepository _repository;

  AnalyticsBloc({AnalyticsRepository? repository})
      : _repository = repository ?? AnalyticsRepositoryImpl(),
        super(const AnalyticsInitial()) {
    on<AnalyticsLoadData>(_onLoadData);
  }

  Future<void> _onLoadData(
    AnalyticsLoadData event,
    Emitter<AnalyticsState> emit,
  ) async {
    emit(const AnalyticsLoading());
    try {
      final result = await _repository.fetchAnalytics(
        range: DateRangeQuery(fromDate: event.fromDate, toDate: event.toDate),
      );
      final d = result.data;
      emit(AnalyticsLoaded(
        weeklySteps: d.weeklySteps,
        weeklySleep: d.weeklySleep,
        healthScore: d.healthScore,
        activityScore: d.activityScore,
        sleepScore: d.sleepScore,
        seizureCountToday: d.seizureCountToday,
        weeklyTriggers: d.weeklyTriggers,
        isOffline: result.isOffline,
        isStale: result.isStale,
        lastUpdated: result.lastUpdated,
      ));
    } catch (e) {
      emit(AnalyticsError('تعذر تحميل التحليلات: $e'));
    }
  }
}
