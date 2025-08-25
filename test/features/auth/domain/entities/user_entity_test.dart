import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_clean_coding/features/auth/domain/entities/user_entity.dart';

void main() {
  group('UserEntity', () {
    final testUser = UserEntity(
      id: '1',
      email: 'test@example.com',
      firstName: 'John',
      lastName: 'Doe',
      avatar: 'https://example.com/avatar.jpg',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      isEmailVerified: true,
      isActive: true,
      phone: '1234567890',
      bio: 'Software Engineer',
      address: '123 Main St, Anytown, USA',
      skills: ['Flutter', 'Dart', 'Node.js'],
      experienceYears: 5,
      githubUrl: 'https://github.com/johndoe',
      linkedinUrl: 'https://www.linkedin.com/in/johndoe',
      metadata: {'department': 'IT'},
    );

    group('Constructor', () {
      test('should create user with all required fields', () {
        final user = UserEntity(
          id: '1',
          email: 'test@example.com',
          firstName: 'John',
          lastName: 'Doe',
          avatar: 'https://example.com/avatar.jpg',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          isEmailVerified: true,
          isActive: true,
          phone: '1234567890',
          bio: 'Software Engineer',
          address: '123 Main St, Anytown, USA',
          skills: ['Flutter', 'Dart', 'Node.js'],
          experienceYears: 5,
          githubUrl: 'https://github.com/johndoe',
          linkedinUrl: 'https://www.linkedin.com/in/johndoe',
          metadata: {'department': 'IT'},
        );

        expect(user.id, equals('1'));
        expect(user.email, equals('test@example.com'));
        expect(user.firstName, isNull);
        expect(user.lastName, isNull);
        expect(user.isEmailVerified, equals(false));
        expect(user.isActive, equals(true));
        expect(user.phone, equals('1234567890'));
        expect(user.bio, equals('Software Engineer'));
        expect(user.address, equals('123 Main St, Anytown, USA'));
        expect(user.skills, equals(['Flutter', 'Dart', 'Node.js']));
        expect(user.experienceYears, equals(5));
        expect(user.githubUrl, equals('https://github.com/johndoe'));
        expect(user.linkedinUrl, equals('https://www.linkedin.com/in/johndoe'));
        expect(user.metadata, equals({'department': 'IT'}));
      });

      test('should create user with optional fields', () {
        expect(testUser.id, equals('1'));
        expect(testUser.email, equals('test@example.com'));
        expect(testUser.firstName, equals('John'));
        expect(testUser.lastName, equals('Doe'));
        expect(testUser.avatar, equals('https://example.com/avatar.jpg'));
        expect(testUser.isEmailVerified, equals(true));
        expect(testUser.isActive, equals(true));
        expect(testUser.phone, equals('1234567890'));
        expect(testUser.bio, equals('Software Engineer'));
        expect(testUser.address, equals('123 Main St, Anytown, USA'));
        expect(testUser.skills, equals(['Flutter', 'Dart', 'Node.js']));
        expect(testUser.experienceYears, equals(5));
        expect(testUser.githubUrl, equals('https://github.com/johndoe'));
        expect(testUser.linkedinUrl,
            equals('https://www.linkedin.com/in/johndoe'));
        expect(testUser.metadata, equals({'department': 'IT'}));
      });
    });

    group('fullName getter', () {
      test('should return full name when both first and last name are provided',
          () {
        expect(testUser.fullName, equals('John Doe'));
      });

      test('should return first name when only first name is provided', () {
        final user = UserEntity(
          id: '1',
          email: 'test@example.com',
          firstName: 'John',
          lastName: 'Doe',
          avatar: 'https://example.com/avatar.jpg',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          isEmailVerified: true,
          isActive: true,
          phone: '1234567890',
          bio: 'Software Engineer',
          address: '123 Main St, Anytown, USA',
          skills: const ['Flutter', 'Dart', 'Node.js'],
          experienceYears: 5,
          githubUrl: 'https://github.com/johndoe',
          linkedinUrl: 'https://www.linkedin.com/in/johndoe',
          metadata: const {'department': 'IT'},
        );

        expect(user.fullName, equals('John'));
      });

      test('should return last name when only last name is provided', () {
        const user = UserEntity(
          id: '1',
          email: 'test@example.com',
          lastName: 'Doe',
        );

        expect(user.fullName, equals('Doe'));
      });

      test('should return email when no names are provided', () {
        const user = UserEntity(
          id: '1',
          email: 'test@example.com',
        );

        expect(user.fullName, equals('test@example.com'));
      });
    });

    group('initials getter', () {
      test('should return initials when both first and last name are provided',
          () {
        expect(testUser.initials, equals('JD'));
      });

      test(
          'should return first letter of first name when only first name is provided',
          () {
        const user = UserEntity(
          id: '1',
          email: 'test@example.com',
          firstName: 'john',
        );

        expect(user.initials, equals('J'));
      });

      test('should return first letter of email when no names are provided',
          () {
        const user = UserEntity(
          id: '1',
          email: 'test@example.com',
        );

        expect(user.initials, equals('T'));
      });
    });

    group('Role management', () {
      test('hasRole should return true when user has the role', () {
        expect(testUser.hasRole('user'), isTrue);
        expect(testUser.hasRole('admin'), isTrue);
      });

      test('hasRole should return false when user does not have the role', () {
        expect(testUser.hasRole('superadmin'), isFalse);
        expect(testUser.hasRole('guest'), isFalse);
      });

      test('hasAnyRole should return true when user has at least one role', () {
        expect(testUser.hasAnyRole(['guest', 'user']), isTrue);
        expect(testUser.hasAnyRole(['admin', 'superadmin']), isTrue);
      });

      test('hasAnyRole should return false when user has none of the roles',
          () {
        expect(testUser.hasAnyRole(['guest', 'superadmin']), isFalse);
      });

      test('hasAllRoles should return true when user has all roles', () {
        expect(testUser.hasAllRoles(['user', 'admin']), isTrue);
        expect(testUser.hasAllRoles(['user']), isTrue);
      });

      test('hasAllRoles should return false when user does not have all roles',
          () {
        expect(testUser.hasAllRoles(['user', 'admin', 'superadmin']), isFalse);
        expect(testUser.hasAllRoles(['guest']), isFalse);
      });
    });

    group('copyWith', () {
      test('should create new instance with updated values', () {
        final updatedUser = testUser.copyWith(
          firstName: 'Jane',
          lastName: 'Smith',
          isEmailVerified: false,
        );

        expect(updatedUser.id, equals(testUser.id));
        expect(updatedUser.email, equals(testUser.email));
        expect(updatedUser.firstName, equals('Jane'));
        expect(updatedUser.lastName, equals('Smith'));
        expect(updatedUser.isEmailVerified, equals(false));
        expect(updatedUser.isActive, equals(testUser.isActive));
        expect(updatedUser.roles, equals(testUser.roles));
      });

      test('should retain original values when no new values provided', () {
        final copiedUser = testUser.copyWith();

        expect(copiedUser.id, equals(testUser.id));
        expect(copiedUser.email, equals(testUser.email));
        expect(copiedUser.firstName, equals(testUser.firstName));
        expect(copiedUser.lastName, equals(testUser.lastName));
        expect(copiedUser.isEmailVerified, equals(testUser.isEmailVerified));
        expect(copiedUser.isActive, equals(testUser.isActive));
        expect(copiedUser.roles, equals(testUser.roles));
      });

      test('should update roles correctly', () {
        final updatedUser = testUser.copyWith(
          roles: ['guest'],
        );

        expect(updatedUser.roles, equals(['guest']));
        expect(updatedUser.hasRole('user'), isFalse);
        expect(updatedUser.hasRole('guest'), isTrue);
      });
    });

    group('Equality', () {
      test('should be equal when all properties are the same', () {
        const user1 = UserEntity(
          id: '1',
          email: 'test@example.com',
          firstName: 'John',
          lastName: 'Doe',
          isEmailVerified: true,
          roles: ['user'],
        );

        const user2 = UserEntity(
          id: '1',
          email: 'test@example.com',
          firstName: 'John',
          lastName: 'Doe',
          isEmailVerified: true,
          roles: ['user'],
        );

        expect(user1, equals(user2));
        expect(user1.hashCode, equals(user2.hashCode));
      });

      test('should not be equal when properties differ', () {
        const user1 = UserEntity(
          id: '1',
          email: 'test@example.com',
        );

        const user2 = UserEntity(
          id: '2',
          email: 'test@example.com',
        );

        expect(user1, isNot(equals(user2)));
      });
    });

    group('toString', () {
      test('should return string representation with key information', () {
        final userString = testUser.toString();

        expect(userString, contains('UserEntity'));
        expect(userString, contains('id: 1'));
        expect(userString, contains('email: test@example.com'));
        expect(userString, contains('fullName: John Doe'));
        expect(userString, contains('isActive: true'));
      });
    });
  });
}
