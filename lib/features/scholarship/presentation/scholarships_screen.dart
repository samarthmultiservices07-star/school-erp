import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/scholarship/domain/scholarship.dart';
import 'package:school_erp/features/scholarship/presentation/scholarships_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb scholarships view (Module 16).
/// Tabs: Scheme, Applications, Distribution. List filterable by status.
class ScholarshipsScreen extends ConsumerWidget {
  const ScholarshipsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;

    final schemes = ref.watch(
      schemesNotifierProvider(institutionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      schemesNotifierProvider(institutionId).select((s) => s.isLoading),
    );

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Scholarship'),
          centerTitle: false,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Scheme'),
              Tab(text: 'Applications'),
              Tab(text: 'Distribution'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => context.push('/scholarships/new'),
              tooltip: 'New scheme (Alt+N)',
            ),
          ],
        ),
        body: SafeArea(
          child: TabBarView(
            children: [
              // Scheme list
              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: schemes?.length ?? 0,
                      itemBuilder: (context, i) {
                        final s = schemes![i];
                        return ListTile(
                          leading: const Icon(Icons.local_atm),
                          title: Text(s.schemeName),
                          subtitle: Text(
                            'Approved amount ₹${s.amount?.toStringAsFixed(2) ?? "0"}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push('/scholarships/${s.id}'),
                        );
                      },
                    ),
              // Applications
              const Center(child: Text('Applications (not implemented)')),
              // Distribution
              const Center(child: Text('Distribution (not implemented)')),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push('/scholarships/new'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
