import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/attendance/data/attendance_repository.dart';
import 'package:school_erp/features/attendance/domain/attendance.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final attendanceRepositoryProvider = Provider<AttendanceRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return AttendanceRepositoryImpl(db);
});

/// Notifier for the attendance screen. Holds [AttendanceState].
class AttendanceNotifier extends StateNotifier<AsyncValue<List<StudentAttendanceRecord>>> {
  AttendanceNotifier(this._repo) : super(const AsyncValue.loading());

  final AttendanceRepository _repo;
  int _institutionId = 0;
  int _divisionId = 0;
  DateTime _date = DateTime.now();

  Future<void> load({
    required int institutionId,
    required int divisionId,
    required DateTime date,
  }) async {
    _institutionId = institutionId;
    _divisionId = divisionId;
    _date = date;
    state = const AsyncValue.loading();
    final result = await _repo.listAttendance(
      institutionId: institutionId,
      divisionId: divisionId,
      date: date,
    );
    state = result.when(
      ok: (records) => AsyncValue.data(records),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(
        institutionId: _institutionId,
        divisionId: _divisionId,
        date: _date,
      );
}

final attendanceNotifierProvider =
    StateNotifierProvider.autoDispose.family
        <AttendanceNotifier, AsyncValue<List<StudentAttendanceRecord>>, ({
          int institutionId,
          int divisionId,
          DateTime date,
        })>(
  (ref, params) => AttendanceNotifier(
    ref.read(attendanceRepositoryProvider),
  )..load(
        institutionId: params.institutionId,
        divisionId: params.divisionId,
        date: params.date,
      ),
);
