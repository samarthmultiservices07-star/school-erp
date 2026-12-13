import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/students/presentation/students_list_screen.dart';

/// GoRoutes for the students feature (Module 5). Identity in path params.
final List<GoRoute> studentsRoutes = [
  GoRoute(
    path: '/students',
    name: 'students',
    builder: (context, state) => const StudentsListScreen(),
  ),
  GoRoute(
    path: '/students/new',
    name: 'students-new',
    builder: (context, state) => const _StudentPlaceholder(
      title: 'New Student',
    ),
  ),
  GoRoute(
    path: '/students/:id',
    name: 'students-detail',
    builder: (context, state) => _StudentPlaceholder(
      title: 'Student ${state.pathParameters['id']}',
    ),
  ),
];

class _StudentPlaceholder extends StatelessWidget {
  final String title;
  const _StudentPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
