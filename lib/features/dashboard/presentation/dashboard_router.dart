import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/dashboard/presentation/dashboard_screen.dart';

final List<GoRoute> dashboardRoutes = [
  GoRoute(
    path: '/dashboard',
    name: 'dashboard',
    builder: (context, state) => const DashboardScreen(),
  ),
  GoRoute(
    path: '/dashboard/new',
    name: 'dashboard-new',
    builder: (context, state) => const _DashboardPlaceholder(title: 'New Report'),
  ),
  GoRoute(
    path: '/dashboard/:id',
    name: 'dashboard-detail',
    builder: (context, state) => _DashboardPlaceholder(
      title: 'Report ${state.pathParameters['id']}',
    ),
  ),
];

class _DashboardPlaceholder extends StatelessWidget {
  final String title;
  const _DashboardPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
