import 'package:hotel_booking/features/profile/domain/entities/profile_entity.dart';

class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.id,
    required super.email,
    super.name,
    super.phone,
    super.profileImage,
    required super.role,
    super.dateOfBirth,
    super.address,
    required super.isEmailVerified,
    required super.createdAt,
    required super.lastUpdated,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      phone: json['phone'],
      profileImage: json['profileImage'],
      role: json['role'],
      dateOfBirth: json['dateOfBirth'] != null 
          ? DateTime.parse(json['dateOfBirth']) 
          : null,
      address: json['address'],
      isEmailVerified: json['isEmailVerified'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      lastUpdated: DateTime.parse(json['lastUpdated']),
    );
  }

  factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel.fromJson(map);
  }

  factory ProfileModel.fromEntity(ProfileEntity entity) {
    return ProfileModel(
      id: entity.id,
      email: entity.email,
      name: entity.name,
      phone: entity.phone,
      profileImage: entity.profileImage,
      role: entity.role,
      dateOfBirth: entity.dateOfBirth,
      address: entity.address,
      isEmailVerified: entity.isEmailVerified,
      createdAt: entity.createdAt,
      lastUpdated: entity.lastUpdated,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'profileImage': profileImage,
      'role': role,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'address': address,
      'isEmailVerified': isEmailVerified,
      'createdAt': createdAt.toIso8601String(),
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  Map<String, dynamic> toMap() {
    return toJson();
  }

  ProfileEntity toEntity() {
    return ProfileEntity(
      id: id,
      email: email,
      name: name,
      phone: phone,
      profileImage: profileImage,
      role: role,
      dateOfBirth: dateOfBirth,
      address: address,
      isEmailVerified: isEmailVerified,
      createdAt: createdAt,
      lastUpdated: lastUpdated,
    );
  }
}
