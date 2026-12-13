import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/hostel/presentation/hostel_screen.dart';

final List<GoRoute> hostelRoutes = [
  GoRoute(path: '/hostel', name: 'hostel', builder: (context, state) => const HostelScreen()),
  GoRoute(path: '/hostel/new', name: 'hostel-new', builder: (context, state) => const _HostelPlaceholder(title: 'New Room')),
  GoRoute(path: '/hostel/:id', name: 'hostel-detail', builder: (context, state) => _HostelPlaceholder(title: 'Room ${state.pathParameters['id']}')),
];

class _HostelPlaceholder extends StatelessWidget {
  final String title;
  const _HostelPlaceholder({required this.title});
  @override
  Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text(title)), body: const Center(child: Text('Not implemented in scaffold'))); }
}
