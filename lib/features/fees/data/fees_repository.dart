import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/fees/domain/fee.dart';

/// Repository for fees (Module 15). Single write path;
/// mutations run in one `db.transaction`.
abstract class FeesRepository {
  Future<Result<List<FeeDue>, Failure>> listDues({
    required int institutionId,
    int? studentId,
  });

  Future<Result<List<FeeReceipt>, Failure>> listReceipts({
    required int institutionId,
    int? studentId,
  });

  Future<Result<int, Failure>> createReceipt(FeeReceipt receipt);

  Future<Result<void, Failure>> updateDue(int dueId, double amountPaid);

  Stream<List<FeeDue>> watchDues({
    required int institutionId,
  });
}

class FeesRepositoryImpl implements FeesRepository {
  FeesRepositoryImpl(this._db);

  final AppDatabase _db;

  FeeDue _mapDue(FeeDuesData row) => FeeDue(
        id: row.id,
        studentId: row.studentId,
        feeStructureId: row.feeStructureId,
        installmentNo: row.installmentNo ?? 0,
        dueDate: row.dueDate ?? DateTime.now(),
        amount: row.amount ?? 0,
        amountPaid: row.amountPaid,
        institutionId: row.institutionId ?? 0,
      );

  FeeReceipt _mapReceipt(FeeReceiptsData row) => FeeReceipt(
        id: row.id,
        studentId: row.studentId,
        feeHead: row.payMode,
        classId: 0,
        installmentNo: 0,
        dueDate: row.paidAt ?? DateTime.now(),
        amountPaid: row.amountPaid ?? 0,
        payMode: row.payMode,
        refNo: row.refNo,
        paidAt: row.paidAt ?? DateTime.now(),
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<FeeDue>, Failure>> listDues({
    required int institutionId,
    int? studentId,
  }) async {
    try {
      final sel = _db.select(_db.feeDues)
        ..where((t) => t.institutionId.equals(institutionId));
      if (studentId != null) {
        sel..where((t) => t.studentId.equals(studentId));
      }
      final rows = await sel.get();
      return Ok(rows.map(_mapDue).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<List<FeeReceipt>, Failure>> listReceipts({
    required int institutionId,
    int? studentId,
  }) async {
    try {
      final sel = _db.select(_db.feeReceipts)
        ..where((t) => t.institutionId.equals(institutionId));
      if (studentId != null) {
        sel..where((t) => t.studentId.equals(studentId));
      }
      final rows = await sel.get();
      return Ok(rows.map(_mapReceipt).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<int, Failure>> createReceipt(FeeReceipt receipt) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.feeReceipts).insert(
              FeeReceiptsCompanion(
                studentId: Value(receipt.studentId),
                feeDueId: const Value(0), // linked due set by caller context
                amountPaid: Value(receipt.amountPaid),
                paidAt: Value(receipt.paidAt),
                payMode: Value(receipt.payMode),
                refNo: Value(receipt.refNo),
                institutionId: Value(receipt.institutionId),
                createdBy: const Value(null),
                createdAt: Value(DateTime.now()),
                updatedAt: Value(DateTime.now()),
              ),
            );
        return Ok(id);
      } on Exception catch (e) {
        return Err(UnknownFailure(params: {'error': e.toString()}));
      }
    });
  }

  @override
  Future<Result<void, Failure>> updateDue(int dueId, double amountPaid) async {
    return _db.transaction(() async {
      try {
        await (_db.update(_db.feeDues)
              ..where((t) => t.id.equals(dueId)))
            .write(
              FeeDuesCompanion(
                id: Value(dueId),
                amountPaid: Value(amountPaid),
              ),
            );
        return const Ok(null);
      } on Exception catch (e) {
        return Err(UnknownFailure(params: {'error': e.toString()}));
      }
    });
  }

  @override
  Stream<List<FeeDue>> watchDues({
    required int institutionId,
  }) {
    return (_db.select(_db.feeDues)
      ..where((t) => t.institutionId.equals(institutionId))
      ).watch()
      .map((rows) => rows.map(_mapDue).toList());
  }
}
