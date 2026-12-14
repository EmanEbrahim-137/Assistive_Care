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
  final List<Report> reports;

  const ReportsLoaded({required this.reports});

  ReportsLoaded copyWith({List<Report>? reports}) {
    return ReportsLoaded(reports: reports ?? this.reports);
  }

  @override
  List<Object?> get props => [reports];
}

class ReportsError extends ReportsState {
  final String message;

  const ReportsError(this.message);

  @override
  List<Object?> get props => [message];
}
