import 'package:equatable/equatable.dart';

class Assessment extends Equatable {
  const Assessment({required this.id, required this.studentId, required this.courseSubjectId, this.internalMarks, this.externalMarks, required this.attemptNo, this.result, required this.institutionId});
  final int id; final int studentId; final int courseSubjectId; final int? internalMarks; final int? externalMarks; final int attemptNo; final String? result; final int institutionId;
  @override List<Object?> get props => [id, studentId, courseSubjectId, internalMarks, externalMarks, attemptNo, result, institutionId];
}

class Backlog extends Equatable {
  const Backlog({required this.id, required this.studentId, required this.courseSubjectId, this.createdAt, required this.institutionId});
  final int id; final int studentId; final int courseSubjectId; final DateTime? createdAt; final int institutionId;
  @override List<Object?> get props => [id, studentId, courseSubjectId, createdAt, institutionId];
}
