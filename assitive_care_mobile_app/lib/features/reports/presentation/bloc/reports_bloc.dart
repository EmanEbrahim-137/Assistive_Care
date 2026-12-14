import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'reports_event.dart';
part 'reports_state.dart';

class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  ReportsBloc() : super(ReportsInitial()) {
    on<ReportsLoadData>(_onLoadData);
    on<ReportsGenerateReport>(_onGenerateReport);
  }

  Future<void> _onLoadData(
    ReportsLoadData event,
    Emitter<ReportsState> emit,
  ) async {
    emit(ReportsLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(ReportsLoaded(
      reports: [
        Report(
          id: '1',
          title: 'تقرير الصحة الشهري',
          date: DateTime.now().subtract(const Duration(days: 7)),
          type: 'health',
        ),
        Report(
          id: '2',
          title: 'تقرير النشاط الأسبوعي',
          date: DateTime.now().subtract(const Duration(days: 3)),
          type: 'activity',
        ),
        Report(
          id: '3',
          title: 'تقرير الأدوية',
          date: DateTime.now().subtract(const Duration(days: 1)),
          type: 'medication',
        ),
      ],
    ));
  }

  Future<void> _onGenerateReport(
    ReportsGenerateReport event,
    Emitter<ReportsState> emit,
  ) async {
    if (state is ReportsLoaded) {
      emit(ReportsGenerating());
      await Future.delayed(const Duration(seconds: 1));
      final currentState = state as ReportsLoaded;
      final newReport = Report(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title,
        date: DateTime.now(),
        type: event.type,
      );
      emit(currentState.copyWith(
        reports: [newReport, ...currentState.reports],
      ));
    }
  }
}

class Report {
  final String id;
  final String title;
  final DateTime date;
  final String type;

  Report({
    required this.id,
    required this.title,
    required this.date,
    required this.type,
  });
}
