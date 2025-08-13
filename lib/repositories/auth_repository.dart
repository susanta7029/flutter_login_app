class AuthRepository {
  Future<void> login({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final emailOk = RegExp(r'^[\w\.-]+@[\w\.-]+\.[A-Za-z]{2,}\$').hasMatch(email);
    final passOk = RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}\$').hasMatch(password);
    if (!(emailOk && passOk)) {
      throw Exception('Invalid credentials');
    }
  }
}
