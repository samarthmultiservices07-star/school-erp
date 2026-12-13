import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/fees/presentation/fees_screen.dart';

/// GoRoutes for the fees feature (Module 15).
final List<GoRoute> feesRoutes = [
  GoRoute(
    path: '/fees',
    name: 'fees',
    builder: (context, state) => const FeesScreen(),
  ),
  GoRoute(
    path: '/fees/new',
    name: 'fees-new',
    builder: (context, state) => const _FeePlaceholder(
      title: 'New Receipt',
    ),
  ),
  GoRoute(
    path: '/fees/:id/pay',
    name: 'fees-pay',
    builder: (context, state) => _FeePlaceholder(
      title: 'Pay ${state.pathParameters['id']}',
    ),
  ),
];

class _FeePlaceholder extends StatelessWidget {
  final String title;
  const _FeePlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
