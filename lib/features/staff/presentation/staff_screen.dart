import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/staff/domain/staff.dart';
import 'package:school_erp/features/staff/presentation/staff_providers.dart';
import 'package:school_erp/core/router_context.dart';

class StaffScreen extends ConsumerWidget {
  const StaffScreen({super.key});
  @override Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final s = ref.watch(staffNotifierProvider(inst).select((x) => x.value));
    final loading = ref.watch(staffNotifierProvider(inst).select((x) => x.isLoading));
    return Scaffold(appBar: AppBar(title: const Text('Staff'), centerTitle: false, actions: [IconButton(icon: const Icon(Icons.add), onPressed: () => context.push('/staff/new'), tooltip: 'New staff')]), body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: s?.length ?? 0, itemBuilder: (c, i) { final x = s![i]; return ListTile(leading: CircleAvatar(child: Text(x.fullName.isNotEmpty ? x.fullName.substring(0, 1).toUpperCase() : '?')), title: Text(x.fullName), subtitle: Text(x.designation ?? ""), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/staff/${x.id}')); }))), floatingActionButton: FloatingActionButton(onPressed: () => context.push('/staff/new'), child: const Icon(Icons.add)));
  }
}
