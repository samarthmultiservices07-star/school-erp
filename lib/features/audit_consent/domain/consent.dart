import 'package:equatable/equatable.dart';

/// Immutable domain value object for a parental consent record (Module 3).
class Consent extends Equatable {
  const Consent({
    required this.id,
    required this.studentId,
    required this.guardianName,
    required this.purpose, // data / photo / apaar
    required this.status, // approved / rejected / withdrawn
    this.consentDate,
    this.proofFile,
    required this.institutionId,
  });

  final int id;
  final int studentId;
  final String guardianName;
  final String purpose;
  final String status;
  final DateTime? consentDate;
  final String? proofFile; // R2 path
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        studentId,
        guardianName,
        purpose,
        status,
        consentDate,
        proofFile,
        institutionId,
      ];
}
