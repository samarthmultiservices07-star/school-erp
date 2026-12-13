import 'package:go_router/go_router.dart';
import 'package:school_erp/features/landing/presentation/landing_screen.dart';

/// GoRoutes for the landing page.
final List<GoRoute> landingRoutes = [
  GoRoute(
    path: '/',
    name: 'landing',
    builder: (context, state) => const LandingScreen(),
  ),
];
