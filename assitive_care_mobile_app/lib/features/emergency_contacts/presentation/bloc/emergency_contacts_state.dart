import 'package:equatable/equatable.dart';

import '../../data/emergency_contact.dart';

abstract class EmergencyContactsState extends Equatable {
  const EmergencyContactsState();

  @override
  List<Object?> get props => [];
}

class EmergencyContactsInitial extends EmergencyContactsState {
  const EmergencyContactsInitial();
}

class EmergencyContactsLoading extends EmergencyContactsState {
  const EmergencyContactsLoading();
}

class EmergencyContactsLoaded extends EmergencyContactsState {
  final List<EmergencyContact> contacts;

  const EmergencyContactsLoaded({required this.contacts});

  @override
  List<Object?> get props => [contacts];
}

class EmergencyContactsError extends EmergencyContactsState {
  final String message;

  const EmergencyContactsError(this.message);

  @override
  List<Object?> get props => [message];
}
