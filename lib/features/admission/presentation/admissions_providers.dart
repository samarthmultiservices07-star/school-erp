import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/admission/data/admissions_repository.dart';
import 'package:school_erp/features/admission/domain/admission.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final admissionsRepositoryProvider = Provider<AdmissionsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return AdmissionsRepositoryImpl(db);
});

/// Notifier for the admissions list screen.
class AdmissionsNotifier extends StateNotifier<AsyncValue<List<Admission>>> {
  AdmissionsNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final AdmissionsRepository _repo;
  int _institutionId = 0;

  Future<void> load({
    int institutionId = 0,
    String? status,
    String? query,
  }) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listAdmissions(
      institutionId: institutionId,
      status: status,
      query: query,
    );
    state = result.when(
      ok: (admissions) => AsyncValue.data(admissions),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final admissionsNotifierProvider =
    StateNotifierProvider.family<
      AdmissionsNotifier,
      AsyncValue<List<Admission>>,
      int
    >(
  (ref, institutionId) => AdmissionsNotifier(
    ref.read(admissionsRepositoryProvider),
  )..load(institutionId: institutionId),
);
