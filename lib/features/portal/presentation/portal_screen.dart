import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/portal/domain/portal.dart';
import 'package:school_erp/features/portal/presentation/portal_providers.dart';
import 'package:school_erp/core/router_context.dart';

class PortalScreen extends ConsumerWidget {
  const PortalScreen({super.key});
  @override Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final p = ref.watch(portalNotifierProvider(inst).select((x) => x.value));
    final loading = ref.watch(portalNotifierProvider(inst).select((x) => x.isLoading));
    return Scaffold(appBar: AppBar(title: const Text('Portal'), centerTitle: false, actions: [IconButton(icon: const Icon(Icons.add), onPressed: () => context.push('/portal/new'), tooltip: 'New request')]), body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: p?.length ?? 0, itemBuilder: (c, i) { final x = p![i]; return ListTile(leading: const Icon(Icons.person), title: Text(x.requestType), subtitle: Text('Student ${x.studentId} • ${x.details ?? ""}'), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/portal/${x.id}')); }))), floatingActionButton: FloatingActionButton(onPressed: () => context.push('/portal/new'), child: const Icon(Icons.add)));
  }
}
