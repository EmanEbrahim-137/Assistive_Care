/// بترجّع نتيجة إنشاء الحساب.
/// دلوقتي بترد محلياً، ولما الباك اند يجهز بنغيّر جوّاها بس.
class SignupService {
  Future<void> signup({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));

    if (name.trim().isEmpty) {
      throw Exception('من فضلك اكتب الاسم');
    }
    if (email.trim().isEmpty || !email.contains('@')) {
      throw Exception('الإيميل مش صحيح');
    }
    if (password.length < 6) {
      throw Exception('كلمة المرور لازم ٦ حروف على الأقل');
    }
    if (password != confirmPassword) {
      throw Exception('كلمتين المرور مش زي بعض');
    }

    // TODO: لما الباك اند يجهز، هنا النداء الحقيقي لإنشاء الحساب
  }
}
