import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/portal/domain/portal.dart';

abstract class PortalRepository {
  Future<Result<List<PortalRequest>, Failure>> listRequests({required int institutionId, int? studentId});
  Future<Result<int, Failure>> createRequest(PortalRequest r);
  Stream<List<PortalRequest>> watchRequests({required int institutionId});
}

class PortalRepositoryImpl implements PortalRepository {
  PortalRepositoryImpl(this._db); final AppDatabase _db;
  PortalRequest _map(PortalRequestsData r) => PortalRequest(id: r.id, requestType: r.requestType, studentId: r.studentId, fromDate: r.fromDate, toDate: r.toDate, details: r.details, attachment: r.attachment, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<PortalRequest>, Failure>> listRequests({required int institutionId, int? studentId}) async {
    try { final sel = _db.select(_db.portalRequests)..where((t)=>t.institutionId.equals(institutionId)); if (studentId != null) sel..where((t)=>t.studentId.equals(studentId)); final rows = await sel.get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createRequest(PortalRequest r) async => _db.transaction(() async { try { final id = await _db.into(_db.portalRequests).insert(PortalRequestsCompanion(studentId: Value(r.studentId), requestType: Value(r.requestType), fromDate: Value(r.fromDate), toDate: Value(r.toDate), details: Value(r.details), attachment: Value(r.attachment), institutionId: Value(r.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<PortalRequest>> watchRequests({required int institutionId}) => (_db.select(_db.portalRequests)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_map).toList());
}
