import 'package:equatable/equatable.dart';

import '../../data/emergency_contact.dart';

abstract class EmergencyContactsEvent extends Equatable {
  const EmergencyContactsEvent();

  @override
  List<Object?> get props => [];
}

class EmergencyContactsLoadData extends EmergencyContactsEvent {
  const EmergencyContactsLoadData();
}

class EmergencyContactsAdded extends EmergencyContactsEvent {
  final EmergencyContact contact;

  const EmergencyContactsAdded(this.contact);

  @override
  List<Object?> get props => [contact];
}

class EmergencyContactsDeleted extends EmergencyContactsEvent {
  final String id;

  const EmergencyContactsDeleted(this.id);

  @override
  List<Object?> get props => [id];
}
