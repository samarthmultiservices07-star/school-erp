import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/subjects_syllabus/domain/subject.dart';

/// Repository for subjects & syllabus units (Module 8). Single write path;
/// mutations run in one `db.transaction`.
abstract class SubjectsRepository {
  Future<Result<List<Subject>, Failure>> listSubjects({
    required int institutionId,
    int? classId,
    String? query,
  });

  Future<Result<List<SyllabusUnit>, Failure>> listSyllabusUnits({
    required int institutionId,
    int? subjectId,
  });

  Future<Result<Subject, Failure>> getSubject(int id);

  Future<Result<int, Failure>> createSubject(Subject subject);

  Future<Result<void, Failure>> updateSubject(Subject subject);

  Future<Result<int, Failure>> createSyllabusUnit(SyllabusUnit unit);

  Stream<List<Subject>> watchSubjects({
    required int institutionId,
  });
}

class SubjectsRepositoryImpl implements SubjectsRepository {
  SubjectsRepositoryImpl(this._db);

  final AppDatabase _db;

  Subject _map(SubjectsData row) => Subject(
        id: row.id,
        name: row.name,
        code: row.code,
        classId: row.classId,
        subjectType: row.subjectType,
        teacherId: row.teacherId,
        institutionId: row.institutionId ?? 0,
      );

  SyllabusUnit _mapUnit(SyllabusUnitsData row) => SyllabusUnit(
        id: row.id,
        subjectId: row.subjectId,
        unitTitle: row.unitTitle,
        orderNo: row.orderNo,
        periods: row.periods,
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<Subject>, Failure>> listSubjects({
    required int institutionId,
    int? classId,
    String? query,
  }) async {
    try {
      final sel = _db.select(_db.subjects)
        ..where((t) => t.institutionId.equals(institutionId));
      if (classId != null) {
        sel..where((t) => t.classId.equals(classId));
      }
      if (query != null && query.isNotEmpty) {
        sel..where((t) => t.name.contains(query));
      }
      final rows = await sel.get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<List<SyllabusUnit>, Failure>> listSyllabusUnits({
    required int institutionId,
    int? subjectId,
  }) async {
    try {
      final sel = _db.select(_db.syllabusUnits)
        ..where((t) => t.institutionId.equals(institutionId));
      if (subjectId != null) {
        sel..where((t) => t.subjectId.equals(subjectId));
      }
      final rows = await sel.get();
      return Ok(rows.map(_mapUnit).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<Subject, Failure>> getSubject(int id) async {
    try {
      final row = await (_db.select(_db.subjects)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (row == null) {
        return Err(NotFoundFailure(params: {'id': id}));
      }
      return Ok(_map(row));
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<int, Failure>> createSubject(Subject subject) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.subjects).insert(
              SubjectsCompanion(
                name: Value(subject.name),
                code: Value(subject.code),
                classId: Value(subject.classId),
                subjectType: Value(subject.subjectType),
                teacherId: Value(subject.teacherId),
                institutionId: Value(subject.institutionId),
                createdBy: const Value(null),
                createdAt: Value(DateTime.now()),
                updatedAt: Value(DateTime.now()),
              ),
            );
        return Ok(id);
      } on Exception catch (e) {
        return Err(UnknownFailure(params: {'error': e.toString()}));
      }
    });
  }

  @override
  Future<Result<void, Failure>> updateSubject(Subject subject) async {
    return _db.transaction(() async {
      try {
        await (_db.update(_db.subjects)
              ..where((t) => t.id.equals(subject.id)))
            .write(
              SubjectsCompanion(
                id: Value(subject.id),
                name: Value(subject.name),
                code: Value(subject.code),
                classId: Value(subject.classId),
                subjectType: Value(subject.subjectType),
                teacherId: Value(subject.teacherId),
                updatedAt: Value(DateTime.now()),
              ),
            );
        return const Ok(null);
      } on Exception catch (e) {
        return Err(UnknownFailure(params: {'error': e.toString()}));
      }
    });
  }

  @override
  Future<Result<int, Failure>> createSyllabusUnit(SyllabusUnit unit) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.syllabusUnits).insert(
              SyllabusUnitsCompanion(
                subjectId: Value(unit.subjectId),
                unitTitle: Value(unit.unitTitle),
                orderNo: Value(unit.orderNo),
                periods: Value(unit.periods),
                institutionId: Value(unit.institutionId),
                createdBy: const Value(null),
                createdAt: Value(DateTime.now()),
                updatedAt: Value(DateTime.now()),
              ),
            );
        return Ok(id);
      } on Exception catch (e) {
        return Err(UnknownFailure(params: {'error': e.toString()}));
      }
    });
  }

  @override
  Stream<List<Subject>> watchSubjects({
    required int institutionId,
  }) {
    return (_db.select(_db.subjects)
      ..where((t) => t.institutionId.equals(institutionId))
      ).watch()
      .map((rows) => rows.map(_map).toList());
  }
}
