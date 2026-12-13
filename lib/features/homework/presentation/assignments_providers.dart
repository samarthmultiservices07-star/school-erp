import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/homework/data/assignments_repository.dart';
import 'package:school_erp/features/homework/domain/assignment.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final assignmentsRepositoryProvider = Provider<AssignmentsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return AssignmentsRepositoryImpl(db);
});

/// Notifier for the assignments list screen.
class AssignmentsNotifier extends StateNotifier<AsyncValue<List<Assignment>>> {
  AssignmentsNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final AssignmentsRepository _repo;
  int _institutionId = 0;

  Future<void> load({int institutionId = 0, String? query}) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listAssignments(
      institutionId: institutionId,
      query: query,
    );
    state = result.when(
      ok: (assignments) => AsyncValue.data(assignments),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final assignmentsNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      AssignmentsNotifier,
      AsyncValue<List<Assignment>>,
      int
    >(
  (ref, institutionId) => AssignmentsNotifier(
    ref.read(assignmentsRepositoryProvider),
  )..load(institutionId: institutionId),
);
