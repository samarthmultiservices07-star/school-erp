import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/promotion_tc/domain/certificate.dart';
import 'package:school_erp/features/promotion_tc/presentation/certificates_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb certificates list view (Module 7).
/// Tabs: Promotion (bulk select), TC, Bonafide, ID Card. Preview before print.
class CertificatesListScreen extends ConsumerWidget {
  const CertificatesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;

    final certs = ref.watch(
      certificatesNotifierProvider(institutionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      certificatesNotifierProvider(institutionId).select((s) => s.isLoading),
    );

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Promotion, TC & Certificates'),
          centerTitle: false,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Promotion'),
              Tab(text: 'TC'),
              Tab(text: 'Bonafide'),
              Tab(text: 'ID Card'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => context.push('/certificates/new'),
              tooltip: 'New certificate (Alt+N)',
            ),
          ],
        ),
        body: SafeArea(
          child: TabBarView(
            children: [
              // Promotion
              const Center(child: Text('Promotion - bulk select (not implemented)')),
              // TC list
              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: (certs ?? []).where((c) => c.certType == 'tc').length,
                      itemBuilder: (context, i) {
                        final tcs = (certs ?? []).where((c) => c.certType == 'tc').toList();
                        final c = tcs[i];
                        return ListTile(
                          leading: const Icon(Icons.description),
                          title: Text('Student ${c.studentId}'),
                          subtitle: Text(
                            'TC No. ${c.certNo} • ${DateFormat.yMd().format(c.issueDate)}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push('/certificates/${c.id}'),
                        );
                      },
                    ),
              // Bonafide
              const Center(child: Text('Bonafide (not implemented)')),
              // ID Card
              const Center(child: Text('ID Card (not implemented)')),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push('/certificates/new'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
