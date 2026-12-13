import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/subjects_syllabus/data/subjects_repository.dart';
import 'package:school_erp/features/subjects_syllabus/domain/subject.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final subjectsRepositoryProvider = Provider<SubjectsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return SubjectsRepositoryImpl(db);
});

/// Notifier for the subjects list screen.
class SubjectsNotifier extends StateNotifier<AsyncValue<List<Subject>>> {
  SubjectsNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final SubjectsRepository _repo;
  int _institutionId = 0;

  Future<void> load({int institutionId = 0, int? classId, String? query}) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listSubjects(
      institutionId: institutionId,
      classId: classId,
      query: query,
    );
    state = result.when(
      ok: (subjects) => AsyncValue.data(subjects),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final subjectsNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      SubjectsNotifier,
      AsyncValue<List<Subject>>,
      int
    >(
  (ref, institutionId) => SubjectsNotifier(
    ref.read(subjectsRepositoryProvider),
  )..load(institutionId: institutionId),
);

/// Notifier for syllabus units of a subject.
class SyllabusUnitsNotifier extends StateNotifier<AsyncValue<List<SyllabusUnit>>> {
  SyllabusUnitsNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final SubjectsRepository _repo;
  int _institutionId = 0;
  int? _subjectId;

  Future<void> load({int institutionId = 0, int? subjectId}) async {
    _institutionId = institutionId;
    _subjectId = subjectId;
    state = const AsyncValue.loading();
    final result = await _repo.listSyllabusUnits(
      institutionId: institutionId,
      subjectId: subjectId,
    );
    state = result.when(
      ok: (units) => AsyncValue.data(units),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(
        institutionId: _institutionId,
        subjectId: _subjectId,
      );
}

final syllabusUnitsNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      SyllabusUnitsNotifier,
      AsyncValue<List<SyllabusUnit>>,
      int
    >(
  (ref, subjectId) => SyllabusUnitsNotifier(
    ref.read(subjectsRepositoryProvider),
  )..load(subjectId: subjectId),
);
