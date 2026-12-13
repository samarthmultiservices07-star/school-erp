import 'package:equatable/equatable.dart';

/// Immutable domain value object for a fee receipt/payment (Module 15).
class FeeReceipt extends Equatable {
  const FeeReceipt({
    required this.id,
    required this.studentId,
    required this.feeHead,
    required this.classId,
    required this.installmentNo,
    required this.dueDate,
    required this.amountPaid,
    required this.payMode, // cash / upi / bank / cheque
    this.refNo,
    required this.paidAt,
    required this.institutionId,
  });

  final int id;
  final int studentId;
  final String feeHead;
  final int classId;
  final int installmentNo;
  final DateTime dueDate;
  final double amountPaid;
  final String payMode;
  final String? refNo;
  final DateTime paidAt;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        studentId,
        feeHead,
        classId,
        installmentNo,
        dueDate,
        amountPaid,
        payMode,
        refNo,
        paidAt,
        institutionId,
      ];
}

/// Immutable domain value object for a fee due (outstanding instalment).
class FeeDue extends Equatable {
  const FeeDue({
    required this.id,
    required this.studentId,
    required this.feeStructureId,
    required this.installmentNo,
    required this.dueDate,
    required this.amount,
    required this.amountPaid,
    required this.institutionId,
  });

  final int id;
  final int studentId;
  final int feeStructureId;
  final int installmentNo;
  final DateTime dueDate;
  final double amount;
  final double amountPaid;
  final int institutionId;

  double get balance => amount - amountPaid;

  @override
  List<Object?> get props => [
        id,
        studentId,
        feeStructureId,
        installmentNo,
        dueDate,
        amount,
        amountPaid,
        institutionId,
      ];
}
