import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/transport/data/transport_repository.dart';
import 'package:school_erp/features/transport/domain/transport.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final transportRepositoryProvider = Provider<TransportRepository>((ref) { final db = ref.watch(appDatabaseProvider); return TransportRepositoryImpl(db); });

class TransportNotifier extends StateNotifier<AsyncValue<List<Vehicle>>> {
  TransportNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final TransportRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listVehicles(institutionId: institutionId); state = r.when(ok: (v) => AsyncValue.data(v), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final transportNotifierProvider = StateNotifierProvider.autoDispose.family<TransportNotifier, AsyncValue<List<Vehicle>>, int>((ref, inst) => TransportNotifier(ref.read(transportRepositoryProvider))..load(institutionId: inst));
