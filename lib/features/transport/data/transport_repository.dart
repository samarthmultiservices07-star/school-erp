import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/transport/domain/transport.dart';

abstract class TransportRepository {
  Future<Result<List<Vehicle>, Failure>> listVehicles({required int institutionId});
  Future<Result<List<Route>, Failure>> listRoutes({required int institutionId});
  Future<Result<List<Stop>, Failure>> listStops({required int institutionId});
  Future<Result<int, Failure>> createVehicle(Vehicle v);
  Stream<List<Vehicle>> watchVehicles({required int institutionId});
}

class TransportRepositoryImpl implements TransportRepository {
  TransportRepositoryImpl(this._db); final AppDatabase _db;
  Vehicle _map(VehiclesData r) => Vehicle(id: r.id, vehicleNo: r.vehicleNo, capacity: r.capacity, driverName: r.driverName, driverPhone: r.driverPhone, expiryDate: r.expiryDate, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<Vehicle>, Failure>> listVehicles({required int institutionId}) async {
    try { final rows = await (_db.select(_db.vehicles)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<Route>, Failure>> listRoutes({required int institutionId}) async {
    try { final rows = await (_db.select(_db.routes)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map((r) => Route(id: r.id, name: r.name, institutionId: r.institutionId ?? 0)).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<Stop>, Failure>> listStops({required int institutionId}) async {
    try { final rows = await (_db.select(_db.stops)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map((r) => Stop(id: r.id, routeId: r.routeId, name: r.name, institutionId: r.institutionId ?? 0)).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createVehicle(Vehicle v) async => _db.transaction(() async { try { final id = await _db.into(_db.vehicles).insert(VehiclesCompanion(vehicleNo: Value(v.vehicleNo), capacity: Value(v.capacity), driverName: Value(v.driverName), driverPhone: Value(v.driverPhone), expiryDate: Value(v.expiryDate), institutionId: Value(v.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<Vehicle>> watchVehicles({required int institutionId}) => (_db.select(_db.vehicles)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_map).toList());
}
