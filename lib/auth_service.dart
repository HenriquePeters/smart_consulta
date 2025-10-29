import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  static final supabase = Supabase.instance.client;

  // Login
  static Future<Session?> signIn({
    required String email,
    required String password,
  }) async {
    final AuthResponse res = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
    return res.session;
  }

  // Cadastro
  static Future<User?> signUp({
    required String email,
    required String password,
  }) async {
    final AuthResponse res = await supabase.auth.signUp(
      email: email,
      password: password,
    );
    return res.user;
  }

  // Logout
  static Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  // Escuta mudanças de autenticação
  static Stream<AuthState> listenAuthChanges() {
    return supabase.auth.onAuthStateChange;
  }
}
