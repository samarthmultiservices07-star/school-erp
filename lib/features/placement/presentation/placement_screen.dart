import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/placement/domain/placement.dart';
import 'package:school_erp/features/placement/presentation/placement_providers.dart';
import 'package:school_erp/core/router_context.dart';

class PlacementScreen extends ConsumerWidget {
  const PlacementScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final drives = ref.watch(placementNotifierProvider(inst).select((s) => s.value));
    final loading = ref.watch(placementNotifierProvider(inst).select((s) => s.isLoading));
    return Scaffold(appBar: AppBar(title: const Text('Placement & Alumni'), centerTitle: false), body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: drives?.length ?? 0, itemBuilder: (c, i) { final x = drives![i]; return ListTile(leading: const Icon(Icons.work), title: Text(x.companyName), subtitle: Text('${x.jobRole ?? ""} • ₹${x.packageLpa?.toStringAsFixed(1) ?? "0"} LPA'), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/placement/${x.id}')); }))));
  }
}
