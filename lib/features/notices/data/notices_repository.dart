import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/notices/domain/notice.dart';

abstract class NoticesRepository {
  Future<Result<List<Notice>, Failure>> listNotices({required int institutionId});
  Future<Result<int, Failure>> createNotice(Notice n);
  Stream<List<Notice>> watchNotices({required int institutionId});
}

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl(this._db); final AppDatabase _db;
  Notice _map(NoticesData r) => Notice(id: r.id, title: r.title, body: r.body, sendAt: r.sendAt, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<Notice>, Failure>> listNotices({required int institutionId}) async {
    try { final rows = await (_db.select(_db.notices)..where((t)=>t.institutionId.equals(institutionId))..orderBy([(t)=>OrderingTerm.desc(t.sendAt)])).get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createNotice(Notice n) async => _db.transaction(() async { try { final id = await _db.into(_db.notices).insert(NoticesCompanion(title: Value(n.title), body: Value(n.body), sendAt: Value(n.sendAt), institutionId: Value(n.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<Notice>> watchNotices({required int institutionId}) => (_db.select(_db.notices)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_map).toList());
}
