import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/courses_semesters/domain/course.dart';

abstract class CoursesRepository {
  Future<Result<List<Course>, Failure>> listCourses({required int institutionId});
  Future<Result<List<Semester>, Failure>> listSemesters({required int institutionId, int? courseId});
  Future<Result<List<CourseSubject>, Failure>> listCourseSubjects({required int institutionId, int? semesterId});
  Future<Result<int, Failure>> createCourse(Course c);
  Future<Result<int, Failure>> createSemester(Semester s);
  Future<Result<int, Failure>> createCourseSubject(CourseSubject cs);
  Stream<List<Course>> watchCourses({required int institutionId});
}

class CoursesRepositoryImpl implements CoursesRepository {
  CoursesRepositoryImpl(this._db); final AppDatabase _db;
  Course _map(CoursesData r) => Course(id: r.id, name: r.name, departmentId: r.departmentId ?? 0, semesterCount: r.semesterCount ?? 0, institutionId: r.institutionId ?? 0);
  Semester _mapS(SemestersData r) => Semester(id: r.id, courseId: r.courseId, semesterNo: r.semesterNo ?? 0, institutionId: r.institutionId ?? 0);
  CourseSubject _mapCS(CourseSubjectsData r) => CourseSubject(id: r.id, semesterId: r.semesterId, subjectId: r.subjectId, credits: r.credits ?? 0, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<Course>, Failure>> listCourses({required int institutionId}) async {
    try { final rows = await (_db.select(_db.courses)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<Semester>, Failure>> listSemesters({required int institutionId, int? courseId}) async {
    try { final sel = _db.select(_db.semesters)..where((t)=>t.institutionId.equals(institutionId)); if(courseId!=null) sel..where((t)=>t.courseId.equals(courseId)); final rows = await sel.get(); return Ok(rows.map(_mapS).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<CourseSubject>, Failure>> listCourseSubjects({required int institutionId, int? semesterId}) async {
    try { final sel = _db.select(_db.courseSubjects)..where((t)=>t.institutionId.equals(institutionId)); if(semesterId!=null) sel..where((t)=>t.semesterId.equals(semesterId)); final rows = await sel.get(); return Ok(rows.map(_mapCS).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createCourse(Course c) async => _db.transaction(() async { try { final id = await _db.into(_db.courses).insert(CoursesCompanion(name: Value(c.name), departmentId: Value(c.departmentId), semesterCount: Value(c.semesterCount), institutionId: Value(c.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Future<Result<int, Failure>> createSemester(Semester s) async => _db.transaction(() async { try { final id = await _db.into(_db.semesters).insert(SemestersCompanion(courseId: Value(s.courseId), semesterNo: Value(s.semesterNo), institutionId: Value(s.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Future<Result<int, Failure>> createCourseSubject(CourseSubject cs) async => _db.transaction(() async { try { final id = await _db.into(_db.courseSubjects).insert(CourseSubjectsCompanion(semesterId: Value(cs.semesterId), subjectId: Value(cs.subjectId), credits: Value(cs.credits), institutionId: Value(cs.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<Course>> watchCourses({required int institutionId}) => (_db.select(_db.courses)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_map).toList());
}
