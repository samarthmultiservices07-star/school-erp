import 'package:go_router/go_router.dart';
import 'package:school_erp/features/notices/presentation/notices_screen.dart';

final List<GoRoute> noticesRoutes = [
  GoRoute(path: '/notices', name: 'notices', builder: (context, state) => const NoticesScreen()),
  GoRoute(path: '/notices/new', name: 'notices-new', builder: (context, state) => const _Ph(title: 'New Notice')),
  GoRoute(path: '/notices/:id', name: 'notices-detail', builder: (context, state) => _Ph(title: 'Notice ${state.pathParameters['id']}')),
];
class _Ph extends StatelessWidget { final String t; const _Ph({required this.t}); @override Widget build(BuildContext c) => Scaffold(appBar: AppBar(title: Text(t)), body: const Center(child: Text('Not implemented in scaffold'))); }
