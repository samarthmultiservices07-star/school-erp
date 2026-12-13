import 'package:equatable/equatable.dart';

/// Immutable domain value object for a certificate (Module 7).
class Certificate extends Equatable {
  const Certificate({
    required this.id,
    required this.studentId,
    required this.certType, // TC / bonafide / id
    required this.certNo,
    required this.issueDate,
    this.reason,
    this.nextClassId,
    required this.institutionId,
  });

  final int id;
  final int studentId;
  final String certType;
  final String certNo;
  final DateTime issueDate;
  final String? reason;
  final int? nextClassId;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        studentId,
        certType,
        certNo,
        issueDate,
        reason,
        nextClassId,
        institutionId,
      ];
}
