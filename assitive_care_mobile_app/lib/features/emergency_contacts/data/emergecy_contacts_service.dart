import 'emergency_contact.dart';

/// بترجّع جهات اتصال الطوارئ.
/// دلوقتي بترد ببيانات محلية، ولما الباك اند يجهز بنغيّر جوّاها بس.
class EmergencyContactsService {
  final List<EmergencyContact> _contacts = [
    const EmergencyContact(
      id: '1',
      name: 'سارة محمد',
      relation: 'الأم',
      phone: '0100 000 1111',
    ),
    const EmergencyContact(
      id: '2',
      name: 'محمد عبدالله',
      relation: 'الأب',
      phone: '0100 000 2222',
    ),
    const EmergencyContact(
      id: '3',
      name: 'د. خالد العتيبي',
      relation: 'طبيب الأطفال',
      phone: '0100 000 3333',
    ),
  ];

  Future<List<EmergencyContact>> getContacts() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_contacts);
  }

  Future<void> addContact(EmergencyContact contact) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _contacts.add(contact);
  }

  Future<void> deleteContact(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _contacts.removeWhere((c) => c.id == id);
  }
}
