import 'package:equatable/equatable.dart';

/// Immutable domain value object for an institution (Module 1).
class Institution extends Equatable {
  const Institution({
    required this.id,
    required this.name,
    required this.type,
    required this.regCode,
    this.board,
    this.address,
    this.phone,
    this.yearName,
    required this.institutionId,
  });

  final int id;
  final String name;
  final String type; // school / junior / senior
  final String regCode; // UDISE / College code
  final String? board;
  final String? address;
  final String? phone;
  final String? yearName;
  final int institutionId;

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        regCode,
        board,
        address,
        phone,
        yearName,
        institutionId,
      ];

  Institution copyWith({
    int? id,
    String? name,
    String? type,
    String? regCode,
    String? board,
    String? address,
    String? phone,
    String? yearName,
    int? institutionId,
  }) {
    return Institution(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      regCode: regCode ?? this.regCode,
      board: board ?? this.board,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      yearName: yearName ?? this.yearName,
      institutionId: institutionId ?? this.institutionId,
    );
  }
}
