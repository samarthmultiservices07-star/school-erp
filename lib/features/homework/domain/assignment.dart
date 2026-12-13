import 'package:equatable/equatable.dart';

/// Immutable domain value object for an assignment/homework (Module 10).
class Assignment extends Equatable {
  const Assignment({
    required this.id,
    required this.title,
    required this.subjectId,
    this.instructions,
    this.fileUrl, // max 10 MB
    required this.dueDate,
    required this.institutionId,
  });

  final int id;
  final String title;
  final int subjectId;
  final String? instructions;
  final String? fileUrl;
  final DateTime dueDate;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        title,
        subjectId,
        instructions,
        fileUrl,
        dueDate,
        institutionId,
      ];
}

/// Immutable domain value object for a submission.
class Submission extends Equatable {
  const Submission({
    required this.id,
    required this.assignmentId,
    required this.studentId,
    this.fileUrl,
    this.submittedAt,
  });

  final int id;
  final int assignmentId;
  final int studentId;
  final String? fileUrl;
  final DateTime? submittedAt;

  @override
  List<Object?> get props => [id, assignmentId, studentId, fileUrl, submittedAt];
}
