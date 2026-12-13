import 'package:equatable/equatable.dart';

class PortalRequest extends Equatable {
  const PortalRequest({required this.id, required this.requestType, required this.studentId, this.fromDate, this.toDate, this.details, this.attachment, required this.institutionId});
  final int id; final String requestType; final int studentId; final DateTime? fromDate; final DateTime? toDate; final String? details; final String? attachment; final int institutionId;
  @override List<Object?> get props => [id, requestType, studentId, fromDate, toDate, details, attachment, institutionId];
}
