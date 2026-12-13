import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/homework/domain/assignment.dart';

/// Repository for assignments & submissions (Module 10). Single write path;
/// mutations run in one `db.transaction`.
abstract class AssignmentsRepository {
  Future<Result<List<Assignment>, Failure>> listAssignments({
    required int institutionId,
    int? divisionId,
    String? query,
  });

  Future<Result<List<Submission>, Failure>> listSubmissions({
    required int institutionId,
    required int assignmentId,
  });

  Future<Result<Assignment, Failure>> getAssignment(int id);

  Future<Result<int, Failure>> createAssignment(Assignment assignment);

  Future<Result<void, Failure>> updateAssignment(Assignment assignment);

  Stream<List<Assignment>> watchAssignments({
    required int institutionId,
  });
}

class AssignmentsRepositoryImpl implements AssignmentsRepository {
  AssignmentsRepositoryImpl(this._db);

  final AppDatabase _db;

  Assignment _map(AssignmentsData row) => Assignment(
        id: row.id,
        title: row.title,
        subjectId: row.subjectId,
        instructions: row.instructions,
        fileUrl: row.fileUrl,
        dueDate: row.dueDate ?? DateTime.now(),
        institutionId: row.institutionId ?? 0,
      );

  Submission _mapSubmission(SubmissionsData row) => Submission(
        id: row.id,
        assignmentId: row.assignmentId,
        studentId: row.studentId,
        fileUrl: row.fileUrl,
        submittedAt: row.submittedAt,
      );

  @override
  Future<Result<List<Assignment>, Failure>> listAssignments({
    required int institutionId,
    int? divisionId,
    String? query,
  }) async {
    try {
      final sel = _db.select(_db.assignments)
        ..where((t) => t.institutionId.equals(institutionId));
      if (query != null && query.isNotEmpty) {
        sel..where((t) => t.title.contains(query));
      }
      final rows = await sel.get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<List<Submission>, Failure>> listSubmissions({
    required int institutionId,
    required int assignmentId,
  }) async {
    try {
      final rows = await (_db.select(_db.submissions)
            ..where((t) => t.institutionId.equals(institutionId))
            ..where((t) => t.assignmentId.equals(assignmentId)))
          .get();
      return Ok(rows.map(_mapSubmission).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<Assignment, Failure>> getAssignment(int id) async {
    try {
      final row = await (_db.select(_db.assignments)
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
  Future<Result<int, Failure>> createAssignment(Assignment assignment) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.assignments).insert(
              AssignmentsCompanion(
                title: Value(assignment.title),
                subjectId: Value(assignment.subjectId),
                instructions: Value(assignment.instructions),
                fileUrl: Value(assignment.fileUrl),
                dueDate: Value(assignment.dueDate),
                institutionId: Value(assignment.institutionId),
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
  Future<Result<void, Failure>> updateAssignment(Assignment assignment) async {
    return _db.transaction(() async {
      try {
        await (_db.update(_db.assignments)
              ..where((t) => t.id.equals(assignment.id)))
            .write(
              AssignmentsCompanion(
                id: Value(assignment.id),
                title: Value(assignment.title),
                subjectId: Value(assignment.subjectId),
                instructions: Value(assignment.instructions),
                fileUrl: Value(assignment.fileUrl),
                dueDate: Value(assignment.dueDate),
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
  Stream<List<Assignment>> watchAssignments({
    required int institutionId,
  }) {
    return (_db.select(_db.assignments)
      ..where((t) => t.institutionId.equals(institutionId))
      ).watch()
      .map((rows) => rows.map(_map).toList());
  }
}
