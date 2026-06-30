import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/auth_service.dart';

class LoginViewModel extends StateNotifier<AsyncValue<void>> {
  final AuthService _authService;

  LoginViewModel(this._authService) : super(const AsyncData<void>(null));

  Future<bool> signInWithGoogle() async {
    state = const AsyncLoading<void>();
    try {
      final credential = await _authService.signInWithGoogle();
      if (credential != null) {
        state = const AsyncData<void>(null);
        return true;
      } else {
        state = const AsyncData<void>(null);
        return false;
      }
    } catch (e, stackTrace) {
      state = AsyncError<void>(e, stackTrace);
      return false;
    }
  }

  void signInWithMockUser() {
    state = const AsyncData<void>(null);
  }
}
