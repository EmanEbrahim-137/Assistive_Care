import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/emergecy_contacts_service.dart';
import 'emergency_contacts_event.dart';
import 'emergency_contacts_state.dart';

class EmergencyContactsBloc
    extends Bloc<EmergencyContactsEvent, EmergencyContactsState> {
  EmergencyContactsBloc() : super(const EmergencyContactsInitial()) {
    on<EmergencyContactsLoadData>(_onLoadData);
    on<EmergencyContactsAdded>(_onAdded);
    on<EmergencyContactsDeleted>(_onDeleted);
  }

  final EmergencyContactsService _service = EmergencyContactsService();

  Future<void> _onLoadData(
    EmergencyContactsLoadData event,
    Emitter<EmergencyContactsState> emit,
  ) async {
    emit(const EmergencyContactsLoading());
    await _load(emit);
  }

  Future<void> _onAdded(
    EmergencyContactsAdded event,
    Emitter<EmergencyContactsState> emit,
  ) async {
    try {
      await _service.addContact(event.contact);
      await _load(emit);
    } catch (e) {
      emit(EmergencyContactsError(_clean(e)));
    }
  }

  Future<void> _onDeleted(
    EmergencyContactsDeleted event,
    Emitter<EmergencyContactsState> emit,
  ) async {
    try {
      await _service.deleteContact(event.id);
      await _load(emit);
    } catch (e) {
      emit(EmergencyContactsError(_clean(e)));
    }
  }

  Future<void> _load(Emitter<EmergencyContactsState> emit) async {
    try {
      final contacts = await _service.getContacts();
      emit(EmergencyContactsLoaded(contacts: contacts));
    } catch (e) {
      emit(EmergencyContactsError(_clean(e)));
    }
  }

  String _clean(Object e) => e.toString().replaceFirst('Exception: ', '');
}
