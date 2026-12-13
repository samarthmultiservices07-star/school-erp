import 'package:equatable/equatable.dart';

class Room extends Equatable {
  const Room({required this.id, required this.block, required this.roomNo, this.beds, required this.institutionId});
  final int id; final String block; final String roomNo; final int? beds; final int institutionId;
  @override List<Object?> get props => [id, block, roomNo, beds, institutionId];
}

class HostelAllocation extends Equatable {
  const HostelAllocation({required this.id, required this.studentId, required this.roomId, this.fromDate, required this.institutionId});
  final int id; final int studentId; final int roomId; final DateTime? fromDate; final int institutionId;
  @override List<Object?> get props => [id, studentId, roomId, fromDate, institutionId];
}

class GatePass extends Equatable {
  const GatePass({required this.id, required this.studentId, this.outTime, this.inTime, required this.institutionId});
  final int id; final int studentId; final DateTime? outTime; final DateTime? inTime; final int institutionId;
  @override List<Object?> get props => [id, studentId, outTime, inTime, institutionId];
}
