import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart' hide Staff;
import 'package:school_erp/features/staff/data/staff_repository.dart';
import 'package:school_erp/features/staff/domain/staff.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final staffRepositoryProvider = Provider<StaffRepository>((ref) { final db = ref.watch(appDatabaseProvider); return StaffRepositoryImpl(db); });

class StaffNotifier extends StateNotifier<AsyncValue<List<Staff>>> {
  StaffNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final StaffRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listStaff(institutionId: institutionId); state = r.when(ok: (s) => AsyncValue.data(s), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final staffNotifierProvider = StateNotifierProvider.autoDispose.family<StaffNotifier, AsyncValue<List<Staff>>, int>((ref, inst) => StaffNotifier(ref.read(staffRepositoryProvider))..load(institutionId: inst));
