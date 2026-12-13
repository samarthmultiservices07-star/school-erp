import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/institution_setup/domain/institution.dart';

/// Repository for institutions (Module 1). Single source of truth + single
/// write path; every mutation runs in one `db.transaction`.
abstract class InstitutionsRepository {
  Future<Result<List<Institution>, Failure>> listInstitutions({
    required int institutionId,
    String? query,
  });

  Future<Result<Institution, Failure>> getInstitution(int id);

  Future<Result<int, Failure>> createInstitution(Institution institution);

  Future<Result<void, Failure>> updateInstitution(Institution institution);

  Stream<List<Institution>> watchInstitutions({
    required int institutionId,
  });
}

class InstitutionsRepositoryImpl implements InstitutionsRepository {
  InstitutionsRepositoryImpl(this._db);

  final AppDatabase _db;

  Institution _map(InstitutionsData row) => Institution(
        id: row.id,
        name: row.name,
        type: row.type,
        regCode: row.regCode,
        board: row.board,
        address: row.address,
        phone: row.phone,
        yearName: row.yearName,
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<Institution>, Failure>> listInstitutions({
    required int institutionId,
    String? query,
  }) async {
    try {
      final sel = _db.select(_db.institutions)
        ..where((t) => t.institutionId.equals(institutionId));
      if (query != null && query.isNotEmpty) {
        sel..where((t) => t.name.contains(query));
      }
      final rows = await sel.get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<Institution, Failure>> getInstitution(int id) async {
    try {
      final row = await (_db.select(_db.institutions)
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
  Future<Result<int, Failure>> createInstitution(Institution institution) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.institutions).insert(
              InstitutionsCompanion(
                name: Value(institution.name),
                type: Value(institution.type),
                regCode: Value(institution.regCode),
                board: Value(institution.board),
                address: Value(institution.address),
                phone: Value(institution.phone),
                yearName: Value(institution.yearName),
                institutionId: Value(institution.institutionId),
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
  Future<Result<void, Failure>> updateInstitution(Institution institution) async {
    return _db.transaction(() async {
      try {
        await (_db.update(_db.institutions)
              ..where((t) => t.id.equals(institution.id)))
            .write(
              InstitutionsCompanion(
                id: Value(institution.id),
                name: Value(institution.name),
                type: Value(institution.type),
                regCode: Value(institution.regCode),
                board: Value(institution.board),
                address: Value(institution.address),
                phone: Value(institution.phone),
                yearName: Value(institution.yearName),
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
  Stream<List<Institution>> watchInstitutions({
    required int institutionId,
  }) {
    return (_db.select(_db.institutions)
      ..where((t) => t.institutionId.equals(institutionId))
      ).watch()
      .map((rows) => rows.map(_map).toList());
  }
}
