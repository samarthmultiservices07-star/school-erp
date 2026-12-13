import 'package:equatable/equatable.dart';

/// Immutable domain value object for an exam (Module 11).
class Exam extends Equatable {
  const Exam({
    required this.id,
    required this.name,
    required this.classId,
    required this.examDate,
    this.maxMarks,
    this.passMarks,
    required this.institutionId,
  });

  final int id;
  final String name;
  final int classId;
  final DateTime examDate;
  final int? maxMarks;
  final int? passMarks;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        name,
        classId,
        examDate,
        maxMarks,
        passMarks,
        institutionId,
      ];
}

/// Immutable domain value object for a student's marks in an exam subject.
class StudentMark extends Equatable {
  const StudentMark({
    required this.id,
    required this.examSubjectId,
    required this.studentId,
    this.marksObtained,
    this.isAbsent = false,
  });

  final int id;
  final int examSubjectId;
  final int studentId;
  final int? marksObtained;
  final bool isAbsent;

  @override
  List<Object?> get props => [id, examSubjectId, studentId, marksObtained, isAbsent];
}
