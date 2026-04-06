import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'storage_provider.dart';

class AuthState {
  final bool isLoading;
  final String? error;

  AuthState({this.isLoading = false, this.error});
}

class AuthNotifier extends StateNotifier<AuthState> {
  final Ref ref;

  AuthNotifier(this.ref) : super(AuthState());

  Future<bool> login(String email, String password) async {
    state = AuthState(isLoading: true);

    await Future.delayed(const Duration(seconds: 1));

    if (email == "test@test.com" && password == "123456") {
      final storage = ref.read(storageProvider);
      await storage.setLoggedIn(true);

      state = AuthState();
      return true;
    } else {
      state = AuthState(error: "Invalid credentials");
      return false;
    }
  }

  Future<void> signup(String email) async {
    state = AuthState(isLoading: true);
    await Future.delayed(const Duration(seconds: 1));
    state = AuthState();
  }
}

final authProvider =
StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref);
});
