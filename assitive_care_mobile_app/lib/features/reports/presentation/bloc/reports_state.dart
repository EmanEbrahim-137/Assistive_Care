part of 'reports_bloc.dart';

abstract class ReportsState extends Equatable {
  const ReportsState();

  @override
  List<Object?> get props => [];
}

class ReportsInitial extends ReportsState {
  const ReportsInitial();
}

class ReportsLoading extends ReportsState {
  const ReportsLoading();
}

class ReportsGenerating extends ReportsState {
  const ReportsGenerating();
}

class ReportsLoaded extends ReportsState {
  final List<ReportModel> reports;
  final List<SeizureLogModel> seizureLogs;
  final int page;
  final bool hasMoreLogs;
  final String? lastExportedFile;
  final bool isOffline;
  final bool isStale;
  final DateTime? lastUpdated;

  const ReportsLoaded({
    required this.reports,
    this.seizureLogs = const [],
    this.page = 1,
    this.hasMoreLogs = false,
    this.lastExportedFile,
    this.isOffline = false,
    this.isStale = false,
    this.lastUpdated,
  });

  ReportsLoaded copyWith({
    List<ReportModel>? reports,
    List<SeizureLogModel>? seizureLogs,
    int? page,
    bool? hasMoreLogs,
    String? lastExportedFile,
    bool? isOffline,
    bool? isStale,
    DateTime? lastUpdated,
  }) {
    return ReportsLoaded(
      reports: reports ?? this.reports,
      seizureLogs: seizureLogs ?? this.seizureLogs,
      page: page ?? this.page,
      hasMoreLogs: hasMoreLogs ?? this.hasMoreLogs,
      lastExportedFile: lastExportedFile ?? this.lastExportedFile,
      isOffline: isOffline ?? this.isOffline,
      isStale: isStale ?? this.isStale,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  List<Object?> get props => [
        reports,
        seizureLogs,
        page,
        hasMoreLogs,
        lastExportedFile,
        isOffline,
        isStale,
        lastUpdated,
      ];
}

class ReportsError extends ReportsState {
  final String message;

  const ReportsError(this.message);

  @override
  List<Object?> get props => [message];
}
