import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/attendance/domain/attendance.dart';
import 'package:school_erp/features/attendance/presentation/attendance_providers.dart';
import 'package:school_erp/features/students/presentation/students_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb attendance grid view (Module 6).
/// Top: Date, Class, Division. Below: student checkbox grid.
/// All default Present. A Absent, P Present, L Leave, Ctrl+S Save.
class AttendanceScreen extends ConsumerStatefulWidget {
  const AttendanceScreen({super.key});

  @override
  ConsumerState<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends ConsumerState<AttendanceScreen> {
  final Map<int, String> _statusByStudent = {};
  final Map<int, String?> _remarksByStudent = {};
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;
    final divisionId = int.tryParse(
      context.queryParameters['div'] ?? "0",
    ) ??
        0;

    // Watch students for the division (from students notifier)
    final studentsAsync = ref.watch(
      studentsNotifierProvider(institutionId).select((s) => s.value),
    );

    // Watch attendance records for division/date
    final attendanceAsync = ref.watch(
      attendanceNotifierProvider(
        {
          'institutionId': institutionId,
          'divisionId': divisionId,
          'date': _selectedDate,
        },
      ).select((s) => s.value),
    );

    final isLoading = ref.watch(
      attendanceNotifierProvider(
        {
          'institutionId': institutionId,
          'divisionId': divisionId,
          'date': _selectedDate,
        },
      ).select((s) => s.isLoading),
    );

    // Seed defaults: all Present
    final students = studentsAsync ?? [];
    final existing = attendanceAsync ?? <StudentAttendanceRecord>[];
    for (final s in students) {
      if (!_statusByStudent.containsKey(s.id)) {
        final existingRec = existing.firstWhere(
          (r) => r.studentId == s.id,
          orElse: () => StudentAttendanceRecord(
            id: -1,
            studentId: s.id,
            divisionId: divisionId,
            attDate: _selectedDate,
            status: 'P',
            institutionId: institutionId,
          ),
        );
        _statusByStudent[s.id] = existingRec.status;
        _remarksByStudent[s.id] = existingRec.remark;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Attendance'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () async {
              await _save(ref, institutionId, divisionId);
            },
            tooltip: 'Save (Ctrl+S)',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: AppSpacing.cardPadding.copyWith(bottom: 0),
              child: Row(
                children: [
                  Expanded(
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Date'),
                      subtitle: Text(DateFormat.yMd().format(_selectedDate)),
                      trailing: IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2030),
                            initialDate: _selectedDate,
                          );
                          if (picked != null) {
                            setState(() => _selectedDate = picked);
                            ref.invalidate(
                              attendanceNotifierProvider(
                                {
                                  'institutionId': institutionId,
                                  'divisionId': divisionId,
                                  'date': picked,
                                },
                              ),
                            );
                            _statusByStudent.clear();
                            _remarksByStudent.clear();
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Division'),
                      subtitle: const Text('Select division'),
                      trailing: const Icon(Icons.keyboard_arrow_down),
                      onTap: () {
                        // Division picker in full implementation
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: students.length,
                      itemBuilder: (context, i) {
                        final s = students[i];
                        final status = _statusByStudent[s.id] ?? 'P';
                        return ListTile(
                          leading: CircleAvatar(
                            child: Text(s.fullName.substring(0, 1).toUpperCase()),
                          ),
                          title: Text(s.fullName),
                          subtitle: Text('GR ${s.grNo}'),
                          trailing: DropdownButton<String>(
                            value: status,
                            items: const [
                              DropdownMenuItem(value: 'P', child: Text('Present')),
                              DropdownMenuItem(value: 'A', child: Text('Absent')),
                              DropdownMenuItem(value: 'L', child: Text('Leave')),
                            ],
                            onChanged: (v) {
                              if (v != null) {
                                setState(() => _statusByStudent[s.id] = v);
                              }
                            },
                          ),
                          onTap: () {
                            // remark entry in full implementation
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save(WidgetRef ref, int institutionId, int divisionId) async {
    final repo = ref.read(attendanceRepositoryProvider);
    final result = await repo.saveAttendance(
      institutionId: institutionId,
      divisionId: divisionId,
      date: _selectedDate,
      statusByStudentId: _statusByStudent,
      remarksByStudentId: _remarksByStudent,
    );
    result.when(
      ok: (_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Attendance saved')),
        );
        ref.invalidate(
          attendanceNotifierProvider(
            {
              'institutionId': institutionId,
              'divisionId': divisionId,
              'date': _selectedDate,
            },
          ),
        );
      },
      err: (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Save failed: ${failure.code}')),
        );
      },
    );
  }
}
