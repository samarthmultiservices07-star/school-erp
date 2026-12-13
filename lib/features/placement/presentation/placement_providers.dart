import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart' hide Alumni;
import 'package:school_erp/features/placement/data/placement_repository.dart';
import 'package:school_erp/features/placement/domain/placement.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final placementRepositoryProvider = Provider<PlacementRepository>((ref) { final db = ref.watch(appDatabaseProvider); return PlacementRepositoryImpl(db); });

class PlacementNotifier extends StateNotifier<AsyncValue<List<PlacementDrive>>> {
  PlacementNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final PlacementRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listDrives(institutionId: institutionId); state = r.when(ok: (d) => AsyncValue.data(d), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final placementNotifierProvider = StateNotifierProvider.autoDispose.family<PlacementNotifier, AsyncValue<List<PlacementDrive>>, int>((ref, inst) => PlacementNotifier(ref.read(placementRepositoryProvider))..load(institutionId: inst));
