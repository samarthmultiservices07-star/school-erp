import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/scholarship/data/scholarships_repository.dart';
import 'package:school_erp/features/scholarship/domain/scholarship.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final scholarshipsRepositoryProvider = Provider<ScholarshipsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ScholarshipsRepositoryImpl(db);
});

/// Notifier for the schemes list screen.
class SchemesNotifier extends StateNotifier<AsyncValue<List<Scholarship>>> {
  SchemesNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final ScholarshipsRepository _repo;
  int _institutionId = 0;

  Future<void> load({int institutionId = 0, String? query}) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listSchemes(
      institutionId: institutionId,
      query: query,
    );
    state = result.when(
      ok: (schemes) => AsyncValue.data(schemes),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final schemesNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      SchemesNotifier,
      AsyncValue<List<Scholarship>>,
      int
    >(
  (ref, institutionId) => SchemesNotifier(
    ref.read(scholarshipsRepositoryProvider),
  )..load(institutionId: institutionId),
);

/// Notifier for the applications list screen.
class ScholarshipApplicationsNotifier
    extends StateNotifier<AsyncValue<List<ScholarshipApplication>>> {
  ScholarshipApplicationsNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final ScholarshipsRepository _repo;
  int _institutionId = 0;

  Future<void> load({
    int institutionId = 0,
    int? studentId,
    String? status,
  }) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listApplications(
      institutionId: institutionId,
      studentId: studentId,
      status: status,
    );
    state = result.when(
      ok: (apps) => AsyncValue.data(apps),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final scholarshipApplicationsNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      ScholarshipApplicationsNotifier,
      AsyncValue<List<ScholarshipApplication>>,
      int
    >(
  (ref, institutionId) => ScholarshipApplicationsNotifier(
    ref.read(scholarshipsRepositoryProvider),
  )..load(institutionId: institutionId),
);
