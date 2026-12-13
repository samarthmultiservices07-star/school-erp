import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/subjects_syllabus/presentation/subjects_list_screen.dart';

/// GoRoutes for the subjects & syllabus feature (Module 8).
final List<GoRoute> subjectsRoutes = [
  GoRoute(
    path: '/subjects',
    name: 'subjects',
    builder: (context, state) => const SubjectsListScreen(),
  ),
  GoRoute(
    path: '/subjects/new',
    name: 'subjects-new',
    builder: (context, state) => const _SubjectPlaceholder(
      title: 'New Subject',
    ),
  ),
  GoRoute(
    path: '/subjects/:id',
    name: 'subjects-detail',
    builder: (context, state) => _SubjectPlaceholder(
      title: 'Subject ${state.pathParameters['id']}',
    ),
  ),
];

class _SubjectPlaceholder extends StatelessWidget {
  final String title;
  const _SubjectPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
