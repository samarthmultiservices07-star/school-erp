import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/accounting/presentation/accounting_screen.dart';

final List<GoRoute> accountingRoutes = [
  GoRoute(path: '/accounting', name: 'accounting', builder: (context, state) => const AccountingScreen()),
  GoRoute(path: '/accounting/new', name: 'accounting-new', builder: (context, state) => const _Ph(title: 'New Voucher')),
  GoRoute(path: '/accounting/:id', name: 'accounting-detail', builder: (context, state) => _Ph(title: 'Voucher ${state.pathParameters['id']}')),
];
class _Ph extends StatelessWidget { final String title; const _Ph({required this.title}); @override Widget build(BuildContext c) => Scaffold(appBar: AppBar(title: Text(title)), body: const Center(child: Text('Not implemented in scaffold'))); }
