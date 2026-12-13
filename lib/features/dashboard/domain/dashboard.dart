import 'package:equatable/equatable.dart';

/// Saved report shown on the dashboard (Module 25).
class SavedReport extends Equatable {
  const SavedReport({
    required this.id,
    required this.reportType,
    required this.format,
    required this.institutionId,
    this.fromDate,
    this.toDate,
  });

  final int id;
  final String reportType;
  final String format;
  final int institutionId;
  final DateTime? fromDate;
  final DateTime? toDate;

  @override
  List<Object?> get props =>
      [id, reportType, format, institutionId, fromDate, toDate];
}
