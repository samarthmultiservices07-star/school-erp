import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/portal/presentation/portal_screen.dart';

final List<GoRoute> portalRoutes = [
  GoRoute(path: '/portal', name: 'portal', builder: (context, state) => const PortalScreen()),
  GoRoute(path: '/portal/new', name: 'portal-new', builder: (context, state) => const _Ph(title: 'New Request')),
  GoRoute(path: '/portal/:id', name: 'portal-detail', builder: (context, state) => _Ph(title: 'Request ${state.pathParameters['id']}')),
];
class _Ph extends StatelessWidget { final String title; const _Ph({required this.title}); @override Widget build(BuildContext c) => Scaffold(appBar: AppBar(title: Text(title)), body: const Center(child: Text('Not implemented in scaffold'))); }
