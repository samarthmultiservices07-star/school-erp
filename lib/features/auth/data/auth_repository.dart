import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/auth/domain/user.dart';

/// Single write-path / read repository for authentication.
abstract class AuthRepository {
  Future<Result<User, Failure>> login(String phone, String password);
  User? get currentUser;
  Future<void> logout();
  Stream<User?> get authStateChanges;
}

/// Live implementation backed by Drift.
class AuthRepositoryStub implements AuthRepository {
  AuthRepositoryStub(this._db);
  final AppDatabase _db;

  @override
  Future<Result<User, Failure>> login(String phone, String password) async {
    try {
      final row = await (_db.select(_db.users)
            ..where((t) => t.phone.equals(phone)))
          .getSingleOrNull();
      if (row == null) {
        return Err(NotFoundFailure(params: {'phone': phone}));
      }
      // TODO: verify password hash
      return Ok(User(
        id: row.id,
        fullName: row.fullName,
        phone: row.phone,
        email: row.email,
        roleId: row.roleId,
        institutionId: row.institutionId ?? 0,
      ));
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  User? get currentUser => null;

  @override
  Future<void> logout() => Future.value();

  @override
  Stream<User?> get authStateChanges => Stream.value(null);
}
