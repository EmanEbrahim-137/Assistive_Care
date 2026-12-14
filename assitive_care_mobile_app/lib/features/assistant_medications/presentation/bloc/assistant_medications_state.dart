part of 'assistant_medications_bloc.dart';

abstract class AssistantMedicationsState extends Equatable {
  const AssistantMedicationsState();

  @override
  List<Object?> get props => [];
}

class AssistantMedicationsInitial extends AssistantMedicationsState {
  const AssistantMedicationsInitial();
}

class AssistantMedicationsLoading extends AssistantMedicationsState {
  const AssistantMedicationsLoading();
}

class AssistantMedicationsLoaded extends AssistantMedicationsState {
  final List<Medication> medications;

  const AssistantMedicationsLoaded({required this.medications});

  AssistantMedicationsLoaded copyWith({List<Medication>? medications}) {
    return AssistantMedicationsLoaded(medications: medications ?? this.medications);
  }

  @override
  List<Object?> get props => [medications];
}

class AssistantMedicationsError extends AssistantMedicationsState {
  final String message;

  const AssistantMedicationsError(this.message);

  @override
  List<Object?> get props => [message];
}
