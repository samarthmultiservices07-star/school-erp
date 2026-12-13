import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/courses_semesters/domain/course.dart';
import 'package:school_erp/features/courses_semesters/presentation/courses_providers.dart';
import 'package:school_erp/core/router_context.dart';

class CoursesScreen extends ConsumerWidget {
  const CoursesScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final courses = ref.watch(coursesNotifierProvider(inst).select((s) => s.value));
    final loading = ref.watch(coursesNotifierProvider(inst).select((s) => s.isLoading));
    return Scaffold(
      appBar: AppBar(title: const Text('Courses, Semesters & Credits'), centerTitle: false, actions: [IconButton(icon: const Icon(Icons.add), onPressed: () => context.push('/courses/new'), tooltip: 'New course')]),
      body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: courses?.length ?? 0, itemBuilder: (c, i) { final x = courses![i]; return ListTile(leading: const Icon(Icons.school), title: Text(x.name), subtitle: Text('Semesters: ${x.semesterCount}'), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/courses/${x.id}')); }))),
      floatingActionButton: FloatingActionButton(onPressed: () => context.push('/courses/new'), child: const Icon(Icons.add)),
    );
  }
}
