import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/internal_atkt/presentation/internal_atkt_screen.dart';

final List<GoRoute> internalAtktRoutes = [
  GoRoute(path: '/internal_atkt', name: 'internal_atkt', builder: (context, state) => const InternalAtktScreen()),
  GoRoute(path: '/internal_atkt/:id', name: 'internal_atkt-detail', builder: (context, state) => const _IAPlaceholder(title: 'Assessment Detail')),
];

class _IAPlaceholder extends StatelessWidget {
  final String title;
  const _IAPlaceholder({required this.title});
  @override
  Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text(title)), body: const Center(child: Text('Not implemented in scaffold'))); }
}
