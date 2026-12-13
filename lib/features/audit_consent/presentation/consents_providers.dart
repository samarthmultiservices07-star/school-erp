import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/audit_consent/data/consent_repository.dart';
import 'package:school_erp/features/audit_consent/domain/consent.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final consentRepositoryProvider = Provider<ConsentRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ConsentRepositoryImpl(db);
});

/// Notifier for the consents list screen.
class ConsentsNotifier extends StateNotifier<AsyncValue<List<Consent>>> {
  ConsentsNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final ConsentRepository _repo;
  int _institutionId = 0;

  Future<void> load({int institutionId = 0, int? studentId, String? status}) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listConsents(
      institutionId: institutionId,
      studentId: studentId,
      status: status,
    );
    state = result.when(
      ok: (consents) => AsyncValue.data(consents),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final consentsNotifierProvider =
    StateNotifierProvider.family<
      ConsentsNotifier,
      AsyncValue<List<Consent>>,
      int
    >(
  (ref, institutionId) => ConsentsNotifier(
    ref.read(consentRepositoryProvider),
  )..load(institutionId: institutionId),
);
