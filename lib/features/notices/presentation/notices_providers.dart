import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/notices/data/notices_repository.dart';
import 'package:school_erp/features/notices/domain/notice.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final noticesRepositoryProvider = Provider<NoticesRepository>((ref) { final db = ref.watch(appDatabaseProvider); return NoticesRepositoryImpl(db); });

class NoticesNotifier extends StateNotifier<AsyncValue<List<Notice>>> {
  NoticesNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final NoticesRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listNotices(institutionId: institutionId); state = r.when(ok: (n) => AsyncValue.data(n), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final noticesNotifierProvider = StateNotifierProvider.autoDispose.family<NoticesNotifier, AsyncValue<List<Notice>>, int>((ref, inst) => NoticesNotifier(ref.read(noticesRepositoryProvider))..load(institutionId: inst));
