import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/students/data/students_repository.dart';
import 'package:school_erp/features/students/domain/student.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final studentsRepositoryProvider = Provider<StudentsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return StudentsRepositoryImpl(db);
});

/// Notifier for the students list screen. Holds [StudentsState].
class StudentsNotifier extends StateNotifier<AsyncValue<List<Student>>> {
  StudentsNotifier(this._repo)
      : super(const AsyncValue.loading()) {
    load();
  }

  final StudentsRepository _repo;
  int _institutionId = 0;

  Future<void> load({int institutionId = 0, String? query}) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listStudents(
      institutionId: institutionId,
      query: query,
    );
    state = result.when(
      ok: (students) => AsyncValue.data(students),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

/// Provider for the students notifier (autoDispose: disposed when route exits).
final studentsNotifierProvider =
    StateNotifierProvider.family<StudentsNotifier, AsyncValue<List<Student>>, int>(
  (ref, institutionId) => StudentsNotifier(
    ref.read(studentsRepositoryProvider),
  )..load(institutionId: institutionId),
);
