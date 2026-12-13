import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/courses_semesters/data/courses_repository.dart';
import 'package:school_erp/features/courses_semesters/domain/course.dart';
import 'package:school_erp/core/providers/app_providers.dart';

final coursesRepositoryProvider = Provider<CoursesRepository>((ref) { final db = ref.watch(appDatabaseProvider); return CoursesRepositoryImpl(db); });

class CoursesNotifier extends StateNotifier<AsyncValue<List<Course>>> {
  CoursesNotifier(this._repo) : super(const AsyncValue.loading()) { load(); }
  final CoursesRepository _repo; int _inst = 0;
  Future<void> load({int institutionId = 0}) async { _inst = institutionId; state = const AsyncValue.loading(); final r = await _repo.listCourses(institutionId: institutionId); state = r.when(ok: (c) => AsyncValue.data(c), err: (f) => AsyncValue.error(f, StackTrace.current)); }
  Future<void> refresh() => load(institutionId: _inst);
}
final coursesNotifierProvider = StateNotifierProvider.autoDispose.family<CoursesNotifier, AsyncValue<List<Course>>, int>((ref, inst) => CoursesNotifier(ref.read(coursesRepositoryProvider))..load(institutionId: inst));
