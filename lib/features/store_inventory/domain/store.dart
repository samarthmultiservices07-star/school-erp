import 'package:equatable/equatable.dart';

class Item extends Equatable {
  const Item({required this.id, required this.name, this.quantity, this.rate, this.reorderLevel, required this.institutionId});
  final int id; final String name; final int? quantity; final double? rate; final int? reorderLevel; final int institutionId;
  @override List<Object?> get props => [id, name, quantity, rate, reorderLevel, institutionId];
}

class StockMovement extends Equatable {
  const StockMovement({required this.id, required this.itemId, required this.movementType, this.quantity, this.party, required this.institutionId});
  final int id; final int itemId; final String movementType; final int? quantity; final String? party; final int institutionId;
  @override List<Object?> get props => [id, itemId, movementType, quantity, party, institutionId];
}

class Asset extends Equatable {
  const Asset({required this.id, required this.name, this.quantity, required this.institutionId});
  final int id; final String name; final int? quantity; final int institutionId;
  @override List<Object?> get props => [id, name, quantity, institutionId];
}
