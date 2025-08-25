import 'package:bloc_clean_coding/features/auth/domain/entities/user_entity.dart';

/// Test data constants
class TestData {
  TestData._();

  // User test data
  static const testEmail = 'test@example.com';
  static const testPassword = 'password123';
  static const testFirstName = 'John';
  static const testLastName = 'Doe';
  static const testUserId = '1';

  static const testUser = UserEntity(
    id: testUserId,
    email: testEmail,
    firstName: testFirstName,
    lastName: testLastName,
    isEmailVerified: true,
    isActive: true,
    roles: ['user'],
  );

  static const testAdminUser = UserEntity(
    id: '2',
    email: 'admin@example.com',
    firstName: 'Admin',
    lastName: 'User',
    isEmailVerified: true,
    isActive: true,
    roles: ['admin', 'user'],
  );

  // Invalid test data
  static const invalidEmail = 'invalid-email';
  static const shortPassword = '123';
  static const emptyString = '';

  // Error messages
  static const networkErrorMessage =
      'Network connection error. Please check your internet connection.';
  static const serverErrorMessage = 'Server error. Please try again later.';
  static const authErrorMessage =
      'Authentication failed. Please check your credentials.';
  static const validationErrorMessage =
      'Please check your input and try again.';
  static const unknownErrorMessage =
      'An unexpected error occurred. Please try again.';
}

/// Test utilities for common test operations
class TestUtils {
  TestUtils._();

  /// Creates a delay for testing async operations
  static Future<void> delay(
      [Duration duration = const Duration(milliseconds: 100)]) {
    return Future.delayed(duration);
  }

  /// Validates email format using the same regex as the app
  static bool isValidEmail(String email) {
    return RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(email);
  }

  /// Validates password length
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }
}
