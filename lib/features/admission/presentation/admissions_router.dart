import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/admission/presentation/admissions_list_screen.dart';

/// GoRoutes for the inquiry & admission feature (Module 4).
final List<GoRoute> admissionsRoutes = [
  GoRoute(
    path: '/admissions',
    name: 'admissions',
    builder: (context, state) => const AdmissionsListScreen(),
  ),
  GoRoute(
    path: '/admissions/new',
    name: 'admissions-new',
    builder: (context, state) => const _AdmissionPlaceholder(
      title: 'New Admission',
    ),
  ),
  GoRoute(
    path: '/admissions/:id',
    name: 'admissions-detail',
    builder: (context, state) => _AdmissionPlaceholder(
      title: 'Admission ${state.pathParameters['id']}',
    ),
  ),
];

class _AdmissionPlaceholder extends StatelessWidget {
  final String title;
  const _AdmissionPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
