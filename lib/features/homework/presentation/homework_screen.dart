import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/homework/domain/assignment.dart';
import 'package:school_erp/features/homework/presentation/assignments_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb homework list view (Module 10).
/// Tabs: Homework, Material, Submissions. Card list: each with class, last
/// date, submission count.
class HomeworkScreen extends ConsumerWidget {
  const HomeworkScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;

    final assignments = ref.watch(
      assignmentsNotifierProvider(institutionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      assignmentsNotifierProvider(institutionId).select((s) => s.isLoading),
    );

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Homework & Study Material'),
          centerTitle: false,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Homework'),
              Tab(text: 'Material'),
              Tab(text: 'Submissions'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => context.push('/homework/new'),
              tooltip: 'New homework (Alt+N)',
            ),
          ],
        ),
        body: SafeArea(
          child: TabBarView(
            children: [
              // Homework list
              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: assignments?.length ?? 0,
                      itemBuilder: (context, i) {
                        final a = assignments![i];
                        return ListTile(
                          leading: const Icon(Icons.assignment),
                          title: Text(a.title),
                          subtitle: Text(
                            'Subject ${a.subjectId} • Due ${DateFormat.yMd().format(a.dueDate)}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push('/homework/${a.id}'),
                        );
                      },
                    ),
              // Material
              const Center(child: Text('Study Material (not implemented)')),
              // Submissions
              const Center(child: Text('Submissions (not implemented)')),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push('/homework/new'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
