import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/timetable/domain/timetable.dart';

/// Repository for timetable slots (Module 9). Single write path;
/// mutations run in one `db.transaction`.
abstract class TimetableRepository {
  Future<Result<List<TimetableSlot>, Failure>> listTimetable({
    required int institutionId,
    required int divisionId,
  });

  Future<Result<List<TimetableSlot>, Failure>> listTimetableForTeacher({
    required int institutionId,
    required int teacherId,
  });

  Future<Result<void, Failure>> saveTimetable({
    required int institutionId,
    required int divisionId,
    required List<TimetableSlot> slots,
  });

  Stream<List<TimetableSlot>> watchTimetable({
    required int institutionId,
    required int divisionId,
  });
}

class TimetableRepositoryImpl implements TimetableRepository {
  TimetableRepositoryImpl(this._db);

  final AppDatabase _db;

  TimetableSlot _map(TimetableSlotsData row) => TimetableSlot(
        id: row.id,
        divisionId: row.divisionId,
        weekday: row.weekday,
        periodNo: row.periodNo ?? 0,
        startTime: row.startTime,
        endTime: row.endTime,
        subjectId: row.subjectId,
        teacherId: row.teacherId,
        room: row.room,
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<TimetableSlot>, Failure>> listTimetable({
    required int institutionId,
    required int divisionId,
  }) async {
    try {
      final rows = await (_db.select(_db.timetableSlots)
            ..where((t) => t.institutionId.equals(institutionId))
            ..where((t) => t.divisionId.equals(divisionId))
            ..orderBy([(t) => OrderingTerm.asc(t.weekday), (t) => OrderingTerm.asc(t.periodNo)]))
          .get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<List<TimetableSlot>, Failure>> listTimetableForTeacher({
    required int institutionId,
    required int teacherId,
  }) async {
    try {
      final rows = await (_db.select(_db.timetableSlots)
            ..where((t) => t.institutionId.equals(institutionId))
            ..where((t) => t.teacherId.equals(teacherId)))
          .get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<void, Failure>> saveTimetable({
    required int institutionId,
    required int divisionId,
    required List<TimetableSlot> slots,
  }) async {
    return _db.transaction(() async {
      try {
        // Replace all slots for division (idempotent rebuild)
        await (_db.delete(_db.timetableSlots)
              ..where((t) => t.institutionId.equals(institutionId))
              ..where((t) => t.divisionId.equals(divisionId)))
            .go();

        for (final s in slots) {
          await _db.into(_db.timetableSlots).insert(
                TimetableSlotsCompanion(
                  divisionId: Value(s.divisionId),
                  weekday: Value(s.weekday),
                  periodNo: Value(s.periodNo),
                  startTime: Value(s.startTime),
                  endTime: Value(s.endTime),
                  subjectId: Value(s.subjectId),
                  teacherId: Value(s.teacherId),
                  room: Value(s.room),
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
  Stream<List<TimetableSlot>> watchTimetable({
    required int institutionId,
    required int divisionId,
  }) {
    return (_db.select(_db.timetableSlots)
      ..where((t) => t.institutionId.equals(institutionId))
      ..where((t) => t.divisionId.equals(divisionId))
      ).watch()
      .map((rows) => rows.map(_map).toList());
  }
}
