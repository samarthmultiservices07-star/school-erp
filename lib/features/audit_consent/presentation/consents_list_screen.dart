import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/audit_consent/domain/consent.dart';
import 'package:school_erp/features/audit_consent/presentation/consents_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb consents list view (Module 3). Read-only table with date + user filters.
class ConsentsListScreen extends ConsumerWidget {
  const ConsentsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;

    final consents = ref.watch(
      consentsNotifierProvider(institutionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      consentsNotifierProvider(institutionId).select((s) => s.isLoading),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Parental Consent'),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: AppSpacing.cardPadding.copyWith(bottom: 0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: 'Filter by student (/)',
                        prefixIcon: Icon(Icons.search),
                        isDense: true,
                      ),
                      onSubmitted: (_) {
                        // Filter applied by re-creating notifier with key in
                        // full implementation; kept minimal here.
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: consents?.length ?? 0,
                      itemBuilder: (context, i) {
                        final c = consents![i];
                        return ListTile(
                          leading: const Icon(Icons.assignment),
                          title: Text(c.guardianName),
                          subtitle: Text(
                            '${c.purpose} • ${c.status} • ${DateFormat.yMd().format(c.consentDate ?? DateTime.now())}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push('/consents/${c.id}'),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
