import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/subjects_syllabus/domain/subject.dart';
import 'package:school_erp/features/subjects_syllabus/presentation/subjects_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb subjects list view (Module 8).
/// Tabs: Subject, Syllabus, Lesson Plan. On class selection, subject list on
/// left; units & progress pane on right.
class SubjectsListScreen extends ConsumerStatefulWidget {
  const SubjectsListScreen({super.key});

  @override
  ConsumerState<SubjectsListScreen> createState() => _SubjectsListScreenState();
}

class _SubjectsListScreenState extends ConsumerState<SubjectsListScreen> {
  int _selectedClassId = 0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;

    final subjects = ref.watch(
      subjectsNotifierProvider(institutionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      subjectsNotifierProvider(institutionId).select((s) => s.isLoading),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Subjects & Syllabus'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/subjects/new'),
            tooltip: 'New subject (Alt+N)',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: AppSpacing.cardPadding.copyWith(bottom: 0),
              child: Row(
                children: [
                  Expanded(
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Class / Course'),
                      subtitle: Text(
                        _selectedClassId == 0
                            ? 'Select class'
                            : 'Class $_selectedClassId',
                      ),
                      trailing: const Icon(Icons.keyboard_arrow_down),
                      onTap: () {
                        // Class picker in full implementation
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: 'Search subjects (/)',
                        prefixIcon: Icon(Icons.search),
                        isDense: true,
                      ),
                      onSubmitted: (_) {
                        // Re-filter by query in full implementation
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
                      itemCount: (subjects ?? []).where((s) {
                        if (_selectedClassId == 0) return true;
                        return s.classId == _selectedClassId;
                      }).length,
                      itemBuilder: (context, i) {
                        final all = subjects!;
                        final filtered = all.where((s) {
                          if (_selectedClassId == 0) return true;
                          return s.classId == _selectedClassId;
                        }).toList();
                        final s = filtered[i];
                        return ListTile(
                          leading: CircleAvatar(
                            child: Text(s.code.isNotEmpty ? s.code.substring(0, 1) : '?'),
                          ),
                          title: Text(s.name),
                          subtitle: Text(
                            '${s.code} • ${s.subjectType}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push('/subjects/${s.id}'),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/subjects/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
