import 'dart:async';

import 'package:assitive_care_mobile_app/features/emergency_contacts/data/emergecy_contacts_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../emergency_contacts/data/emergency_contact.dart';
import 'sos_event.dart';
import 'sos_state.dart';

class SosBloc extends Bloc<SosEvent, SosState> {
  SosBloc() : super(const SosInitial()) {
    on<SosCountdownStarted>(_onStarted);
    on<SosTick>(_onTick);
    on<SosSendNow>(_onSendNow);
    on<SosCancelPressed>(_onCancelled);
  }

  static const int countdownFrom = 10;

  final EmergencyContactsService _contactsService = EmergencyContactsService();
  Timer? _timer;

  Future<void> _onStarted(
    SosCountdownStarted event,
    Emitter<SosState> emit,
  ) async {
    List<EmergencyContact> contacts = const [];
    try {
      contacts = await _contactsService.getContacts();
    } catch (_) {
      contacts = const [];
    }

    emit(SosCountingDown(secondsLeft: countdownFrom, contacts: contacts));

    _timer?.cancel();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => add(const SosTick()),
    );
  }

  void _onTick(SosTick event, Emitter<SosState> emit) {
    final current = state;
    if (current is! SosCountingDown) return;

    if (current.secondsLeft <= 1) {
      _timer?.cancel();
      emit(const SosSending());
      emit(const SosSent());
      return;
    }

    emit(
      SosCountingDown(
        secondsLeft: current.secondsLeft - 1,
        contacts: current.contacts,
      ),
    );
  }

  void _onSendNow(SosSendNow event, Emitter<SosState> emit) {
    _timer?.cancel();
    emit(const SosSending());
    emit(const SosSent());
  }

  void _onCancelled(SosCancelPressed event, Emitter<SosState> emit) {
    _timer?.cancel();
    emit(const SosCancelled());
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
