import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/institution_setup/data/institutions_repository.dart';
import 'package:school_erp/features/institution_setup/domain/institution.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final institutionsRepositoryProvider = Provider<InstitutionsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return InstitutionsRepositoryImpl(db);
});

/// Notifier for the institutions list screen.
class InstitutionsNotifier extends StateNotifier<AsyncValue<List<Institution>>> {
  InstitutionsNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final InstitutionsRepository _repo;
  int _institutionId = 0;

  Future<void> load({int institutionId = 0, String? query}) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listInstitutions(
      institutionId: institutionId,
      query: query,
    );
    state = result.when(
      ok: (institutions) => AsyncValue.data(institutions),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final institutionsNotifierProvider =
    StateNotifierProvider.family<
      InstitutionsNotifier,
      AsyncValue<List<Institution>>,
      int
    >(
  (ref, institutionId) => InstitutionsNotifier(
    ref.read(institutionsRepositoryProvider),
  )..load(institutionId: institutionId),
);
