import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/fees/data/fees_repository.dart';
import 'package:school_erp/features/fees/domain/fee.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final feesRepositoryProvider = Provider<FeesRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return FeesRepositoryImpl(db);
});

/// Notifier for the dues list screen.
class DuesNotifier extends StateNotifier<AsyncValue<List<FeeDue>>> {
  DuesNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final FeesRepository _repo;
  int _institutionId = 0;

  Future<void> load({int institutionId = 0, int? studentId}) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listDues(
      institutionId: institutionId,
      studentId: studentId,
    );
    state = result.when(
      ok: (dues) => AsyncValue.data(dues),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final duesNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      DuesNotifier,
      AsyncValue<List<FeeDue>>,
      int
    >(
  (ref, institutionId) => DuesNotifier(
    ref.read(feesRepositoryProvider),
  )..load(institutionId: institutionId),
);

/// Notifier for the receipts list screen.
class ReceiptsNotifier extends StateNotifier<AsyncValue<List<FeeReceipt>>> {
  ReceiptsNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final FeesRepository _repo;
  int _institutionId = 0;

  Future<void> load({int institutionId = 0, int? studentId}) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listReceipts(
      institutionId: institutionId,
      studentId: studentId,
    );
    state = result.when(
      ok: (receipts) => AsyncValue.data(receipts),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final receiptsNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      ReceiptsNotifier,
      AsyncValue<List<FeeReceipt>>,
      int
    >(
  (ref, institutionId) => ReceiptsNotifier(
    ref.read(feesRepositoryProvider),
  )..load(institutionId: institutionId),
);
