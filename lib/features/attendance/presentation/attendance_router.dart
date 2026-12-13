import 'package:go_router/go_router.dart';
import 'package:school_erp/features/attendance/presentation/attendance_screen.dart';

/// GoRoutes for the student attendance feature (Module 6).
final List<GoRoute> attendanceRoutes = [
  GoRoute(
    path: '/attendance',
    name: 'attendance',
    builder: (context, state) => const AttendanceScreen(),
  ),
];
