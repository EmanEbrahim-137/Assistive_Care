import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/models/paginated_response.dart';
import '../../data/models/report_models.dart';
import '../../data/repositories/reports_repository.dart';

export '../../data/models/report_models.dart';

part 'reports_event.dart';
part 'reports_state.dart';

typedef Report = ReportModel;

class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  final ReportsRepository _repository;

  ReportsBloc({ReportsRepository? repository})
      : _repository = repository ?? ReportsRepositoryImpl(),
        super(const ReportsInitial()) {
    on<ReportsLoadData>(_onLoadData);
    on<ReportsGenerateReport>(_onGenerateReport);
    on<ReportsExportFile>(_onExportFile);
  }

  Future<void> _onLoadData(
    ReportsLoadData event,
    Emitter<ReportsState> emit,
  ) async {
    emit(const ReportsLoading());
    try {
      final result = await _repository.fetchReports(
        query: DateRangeQuery(
          fromDate: event.fromDate,
          toDate: event.toDate,
          page: event.page,
          limit: event.limit,
        ),
      );
      emit(ReportsLoaded(
        reports: result.data.reports,
        seizureLogs: result.data.seizureLogs.items,
        page: result.data.seizureLogs.page,
        hasMoreLogs: result.data.seizureLogs.hasMore,
        isOffline: result.isOffline,
        isStale: result.isStale,
        lastUpdated: result.lastUpdated,
      ));
    } catch (e) {
      emit(ReportsError('تعذر تحميل التقارير: $e'));
    }
  }

  Future<void> _onGenerateReport(
    ReportsGenerateReport event,
    Emitter<ReportsState> emit,
  ) async {
    if (state is! ReportsLoaded) return;
    final currentState = state as ReportsLoaded;
    emit(const ReportsGenerating());
    final newReport = await _repository.generateReport(
      title: event.title,
      type: event.type,
      fromDate: event.fromDate,
      toDate: event.toDate,
    );
    emit(currentState.copyWith(
      reports: [newReport, ...currentState.reports],
    ));
  }

  Future<void> _onExportFile(
    ReportsExportFile event,
    Emitter<ReportsState> emit,
  ) async {
    if (state is! ReportsLoaded) return;
    final currentState = state as ReportsLoaded;
    final fileName = await _repository.exportReportFile(
      format: event.format,
      fromDate: event.fromDate,
      toDate: event.toDate,
    );
    emit(currentState.copyWith(lastExportedFile: fileName));
  }
}
