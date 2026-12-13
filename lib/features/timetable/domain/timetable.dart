import 'package:equatable/equatable.dart';

/// Immutable domain value object for a timetable slot (Module 9).
class TimetableSlot extends Equatable {
  const TimetableSlot({
    required this.id,
    required this.divisionId,
    required this.weekday, // Monday..Sunday
    required this.periodNo,
    this.startTime, // HH:mm
    this.endTime, // HH:mm
    required this.subjectId,
    required this.teacherId,
    this.room,
    required this.institutionId,
  });

  final int id;
  final int divisionId;
  final String weekday;
  final int periodNo;
  final String? startTime;
  final String? endTime;
  final int subjectId;
  final int teacherId;
  final String? room;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        divisionId,
        weekday,
        periodNo,
        startTime,
        endTime,
        subjectId,
        teacherId,
        room,
        institutionId,
      ];
}
