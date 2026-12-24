import 'package:equatable/equatable.dart';

abstract class SosEvent extends Equatable {
  const SosEvent();

  @override
  List<Object?> get props => [];
}

class SosCountdownStarted extends SosEvent {
  const SosCountdownStarted();
}

class SosTick extends SosEvent {
  const SosTick();
}

class SosSendNow extends SosEvent {
  const SosSendNow();
}

class SosCancelPressed extends SosEvent {
  const SosCancelPressed();
}
