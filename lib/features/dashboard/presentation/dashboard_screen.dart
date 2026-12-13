import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/dashboard/domain/dashboard.dart';
import 'package:school_erp/features/dashboard/presentation/dashboard_providers.dart';
import 'package:school_erp/core/router_context.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inst = int.tryParse(context.queryParameters['inst'] ?? "0") ?? 0;

    final reports = ref.watch(
      dashboardNotifierProvider(inst).select((s) => s.value),
    );
    final loading = ref.watch(
      dashboardNotifierProvider(inst).select((s) => s.isLoading),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard & Reports'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/dashboard/new'),
            tooltip: 'New report',
          ),
        ],
      ),
      body: SafeArea(
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: reports?.length ?? 0,
                itemBuilder: (context, i) {
                  final r = reports![i];
                  return ListTile(
                    leading: const Icon(Icons.insert_chart),
                    title: Text(r.reportType),
                    subtitle: Text(r.format),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/dashboard/${r.id}'),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/dashboard/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
