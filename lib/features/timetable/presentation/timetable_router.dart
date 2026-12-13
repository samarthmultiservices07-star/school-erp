import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/timetable/presentation/timetable_screen.dart';

/// GoRoutes for the timetable feature (Module 9).
final List<GoRoute> timetableRoutes = [
  GoRoute(
    path: '/timetable',
    name: 'timetable',
    builder: (context, state) => const TimetableScreen(),
  ),
  GoRoute(
    path: '/timetable/new',
    name: 'timetable-edit',
    builder: (context, state) => const _TimetablePlaceholder(
      title: 'Edit Timetable',
    ),
  ),
];

class _TimetablePlaceholder extends StatelessWidget {
  final String title;
  const _TimetablePlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
