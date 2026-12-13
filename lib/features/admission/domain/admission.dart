import 'package:equatable/equatable.dart';

/// Immutable domain value object for an admission application (Module 4).
class Admission extends Equatable {
  const Admission({
    required this.id,
    required this.applicantName,
    this.dob,
    required this.classId,
    required this.guardianPhone,
    required this.admissionType, // new / transfer / rte
    this.category,
    this.previousSchool,
    required this.tcStatus, // received / pending
    required this.status, // application / verification / temporary / confirmed
    required this.institutionId,
  });

  final int id;
  final String applicantName;
  final DateTime? dob;
  final int classId;
  final String guardianPhone;
  final String admissionType;
  final String? category;
  final String? previousSchool;
  final String tcStatus;
  final String status;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        applicantName,
        dob,
        classId,
        guardianPhone,
        admissionType,
        category,
        previousSchool,
        tcStatus,
        status,
        institutionId,
      ];
}
