import 'package:equatable/equatable.dart';

/// Immutable domain value object for a student attendance record (Module 6).
class StudentAttendanceRecord extends Equatable {
  const StudentAttendanceRecord({
    required this.id,
    required this.studentId,
    required this.divisionId,
    required this.attDate,
    this.periodNo,
    required this.status, // P / A / L
    this.remark,
    required this.institutionId,
  });

  final int id;
  final int studentId;
  final int divisionId;
  final DateTime attDate;
  final int? periodNo; // college
  final String status;
  final String? remark;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        studentId,
        divisionId,
        attDate,
        periodNo,
        status,
        remark,
        institutionId,
      ];
}
