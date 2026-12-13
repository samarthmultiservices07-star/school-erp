import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/exams/presentation/exams_list_screen.dart';

/// GoRoutes for the exams & results feature (Module 11).
final List<GoRoute> examsRoutes = [
  GoRoute(
    path: '/exams',
    name: 'exams',
    builder: (context, state) => const ExamsListScreen(),
  ),
  GoRoute(
    path: '/exams/new',
    name: 'exams-new',
    builder: (context, state) => const _ExamPlaceholder(
      title: 'New Exam',
    ),
  ),
  GoRoute(
    path: '/exams/:id',
    name: 'exams-detail',
    builder: (context, state) => _ExamPlaceholder(
      title: 'Exam ${state.pathParameters['id']}',
    ),
  ),
];

class _ExamPlaceholder extends StatelessWidget {
  final String title;
  const _ExamPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
