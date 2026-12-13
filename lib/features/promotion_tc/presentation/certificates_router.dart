import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/features/promotion_tc/presentation/certificates_list_screen.dart';

/// GoRoutes for the promotion/TC/certificates feature (Module 7).
final List<GoRoute> certificatesRoutes = [
  GoRoute(
    path: '/certificates',
    name: 'certificates',
    builder: (context, state) => const CertificatesListScreen(),
  ),
  GoRoute(
    path: '/certificates/new',
    name: 'certificates-new',
    builder: (context, state) => const _CertificatePlaceholder(
      title: 'New Certificate',
    ),
  ),
  GoRoute(
    path: '/certificates/:id',
    name: 'certificates-detail',
    builder: (context, state) => _CertificatePlaceholder(
      title: 'Certificate ${state.pathParameters['id']}',
    ),
  ),
];

class _CertificatePlaceholder extends StatelessWidget {
  final String title;
  const _CertificatePlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Not implemented in scaffold')),
    );
  }
}
