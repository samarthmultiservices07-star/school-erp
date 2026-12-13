import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/scholarship/domain/scholarship.dart';

/// Repository for scholarships (Module 16). Single write path;
/// mutations run in one `db.transaction`.
abstract class ScholarshipsRepository {
  Future<Result<List<Scholarship>, Failure>> listSchemes({
    required int institutionId,
    String? query,
  });

  Future<Result<Scholarship, Failure>> getScheme(int id);

  Future<Result<int, Failure>> createScheme(Scholarship scheme);

  Future<Result<List<ScholarshipApplication>, Failure>> listApplications({
    required int institutionId,
    int? studentId,
    String? status,
  });

  Future<Result<ScholarshipApplication, Failure>> getApplication(int id);

  Future<Result<int, Failure>> createApplication(ScholarshipApplication app);

  Future<Result<void, Failure>> updateApplicationStatus(
    int applicationId,
    String status,
  );

  Stream<List<Scholarship>> watchSchemes({
    required int institutionId,
  });
}

class ScholarshipsRepositoryImpl implements ScholarshipsRepository {
  ScholarshipsRepositoryImpl(this._db);

  final AppDatabase _db;

  Scholarship _map(ScholarshipsData row) => Scholarship(
        id: row.id,
        schemeName: row.schemeName,
        amount: row.amount,
        institutionId: row.institutionId ?? 0,
      );

  ScholarshipApplication _mapApp(ScholarshipApplicationsData row) =>
      ScholarshipApplication(
        id: row.id,
        studentId: row.studentId,
        scholarshipId: row.scholarshipId,
        portalRef: row.portalRef,
        amount: row.amount,
        documents: row.documents,
        status: row.status,
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<Scholarship>, Failure>> listSchemes({
    required int institutionId,
    String? query,
  }) async {
    try {
      final sel = _db.select(_db.scholarships)
        ..where((t) => t.institutionId.equals(institutionId));
      if (query != null && query.isNotEmpty) {
        sel..where((t) => t.schemeName.contains(query));
      }
      final rows = await sel.get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<Scholarship, Failure>> getScheme(int id) async {
    try {
      final row = await (_db.select(_db.scholarships)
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
  Future<Result<int, Failure>> createScheme(Scholarship scheme) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.scholarships).insert(
              ScholarshipsCompanion(
                schemeName: Value(scheme.schemeName),
                amount: Value(scheme.amount),
                institutionId: Value(scheme.institutionId),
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
  Future<Result<List<ScholarshipApplication>, Failure>> listApplications({
    required int institutionId,
    int? studentId,
    String? status,
  }) async {
    try {
      final sel = _db.select(_db.scholarshipApplications)
        ..where((t) => t.institutionId.equals(institutionId));
      if (studentId != null) {
        sel..where((t) => t.studentId.equals(studentId));
      }
      if (status != null && status.isNotEmpty) {
        sel..where((t) => t.status.equals(status));
      }
      final rows = await sel.get();
      return Ok(rows.map(_mapApp).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<ScholarshipApplication, Failure>> getApplication(int id) async {
    try {
      final row = await (_db.select(_db.scholarshipApplications)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (row == null) {
        return Err(NotFoundFailure(params: {'id': id}));
      }
      return Ok(_mapApp(row));
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<int, Failure>> createApplication(
    ScholarshipApplication app,
  ) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.scholarshipApplications).insert(
              ScholarshipApplicationsCompanion(
                studentId: Value(app.studentId),
                scholarshipId: Value(app.scholarshipId),
                portalRef: Value(app.portalRef),
                amount: Value(app.amount),
                documents: Value(app.documents),
                status: Value(app.status),
                institutionId: Value(app.institutionId),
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
  Future<Result<void, Failure>> updateApplicationStatus(
    int applicationId,
    String status,
  ) async {
    return _db.transaction(() async {
      try {
        await (_db.update(_db.scholarshipApplications)
              ..where((t) => t.id.equals(applicationId)))
            .write(
              ScholarshipApplicationsCompanion(
                id: Value(applicationId),
                status: Value(status),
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
  Stream<List<Scholarship>> watchSchemes({
    required int institutionId,
  }) {
    return _db.select(_db.scholarships)
      ..where((t) => t.institutionId.equals(institutionId))
      ..watch()
      .map((rows) => rows.map(_map).toList());
  }
}
