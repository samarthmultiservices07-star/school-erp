import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/exams/data/exams_repository.dart';
import 'package:school_erp/features/exams/domain/exam.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final examsRepositoryProvider = Provider<ExamsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ExamsRepositoryImpl(db);
});

/// Notifier for the exams list screen.
class ExamsNotifier extends StateNotifier<AsyncValue<List<Exam>>> {
  ExamsNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final ExamsRepository _repo;
  int _institutionId = 0;

  Future<void> load({int institutionId = 0, int? classId}) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listExams(
      institutionId: institutionId,
      classId: classId,
    );
    state = result.when(
      ok: (exams) => AsyncValue.data(exams),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final examsNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      ExamsNotifier,
      AsyncValue<List<Exam>>,
      int
    >(
  (ref, institutionId) => ExamsNotifier(
    ref.read(examsRepositoryProvider),
  )..load(institutionId: institutionId),
);
