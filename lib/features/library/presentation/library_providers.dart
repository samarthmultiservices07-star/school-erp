import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/library/data/library_repository.dart';
import 'package:school_erp/features/library/domain/library.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final libraryRepositoryProvider = Provider<LibraryRepository>((ref) { final db = ref.watch(appDatabaseProvider); return LibraryRepositoryImpl(db); });

class LibraryNotifier extends StateNotifier<AsyncValue<List<Book>>> {
  LibraryNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final LibraryRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listBooks(institutionId: institutionId); state = r.when(ok: (b) => AsyncValue.data(b), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final libraryNotifierProvider = StateNotifierProvider.autoDispose.family<LibraryNotifier, AsyncValue<List<Book>>, int>((ref, inst) => LibraryNotifier(ref.read(libraryRepositoryProvider))..load(institutionId: inst));
