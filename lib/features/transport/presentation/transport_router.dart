import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/transport/presentation/transport_screen.dart';

final List<GoRoute> transportRoutes = [
  GoRoute(path: '/transport', name: 'transport', builder: (context, state) => const TransportScreen()),
  GoRoute(path: '/transport/new', name: 'transport-new', builder: (context, state) => const _TransportPlaceholder(title: 'New Vehicle')),
  GoRoute(path: '/transport/:id', name: 'transport-detail', builder: (context, state) => _TransportPlaceholder(title: 'Vehicle ${state.pathParameters['id']}')),
];

class _TransportPlaceholder extends StatelessWidget {
  final String title;
  const _TransportPlaceholder({required this.title});
  @override
  Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text(title)), body: const Center(child: Text('Not implemented in scaffold'))); }
}
