import 'dart:async';

import 'package:intl/intl.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/exams/domain/exam.dart';
import 'package:school_erp/features/exams/presentation/exams_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb exams list view (Module 11).
/// Tabs: Exam, Question Paper, Marks Entry, Results.
class ExamsListScreen extends ConsumerWidget {
  const ExamsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;

    final exams = ref.watch(
      examsNotifierProvider(institutionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      examsNotifierProvider(institutionId).select((s) => s.isLoading),
    );

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Exams & Results'),
          centerTitle: false,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Exam'),
              Tab(text: 'Question Paper'),
              Tab(text: 'Marks Entry'),
              Tab(text: 'Results'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => context.push('/exams/new'),
              tooltip: 'New exam (Alt+N)',
            ),
          ],
        ),
        body: SafeArea(
          child: TabBarView(
            children: [
              // Exam list
              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: exams?.length ?? 0,
                      itemBuilder: (context, i) {
                        final e = exams![i];
                        return ListTile(
                          leading: const Icon(Icons.assignment),
                          title: Text(e.name),
                          subtitle: Text(
                            '${DateFormat.yMd().format(e.examDate)} • Class ${e.classId}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push('/exams/${e.id}'),
                        );
                      },
                    ),
              // Question Paper
              const Center(child: Text('Question Paper (not implemented)')),
              // Marks Entry - Excel-like grid
              const Center(child: Text('Marks Entry (not implemented)')),
              // Results
              const Center(child: Text('Results (not implemented)')),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push('/exams/new'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
