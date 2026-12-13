import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/store_inventory/domain/store.dart';
import 'package:school_erp/features/store_inventory/presentation/store_providers.dart';
import 'package:school_erp/core/router_context.dart';

class StoreScreen extends ConsumerWidget {
  const StoreScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final items = ref.watch(storeNotifierProvider(inst).select((s) => s.value));
    final loading = ref.watch(storeNotifierProvider(inst).select((s) => s.isLoading));
    return Scaffold(appBar: AppBar(title: const Text('Store & Inventory'), centerTitle: false, actions: [IconButton(icon: const Icon(Icons.add), onPressed: () => context.push('/store/new'), tooltip: 'New item')]), body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: items?.length ?? 0, itemBuilder: (c, i) { final x = items![i]; return ListTile(leading: const Icon(Icons.inventory), title: Text(x.name), subtitle: Text('Qty: ${x.quantity ?? "-"} • Reorder: ${x.reorderLevel ?? "-"}'), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/store/${x.id}')); }))), floatingActionButton: FloatingActionButton(onPressed: () => context.push('/store/new'), child: const Icon(Icons.add)));
  }
}
