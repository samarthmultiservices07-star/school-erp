import 'package:equatable/equatable.dart';

class Vehicle extends Equatable {
  const Vehicle({required this.id, required this.vehicleNo, this.capacity, this.driverName, this.driverPhone, this.expiryDate, required this.institutionId});
  final int id; final String vehicleNo; final int? capacity; final String? driverName; final String? driverPhone; final DateTime? expiryDate; final int institutionId;
  @override List<Object?> get props => [id, vehicleNo, capacity, driverName, driverPhone, expiryDate, institutionId];
}

class Route extends Equatable {
  const Route({required this.id, required this.name, required this.institutionId});
  final int id; final String name; final int institutionId;
  @override List<Object?> get props => [id, name, institutionId];
}

class Stop extends Equatable {
  const Stop({required this.id, required this.routeId, required this.name, required this.institutionId});
  final int id; final int routeId; final String name; final int institutionId;
  @override List<Object?> get props => [id, routeId, name, institutionId];
}

class TransportAllocation extends Equatable {
  const TransportAllocation({required this.id, required this.studentId, required this.routeId, this.stopId, this.vehicleId, required this.institutionId});
  final int id; final int studentId; final int routeId; final int? stopId; final int? vehicleId; final int institutionId;
  @override List<Object?> get props => [id, studentId, routeId, stopId, vehicleId, institutionId];
}
