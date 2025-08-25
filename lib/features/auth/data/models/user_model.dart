/// User Data Model
///
/// Data layer model for User with JSON serialization.
/// Converts between API responses and domain entities.
library;

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/user_entity.dart';

part 'user_model.g.dart';

/// User model for data layer
///
/// Handles JSON serialization and conversion to domain entities.
@JsonSerializable()
class UserModel {
  final String id;
  final String email;
  final String? firstName;
  final String? lastName;
  final String? avatar;
  final String? phone;
  final String? bio;
  final String? address;
  final List<String>? skills;
  final int? experienceYears;
  final String? githubUrl;
  final String? linkedinUrl;
  final String role;
  final String status;
  final String createdAt;
  final String updatedAt;
  final bool? isEmailVerified;
  final bool? isActive;
  final Map<String, dynamic>? metadata;

  const UserModel({
    required this.id,
    required this.email,
    this.firstName,
    this.lastName,
    this.avatar,
    this.phone,
    this.bio,
    this.address,
    this.skills,
    this.experienceYears,
    this.githubUrl,
    this.linkedinUrl,
    required this.role,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.isEmailVerified,
    this.isActive,
    this.metadata,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  /// Convert to domain entity
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      email: email,
      firstName: firstName ?? '',
      lastName: lastName ?? '',
      avatar: avatar ?? '',
      createdAt: _parseDateTime(createdAt) ?? DateTime.now(),
      updatedAt: _parseDateTime(updatedAt) ?? DateTime.now(),
      isEmailVerified: isEmailVerified ?? false,
      isActive: isActive ?? true,
      phone: phone,
      bio: bio,
      address: address,
      skills: skills,
      experienceYears: experienceYears,
      githubUrl: githubUrl,
      linkedinUrl: linkedinUrl,
      metadata: {
        'role': role,
        'status': status,
        if (metadata != null) ...metadata!,
      },
    );
  }

  /// Create UserModel from domain entity
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      email: entity.email,
      firstName: entity.firstName.isNotEmpty ? entity.firstName : null,
      lastName: entity.lastName.isNotEmpty ? entity.lastName : null,
      avatar: entity.avatar.isNotEmpty ? entity.avatar : null,
      role: entity.metadata?['role'] as String? ?? 'user',
      status: entity.metadata?['status'] as String? ??
          (entity.isActive ? 'active' : 'inactive'),
      createdAt: entity.createdAt.toIso8601String(),
      updatedAt: entity.updatedAt.toIso8601String(),
      isEmailVerified: entity.isEmailVerified,
      isActive: entity.isActive,
      phone: entity.phone,
      bio: entity.bio,
      address: entity.address,
      skills: entity.skills,
      experienceYears: entity.experienceYears,
      githubUrl: entity.githubUrl,
      linkedinUrl: entity.linkedinUrl,
      metadata: entity.metadata,
    );
  }

  /// Get full name
  String get fullName {
    if (firstName != null && lastName != null) {
      return '$firstName $lastName';
    } else if (firstName != null) {
      return firstName!;
    } else if (lastName != null) {
      return lastName!;
    }
    return email;
  }

  /// Parse DateTime from string
  DateTime? _parseDateTime(String? dateString) {
    if (dateString == null) return null;
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Copy with method
  UserModel copyWith({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? avatar,
    String? phone,
    String? bio,
    String? address,
    List<String>? skills,
    int? experienceYears,
    String? githubUrl,
    String? linkedinUrl,
    String? role,
    String? status,
    String? createdAt,
    String? updatedAt,
    bool? isEmailVerified,
    bool? isActive,
    Map<String, dynamic>? metadata,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      avatar: avatar ?? this.avatar,
      phone: phone ?? this.phone,
      bio: bio ?? this.bio,
      address: address ?? this.address,
      skills: skills ?? this.skills,
      experienceYears: experienceYears ?? this.experienceYears,
      githubUrl: githubUrl ?? this.githubUrl,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      role: role ?? this.role,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isActive: isActive ?? this.isActive,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  String toString() {
    return 'UserModel{id: $id, email: $email, fullName: $fullName, role: $role, status: $status}';
  }
}
