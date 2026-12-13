import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/hostel/domain/hostel.dart';

abstract class HostelRepository {
  Future<Result<List<Room>, Failure>> listRooms({required int institutionId});
  Future<Result<List<HostelAllocation>, Failure>> listAllocations({required int institutionId});
  Future<Result<int, Failure>> createRoom(Room r);
  Future<Result<int, Failure>> createAllocation(HostelAllocation a);
  Stream<List<Room>> watchRooms({required int institutionId});
}

class HostelRepositoryImpl implements HostelRepository {
  HostelRepositoryImpl(this._db); final AppDatabase _db;
  Room _map(RoomsData r) => Room(id: r.id, block: r.block, roomNo: r.roomNo, beds: r.beds, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<Room>, Failure>> listRooms({required int institutionId}) async {
    try { final rows = await (_db.select(_db.rooms)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<HostelAllocation>, Failure>> listAllocations({required int institutionId}) async {
    try { final rows = await (_db.select(_db.hostelAllocations)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map((r) => HostelAllocation(id: r.id, studentId: r.studentId, roomId: r.roomId, fromDate: r.fromDate, institutionId: r.institutionId ?? 0)).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createRoom(Room r) async => _db.transaction(() async { try { final id = await _db.into(_db.rooms).insert(RoomsCompanion(block: Value(r.block), roomNo: Value(r.roomNo), beds: Value(r.beds), institutionId: Value(r.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Future<Result<int, Failure>> createAllocation(HostelAllocation a) async => _db.transaction(() async { try { final id = await _db.into(_db.hostelAllocations).insert(HostelAllocationsCompanion(studentId: Value(a.studentId), roomId: Value(a.roomId), fromDate: Value(a.fromDate), institutionId: Value(a.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<Room>> watchRooms({required int institutionId}) => (_db.select(_db.rooms)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_map).toList());
}
