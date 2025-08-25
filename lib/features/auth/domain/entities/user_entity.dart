/// User Entity
///
/// Pure domain entity representing a user.
/// Contains no data layer dependencies.
class UserEntity {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String avatar;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isEmailVerified;
  final bool isActive;
  final String? phone;
  final String? bio;
  final String? address;
  final List<String>? skills;
  final int? experienceYears;
  final String? githubUrl;
  final String? linkedinUrl;
  final Map<String, dynamic>? metadata;

  const UserEntity({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.avatar,
    required this.createdAt,
    required this.updatedAt,
    required this.isEmailVerified,
    required this.isActive,
    this.phone,
    this.bio,
    this.address,
    this.skills,
    this.experienceYears,
    this.githubUrl,
    this.linkedinUrl,
    this.metadata,
  });

  /// Get full name
  String get fullName {
    return '$firstName $lastName'.trim();
  }

  /// Check if user has a specific role
  bool hasRole(String role) {
    final roles = metadata?['roles'] as List<String>?;
    return roles?.contains(role) ?? false;
  }

  /// Copy with method for immutable updates
  UserEntity copyWith({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? avatar,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isEmailVerified,
    bool? isActive,
    String? phone,
    String? bio,
    String? address,
    List<String>? skills,
    int? experienceYears,
    String? githubUrl,
    String? linkedinUrl,
    Map<String, dynamic>? metadata,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      avatar: avatar ?? this.avatar,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isActive: isActive ?? this.isActive,
      phone: phone ?? this.phone,
      bio: bio ?? this.bio,
      address: address ?? this.address,
      skills: skills ?? this.skills,
      experienceYears: experienceYears ?? this.experienceYears,
      githubUrl: githubUrl ?? this.githubUrl,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserEntity &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          email == other.email;

  @override
  int get hashCode => id.hashCode ^ email.hashCode;

  @override
  String toString() {
    return 'UserEntity{id: $id, email: $email, fullName: $fullName, isActive: $isActive}';
  }
}
