import 'package:equatable/equatable.dart';

class Staff extends Equatable {
  const Staff({required this.id, required this.fullName, this.designation, this.departmentId, this.joinDate, this.basicPay, this.bankEnc, required this.institutionId});
  final int id; final String fullName; final String? designation; final int? departmentId; final DateTime? joinDate; final double? basicPay; final String? bankEnc; final int institutionId;
  @override List<Object?> get props => [id, fullName, designation, departmentId, joinDate, basicPay, bankEnc, institutionId];
}

class Leave extends Equatable {
  const Leave({required this.id, required this.staffId, required this.leaveType, required this.fromDate, required this.toDate});
  final int id; final int staffId; final String leaveType; final DateTime fromDate; final DateTime toDate;
  @override List<Object?> get props => [id, staffId, leaveType, fromDate, toDate];
}
