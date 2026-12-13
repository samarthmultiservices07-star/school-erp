import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/institution_setup/presentation/institutions_list_screen.dart';

/// GoRoutes for the institution setup feature (Module 1).
final List<GoRoute> institutionsRoutes = [
  GoRoute(
    path: '/institutions',
    name: 'institutions',
    builder: (context, state) => const InstitutionsListScreen(),
  ),
  GoRoute(
    path: '/institutions/new',
    name: 'institutions-new',
    builder: (context, state) => const _InstitutionPlaceholder(
      title: 'New Institution',
    ),
  ),
  GoRoute(
    path: '/institutions/:id',
    name: 'institutions-detail',
    builder: (context, state) => _InstitutionPlaceholder(
      title: 'Institution ${state.pathParameters['id']}',
    ),
  ),
];

class _InstitutionPlaceholder extends StatelessWidget {
  final String title;
  const _InstitutionPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
