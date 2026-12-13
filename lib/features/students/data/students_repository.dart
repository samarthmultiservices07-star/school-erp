import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/students/domain/student.dart';

/// Repository for students (Module 5). Single source of truth + single write
/// path; every mutation runs in one `db.transaction`. Returns immutable domain
/// values — no Drift symbols leak past this class.
abstract class StudentsRepository {
  Future<Result<List<Student>, Failure>> listStudents({
    required int institutionId,
    int? divisionId,
    String? query,
  });

  Future<Result<Student, Failure>> getStudent(int id);

  Future<Result<int, Failure>> createStudent(Student student);

  Future<Result<void, Failure>> updateStudent(Student student);

  Stream<List<Student>> watchStudents({required int institutionId});
}

/// Live implementation backed by Drift.
class StudentsRepositoryImpl implements StudentsRepository {
  StudentsRepositoryImpl(this._db);

  final AppDatabase _db;

  Student _map(StudentsData row) => Student(
        id: row.id,
        grNo: row.grNo,
        fullName: row.fullName,
        gender: row.gender,
        dob: row.dob,
        divisionId: row.divisionId,
        rollNo: row.rollNo,
        photoUrl: row.photoUrl,
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<Student>, Failure>> listStudents({
    required int institutionId,
    int? divisionId,
    String? query,
  }) async {
    try {
      final sel = _db.select(_db.students)
        ..where((t) => t.institutionId.equals(institutionId));
      if (divisionId != null) {
        sel..where((t) => t.divisionId.equals(divisionId));
      }
      if (query != null && query.isNotEmpty) {
        sel..where((t) => t.fullName.contains(query));
      }
      final rows = await sel.get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e, st) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<Student, Failure>> getStudent(int id) async {
    try {
      final row = await (_db.select(_db.students)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (row == null) {
        return Err(NotFoundFailure(params: {'id': id}));
      }
      return Ok(_map(row));
    } on Exception catch (e, st) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<int, Failure>> createStudent(Student student) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.students).insert(
              StudentsCompanion(
                grNo: Value(student.grNo),
                fullName: Value(student.fullName),
                gender: Value(student.gender),
                dob: Value(student.dob),
                divisionId: Value(student.divisionId ?? 0),
                rollNo: Value(student.rollNo),
                photoUrl: Value(student.photoUrl),
                institutionId: Value(student.institutionId),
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
  Future<Result<void, Failure>> updateStudent(Student student) async {
    return _db.transaction(() async {
      try {
        await (_db.update(_db.students)
              ..where((t) => t.id.equals(student.id)))
            .write(
              StudentsCompanion(
                id: Value(student.id),
                grNo: Value(student.grNo),
                fullName: Value(student.fullName),
                gender: Value(student.gender),
                dob: Value(student.dob),
                divisionId: Value(student.divisionId ?? 0),
                rollNo: Value(student.rollNo),
                photoUrl: Value(student.photoUrl),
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
  Stream<List<Student>> watchStudents({required int institutionId}) {
    return (_db.select(_db.students)
      ..where((t) => t.institutionId.equals(institutionId))
      ).watch()
      .map((rows) => rows.map(_map).toList());
  }
}
