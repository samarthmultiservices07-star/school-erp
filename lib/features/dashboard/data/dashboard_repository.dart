import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/dashboard/domain/dashboard.dart';

abstract class DashboardRepository {
  Future<Result<List<SavedReport>, Failure>> listReports({
    required int institutionId,
  });
}

class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRepositoryImpl(this._db);

  final AppDatabase _db;

  SavedReport _map(SavedReportsData row) => SavedReport(
        id: row.id,
        reportType: row.reportType,
        format: row.format,
        fromDate: row.fromDate,
        toDate: row.toDate,
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<SavedReport>, Failure>> listReports({
    required int institutionId,
  }) async {
    try {
      final rows = await (_db.select(_db.savedReports)
            ..where((t) => t.institutionId.equals(institutionId)))
          .get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }
}
