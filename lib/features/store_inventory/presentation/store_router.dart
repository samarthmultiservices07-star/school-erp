import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/store_inventory/presentation/store_screen.dart';

final List<GoRoute> storeRoutes = [
  GoRoute(path: '/store', name: 'store', builder: (context, state) => const StoreScreen()),
  GoRoute(path: '/store/new', name: 'store-new', builder: (context, state) => const _StorePlaceholder(title: 'New Item')),
  GoRoute(path: '/store/:id', name: 'store-detail', builder: (context, state) => _StorePlaceholder(title: 'Item ${state.pathParameters['id']}')),
];

class _StorePlaceholder extends StatelessWidget {
  final String title;
  const _StorePlaceholder({required this.title});
  @override
  Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text(title)), body: const Center(child: Text('Not implemented in scaffold'))); }
}
