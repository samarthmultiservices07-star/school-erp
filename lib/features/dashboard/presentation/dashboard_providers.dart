import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/dashboard/data/dashboard_repository.dart';
import 'package:school_erp/features/dashboard/domain/dashboard.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DashboardRepositoryImpl(db);
});

class DashboardNotifier extends StateNotifier<AsyncValue<List<SavedReport>>> {
  DashboardNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final DashboardRepository _repo;
  int _inst = 0;

  Future<void> load({int institutionId = 0}) async {
    _inst = institutionId;
    state = const AsyncValue.loading();
    final r = await _repo.listReports(institutionId: institutionId);
    state = r.when(
      ok: (reports) => AsyncValue.data(reports),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _inst);
}

final dashboardNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      DashboardNotifier,
      AsyncValue<List<SavedReport>>,
      int
    >(
  (ref, institutionId) => DashboardNotifier(
    ref.read(dashboardRepositoryProvider),
  )..load(institutionId: institutionId),
);
