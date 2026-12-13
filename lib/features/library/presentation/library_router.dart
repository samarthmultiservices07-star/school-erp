import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/library/presentation/library_screen.dart';

final List<GoRoute> libraryRoutes = [
  GoRoute(path: '/library', name: 'library', builder: (context, state) => const LibraryScreen()),
  GoRoute(path: '/library/new', name: 'library-new', builder: (context, state) => const _LibraryPlaceholder(title: 'New Book')),
  GoRoute(path: '/library/:id', name: 'library-detail', builder: (context, state) => _LibraryPlaceholder(title: 'Book ${state.pathParameters['id']}')),
];

class _LibraryPlaceholder extends StatelessWidget {
  final String title;
  const _LibraryPlaceholder({required this.title});
  @override
  Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text(title)), body: const Center(child: Text('Not implemented in scaffold'))); }
}
