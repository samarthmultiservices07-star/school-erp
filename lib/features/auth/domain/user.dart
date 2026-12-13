import 'package:equatable/equatable.dart';

/// Immutable domain value object for an authenticated user.
class User extends Equatable {
  const User({
    required this.id,
    required this.fullName,
    required this.phone,
    this.email,
    required this.roleId,
    required this.institutionId,
  });

  final int id;
  final String fullName;
  final String phone;
  final String? email;
  final int roleId;
  final int? institutionId;

  @override
  List<Object?> get props => [id, fullName, phone, email, roleId, institutionId];

  User copyWith({
    int? id,
    String? fullName,
    String? phone,
    String? email,
    int? roleId,
    int? institutionId,
  }) {
    return User(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      email: email,
      roleId: roleId ?? this.roleId,
      institutionId: institutionId ?? this.institutionId,
    );
  }
}
