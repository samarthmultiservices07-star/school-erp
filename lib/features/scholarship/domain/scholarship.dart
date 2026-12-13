import 'package:equatable/equatable.dart';

/// Immutable domain value object for a scholarship scheme (Module 16).
class Scholarship extends Equatable {
  const Scholarship({
    required this.id,
    required this.schemeName,
    this.amount,
    required this.institutionId,
  });

  final int id;
  final String schemeName;
  final double? amount;
  final int institutionId;

  @override
  List<Object?> get props => [id, schemeName, amount, institutionId];
}

/// Immutable domain value object for a scholarship application.
class ScholarshipApplication extends Equatable {
  const ScholarshipApplication({
    required this.id,
    required this.studentId,
    required this.scholarshipId,
    this.portalRef,
    required this.amount,
    this.documents, // multi-file
    required this.status, // application / approved / disbursed / rejected
    required this.institutionId,
  });

  final int id;
  final int studentId;
  final int scholarshipId;
  final String? portalRef; // government portal ref
  final double amount;
  final List<String>? documents;
  final String status;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        studentId,
        scholarshipId,
        portalRef,
        amount,
        documents,
        status,
        institutionId,
      ];
}
