import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/courses_semesters/presentation/courses_screen.dart';

final List<GoRoute> coursesRoutes = [
  GoRoute(path: '/courses', name: 'courses', builder: (context, state) => const CoursesScreen()),
  GoRoute(path: '/courses/new', name: 'courses-new', builder: (context, state) => const _CoursePlaceholder(title: 'New Course')),
  GoRoute(path: '/courses/:id', name: 'courses-detail', builder: (context, state) => _CoursePlaceholder(title: 'Course ${state.pathParameters['id']}')),
];

class _CoursePlaceholder extends StatelessWidget {
  final String title;
  const _CoursePlaceholder({required this.title});
  @override
  Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text(title)), body: const Center(child: Text('Not implemented in scaffold'))); }
}
