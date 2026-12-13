import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/features/admission/presentation/admissions_router.dart';
import 'package:school_erp/features/audit_consent/presentation/consents_router.dart';
import 'package:school_erp/features/attendance/presentation/attendance_router.dart';
import 'package:school_erp/features/auth/presentation/login_screen.dart';
import 'package:school_erp/features/auth/presentation/onboarding_screen.dart';
import 'package:school_erp/features/auth/presentation/pin_screen.dart';
import 'package:school_erp/features/auth/presentation/session_gate.dart';
import 'package:school_erp/features/auth/presentation/signup_screen.dart';
import 'package:school_erp/features/landing/presentation/landing_router.dart';
import 'package:school_erp/features/exams/presentation/exams_router.dart';
import 'package:school_erp/features/fees/presentation/fees_router.dart';
import 'package:school_erp/features/institution_setup/presentation/institutions_router.dart';
import 'package:school_erp/features/promotion_tc/presentation/certificates_router.dart';
import 'package:school_erp/features/students/presentation/students_router.dart';
import 'package:school_erp/features/subjects_syllabus/presentation/subjects_router.dart';
import 'package:school_erp/features/timetable/presentation/timetable_router.dart';
import 'package:school_erp/features/homework/presentation/homework_router.dart';
import 'package:school_erp/features/dashboard/presentation/dashboard_router.dart';
import 'package:school_erp/features/scholarship/presentation/scholarships_router.dart';
import 'package:school_erp/features/accounting/presentation/accounting_router.dart';
import 'package:school_erp/features/staff/presentation/staff_router.dart';
import 'package:school_erp/features/notices/presentation/notices_router.dart';
import 'package:school_erp/features/portal/presentation/portal_router.dart';
import 'package:school_erp/features/courses_semesters/presentation/courses_router.dart';
import 'package:school_erp/features/internal_atkt/presentation/internal_atkt_router.dart';
import 'package:school_erp/features/placement/presentation/placement_router.dart';
import 'package:school_erp/features/library/presentation/library_router.dart';
import 'package:school_erp/features/transport/presentation/transport_router.dart';
import 'package:school_erp/features/hostel/presentation/hostel_router.dart';
import 'package:school_erp/features/store_inventory/presentation/store_router.dart';

/// App-wide GoRouter. Identity is carried in path params, never state.extra.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  refreshListenable: sessionGate,
  redirect: (context, state) => sessionGate.redirect(state.uri.path),
  errorBuilder: (context, state) => const Scaffold(
    body: Center(child: Text('Route not found')),
  ),
  routes: [
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/pin',
      name: 'pin',
      builder: (context, state) => const PinScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    ...landingRoutes,
    ...studentsRoutes,
    ...institutionsRoutes,
    ...consentsRoutes,
    ...admissionsRoutes,
    ...attendanceRoutes,
    ...examsRoutes,
    ...feesRoutes,
    ...certificatesRoutes,
    ...subjectsRoutes,
    ...timetableRoutes,
    ...homeworkRoutes,
    ...scholarshipsRoutes,
    ...dashboardRoutes,
    ...accountingRoutes,
    ...staffRoutes,
    ...noticesRoutes,
    ...portalRoutes,
    ...coursesRoutes,
    ...internalAtktRoutes,
    ...placementRoutes,
    ...libraryRoutes,
    ...transportRoutes,
    ...hostelRoutes,
    ...storeRoutes,
  ],
);

class SchoolErpApp extends ConsumerWidget {
  const SchoolErpApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'School & College ERP',
      routerConfig: appRouter,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en')],
      theme: AppTheme.light(context),
      darkTheme: AppTheme.dark(context),
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
    );
  }
}
