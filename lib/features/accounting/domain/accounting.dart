import 'package:equatable/equatable.dart';

class Ledger extends Equatable {
  const Ledger({required this.id, required this.name, required this.institutionId});
  final int id; final String name; final int institutionId;
  @override List<Object?> get props => [id, name, institutionId];
}

class Voucher extends Equatable {
  const Voucher({required this.id, required this.voucherType, required this.voucherDate, this.narration, required this.institutionId});
  final int id; final String voucherType; final DateTime voucherDate; final String? narration; final int institutionId;
  @override List<Object?> get props => [id, voucherType, voucherDate, narration, institutionId];
}

class VoucherLine extends Equatable {
  const VoucherLine({required this.id, required this.voucherId, required this.ledgerId, required this.debit, required this.credit});
  final int id; final int voucherId; final int ledgerId; final double debit; final double credit;
  @override List<Object?> get props => [id, voucherId, ledgerId, debit, credit];
}
