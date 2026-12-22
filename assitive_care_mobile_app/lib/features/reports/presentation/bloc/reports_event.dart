part of 'reports_bloc.dart';

abstract class ReportsEvent extends Equatable {
  const ReportsEvent();

  @override
  List<Object?> get props => [];
}

class ReportsLoadData extends ReportsEvent {
  final DateTime? fromDate;
  final DateTime? toDate;
  final int page;
  final int limit;

  const ReportsLoadData({
    this.fromDate,
    this.toDate,
    this.page = 1,
    this.limit = 20,
  });

  @override
  List<Object?> get props => [fromDate, toDate, page, limit];
}

class ReportsGenerateReport extends ReportsEvent {
  final String title;
  final String type;
  final DateTime? fromDate;
  final DateTime? toDate;

  const ReportsGenerateReport({
    required this.title,
    required this.type,
    this.fromDate,
    this.toDate,
  });

  @override
  List<Object?> get props => [title, type, fromDate, toDate];
}

class ReportsExportFile extends ReportsEvent {
  final String format; // 'pdf' | 'csv'
  final DateTime? fromDate;
  final DateTime? toDate;

  const ReportsExportFile({
    required this.format,
    this.fromDate,
    this.toDate,
  });

  @override
  List<Object?> get props => [format, fromDate, toDate];
}
