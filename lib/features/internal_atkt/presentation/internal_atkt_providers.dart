import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/internal_atkt/data/internal_atkt_repository.dart';
import 'package:school_erp/features/internal_atkt/domain/assessment.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final internalAtktRepositoryProvider = Provider<InternalAtktRepository>((ref) { final db = ref.watch(appDatabaseProvider); return InternalAtktRepositoryImpl(db); });

class InternalAtktNotifier extends StateNotifier<AsyncValue<List<Assessment>>> {
  InternalAtktNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final InternalAtktRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listAssessments(institutionId: institutionId); state = r.when(ok: (a) => AsyncValue.data(a), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final internalAtktNotifierProvider = StateNotifierProvider.autoDispose.family<InternalAtktNotifier, AsyncValue<List<Assessment>>, int>((ref, inst) => InternalAtktNotifier(ref.read(internalAtktRepositoryProvider))..load(institutionId: inst));
