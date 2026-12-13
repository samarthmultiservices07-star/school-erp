import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/placement/presentation/placement_screen.dart';

final List<GoRoute> placementRoutes = [
  GoRoute(path: '/placement', name: 'placement', builder: (context, state) => const PlacementScreen()),
  GoRoute(path: '/placement/:id', name: 'placement-detail', builder: (context, state) => const _PlacementPlaceholder(title: 'Drive Detail')),
];

class _PlacementPlaceholder extends StatelessWidget {
  final String title;
  const _PlacementPlaceholder({required this.title});
  @override
  Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text(title)), body: const Center(child: Text('Not implemented in scaffold'))); }
}
