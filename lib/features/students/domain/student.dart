import 'package:equatable/equatable.dart';

/// Immutable domain value object for a student (Module 5).
class Student extends Equatable {
  const Student({
    required this.id,
    required this.grNo,
    required this.fullName,
    this.gender,
    this.dob,
    this.divisionId,
    this.rollNo,
    this.photoUrl,
    required this.institutionId,
  });

  final int id;
  final String grNo;
  final String fullName;
  final String? gender;
  final DateTime? dob;
  final int? divisionId;
  final int? rollNo;
  final String? photoUrl;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        grNo,
        fullName,
        gender,
        dob,
        divisionId,
        rollNo,
        photoUrl,
        institutionId,
      ];

  Student copyWith({
    int? id,
    String? grNo,
    String? fullName,
    String? gender,
    DateTime? dob,
    int? divisionId,
    int? rollNo,
    String? photoUrl,
    int? institutionId,
  }) {
    return Student(
      id: id ?? this.id,
      grNo: grNo ?? this.grNo,
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      dob: dob ?? this.dob,
      divisionId: divisionId ?? this.divisionId,
      rollNo: rollNo ?? this.rollNo,
      photoUrl: photoUrl ?? this.photoUrl,
      institutionId: institutionId ?? this.institutionId,
    );
  }
}
