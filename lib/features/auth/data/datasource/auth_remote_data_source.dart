// lib/features/auth/data/datasources/auth_remote_data_source.dart

import 'package:ecomm/features/auth/data/model/user_model.dart';
import 'package:ecomm/utils/network/network_api_service.dart';
import 'package:dartz/dartz.dart';

import '../../../../utils/api/api_error.dart';
import '../../../../utils/api/api_result.dart';
import '../../../base/data/datasource/base_remote_data_source.dart';

class AuthRemoteDataSource extends BaseRemoteDataSource {
  final NetworkServicesApi _api;

  AuthRemoteDataSource({NetworkServicesApi? api})
      : _api = api ?? NetworkServicesApi();

  /// Login - Sends OTP to email
  Future<Either<Result<String>, ApiError>> login(
      Map<String, dynamic> data,
      ) async {
    return execute<String>(
      apiCall: () => _api.postApi('/auth/login', data),
      onSuccess: (response) {
        // Response is already decoded by Dio
        final message = response['message'] ?? 'OTP sent successfully';
        return message;
      },
      operationName: 'Login',
    );
  }

  /// Verify - Verifies OTP and returns user data
  Future<Either<Result<UserModel>, ApiError>> verify(
      Map<String, dynamic> data,
      ) async {
    return execute<UserModel>(
      apiCall: () => _api.postApi('/auth/verify', data),
      onSuccess: (response) {
        // Parse user from response
        final userData = response['data'];
        return UserModel.fromJson(userData);
      },
      operationName: 'Verify',
    );
  }
}