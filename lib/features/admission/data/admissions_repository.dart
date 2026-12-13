import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/admission/domain/admission.dart';

/// Repository for admissions (Module 4). Single source of truth + single write
/// path; every mutation runs in one `db.transaction`.
abstract class AdmissionsRepository {
  Future<Result<List<Admission>, Failure>> listAdmissions({
    required int institutionId,
    String? status,
    String? query,
  });

  Future<Result<Admission, Failure>> getAdmission(int id);

  Future<Result<int, Failure>> createAdmission(Admission admission);

  Future<Result<void, Failure>> updateAdmission(Admission admission);

  Stream<List<Admission>> watchAdmissions({
    required int institutionId,
  });
}

class AdmissionsRepositoryImpl implements AdmissionsRepository {
  AdmissionsRepositoryImpl(this._db);

  final AppDatabase _db;

  Admission _map(AdmissionsData row) => Admission(
        id: row.id,
        applicantName: row.applicantName,
        dob: row.dob,
        classId: row.classId,
        guardianPhone: row.guardianPhone,
        admissionType: row.admissionType,
        category: row.category,
        previousSchool: row.previousSchool,
        tcStatus: row.tcStatus,
        status: row.status,
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<Admission>, Failure>> listAdmissions({
    required int institutionId,
    String? status,
    String? query,
  }) async {
    try {
      final sel = _db.select(_db.admissions)
        ..where((t) => t.institutionId.equals(institutionId));
      if (status != null && status.isNotEmpty) {
        sel..where((t) => t.status.equals(status));
      }
      if (query != null && query.isNotEmpty) {
        sel..where((t) => t.applicantName.contains(query));
      }
      final rows = await sel.get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<Admission, Failure>> getAdmission(int id) async {
    try {
      final row = await (_db.select(_db.admissions)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (row == null) {
        return Err(NotFoundFailure(params: {'id': id}));
      }
      return Ok(_map(row));
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<int, Failure>> createAdmission(Admission admission) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.admissions).insert(
              AdmissionsCompanion(
                applicantName: Value(admission.applicantName),
                dob: Value(admission.dob),
                classId: Value(admission.classId),
                guardianPhone: Value(admission.guardianPhone),
                admissionType: Value(admission.admissionType),
                category: Value(admission.category),
                previousSchool: Value(admission.previousSchool),
                tcStatus: Value(admission.tcStatus),
                status: Value(admission.status),
                institutionId: Value(admission.institutionId),
                createdBy: const Value(null),
                createdAt: Value(DateTime.now()),
                updatedAt: Value(DateTime.now()),
              ),
            );
        return Ok(id);
      } on Exception catch (e) {
        return Err(UnknownFailure(params: {'error': e.toString()}));
      }
    });
  }

  @override
  Future<Result<void, Failure>> updateAdmission(Admission admission) async {
    return _db.transaction(() async {
      try {
        await (_db.update(_db.admissions)
              ..where((t) => t.id.equals(admission.id)))
            .write(
              AdmissionsCompanion(
                id: Value(admission.id),
                applicantName: Value(admission.applicantName),
                dob: Value(admission.dob),
                classId: Value(admission.classId),
                guardianPhone: Value(admission.guardianPhone),
                admissionType: Value(admission.admissionType),
                category: Value(admission.category),
                previousSchool: Value(admission.previousSchool),
                tcStatus: Value(admission.tcStatus),
                status: Value(admission.status),
                updatedAt: Value(DateTime.now()),
              ),
            );
        return const Ok(null);
      } on Exception catch (e) {
        return Err(UnknownFailure(params: {'error': e.toString()}));
      }
    });
  }

  @override
  Stream<List<Admission>> watchAdmissions({
    required int institutionId,
  }) {
    return (_db.select(_db.admissions)
      ..where((t) => t.institutionId.equals(institutionId))
      ).watch()
      .map((rows) => rows.map(_map).toList());
  }
}
