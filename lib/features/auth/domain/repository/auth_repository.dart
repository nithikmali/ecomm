


import 'package:ecomm/features/auth/domain/entities/user_entity.dart';

import '../../../../utils/api/api_error.dart';
import '../../../../utils/api/api_result.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Result<String>, ApiError>> login(Map<String, dynamic> data);
  Future<Either<Result<UserEntity>, ApiError>> verify(Map<String, dynamic> data);

}