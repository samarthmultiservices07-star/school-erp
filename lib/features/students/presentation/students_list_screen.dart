import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/students/domain/student.dart';
import 'package:school_erp/features/students/presentation/students_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb students list view (Module 5). Watches one Notifier and routes
/// intents via ref.read. Identity carried in path param (/students?inst=1).
class StudentsListScreen extends ConsumerWidget {
  const StudentsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;

    final students = ref.watch(
      studentsNotifierProvider(institutionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      studentsNotifierProvider(institutionId).select((s) => s.isLoading),
    );
    final error = ref.watch(
      studentsNotifierProvider(institutionId).select((s) => s.hasError),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Students'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/students/new'),
            tooltip: 'New student (Alt+N)',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: AppSpacing.cardPadding.copyWith(bottom: 0),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search students (/)',
                  prefixIcon: Icon(Icons.search),
                  isDense: true,
                ),
                onSubmitted: (q) {
                  // Re-create notifier with query via key would be needed;
                  // kept minimal for the scaffold.
                },
              ),
            ),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : error
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.error_outline),
                              const SizedBox(height: 8),
                              Text('Failed to load students'),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: students?.length ?? 0,
                          itemBuilder: (context, i) {
                            final s = students![i];
                            return ListTile(
                              leading: CircleAvatar(
                                child: Text(s.grNo.substring(0, 2).toUpperCase()),
                              ),
                              title: Text(s.fullName),
                              subtitle: Text('GR ${s.grNo}'),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => context.push('/students/${s.id}'),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/students/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
