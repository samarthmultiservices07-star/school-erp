import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/hostel/domain/hostel.dart';
import 'package:school_erp/features/hostel/presentation/hostel_providers.dart';
import 'package:school_erp/core/router_context.dart';

class HostelScreen extends ConsumerWidget {
  const HostelScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final rooms = ref.watch(hostelNotifierProvider(inst).select((s) => s.value));
    final loading = ref.watch(hostelNotifierProvider(inst).select((s) => s.isLoading));
    return Scaffold(appBar: AppBar(title: const Text('Hostel'), centerTitle: false, actions: [IconButton(icon: const Icon(Icons.add), onPressed: () => context.push('/hostel/new'), tooltip: 'New room')]), body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: rooms?.length ?? 0, itemBuilder: (c, i) { final x = rooms![i]; return ListTile(leading: const Icon(Icons.hotel), title: Text('${x.block} - ${x.roomNo}'), subtitle: Text('Beds: ${x.beds ?? "-"}'), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/hostel/${x.id}')); }))), floatingActionButton: FloatingActionButton(onPressed: () => context.push('/hostel/new'), child: const Icon(Icons.add)));
  }
}
