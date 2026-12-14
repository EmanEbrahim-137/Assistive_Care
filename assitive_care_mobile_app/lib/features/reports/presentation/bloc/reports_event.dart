part of 'reports_bloc.dart';

abstract class ReportsEvent extends Equatable {
  const ReportsEvent();

  @override
  List<Object?> get props => [];
}

class ReportsLoadData extends ReportsEvent {
  const ReportsLoadData();
}

class ReportsGenerateReport extends ReportsEvent {
  final String title;
  final String type;

  const ReportsGenerateReport({
    required this.title,
    required this.type,
  });

  @override
  List<Object?> get props => [title, type];
}
