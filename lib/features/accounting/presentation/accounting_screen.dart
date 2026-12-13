import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/accounting/domain/accounting.dart';
import 'package:school_erp/features/accounting/presentation/accounting_providers.dart';
import 'package:school_erp/core/router_context.dart';

class AccountingScreen extends ConsumerWidget {
  const AccountingScreen({super.key});
  @override Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;
    final v = ref.watch(vouchersNotifierProvider(inst).select((s) => s.value));
    final loading = ref.watch(vouchersNotifierProvider(inst).select((s) => s.isLoading));
    return Scaffold(appBar: AppBar(title: const Text('Accounting'), centerTitle: false, actions: [IconButton(icon: const Icon(Icons.add), onPressed: () => context.push('/accounting/new'), tooltip: 'New voucher')]), body: SafeArea(child: loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(itemCount: v?.length ?? 0, itemBuilder: (c, i) { final x = v![i]; return ListTile(leading: const Icon(Icons.receipt), title: Text(x.voucherType), subtitle: Text('${x.voucherDate.toString().split(" ")[0]} • ${x.narration ?? ""}'), trailing: const Icon(Icons.chevron_right), onTap: () => context.push('/accounting/${x.id}')); }))), floatingActionButton: FloatingActionButton(onPressed: () => context.push('/accounting/new'), child: const Icon(Icons.add)));
  }
}
