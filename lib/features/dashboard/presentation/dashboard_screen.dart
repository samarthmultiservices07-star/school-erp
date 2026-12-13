import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/auth/presentation/auth_providers.dart';
import 'package:school_erp/features/auth/presentation/session_gate.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gate = sessionGate;
    final inst = gate.institutionId ?? 0;
    final school = gate.institutionName ?? 'Your school';
    final name = gate.fullName ?? 'there';
    final modules = <_Module>[
      _Module('Students', Icons.groups, '/students?inst=$inst'),
      _Module('Admissions', Icons.how_to_reg, '/admissions?inst=$inst'),
      _Module('Attendance', Icons.fact_check, '/attendance?inst=$inst'),
      _Module('Fees', Icons.payments, '/fees?inst=$inst'),
      _Module('Exams', Icons.assignment, '/exams?inst=$inst'),
      _Module('Timetable', Icons.schedule, '/timetable?inst=$inst'),
      _Module('Homework', Icons.menu_book, '/homework?inst=$inst'),
      _Module('Staff', Icons.badge, '/staff?inst=$inst'),
      _Module('Notices', Icons.campaign, '/notices?inst=$inst'),
      _Module('Library', Icons.local_library, '/library?inst=$inst'),
      _Module('Transport', Icons.directions_bus, '/transport?inst=$inst'),
      _Module('Hostel', Icons.apartment, '/hostel?inst=$inst'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(school),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => ref.read(authNotifierProvider.notifier).logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Text(
              'Welcome, $name',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Your school is ready. Open a module to start adding records.',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 900
                    ? 4
                    : constraints.maxWidth >= 600
                        ? 3
                        : 2;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: modules.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.35,
                  ),
                  itemBuilder: (context, index) {
                    final module = modules[index];
                    return _ModuleCard(module: module);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Module {
  const _Module(this.label, this.icon, this.path);
  final String label;
  final IconData icon;
  final String path;
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({required this.module});
  final _Module module;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surface,
      borderRadius: AppRadius.card,
      child: InkWell(
        borderRadius: AppRadius.card,
        onTap: () => context.push(module.path),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: AppRadius.card,
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(module.icon, color: scheme.primary),
                const Spacer(),
                Text(
                  module.label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
