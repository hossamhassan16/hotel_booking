import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String email;
  final String? name;
  final String? phone;
  final String? profileImage;
  final String role;
  final DateTime? dateOfBirth;
  final String? address;
  final bool isEmailVerified;
  final DateTime createdAt;
  final DateTime lastUpdated;

  const ProfileEntity({
    required this.id,
    required this.email,
    this.name,
    this.phone,
    this.profileImage,
    required this.role,
    this.dateOfBirth,
    this.address,
    required this.isEmailVerified,
    required this.createdAt,
    required this.lastUpdated,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        phone,
        profileImage,
        role,
        dateOfBirth,
        address,
        isEmailVerified,
        createdAt,
        lastUpdated,
      ];
}
