import 'package:flutter/foundation.dart';
import 'package:school_erp/features/auth/domain/auth_session.dart';

/// Drives route guards. Updated on startup and after each auth step.
class SessionGate extends ChangeNotifier {
  bool ready = false;
  int? userId;
  String? fullName;
  String? phone;
  bool hasPin = false;
  int? institutionId;
  String? institutionName;

  void apply(AuthSession? session) {
    ready = true;
    if (session == null) {
      userId = null;
      fullName = null;
      phone = null;
      hasPin = false;
      institutionId = null;
      institutionName = null;
    } else {
      userId = session.user.id;
      fullName = session.user.fullName;
      phone = session.user.phone;
      hasPin = session.hasPin;
      institutionId = session.user.institutionId;
      institutionName = session.institutionName;
    }
    notifyListeners();
  }

  String? redirect(String path) {
    if (!ready) return null;
    const publicPaths = {'/', '/login', '/signup'};
    final isPublic = publicPaths.contains(path);

    if (userId == null) {
      return isPublic ? null : '/login';
    }
    if (!hasPin) {
      return path == '/pin' ? null : '/pin';
    }
    final needsSchool = institutionId == null || institutionId == 0;
    if (needsSchool) {
      return path == '/onboarding' ? null : '/onboarding';
    }
    if (isPublic || path == '/pin' || path == '/onboarding') {
      return '/dashboard?inst=$institutionId';
    }
    return null;
  }
}

final sessionGate = SessionGate();
