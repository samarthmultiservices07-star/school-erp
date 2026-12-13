import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/features/auth/data/auth_repository.dart';
import 'package:school_erp/features/auth/domain/auth_session.dart';
import 'package:school_erp/features/auth/domain/user.dart';
import 'package:school_erp/features/auth/presentation/session_gate.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Auth notifier. Route changes come from [sessionGate], not from this state.
class AuthNotifier extends AsyncNotifier<User?> {
  @override
  Future<User?> build() async {
    final repo = ref.read(authRepositoryProvider);
    final session = await repo.currentSession();
    sessionGate.apply(session);
    return session?.user;
  }

  Future<String?> signup({
    required String fullName,
    required String phone,
    required String password,
  }) async {
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.signup(
      fullName: fullName,
      phone: phone,
      password: password,
    );
    return _finish(result);
  }

  Future<String?> login(String phone, String password) async {
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.login(phone, password);
    return _finish(result);
  }

  Future<String?> setPin(String pin) async {
    final userId = state.value?.id ?? sessionGate.userId;
    if (userId == null) return 'Sign in again to set a PIN.';
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.setPin(userId: userId, pin: pin);
    return _finish(result);
  }

  Future<String?> completeOnboarding({
    required String schoolName,
    required String schoolType,
    String? board,
    String? address,
    required String yearName,
  }) async {
    final userId = state.value?.id ?? sessionGate.userId;
    if (userId == null) return 'Sign in again to finish setup.';
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.completeOnboarding(
      userId: userId,
      schoolName: schoolName,
      schoolType: schoolType,
      board: board,
      address: address,
      phone: sessionGate.phone,
      yearName: yearName,
    );
    return _finish(result);
  }

  Future<void> logout() async {
    final repo = ref.read(authRepositoryProvider);
    await repo.logout();
    sessionGate.apply(null);
    state = const AsyncValue.data(null);
  }

  String? _finish(Result<AuthSession, Failure> result) {
    return result.when(
      ok: (session) {
        sessionGate.apply(session);
        state = AsyncValue.data(session.user);
        return null;
      },
      err: (failure) {
        state = AsyncValue.data(state.value);
        return authFailureText(failure);
      },
    );
  }
}

final authNotifierProvider =
    AsyncNotifierProvider<AuthNotifier, User?>(AuthNotifier.new);

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return AuthRepositoryImpl(db);
});

final currentUserProvider = Provider<User?>((ref) {
  final state = ref.watch(authNotifierProvider);
  return state.value;
});

final isLoggingInProvider = Provider<bool>((ref) {
  final state = ref.watch(authNotifierProvider);
  return state.isLoading;
});
