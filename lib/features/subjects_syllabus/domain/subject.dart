import 'package:equatable/equatable.dart';

/// Immutable domain value object for a subject (Module 8).
class Subject extends Equatable {
  const Subject({
    required this.id,
    required this.name,
    required this.code,
    required this.classId,
    required this.subjectType, // compulsory / optional / practical
    this.teacherId,
    required this.institutionId,
  });

  final int id;
  final String name;
  final String code;
  final int classId;
  final String subjectType;
  final int? teacherId;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        name,
        code,
        classId,
        subjectType,
        teacherId,
        institutionId,
      ];
}

/// Immutable domain value object for a syllabus unit.
class SyllabusUnit extends Equatable {
  const SyllabusUnit({
    required this.id,
    required this.subjectId,
    required this.unitTitle,
    this.orderNo,
    this.periods,
    required this.institutionId,
  });

  final int id;
  final int subjectId;
  final String unitTitle;
  final int? orderNo;
  final int? periods;
  final int institutionId;

  @override
  List<Object?> get props => [id, subjectId, unitTitle, orderNo, periods, institutionId];
}
