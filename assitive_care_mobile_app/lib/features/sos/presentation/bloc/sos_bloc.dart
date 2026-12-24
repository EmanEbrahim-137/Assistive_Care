import 'dart:async';

import 'package:assitive_care_mobile_app/features/emergency_contacts/data/emergecy_contacts_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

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

  static const String alertMessage =
      'نداء استغاثة! محتاج مساعدة عاجلة. '
      'الموقع: مدرسة الرواد الابتدائية، شارع التحرير، الدقي.';

  final EmergencyContactsService _contactsService = EmergencyContactsService();
  Timer? _timer;
  List<EmergencyContact> _contacts = const [];

  Future<void> _onStarted(
    SosCountdownStarted event,
    Emitter<SosState> emit,
  ) async {
    try {
      _contacts = await _contactsService.getContacts();
    } catch (_) {
      _contacts = const [];
    }

    emit(SosCountingDown(secondsLeft: countdownFrom, contacts: _contacts));

    _timer?.cancel();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => add(const SosTick()),
    );
  }

  Future<void> _onTick(SosTick event, Emitter<SosState> emit) async {
    final current = state;
    if (current is! SosCountingDown) return;

    if (current.secondsLeft <= 1) {
      _timer?.cancel();
      emit(const SosSending());
      await _openSmsApp();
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

  Future<void> _onSendNow(SosSendNow event, Emitter<SosState> emit) async {
    _timer?.cancel();
    emit(const SosSending());
    await _openSmsApp();
    emit(const SosSent());
  }

  void _onCancelled(SosCancelPressed event, Emitter<SosState> emit) {
    _timer?.cancel();
    emit(const SosCancelled());
  }

  /// بيفتح واتساب على أول جهة اتصال مسجلة.
  Future<void> sendWhatsAppNow() async {
    if (_contacts.isEmpty) return;

    final number = _whatsAppNumber(_contacts.first.phone);
    if (number.isEmpty) return;

    final uri = Uri.parse(
      'https://wa.me/$number?text=${Uri.encodeComponent(alertMessage)}',
    );

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // لو واتساب مش متسطب، مفيش حاجة تحصل.
    }
  }

  Future<void> _openSmsApp() async {
    final numbers = _contacts
        .map((c) => c.phone.trim())
        .where((p) => p.isNotEmpty)
        .join(',');

    if (numbers.isEmpty) return;

    final uri = Uri.parse(
      'sms:$numbers?body=${Uri.encodeComponent(alertMessage)}',
    );

    try {
      await launchUrl(uri);
    } catch (_) {
      // لو التليفون مش عنده تطبيق رسائل، بنسيب الحالة تكمل عادي.
    }
  }

  /// بيحوّل الرقم للصيغة اللي واتساب بيقبلها: كود الدولة بدون + وبدون 0.
  String _whatsAppNumber(String raw) {
    var digits = raw.replaceAll(RegExp(r'[^0-9+]'), '');
    if (digits.startsWith('+')) return digits.substring(1);
    if (digits.startsWith('00')) return digits.substring(2);
    if (digits.startsWith('0')) return '20${digits.substring(1)}';
    return digits;
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
