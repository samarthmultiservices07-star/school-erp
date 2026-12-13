import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/auth/data/secret_hash.dart';
import 'package:school_erp/features/auth/domain/auth_session.dart';
import 'package:school_erp/features/auth/domain/user.dart';

String authFailureText(Failure failure) {
  switch (failure.code) {
    case 'phone-taken':
      return 'An account with this mobile already exists.';
    case 'not-found':
      return 'No account found for this mobile number.';
    case 'unauthorized':
      return 'Wrong password.';
    case 'validation':
      return failure.params['message'] as String? ??
          'Check the form and try again.';
    default:
      return 'Something went wrong. Try again.';
  }
}

/// Single write-path for signup, login, PIN, and school setup.
abstract class AuthRepository {
  Future<void> ensureReady();
  Future<AuthSession?> currentSession();
  Future<Result<AuthSession, Failure>> signup({
    required String fullName,
    required String phone,
    required String password,
  });
  Future<Result<AuthSession, Failure>> login(String phone, String password);
  Future<Result<AuthSession, Failure>> setPin({
    required int userId,
    required String pin,
  });
  Future<Result<AuthSession, Failure>> completeOnboarding({
    required int userId,
    required String schoolName,
    required String schoolType,
    String? board,
    String? address,
    String? phone,
    required String yearName,
  });
  User? get currentUser;
  Future<void> logout();
  Stream<User?> get authStateChanges;
}

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._db);
  final AppDatabase _db;
  Future<void>? _ready;
  User? _cached;

  @override
  Future<void> ensureReady() => _ready ??= _ensure();

  Future<void> _ensure() async {
    await _db.customStatement('''
      CREATE TABLE IF NOT EXISTS app_session (
        id INTEGER PRIMARY KEY CHECK (id = 1),
        user_id INTEGER NOT NULL
      )
    ''');
    try {
      await _db.customStatement('ALTER TABLE users ADD COLUMN pin_hash TEXT');
    } catch (_) {
      // Column already exists.
    }
  }

  @override
  User? get currentUser => _cached;

  @override
  Stream<User?> get authStateChanges => Stream.value(_cached);

  @override
  Future<AuthSession?> currentSession() async {
    await ensureReady();
    final rows = await _db.customSelect('''
      SELECT u.id, u.full_name, u.phone, u.email, u.role_id, u.institution_id,
             u.pin_hash, i.name AS institution_name
      FROM app_session s
      JOIN users u ON u.id = s.user_id
      LEFT JOIN institutions i ON i.id = u.institution_id
      WHERE s.id = 1
    ''').get();
    if (rows.isEmpty) {
      _cached = null;
      return null;
    }
    final session = _map(rows.first);
    _cached = session.user;
    return session;
  }

  AuthSession _map(QueryRow row) {
    final user = User(
      id: row.read<int>('id'),
      fullName: row.read<String>('full_name'),
      phone: row.read<String>('phone'),
      email: row.read<String?>('email'),
      roleId: row.read<int>('role_id'),
      institutionId: row.read<int?>('institution_id'),
    );
    final pin = row.read<String?>('pin_hash');
    return AuthSession(
      user: user,
      hasPin: pin != null && pin.isNotEmpty,
      institutionName: row.read<String?>('institution_name'),
    );
  }

  Future<void> _saveSession(int userId) async {
    await _db.customStatement(
      'INSERT INTO app_session (id, user_id) VALUES (1, ?) '
      'ON CONFLICT(id) DO UPDATE SET user_id = excluded.user_id',
      [userId],
    );
  }

  Future<AuthSession> _loadUser(int userId) async {
    final rows = await _db.customSelect(
      '''
      SELECT u.id, u.full_name, u.phone, u.email, u.role_id, u.institution_id,
             u.pin_hash, i.name AS institution_name
      FROM users u
      LEFT JOIN institutions i ON i.id = u.institution_id
      WHERE u.id = ?
      ''',
      variables: [Variable<int>(userId)],
    ).get();
    final session = _map(rows.single);
    _cached = session.user;
    return session;
  }

  Future<int> _ownerRoleId() async {
    final existing = await (_db.select(_db.roles)
          ..where((t) => t.name.equals('Owner')))
        .getSingleOrNull();
    if (existing != null) return existing.id;
    return _db.into(_db.roles).insert(
          RolesCompanion.insert(
            name: 'Owner',
            createdAt: Value(DateTime.now()),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  @override
  Future<Result<AuthSession, Failure>> signup({
    required String fullName,
    required String phone,
    required String password,
  }) async {
    try {
      await ensureReady();
      final existing = await (_db.select(_db.users)
            ..where((t) => t.phone.equals(phone)))
          .getSingleOrNull();
      if (existing != null) {
        return const Err(ValidationFailure(code: 'phone-taken'));
      }
      final roleId = await _ownerRoleId();
      final id = await _db.into(_db.users).insert(
            UsersCompanion.insert(
              fullName: fullName,
              phone: phone,
              passwordHash: hashSecret(password),
              roleId: roleId,
              isActive: const Value(1),
              createdAt: Value(DateTime.now()),
              updatedAt: Value(DateTime.now()),
            ),
          );
      await _saveSession(id);
      return Ok(await _loadUser(id));
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<AuthSession, Failure>> login(
    String phone,
    String password,
  ) async {
    try {
      await ensureReady();
      final row = await (_db.select(_db.users)
            ..where((t) => t.phone.equals(phone)))
          .getSingleOrNull();
      if (row == null) {
        return Err(NotFoundFailure(params: {'phone': phone}));
      }
      if (row.passwordHash != hashSecret(password)) {
        return const Err(UnauthorizedFailure());
      }
      await _saveSession(row.id);
      return Ok(await _loadUser(row.id));
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<AuthSession, Failure>> setPin({
    required int userId,
    required String pin,
  }) async {
    try {
      await ensureReady();
      await _db.customStatement(
        'UPDATE users SET pin_hash = ?, updated_at = ? WHERE id = ?',
        [hashSecret(pin), DateTime.now().millisecondsSinceEpoch, userId],
      );
      return Ok(await _loadUser(userId));
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<Result<AuthSession, Failure>> completeOnboarding({
    required int userId,
    required String schoolName,
    required String schoolType,
    String? board,
    String? address,
    String? phone,
    required String yearName,
  }) async {
    try {
      await ensureReady();
      final now = DateTime.now();
      final regCode = 'SCH-${now.millisecondsSinceEpoch % 100000}';
      final institutionId = await _db.into(_db.institutions).insert(
            InstitutionsCompanion.insert(
              name: schoolName,
              type: schoolType,
              regCode: regCode,
              board: Value(board),
              address: Value(address),
              phone: Value(phone),
              yearName: Value(yearName),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
      await _db.into(_db.academicYears).insert(
            AcademicYearsCompanion.insert(
              name: yearName,
              yearName: yearName,
              institutionId: Value(institutionId),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
      await (_db.update(_db.users)..where((t) => t.id.equals(userId))).write(
        UsersCompanion(
          institutionId: Value(institutionId),
          updatedAt: Value(now),
        ),
      );
      await (_db.update(_db.roles)..where((t) => t.name.equals('Owner'))).write(
        RolesCompanion(
          institutionId: Value(institutionId),
          updatedAt: Value(now),
        ),
      );
      return Ok(await _loadUser(userId));
    } on Exception catch (e) {
      return Err(UnknownFailure(params: {'error': e.toString()}));
    }
  }

  @override
  Future<void> logout() async {
    await ensureReady();
    await _db.customStatement('DELETE FROM app_session WHERE id = 1');
    _cached = null;
  }
}
