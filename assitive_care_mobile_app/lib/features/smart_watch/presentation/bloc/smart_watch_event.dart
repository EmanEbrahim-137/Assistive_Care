import 'package:equatable/equatable.dart';

abstract class WatchEvent extends Equatable {
  const WatchEvent();

  @override
  List<Object?> get props => [];
}

class WatchLoadData extends WatchEvent {
  const WatchLoadData();
}

class WatchToggleChanged extends WatchEvent {
  final String key;
  final bool value;

  const WatchToggleChanged({required this.key, required this.value});

  @override
  List<Object?> get props => [key, value];
}

class WatchSyncPressed extends WatchEvent {
  const WatchSyncPressed();
}
