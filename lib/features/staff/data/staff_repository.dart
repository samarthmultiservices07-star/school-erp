import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart' hide Staff;
import 'package:school_erp/features/staff/domain/staff.dart';

abstract class StaffRepository {
  Future<Result<List<Staff>, Failure>> listStaff({required int institutionId});
  Future<Result<int, Failure>> createStaff(Staff s);
  Stream<List<Staff>> watchStaff({required int institutionId});
}

class StaffRepositoryImpl implements StaffRepository {
  StaffRepositoryImpl(this._db); final AppDatabase _db;
  Staff _map(StaffData r) => Staff(id: r.id, fullName: r.fullName, designation: r.designation, departmentId: r.departmentId, joinDate: r.joinDate, basicPay: r.basicPay, bankEnc: r.bankEnc, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<Staff>, Failure>> listStaff({required int institutionId}) async {
    try { final rows = await (_db.select(_db.staff)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createStaff(Staff s) async => _db.transaction(() async { try { final id = await _db.into(_db.staff).insert(StaffCompanion(fullName: Value(s.fullName), designation: Value(s.designation), departmentId: Value(s.departmentId), joinDate: Value(s.joinDate), basicPay: Value(s.basicPay), bankEnc: Value(s.bankEnc), institutionId: Value(s.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<Staff>> watchStaff({required int institutionId}) => (_db.select(_db.staff)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_map).toList());
}
