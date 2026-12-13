import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/attendance/domain/attendance.dart';

/// Repository for student attendance (Module 6). Single write path;
/// mutations run in one `db.transaction`.
abstract class AttendanceRepository {
  Future<Result<List<StudentAttendanceRecord>, Failure>> listAttendance({
    required int institutionId,
    required int divisionId,
    required DateTime date,
  });

  Future<Result<List<StudentAttendanceRecord>, Failure>> listAttendanceForStudent({
    required int institutionId,
    required int studentId,
  });

  Future<Result<void, Failure>> saveAttendance({
    required int institutionId,
    required int divisionId,
    required DateTime date,
    required Map<int, String> statusByStudentId, // studentId -> P/A/L
    required Map<int, String?> remarksByStudentId,
  });

  Stream<List<StudentAttendanceRecord>> watchAttendance({
    required int institutionId,
    required int divisionId,
    required DateTime date,
  });
}

class AttendanceRepositoryImpl implements AttendanceRepository {
  AttendanceRepositoryImpl(this._db);

  final AppDatabase _db;

  StudentAttendanceRecord _map(StudentAttendanceData row) =>
      StudentAttendanceRecord(
        id: row.id,
        studentId: row.studentId,
        divisionId: row.divisionId,
        attDate: row.attDate ?? DateTime.now(),
        periodNo: row.periodNo,
        status: row.status,
        remark: row.remark,
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<StudentAttendanceRecord>, Failure>> listAttendance({
    required int institutionId,
    required int divisionId,
    required DateTime date,
  }) async {
    try {
      final start = DateTime(date.year, date.month, date.day);
      final end = start.add(const Duration(days: 1));
      final rows = await (_db.select(_db.studentAttendance)
            ..where((t) => t.institutionId.equals(institutionId))
            ..where((t) => t.divisionId.equals(divisionId))
            ..where((t) => t.attDate.isBiggerOrEqualValue(start))
            ..where((t) => t.attDate.isSmallerThanValue(end)))
          .get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<List<StudentAttendanceRecord>, Failure>> listAttendanceForStudent({
    required int institutionId,
    required int studentId,
  }) async {
    try {
      final rows = await (_db.select(_db.studentAttendance)
            ..where((t) => t.institutionId.equals(institutionId))
            ..where((t) => t.studentId.equals(studentId))
            ..orderBy([(t) => OrderingTerm.desc(t.attDate)]))
          .get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<void, Failure>> saveAttendance({
    required int institutionId,
    required int divisionId,
    required DateTime date,
    required Map<int, String> statusByStudentId,
    required Map<int, String?> remarksByStudentId,
  }) async {
    return _db.transaction(() async {
      try {
        final start = DateTime(date.year, date.month, date.day);
        final end = start.add(const Duration(days: 1));

        // Remove existing attendance for this division/date (idempotent upsert)
        await (_db.delete(_db.studentAttendance)
              ..where((t) => t.institutionId.equals(institutionId))
              ..where((t) => t.divisionId.equals(divisionId))
              ..where((t) => t.attDate.isBiggerOrEqualValue(start))
              ..where((t) => t.attDate.isSmallerThanValue(end)))
            .go();

        for (final entry in statusByStudentId.entries) {
          await _db.into(_db.studentAttendance).insert(
                StudentAttendanceCompanion(
                  studentId: Value(entry.key),
                  divisionId: Value(divisionId),
                  attDate: Value(date),
                  periodNo: const Value(null),
                  status: Value(entry.value),
                  remark: Value(remarksByStudentId[entry.key]),
                  institutionId: Value(institutionId),
                  createdBy: const Value(null),
                  createdAt: Value(DateTime.now()),
                  updatedAt: Value(DateTime.now()),
                ),
              );
        }
        return const Ok(null);
      } on Exception catch (e) {
        return Err(UnknownFailure(params: {'error': e.toString()}));
      }
    });
  }

  @override
  Stream<List<StudentAttendanceRecord>> watchAttendance({
    required int institutionId,
    required int divisionId,
    required DateTime date,
  }) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (_db.select(_db.studentAttendance)
      ..where((t) => t.institutionId.equals(institutionId))
      ..where((t) => t.divisionId.equals(divisionId))
      ..where((t) => t.attDate.isBiggerOrEqualValue(start))
      ..where((t) => t.attDate.isSmallerThanValue(end))
      ).watch()
      .map((rows) => rows.map(_map).toList());
  }
}
