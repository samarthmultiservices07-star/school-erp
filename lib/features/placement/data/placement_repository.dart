import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart' hide Alumni;
import 'package:school_erp/features/placement/domain/placement.dart';

abstract class PlacementRepository {
  Future<Result<List<PlacementDrive>, Failure>> listDrives({required int institutionId});
  Future<Result<List<PlacementApplication>, Failure>> listApplications({required int institutionId});
  Future<Result<List<Alumni>, Failure>> listAlumni({required int institutionId});
  Future<Result<int, Failure>> createDrive(PlacementDrive d);
  Stream<List<PlacementDrive>> watchDrives({required int institutionId});
}

class PlacementRepositoryImpl implements PlacementRepository {
  PlacementRepositoryImpl(this._db); final AppDatabase _db;
  PlacementDrive _map(PlacementDrivesData r) => PlacementDrive(id: r.id, companyName: r.companyName, jobRole: r.jobRole, eligibility: r.eligibility, driveDate: r.driveDate, packageLpa: r.packageLpa, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<PlacementDrive>, Failure>> listDrives({required int institutionId}) async {
    try { final rows = await (_db.select(_db.placementDrives)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<PlacementApplication>, Failure>> listApplications({required int institutionId}) async {
    try { final rows = await (_db.select(_db.placementApplications)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map((r) => PlacementApplication(id: r.id, studentId: r.studentId, driveId: r.driveId, status: r.status, institutionId: r.institutionId ?? 0)).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<Alumni>, Failure>> listAlumni({required int institutionId}) async {
    try { final rows = await (_db.select(_db.alumni)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map((r) => Alumni(id: r.id, studentId: r.studentId, companyName: r.companyName, jobRole: r.jobRole, institutionId: r.institutionId ?? 0)).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createDrive(PlacementDrive d) async => _db.transaction(() async { try { final id = await _db.into(_db.placementDrives).insert(PlacementDrivesCompanion(companyName: Value(d.companyName), jobRole: Value(d.jobRole), eligibility: Value(d.eligibility), driveDate: Value(d.driveDate), packageLpa: Value(d.packageLpa), institutionId: Value(d.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<PlacementDrive>> watchDrives({required int institutionId}) => (_db.select(_db.placementDrives)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_map).toList());
}
