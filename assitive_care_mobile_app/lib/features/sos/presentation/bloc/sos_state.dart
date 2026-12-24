import 'package:assitive_care_mobile_app/features/emergency_contacts/data/emergency_contact.dart';
import 'package:equatable/equatable.dart';


abstract class SosState extends Equatable {
  const SosState();

  @override
  List<Object?> get props => [];
}

class SosInitial extends SosState {
  const SosInitial();
}

class SosCountingDown extends SosState {
  final int secondsLeft;
  final List<EmergencyContact> contacts;

  const SosCountingDown({
    required this.secondsLeft,
    required this.contacts,
  });

  @override
  List<Object?> get props => [secondsLeft, contacts];
}

class SosSending extends SosState {
  const SosSending();
}

class SosSent extends SosState {
  const SosSent();
}

class SosCancelled extends SosState {
  const SosCancelled();
}
