import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/portal/data/portal_repository.dart';
import 'package:school_erp/features/portal/domain/portal.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final portalRepositoryProvider = Provider<PortalRepository>((ref) { final db = ref.watch(appDatabaseProvider); return PortalRepositoryImpl(db); });

class PortalNotifier extends StateNotifier<AsyncValue<List<PortalRequest>>> {
  PortalNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final PortalRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0, int? studentId}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listRequests(institutionId: institutionId, studentId: studentId); state = r.when(ok: (p) => AsyncValue.data(p), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final portalNotifierProvider = StateNotifierProvider.autoDispose.family<PortalNotifier, AsyncValue<List<PortalRequest>>, int>((ref, inst) => PortalNotifier(ref.read(portalRepositoryProvider))..load(institutionId: inst));
