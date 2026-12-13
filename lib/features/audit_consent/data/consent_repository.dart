import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/audit_consent/domain/consent.dart';

/// Repository for consents & audit logs (Module 3). Read-only for audit_logs
/// (auto-populated); consents are written via single write path.
abstract class ConsentRepository {
  Future<Result<List<Consent>, Failure>> listConsents({
    required int institutionId,
    int? studentId,
    String? status,
  });

  Future<Result<Consent, Failure>> getConsent(int id);

  Future<Result<int, Failure>> createConsent(Consent consent);

  Future<Result<void, Failure>> updateConsent(Consent consent);

  Stream<List<Consent>> watchConsents({
    required int institutionId,
  });

  /// Read-only audit log entries.
  Stream<List<Map<String, Object?>>> watchAuditLogs({
    required int institutionId,
    DateTime? from,
    DateTime? to,
  });
}

class ConsentRepositoryImpl implements ConsentRepository {
  ConsentRepositoryImpl(this._db);

  final AppDatabase _db;

  Consent _map(ConsentsData row) => Consent(
        id: row.id,
        studentId: row.studentId,
        guardianName: row.guardianName,
        purpose: row.purpose,
        status: row.status,
        consentDate: row.consentDate,
        proofFile: row.proofFile,
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<Consent>, Failure>> listConsents({
    required int institutionId,
    int? studentId,
    String? status,
  }) async {
    try {
      final sel = _db.select(_db.consents)
        ..where((t) => t.institutionId.equals(institutionId));
      if (studentId != null) {
        sel..where((t) => t.studentId.equals(studentId));
      }
      if (status != null && status.isNotEmpty) {
        sel..where((t) => t.status.equals(status));
      }
      final rows = await sel.get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<Consent, Failure>> getConsent(int id) async {
    try {
      final row = await (_db.select(_db.consents)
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
  Future<Result<int, Failure>> createConsent(Consent consent) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.consents).insert(
              ConsentsCompanion(
                studentId: Value(consent.studentId),
                guardianName: Value(consent.guardianName),
                purpose: Value(consent.purpose),
                status: Value(consent.status),
                consentDate: Value(consent.consentDate),
                proofFile: Value(consent.proofFile),
                institutionId: Value(consent.institutionId),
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
  Future<Result<void, Failure>> updateConsent(Consent consent) async {
    return _db.transaction(() async {
      try {
        await (_db.update(_db.consents)
              ..where((t) => t.id.equals(consent.id)))
            .write(
              ConsentsCompanion(
                id: Value(consent.id),
                studentId: Value(consent.studentId),
                guardianName: Value(consent.guardianName),
                purpose: Value(consent.purpose),
                status: Value(consent.status),
                consentDate: Value(consent.consentDate),
                proofFile: Value(consent.proofFile),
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
  Stream<List<Consent>> watchConsents({
    required int institutionId,
  }) {
    return (_db.select(_db.consents)
      ..where((t) => t.institutionId.equals(institutionId))
      ).watch()
      .map((rows) => rows.map(_map).toList());
  }

  @override
  Stream<List<Map<String, Object?>>> watchAuditLogs({
    required int institutionId,
    DateTime? from,
    DateTime? to,
  }) {
    var sel = _db.select(_db.auditLogs)
      ..where((t) => t.institutionId.equals(institutionId));
    if (from != null) {
      sel = sel..where((t) => t.createdAt.isBiggerOrEqualValue(from));
    }
    if (to != null) {
      sel = sel..where((t) => t.createdAt.isSmallerOrEqualValue(to));
    }
    return sel.watch().map((rows) => rows.map((r) => Map<String, Object?>.from(r.toJson())).toList());
  }
}
