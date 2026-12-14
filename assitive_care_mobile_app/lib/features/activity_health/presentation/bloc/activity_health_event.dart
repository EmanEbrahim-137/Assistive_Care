part of 'activity_health_bloc.dart';

abstract class ActivityHealthEvent extends Equatable {
  const ActivityHealthEvent();

  @override
  List<Object?> get props => [];
}

class ActivityHealthLoadData extends ActivityHealthEvent {
  const ActivityHealthLoadData();
}
