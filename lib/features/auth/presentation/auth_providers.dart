import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/auth/data/auth_repository.dart';
import 'package:school_erp/features/auth/domain/user.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Auth notifier: one AsyncNotifier ViewModel over immutable [AuthState].
class AuthNotifier extends AsyncNotifier<User?> {
  @override
  Future<User?> build() async {
    final repo = ref.read(authRepositoryProvider);
    return repo.currentUser;
  }

  Future<void> login(String phone, String password) async {
    state = const AsyncValue.loading();
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.login(phone, password);
    state = result.when(
      ok: (user) => AsyncValue.data(user),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    final repo = ref.read(authRepositoryProvider);
    await repo.logout();
    state = const AsyncValue.data(null);
  }
}

/// Repository provider — wired to real database via appDatabaseProvider.
final authNotifierProvider =
    AsyncNotifierProvider<AuthNotifier, User?>(AuthNotifier.new);

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return AuthRepositoryStub(db);
});

/// Convenience: current authenticated user.
final currentUserProvider = Provider<User?>((ref) {
  final state = ref.watch(authNotifierProvider);
  return state.value;
});

/// Convenience: whether a login is in flight.
final isLoggingInProvider = Provider<bool>((ref) {
  final state = ref.watch(authNotifierProvider);
  return state.isLoading;
});
