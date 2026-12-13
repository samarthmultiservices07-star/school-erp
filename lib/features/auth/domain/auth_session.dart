import 'package:school_erp/features/auth/domain/user.dart';

/// Signed-in account plus the steps still required before the dashboard.
class AuthSession {
  const AuthSession({
    required this.user,
    required this.hasPin,
    this.institutionName,
  });

  final User user;
  final bool hasPin;
  final String? institutionName;

  bool get needsSchool =>
      user.institutionId == null || user.institutionId == 0;
}
