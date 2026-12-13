import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:school_erp/core/theme/app_theme.dart';
import 'package:school_erp/core/theme/tokens.dart';
import 'package:school_erp/features/timetable/domain/timetable.dart';
import 'package:school_erp/features/timetable/presentation/timetable_providers.dart';
import 'package:school_erp/core/router_context.dart';

/// Dumb timetable grid view (Module 9).
/// Weekly grid (day × period). Select cell with arrow keys, Enter to assign
/// subject. Teacher double-booked = red warning. Substitute periods tab.
class TimetableScreen extends ConsumerStatefulWidget {
  const TimetableScreen({super.key});

  @override
  ConsumerState<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends ConsumerState<TimetableScreen> {
  final List<String> _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  final int _periods = 8;

  @override
  Widget build(BuildContext context) {
    final institutionId = int.tryParse(
      context.queryParameters['inst'] ?? "0",
    ) ??
        0;
    final divisionId = int.tryParse(
      context.queryParameters['div'] ?? "0",
    ) ??
        0;

    final slots = ref.watch(
      timetableNotifierProvider(divisionId).select((s) => s.value),
    );
    final isLoading = ref.watch(
      timetableNotifierProvider(divisionId).select((s) => s.isLoading),
    );

    // Index slots by (weekday, period)
    final Map<String, TimetableSlot> byCell = {};
    final slotList = slots is List<TimetableSlot>
        ? slots
        : const <TimetableSlot>[];
    for (final s in slotList) {
      byCell['${s.weekday}|${s.periodNo}'] = s;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Timetable'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/timetable/new'),
            tooltip: 'Edit timetable',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: AppSpacing.cardPadding.copyWith(bottom: 0),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Division'),
                subtitle: Text(
                  divisionId == 0 ? 'Select division' : 'Division $divisionId',
                ),
                trailing: const Icon(Icons.keyboard_arrow_down),
                onTap: () {
                  // Division picker in full implementation
                },
              ),
            ),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : GridView.builder(
                      padding: AppSpacing.cardPadding,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _periods + 1,
                        childAspectRatio: 1.6,
                        crossAxisSpacing: 4,
                        mainAxisSpacing: 4,
                      ),
                      itemCount: (_weekdays.length + 1) * (_periods + 1),
                      itemBuilder: (context, index) {
                        final row = index ~/ (_periods + 1);
                        final col = index % (_periods + 1);

                        // Header row (weekdays)
                        if (row == 0) {
                          if (col == 0) {
                            return Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: AppRadius.input,
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: const Text(
                                'Day \\ Period',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            );
                          }
                          final day = _weekdays[col - 1];
                          return Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: AppRadius.input,
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Text(
                              day.substring(0, 3),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          );
                        }

                        // Header column (periods)
                        if (col == 0) {
                          final period = row;
                          return Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: AppRadius.input,
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Text(
                              'P$period',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          );
                        }

                        final day = _weekdays[row - 1];
                        final period = col;
                        final key = '${day}|$period';
                        final slot = byCell[key];

                        final bool doubleBooked = (slots ?? [])
                            .where((s) => s.weekday == day && s.periodNo == period)
                            .length > 1;

                        return Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: slot != null
                                ? (doubleBooked
                                    ? Colors.red.shade100
                                    : Colors.blue.shade50)
                                : Colors.white,
                            borderRadius: AppRadius.input,
                            border: Border.all(
                              color: doubleBooked
                                  ? Colors.red
                                  : (slot != null
                                      ? Colors.blue.shade200
                                      : Colors.grey.shade300),
                            ),
                          ),
                          child: slot == null
                              ? const Text(
                                  '-',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                  ),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      slot.subjectId.toString(),
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'T${slot.teacherId}',
                                      style: const TextStyle(
                                        fontSize: 9,
                                        color: Colors.grey,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/timetable/new'),
        child: const Icon(Icons.edit),
      ),
    );
  }
}
