import 'library_book.dart';

/// بترجّع كتب المكتبة.
/// دلوقتي بترد ببيانات محلية، ولما الباك اند يجهز بنغيّر جوّاها بس.
class LibraryService {
  static const List<LibraryBook> _books = [
    LibraryBook(
      id: '1',
      title: 'دليل الأهل لاضطراب طيف التوحد',
      author: 'د. سارة العتيبي',
      category: 'دليل الأهل',
      pages: 148,
      level: 'مبتدئ',
      saved: true,
    ),
    LibraryBook(
      id: '2',
      title: 'فهم اضطراب طيف التوحد',
      author: 'د. خالد العتيبي',
      category: 'دليل الأهل',
      pages: 210,
      level: 'متوسط',
    ),
    LibraryBook(
      id: '3',
      title: 'التكامل الحسي في البيت',
      author: 'أ. منى حسن',
      category: 'التكامل الحسي',
      pages: 96,
      level: 'مبتدئ',
    ),
    LibraryBook(
      id: '4',
      title: 'أنشطة حسية للأطفال',
      author: 'أ. منى حسن',
      category: 'التكامل الحسي',
      pages: 132,
      level: 'مبتدئ',
    ),
    LibraryBook(
      id: '5',
      title: 'التواصل بالصور والكروت',
      author: 'أ. هدى سالم',
      category: 'التواصل',
      pages: 88,
      level: 'مبتدئ',
    ),
    LibraryBook(
      id: '6',
      title: 'تعديل السلوك الإيجابي',
      author: 'د. أحمد فؤاد',
      category: 'تعديل السلوك',
      pages: 176,
      level: 'متوسط',
    ),
    LibraryBook(
      id: '7',
      title: 'نوم هادئ للأطفال',
      author: 'د. ليلى مراد',
      category: 'الصحة',
      pages: 74,
      level: 'مبتدئ',
    ),
    LibraryBook(
      id: '8',
      title: 'التغذية والحساسية الغذائية',
      author: 'د. نهى كمال',
      category: 'الصحة',
      pages: 120,
      level: 'متوسط',
    ),
    LibraryBook(
      id: '9',
      title: 'التعليم الشامل في المدرسة',
      author: 'أ. ريم خليل',
      category: 'التعليم',
      pages: 164,
      level: 'متقدم',
      saved: true,
    ),
  ];

  Future<List<LibraryBook>> getBooks() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_books);
  }
}
