import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/exams/domain/exam.dart';

/// Repository for exams & marks (Module 11). Single write path;
/// mutations run in one `db.transaction`.
abstract class ExamsRepository {
  Future<Result<List<Exam>, Failure>> listExams({
    required int institutionId,
    int? classId,
  });

  Future<Result<Exam, Failure>> getExam(int id);

  Future<Result<int, Failure>> createExam(Exam exam);

  Future<Result<void, Failure>> updateExam(Exam exam);

  /// Marks entry grid for an exam subject: list of students with marks.
  Future<Result<List<StudentMark>, Failure>> listMarks({
    required int examSubjectId,
  });

  Future<Result<void, Failure>> saveMarks({
    required int institutionId,
    required Map<int, int?> marksByStudentId, // studentId -> marks
    required Map<int, bool> absentByStudentId, // studentId -> isAbsent
  });

  Stream<List<Exam>> watchExams({
    required int institutionId,
  });
}

class ExamsRepositoryImpl implements ExamsRepository {
  ExamsRepositoryImpl(this._db);

  final AppDatabase _db;

  Exam _map(ExamsData row) => Exam(
        id: row.id,
        name: row.name,
        classId: row.classId,
        examDate: row.examDate,
        maxMarks: row.maxMarks,
        passMarks: row.passMarks,
        institutionId: row.institutionId ?? 0,
      );

  StudentMark _mapMark(MarksData row) => StudentMark(
        id: row.id,
        examSubjectId: row.examSubjectId,
        studentId: row.studentId,
        marksObtained: row.marksObtained,
        isAbsent: row.isAbsent,
      );

  @override
  Future<Result<List<Exam>, Failure>> listExams({
    required int institutionId,
    int? classId,
  }) async {
    try {
      final sel = _db.select(_db.exams)
        ..where((t) => t.institutionId.equals(institutionId));
      if (classId != null) {
        sel..where((t) => t.classId.equals(classId));
      }
      final rows = await sel.get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<Exam, Failure>> getExam(int id) async {
    try {
      final row = await (_db.select(_db.exams)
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
  Future<Result<int, Failure>> createExam(Exam exam) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.exams).insert(
              ExamsCompanion(
                name: Value(exam.name),
                classId: Value(exam.classId),
                examDate: Value(exam.examDate),
                maxMarks: Value(exam.maxMarks),
                passMarks: Value(exam.passMarks),
                institutionId: Value(exam.institutionId),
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
  Future<Result<void, Failure>> updateExam(Exam exam) async {
    return _db.transaction(() async {
      try {
        await (_db.update(_db.exams)
              ..where((t) => t.id.equals(exam.id)))
            .write(
              ExamsCompanion(
                id: Value(exam.id),
                name: Value(exam.name),
                classId: Value(exam.classId),
                examDate: Value(exam.examDate),
                maxMarks: Value(exam.maxMarks),
                passMarks: Value(exam.passMarks),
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
  Future<Result<List<StudentMark>, Failure>> listMarks({
    required int examSubjectId,
  }) async {
    try {
      final rows = await (_db.select(_db.marks)
            ..where((t) => t.examSubjectId.equals(examSubjectId)))
          .get();
      return Ok(rows.map(_mapMark).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<void, Failure>> saveMarks({
    required int institutionId,
    required Map<int, int?> marksByStudentId,
    required Map<int, bool> absentByStudentId,
  }) async {
    return _db.transaction(() async {
      try {
        for (final entry in marksByStudentId.entries) {
          await _db.into(_db.marks).insert(
                MarksCompanion(
                  examSubjectId: const Value(0), // set by caller context
                  studentId: Value(entry.key),
                  marksObtained: Value(entry.value),
                  isAbsent: Value(absentByStudentId[entry.key] ?? false),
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
  Stream<List<Exam>> watchExams({
    required int institutionId,
  }) {
    return _db.select(_db.exams)
      ..where((t) => t.institutionId.equals(institutionId))
      ..watch()
      .map((rows) => rows.map(_map).toList());
  }
}
