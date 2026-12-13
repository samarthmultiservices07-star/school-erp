import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/accounting/data/accounting_repository.dart';
import 'package:school_erp/features/accounting/domain/accounting.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final accountingRepositoryProvider = Provider<AccountingRepository>((ref) { final db = ref.watch(appDatabaseProvider); return AccountingRepositoryImpl(db); });

class VouchersNotifier extends StateNotifier<AsyncValue<List<Voucher>>> {
  VouchersNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final AccountingRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listVouchers(institutionId: institutionId); state = r.when(ok: (v) => AsyncValue.data(v), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final vouchersNotifierProvider = StateNotifierProvider.autoDispose.family<VouchersNotifier, AsyncValue<List<Voucher>>, int>((ref, inst) => VouchersNotifier(ref.read(accountingRepositoryProvider))..load(institutionId: inst));
