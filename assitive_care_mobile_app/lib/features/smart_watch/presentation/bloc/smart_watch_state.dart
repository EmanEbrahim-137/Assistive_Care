import 'package:equatable/equatable.dart';

abstract class WatchState extends Equatable {
  const WatchState();

  @override
  List<Object?> get props => [];
}

class WatchInitial extends WatchState {
  const WatchInitial();
}

class WatchLoading extends WatchState {
  const WatchLoading();
}

class WatchLoaded extends WatchState {
  final Map<String, bool> settings;
  final bool syncing;

  const WatchLoaded({required this.settings, this.syncing = false});

  WatchLoaded copyWith({Map<String, bool>? settings, bool? syncing}) {
    return WatchLoaded(
      settings: settings ?? this.settings,
      syncing: syncing ?? this.syncing,
    );
  }

  @override
  List<Object?> get props => [settings, syncing];
}

class WatchError extends WatchState {
  final String message;

  const WatchError(this.message);

  @override
  List<Object?> get props => [message];
}
