import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'emergency_contact.dart';

/// بترجّع جهات اتصال الطوارئ.
/// بتبدأ فاضية، واللي المستخدم بيضيفه هو اللي بيتحفظ على التليفون،
/// فبيفضل موجود بعد ما التطبيق يتقفل.
/// لما الباك اند يجهز بنغيّر جوّاها بس.
class EmergencyContactsService {
  static const String _storageKey = 'emergency_contacts_v2';

  Future<List<EmergencyContact>> getContacts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);

    if (raw == null) return const [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      final contacts = decoded
          .map((item) => EmergencyContact.fromJson(item as Map<String, dynamic>))
          .toList();
      return List.unmodifiable(contacts);
    } catch (_) {
      return const [];
    }
  }

  Future<void> addContact(EmergencyContact contact) async {
    final prefs = await SharedPreferences.getInstance();
    final contacts = await getContacts();
    await _save(prefs, [...contacts, contact]);
  }

  Future<void> deleteContact(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final contacts = await getContacts();
    await _save(
      prefs,
      contacts.where((contact) => contact.id != id).toList(),
    );
  }

  Future<void> _save(
    SharedPreferences prefs,
    List<EmergencyContact> contacts,
  ) async {
    final raw = jsonEncode(
      contacts.map((contact) => contact.toJson()).toList(),
    );
    await prefs.setString(_storageKey, raw);
  }
}
