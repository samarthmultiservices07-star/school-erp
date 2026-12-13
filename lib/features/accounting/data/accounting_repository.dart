import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/accounting/domain/accounting.dart';

abstract class AccountingRepository {
  Future<Result<List<Ledger>, Failure>> listLedgers({required int institutionId});
  Future<Result<List<Voucher>, Failure>> listVouchers({required int institutionId});
  Future<Result<int, Failure>> createVoucher(Voucher voucher, List<VoucherLine> lines);
  Stream<List<Voucher>> watchVouchers({required int institutionId});
}

class AccountingRepositoryImpl implements AccountingRepository {
  AccountingRepositoryImpl(this._db); final AppDatabase _db;
  Ledger _map(LedgersData r) => Ledger(id: r.id, name: r.name, institutionId: r.institutionId ?? 0);
  Voucher _mapV(VouchersData r) => Voucher(id: r.id, voucherType: r.voucherType, voucherDate: r.voucherDate ?? DateTime.now(), narration: r.narration, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<Ledger>, Failure>> listLedgers({required int institutionId}) async {
    try { final rows = await (_db.select(_db.ledgers)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<Voucher>, Failure>> listVouchers({required int institutionId}) async {
    try { final rows = await (_db.select(_db.vouchers)..where((t)=>t.institutionId.equals(institutionId))..orderBy([(t)=>OrderingTerm.desc(t.voucherDate)])).get(); return Ok(rows.map(_mapV).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createVoucher(Voucher voucher, List<VoucherLine> lines) async => _db.transaction(() async { try { final id = await _db.into(_db.vouchers).insert(VouchersCompanion(voucherType: Value(voucher.voucherType), voucherDate: Value(voucher.voucherDate), narration: Value(voucher.narration), institutionId: Value(voucher.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); for (final l in lines) { await _db.into(_db.voucherLines).insert(VoucherLinesCompanion(voucherId: Value(id), ledgerId: Value(l.ledgerId), debit: Value(l.debit), credit: Value(l.credit))); } return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<Voucher>> watchVouchers({required int institutionId}) => (_db.select(_db.vouchers)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_mapV).toList());
}
