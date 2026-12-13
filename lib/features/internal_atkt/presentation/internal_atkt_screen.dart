import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/internal_atkt/domain/assessment.dart';
import 'package:school_erp/features/internal_atkt/presentation/internal_atkt_providers.dart';
import 'package:school_erp/core/router_context.dart';

class InternalAtktScreen extends ConsumerWidget {
  const InternalAtktScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final list = ref.watch(internalAtktNotifierProvider(inst).select((s) => s.value));
    final loading = ref.watch(internalAtktNotifierProvider(inst).select((s) => s.isLoading));
    return Scaffold(appBar: AppBar(title: const Text('Internal Marks & ATKT'), centerTitle: false), body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: list?.length ?? 0, itemBuilder: (c, i) { final x = list![i]; return ListTile(leading: const Icon(Icons.grade), title: Text('Student ${x.studentId}'), subtitle: Text('Internal: ${x.internalMarks} • Result: ${x.result ?? "-"}'), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/internal_atkt/${x.id}')); }))));
  }
}
