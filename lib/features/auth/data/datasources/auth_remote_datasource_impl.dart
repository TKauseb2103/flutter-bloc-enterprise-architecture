import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/base_remote_datasource.dart';
import '../../../../core/utils/result.dart';
import '../models/user_model.dart';
import 'auth_remote_datasource.dart';

/// Implementation of authentication remote data source
class AuthRemoteDataSourceImpl extends BaseRemoteDataSource
    implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl({
    required super.apiService,
    required super.logger,
  });

  @override
  Future<Result<UserModel, Failure>> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    return executeRequest(
      () => apiService.post(
        ApiEndpoints.login,
        data: {
          'email': email,
          'password': password,
          'remember_me': rememberMe,
        },
      ),
      (data) => UserModel.fromJson(data['user'] as Map<String, dynamic>),
      'Login',
    );
  }

  @override
  Future<Result<void, Failure>> logout() async {
    return executeVoidRequest(
      () => apiService.post(ApiEndpoints.logout),
      'Logout',
    );
  }

  @override
  Future<Result<UserModel, Failure>> register({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    return executeRequest(
      () => apiService.post(
        ApiEndpoints.register,
        data: {
          'email': email,
          'password': password,
          if (firstName != null) 'first_name': firstName,
          if (lastName != null) 'last_name': lastName,
        },
      ),
      (data) => UserModel.fromJson(data['user'] as Map<String, dynamic>),
      'Register',
    );
  }

  @override
  Future<Result<UserModel, Failure>> getCurrentUser() async {
    return executeRequest(
      () => apiService.get(ApiEndpoints.currentUser),
      (data) => UserModel.fromJson(data['user'] as Map<String, dynamic>),
      'Get Current User',
    );
  }

  @override
  Future<Result<UserModel, Failure>> refreshToken() async {
    return executeRequest(
      () => apiService.post(ApiEndpoints.refreshToken),
      (data) => UserModel.fromJson(data['user'] as Map<String, dynamic>),
      'Refresh Token',
    );
  }

  @override
  Future<Result<void, Failure>> resetPassword(String email) async {
    return executeVoidRequest(
      () => apiService.post(
        ApiEndpoints.resetPassword,
        data: {'email': email},
      ),
      'Reset Password',
    );
  }

  @override
  Future<Result<void, Failure>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    return executeVoidRequest(
      () => apiService.post(
        ApiEndpoints.changePassword,
        data: {
          'current_password': currentPassword,
          'new_password': newPassword,
        },
      ),
      'Change Password',
    );
  }

  @override
  Future<Result<UserModel, Failure>> updateProfile({
    String? firstName,
    String? lastName,
    String? avatar,
    Map<String, dynamic>? metadata,
  }) async {
    final data = <String, dynamic>{};
    if (firstName != null) data['first_name'] = firstName;
    if (lastName != null) data['last_name'] = lastName;
    if (avatar != null) data['avatar'] = avatar;
    if (metadata != null) data['metadata'] = metadata;

    return executeRequest(
      () => apiService.put(ApiEndpoints.updateProfile, data: data),
      (responseData) =>
          UserModel.fromJson(responseData['user'] as Map<String, dynamic>),
      'Update Profile',
    );
  }

  @override
  Future<Result<void, Failure>> verifyEmail(String token) async {
    return executeVoidRequest(
      () => apiService.post(
        ApiEndpoints.verifyEmail,
        data: {'token': token},
      ),
      'Verify Email',
    );
  }
}
