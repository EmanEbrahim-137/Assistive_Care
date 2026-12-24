

class LoginService {
  Future<void>login({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (email.trim().isEmpty || password.trim().isEmpty) {
      throw Exception('من فضلك اكتب الإيميل وكلمة المرور');
    }
    if (!email.contains('@')) {
      throw Exception('الإيميل مش صحيح');
    }
  }
}