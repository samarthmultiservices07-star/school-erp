import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/homework/presentation/homework_screen.dart';

/// GoRoutes for the homework & study material feature (Module 10).
final List<GoRoute> homeworkRoutes = [
  GoRoute(
    path: '/homework',
    name: 'homework',
    builder: (context, state) => const HomeworkScreen(),
  ),
  GoRoute(
    path: '/homework/new',
    name: 'homework-new',
    builder: (context, state) => const _HomeworkPlaceholder(
      title: 'New Homework',
    ),
  ),
  GoRoute(
    path: '/homework/:id',
    name: 'homework-detail',
    builder: (context, state) => _HomeworkPlaceholder(
      title: 'Homework ${state.pathParameters['id']}',
    ),
  ),
];

class _HomeworkPlaceholder extends StatelessWidget {
  final String title;
  const _HomeworkPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
