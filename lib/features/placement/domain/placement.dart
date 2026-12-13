import 'package:equatable/equatable.dart';

class PlacementDrive extends Equatable {
  const PlacementDrive({required this.id, required this.companyName, this.jobRole, this.eligibility, this.driveDate, this.packageLpa, required this.institutionId});
  final int id; final String companyName; final String? jobRole; final String? eligibility; final DateTime? driveDate; final double? packageLpa; final int institutionId;
  @override List<Object?> get props => [id, companyName, jobRole, eligibility, driveDate, packageLpa, institutionId];
}

class PlacementApplication extends Equatable {
  const PlacementApplication({required this.id, required this.studentId, required this.driveId, this.status, required this.institutionId});
  final int id; final int studentId; final int driveId; final String? status; final int institutionId;
  @override List<Object?> get props => [id, studentId, driveId, status, institutionId];
}

class Alumni extends Equatable {
  const Alumni({required this.id, required this.studentId, this.companyName, this.jobRole, required this.institutionId});
  final int id; final int studentId; final String? companyName; final String? jobRole; final int institutionId;
  @override List<Object?> get props => [id, studentId, companyName, jobRole, institutionId];
}
