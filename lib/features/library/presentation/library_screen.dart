import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/library/domain/library.dart';
import 'package:school_erp/features/library/presentation/library_providers.dart';
import 'package:school_erp/core/router_context.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final books = ref.watch(libraryNotifierProvider(inst).select((s) => s.value));
    final loading = ref.watch(libraryNotifierProvider(inst).select((s) => s.isLoading));
    return Scaffold(appBar: AppBar(title: const Text('Library'), centerTitle: false, actions: [IconButton(icon: const Icon(Icons.add), onPressed: () => context.push('/library/new'), tooltip: 'New book')]), body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: books?.length ?? 0, itemBuilder: (c, i) { final x = books![i]; return ListTile(leading: const Icon(Icons.book), title: Text(x.title), subtitle: Text('Accession: ${x.accessionNo} • Author: ${x.author ?? "-"}'), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/library/${x.id}')); }))), floatingActionButton: FloatingActionButton(onPressed: () => context.push('/library/new'), child: const Icon(Icons.add)));
  }
}
