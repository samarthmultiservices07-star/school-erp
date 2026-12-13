import 'package:equatable/equatable.dart';

class Notice extends Equatable {
  const Notice({required this.id, required this.title, required this.body, this.sendAt, required this.institutionId});
  final int id; final String title; final String body; final DateTime? sendAt; final int institutionId;
  @override List<Object?> get props => [id, title, body, sendAt, institutionId];
}
