import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/scholarship/presentation/scholarships_screen.dart';

/// GoRoutes for the scholarship feature (Module 16).
final List<GoRoute> scholarshipsRoutes = [
  GoRoute(
    path: '/scholarships',
    name: 'scholarships',
    builder: (context, state) => const ScholarshipsScreen(),
  ),
  GoRoute(
    path: '/scholarships/new',
    name: 'scholarships-new',
    builder: (context, state) => const _ScholarshipPlaceholder(
      title: 'New Scheme',
    ),
  ),
  GoRoute(
    path: '/scholarships/:id',
    name: 'scholarships-detail',
    builder: (context, state) => _ScholarshipPlaceholder(
      title: 'Scheme ${state.pathParameters['id']}',
    ),
  ),
];

class _ScholarshipPlaceholder extends StatelessWidget {
  final String title;
  const _ScholarshipPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
