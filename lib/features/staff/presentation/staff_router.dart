import 'package:go_router/go_router.dart';
import 'package:school_erp/features/staff/presentation/staff_screen.dart';

final List<GoRoute> staffRoutes = [
  GoRoute(path: '/staff', name: 'staff', builder: (context, state) => const StaffScreen()),
  GoRoute(path: '/staff/new', name: 'staff-new', builder: (context, state) => const _Ph(title: 'New Staff')),
  GoRoute(path: '/staff/:id', name: 'staff-detail', builder: (context, state) => _Ph(title: 'Staff ${state.pathParameters['id']}')),
];
class _Ph extends StatelessWidget { final String t; const _Ph({required this.t}); @override Widget build(BuildContext c) => Scaffold(appBar: AppBar(title: Text(t)), body: const Center(child: Text('Not implemented in scaffold'))); }
