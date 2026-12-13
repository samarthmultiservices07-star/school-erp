import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/promotion_tc/data/certificates_repository.dart';
import 'package:school_erp/features/promotion_tc/domain/certificate.dart';
import 'package:school_erp/core/providers/app_providers.dart';

/// Repository provider — real impl wired via ProviderScope override.
final certificatesRepositoryProvider = Provider<CertificatesRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return CertificatesRepositoryImpl(db);
});

/// Notifier for the certificates list screen.
class CertificatesNotifier extends StateNotifier<AsyncValue<List<Certificate>>> {
  CertificatesNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  final CertificatesRepository _repo;
  int _institutionId = 0;

  Future<void> load({
    int institutionId = 0,
    int? studentId,
    String? certType,
  }) async {
    _institutionId = institutionId;
    state = const AsyncValue.loading();
    final result = await _repo.listCertificates(
      institutionId: institutionId,
      studentId: studentId,
      certType: certType,
    );
    state = result.when(
      ok: (certs) => AsyncValue.data(certs),
      err: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }

  Future<void> refresh() => load(institutionId: _institutionId);
}

final certificatesNotifierProvider =
    StateNotifierProvider.autoDispose.family<
      CertificatesNotifier,
      AsyncValue<List<Certificate>>,
      int
    >(
  (ref, institutionId) => CertificatesNotifier(
    ref.read(certificatesRepositoryProvider),
  )..load(institutionId: institutionId),
);
