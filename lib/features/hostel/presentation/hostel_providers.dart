import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/hostel/data/hostel_repository.dart';
import 'package:school_erp/features/hostel/domain/hostel.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final hostelRepositoryProvider = Provider<HostelRepository>((ref) { final db = ref.watch(appDatabaseProvider); return HostelRepositoryImpl(db); });

class HostelNotifier extends StateNotifier<AsyncValue<List<Room>>> {
  HostelNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final HostelRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listRooms(institutionId: institutionId); state = r.when(ok: (r) => AsyncValue.data(r), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final hostelNotifierProvider = StateNotifierProvider.autoDispose.family<HostelNotifier, AsyncValue<List<Room>>, int>((ref, inst) => HostelNotifier(ref.read(hostelRepositoryProvider))..load(institutionId: inst));
