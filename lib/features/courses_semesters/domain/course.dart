import 'package:equatable/equatable.dart';

class Course extends Equatable {
  const Course({required this.id, required this.name, required this.departmentId, required this.semesterCount, required this.institutionId});
  final int id; final String name; final int departmentId; final int semesterCount; final int institutionId;
  @override List<Object?> get props => [id, name, departmentId, semesterCount, institutionId];
}

class Semester extends Equatable {
  const Semester({required this.id, required this.courseId, required this.semesterNo, required this.institutionId});
  final int id; final int courseId; final int semesterNo; final int institutionId;
  @override List<Object?> get props => [id, courseId, semesterNo, institutionId];
}

class CourseSubject extends Equatable {
  const CourseSubject({required this.id, required this.semesterId, required this.subjectId, required this.credits, required this.institutionId});
  final int id; final int semesterId; final int subjectId; final int credits; final int institutionId;
  @override List<Object?> get props => [id, semesterId, subjectId, credits, institutionId];
}

class ElectiveChoice extends Equatable {
  const ElectiveChoice({required this.id, required this.studentId, required this.courseSubjectId, required this.institutionId});
  final int id; final int studentId; final int courseSubjectId; final int institutionId;
  @override List<Object?> get props => [id, studentId, courseSubjectId, institutionId];
}
