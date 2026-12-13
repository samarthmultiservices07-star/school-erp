import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/institution_setup/domain/institution.dart';
import 'package:school_erp/features/institution_setup/presentation/institutions_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb institutions list view (Module 1).
class InstitutionsListScreen extends ConsumerWidget {
  const InstitutionsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;

    final institutions = ref.watch(
      institutionsNotifierProvider(institutionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      institutionsNotifierProvider(institutionId).select((s) => s.isLoading),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Institution Setup'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/institutions/new'),
            tooltip: 'New institution (Alt+N)',
          ),
        ],
      ),
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: institutions?.length ?? 0,
                itemBuilder: (context, i) {
                  final inst = institutions![i];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(inst.name.substring(0, 1).toUpperCase()),
                    ),
                    title: Text(inst.name),
                    subtitle: Text('${inst.type} • ${inst.regCode}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/institutions/${inst.id}'),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/institutions/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
