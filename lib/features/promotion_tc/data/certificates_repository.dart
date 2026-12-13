import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/promotion_tc/domain/certificate.dart';

/// Repository for certificates (Module 7). Single write path;
/// mutations run in one `db.transaction`.
abstract class CertificatesRepository {
  Future<Result<List<Certificate>, Failure>> listCertificates({
    required int institutionId,
    int? studentId,
    String? certType,
  });

  Future<Result<Certificate, Failure>> getCertificate(int id);

  Future<Result<int, Failure>> createCertificate(Certificate certificate);

  Future<Result<void, Failure>> updateCertificate(Certificate certificate);

  Stream<List<Certificate>> watchCertificates({
    required int institutionId,
  });
}

class CertificatesRepositoryImpl implements CertificatesRepository {
  CertificatesRepositoryImpl(this._db);

  final AppDatabase _db;

  Certificate _map(CertificatesData row) => Certificate(
        id: row.id,
        studentId: row.studentId,
        certType: row.certType,
        certNo: row.certNo,
        issueDate: row.issueDate ?? DateTime.now(),
        reason: row.reason,
        nextClassId: row.nextClassId,
        institutionId: row.institutionId ?? 0,
      );

  @override
  Future<Result<List<Certificate>, Failure>> listCertificates({
    required int institutionId,
    int? studentId,
    String? certType,
  }) async {
    try {
      final sel = _db.select(_db.certificates)
        ..where((t) => t.institutionId.equals(institutionId));
      if (studentId != null) {
        sel..where((t) => t.studentId.equals(studentId));
      }
      if (certType != null && certType.isNotEmpty) {
        sel..where((t) => t.certType.equals(certType));
      }
      final rows = await sel.get();
      return Ok(rows.map(_map).toList());
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<Certificate, Failure>> getCertificate(int id) async {
    try {
      final row = await (_db.select(_db.certificates)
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
  Future<Result<int, Failure>> createCertificate(Certificate certificate) async {
    return _db.transaction(() async {
      try {
        final id = await _db.into(_db.certificates).insert(
              CertificatesCompanion(
                studentId: Value(certificate.studentId),
                certType: Value(certificate.certType),
                certNo: Value(certificate.certNo),
                issueDate: Value(certificate.issueDate),
                reason: Value(certificate.reason),
                nextClassId: Value(certificate.nextClassId),
                institutionId: Value(certificate.institutionId),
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
  Future<Result<void, Failure>> updateCertificate(Certificate certificate) async {
    return _db.transaction(() async {
      try {
        await (_db.update(_db.certificates)
              ..where((t) => t.id.equals(certificate.id)))
            .write(
              CertificatesCompanion(
                id: Value(certificate.id),
                studentId: Value(certificate.studentId),
                certType: Value(certificate.certType),
                certNo: Value(certificate.certNo),
                issueDate: Value(certificate.issueDate),
                reason: Value(certificate.reason),
                nextClassId: Value(certificate.nextClassId),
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
  Stream<List<Certificate>> watchCertificates({
    required int institutionId,
  }) {
    return (_db.select(_db.certificates)
      ..where((t) => t.institutionId.equals(institutionId))
      ).watch()
      .map((rows) => rows.map(_map).toList());
  }
}
