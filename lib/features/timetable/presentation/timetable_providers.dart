import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/timetable/data/timetable_repository.dart';
import 'package:school_erp/features/timetable/domain/timetable.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final timetableRepositoryProvider = Provider<TimetableRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return TimetableRepositoryImpl(db);
});

/// Notifier for the timetable view.
class TimetableNotifier extends StateNotifier<AsyncValue<List<TimetableSlot>>> {
  TimetableNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final TimetableRepository _repo;
  int _institutionId = 0;
  int _divisionId = 0;

  Future<void> load({int institutionId = 0, int divisionId = 0}) async {
    _institutionId = institutionId;
    _divisionId = divisionId;
    state = const AsyncValue.loading();
    final result = await _repo.listTimetable(
      institutionId: institutionId,
      divisionId: divisionId,
    );
    state = result.when(
      ok: (slots) => AsyncValue.data(slots),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(
        institutionId: _institutionId,
        divisionId: _divisionId,
      );
}

final timetableNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      TimetableNotifier,
      AsyncValue<List<TimetableSlot>>,
      int
    >(
  (ref, divisionId) => TimetableNotifier(
    ref.read(timetableRepositoryProvider),
  )..load(
        institutionId: 0, // will be overridden by query param in view
        divisionId: divisionId,
      ),
);
