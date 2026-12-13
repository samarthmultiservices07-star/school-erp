import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/notices/domain/notice.dart';
import 'package:school_erp/features/notices/presentation/notices_providers.dart';
import 'package:school_erp/core/router_context.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});
  @override Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final n = ref.watch(noticesNotifierProvider(inst).select((x) => x.value));
    final loading = ref.watch(noticesNotifierProvider(inst).select((x) => x.isLoading));
    return Scaffold(appBar: AppBar(title: const Text('Notices'), centerTitle: false, actions: [IconButton(icon: const Icon(Icons.add), onPressed: () => context.push('/notices/new'), tooltip: 'New notice')]), body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: n?.length ?? 0, itemBuilder: (c, i) { final x = n![i]; return ListTile(leading: const Icon(Icons.announcement), title: Text(x.title), subtitle: Text(x.body), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/notices/${x.id}')); }))), floatingActionButton: FloatingActionButton(onPressed: () => context.push('/notices/new'), child: const Icon(Icons.add)));
  }
}
