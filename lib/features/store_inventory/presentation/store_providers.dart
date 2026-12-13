import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/store_inventory/data/store_repository.dart';
import 'package:school_erp/features/store_inventory/domain/store.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final storeRepositoryProvider = Provider<StoreRepository>((ref) { final db = ref.watch(appDatabaseProvider); return StoreRepositoryImpl(db); });

class StoreNotifier extends StateNotifier<AsyncValue<List<Item>>> {
  StoreNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final StoreRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listItems(institutionId: institutionId); state = r.when(ok: (i) => AsyncValue.data(i), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final storeNotifierProvider = StateNotifierProvider.autoDispose.family<StoreNotifier, AsyncValue<List<Item>>, int>((ref, inst) => StoreNotifier(ref.read(storeRepositoryProvider))..load(institutionId: inst));
