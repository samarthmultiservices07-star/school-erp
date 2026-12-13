import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/fees/domain/fee.dart';
import 'package:school_erp/features/fees/presentation/fees_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb fees view (Module 15).
/// Tabs: Fee Structure, Collection, Dues, Receipts.
/// Top cards: Today's Collection, Total Dues, Overdue.
class FeesScreen extends ConsumerWidget {
  const FeesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;

    final dues = ref.watch(
      duesNotifierProvider(institutionId).select((s) => s.value),
    );
    final receipts = ref.watch(
      receiptsNotifierProvider(institutionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      duesNotifierProvider(institutionId).select((s) => s.isLoading),
    );

    final totalDues = (dues ?? []).fold<double>(
      0,
      (sum, d) => sum + d.balance,
    );
    final totalReceived = (receipts ?? []).fold<double>(
      0,
      (sum, r) => sum + r.amountPaid,
    );

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Fees'),
          centerTitle: false,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Fee Structure'),
              Tab(text: 'Collection'),
              Tab(text: 'Dues'),
              Tab(text: 'Receipts'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => context.push('/fees/new'),
              tooltip: 'New receipt (Alt+N)',
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              // Top cards: Today's Collection, Total Dues, Overdue
              Padding(
                padding: AppSpacing.cardPadding.copyWith(bottom: 0),
                child: Row(
                  children: [
                    _StatCard(
                      title: 'Today\'s Collection',
                      value: NumberFormat.currency(symbol: '₹').format(totalReceived),
                      color: Colors.green,
                    ),
                    const SizedBox(width: 8),
                    _StatCard(
                      title: 'Total Dues',
                      value: NumberFormat.currency(symbol: '₹').format(totalDues),
                      color: Colors.amber,
                    ),
                    const SizedBox(width: 8),
                    _StatCard(
                      title: 'Overdue',
                      value: NumberFormat.currency(symbol: '₹').format(totalDues),
                      color: Colors.red,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TabBarView(
                  children: [
                    const Center(child: Text('Fee Structure (not implemented)')),
                    // Collection
                    isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            itemCount: (dues ?? []).length,
                            itemBuilder: (context, i) {
                              final d = dues![i];
                              return ListTile(
                                leading: const Icon(Icons.payment),
                                title: Text('Student ${d.studentId}'),
                                subtitle: Text(
                                  'Instalment ${d.installmentNo} • Due ${DateFormat.yMd().format(d.dueDate)}',
                                ),
                                trailing: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      NumberFormat.currency(
                                        symbol: '₹',
                                      ).format(d.balance),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    ElevatedButton(
                                      onPressed: () =>
                                          context.push('/fees/${d.id}/pay'),
                                      child: const Text('Pay'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                    // Dues
                    const Center(child: Text('Dues (not implemented)')),
                    // Receipts
                    const Center(child: Text('Receipts (not implemented)')),
                  ],
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push('/fees/new'),
          child: const Icon(Icons.add),
        ),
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
            Text(value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                )),
          ],
        ),
      ),
    );
  }
}
