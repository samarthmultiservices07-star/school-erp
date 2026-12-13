import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/transport/domain/transport.dart';
import 'package:school_erp/features/transport/presentation/transport_providers.dart';
import 'package:school_erp/core/router_context.dart';

class TransportScreen extends ConsumerWidget {
  const TransportScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final vehicles = ref.watch(transportNotifierProvider(inst).select((s) => s.value));
    final loading = ref.watch(transportNotifierProvider(inst).select((s) => s.isLoading));
    return Scaffold(appBar: AppBar(title: const Text('Transport'), centerTitle: false, actions: [IconButton(icon: const Icon(Icons.add), onPressed: () => context.push('/transport/new'), tooltip: 'New vehicle')]), body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: vehicles?.length ?? 0, itemBuilder: (c, i) { final x = vehicles![i]; return ListTile(leading: const Icon(Icons.directions_bus), title: Text(x.vehicleNo), subtitle: Text('Driver: ${x.driverName ?? "-"} • Capacity: ${x.capacity ?? "-"}'), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/transport/${x.id}')); }))), floatingActionButton: FloatingActionButton(onPressed: () => context.push('/transport/new'), child: const Icon(Icons.add)));
  }
}
