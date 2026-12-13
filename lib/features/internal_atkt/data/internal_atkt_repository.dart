import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/internal_atkt/domain/assessment.dart';

abstract class InternalAtktRepository {
  Future<Result<List<Assessment>, Failure>> listAssessments({required int institutionId, int? studentId});
  Future<Result<List<Backlog>, Failure>> listBacklogs({required int institutionId, int? studentId});
  Future<Result<int, Failure>> createAssessment(Assessment a);
  Future<Result<void, Failure>> updateAssessment(Assessment a);
  Stream<List<Assessment>> watchAssessments({required int institutionId});
}

class InternalAtktRepositoryImpl implements InternalAtktRepository {
  InternalAtktRepositoryImpl(this._db); final AppDatabase _db;
  Assessment _map(AssessmentsData r) => Assessment(id: r.id, studentId: r.studentId, courseSubjectId: r.courseSubjectId, internalMarks: r.internalMarks, externalMarks: r.externalMarks, attemptNo: r.attemptNo ?? 0, result: r.result, institutionId: r.institutionId ?? 0);
  Backlog _mapB(BacklogsData r) => Backlog(id: r.id, studentId: r.studentId, courseSubjectId: r.courseSubjectId, createdAt: r.createdAt, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<Assessment>, Failure>> listAssessments({required int institutionId, int? studentId}) async {
    try { final sel = _db.select(_db.assessments)..where((t)=>t.institutionId.equals(institutionId)); if(studentId!=null) sel..where((t)=>t.studentId.equals(studentId)); final rows = await sel.get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<Backlog>, Failure>> listBacklogs({required int institutionId, int? studentId}) async {
    try { final sel = _db.select(_db.backlogs)..where((t)=>t.institutionId.equals(institutionId)); if(studentId!=null) sel..where((t)=>t.studentId.equals(studentId)); final rows = await sel.get(); return Ok(rows.map(_mapB).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createAssessment(Assessment a) async => _db.transaction(() async { try { final id = await _db.into(_db.assessments).insert(AssessmentsCompanion(studentId: Value(a.studentId), courseSubjectId: Value(a.courseSubjectId), internalMarks: Value(a.internalMarks), externalMarks: Value(a.externalMarks), attemptNo: Value(a.attemptNo), result: Value(a.result), institutionId: Value(a.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Future<Result<void, Failure>> updateAssessment(Assessment a) async => _db.transaction(() async { try { await (_db.update(_db.assessments)..where((t)=>t.id.equals(a.id))).write(AssessmentsCompanion(id: Value(a.id), internalMarks: Value(a.internalMarks), externalMarks: Value(a.externalMarks), attemptNo: Value(a.attemptNo), result: Value(a.result), updatedAt: Value(DateTime.now()))); return const Ok(null); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<Assessment>> watchAssessments({required int institutionId}) => (_db.select(_db.assessments)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_map).toList());
}
