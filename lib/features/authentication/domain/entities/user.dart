import 'package:equatable/equatable.dart';

enum UserRole { customer, seller, admin }

class UserProfile extends Equatable {
  final String id;
  final String email;
  final String name;
  final String avatarUrl;
  final String phoneNumber;
  final String address;
  final UserRole role;

  const UserProfile({
    required this.id,
    required this.email,
    required this.name,
    required this.avatarUrl,
    required this.phoneNumber,
    required this.address,
    required this.role,
  });

  UserProfile copyWith({
    String? id,
    String? email,
    String? name,
    String? avatarUrl,
    String? phoneNumber,
    String? address,
    UserRole? role,
  }) {
    return UserProfile(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      role: role ?? this.role,
    );
  }

  @override
  List<Object?> get props => [id, email, name, avatarUrl, phoneNumber, address, role];
}
