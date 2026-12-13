import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/audit_consent/presentation/consents_list_screen.dart';

/// GoRoutes for the audit/consent feature (Module 3).
final List<GoRoute> consentsRoutes = [
  GoRoute(
    path: '/consents',
    name: 'consents',
    builder: (context, state) => const ConsentsListScreen(),
  ),
  GoRoute(
    path: '/consents/:id',
    name: 'consents-detail',
    builder: (context, state) => const _ConsentPlaceholder(
      title: 'Consent Detail',
    ),
  ),
];

class _ConsentPlaceholder extends StatelessWidget {
  final String title;
  const _ConsentPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
