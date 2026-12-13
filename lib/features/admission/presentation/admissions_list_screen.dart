import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/admission/domain/admission.dart';
import 'package:school_erp/features/admission/presentation/admissions_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb admissions list view (Module 4).
/// Top cards: New, Pending, Approved, Vacant Seats. Below: Admission list.
class AdmissionsListScreen extends ConsumerWidget {
  const AdmissionsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;

    final admissions = ref.watch(
      admissionsNotifierProvider(institutionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      admissionsNotifierProvider(institutionId).select((s) => s.isLoading),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inquiry & Admission'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/admissions/new'),
            tooltip: 'New admission (Alt+N)',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Top cards: New, Pending, Approved, Vacant Seats
            Padding(
              padding: AppSpacing.cardPadding.copyWith(bottom: 0),
              child: Row(
                children: const [
                  _StatCard(title: 'New', value: '0', color: Colors.blue),
                  SizedBox(width: 8),
                  _StatCard(title: 'Pending', value: '0', color: Colors.amber),
                  SizedBox(width: 8),
                  _StatCard(title: 'Approved', value: '0', color: Colors.green),
                  SizedBox(width: 8),
                  _StatCard(title: 'Vacant Seats', value: '0', color: Colors.purple),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: admissions?.length ?? 0,
                      itemBuilder: (context, i) {
                        final a = admissions![i];
                        return ListTile(
                          leading: const Icon(Icons.person_add),
                          title: Text(a.applicantName),
                          subtitle: Text(
                            '${a.admissionType} • ${a.status} • ${a.guardianPhone}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push('/admissions/${a.id}'),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/admissions/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  const _StatCard({required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: AppRadius.card,
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 12, color: color)),
            const SizedBox(height: 4),
            Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }
}
