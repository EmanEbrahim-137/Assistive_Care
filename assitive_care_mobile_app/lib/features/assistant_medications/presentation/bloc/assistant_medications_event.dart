part of 'assistant_medications_bloc.dart';

abstract class AssistantMedicationsEvent extends Equatable {
  const AssistantMedicationsEvent();

  @override
  List<Object?> get props => [];
}

class AssistantMedicationsLoadData extends AssistantMedicationsEvent {
  const AssistantMedicationsLoadData();
}

class AssistantMedicationsMarkTaken extends AssistantMedicationsEvent {
  final String medicationId;

  const AssistantMedicationsMarkTaken(this.medicationId);

  @override
  List<Object?> get props => [medicationId];
}
