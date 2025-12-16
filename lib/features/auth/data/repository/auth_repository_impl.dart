import 'package:dartz/dartz.dart';
import 'package:ecomm/features/auth/data/model/user_model.dart';
import 'package:ecomm/features/auth/domain/entities/user_entity.dart';
import 'package:ecomm/features/auth/domain/repository/auth_repository.dart';
import 'package:ecomm/utils/api/api_error.dart';
import 'package:ecomm/utils/api/api_result.dart';
import 'package:ecomm/utils/helpers/helpers.dart';

import '../datasource/auth_remote_data_source.dart';

class AuthRepositoryImpl extends AuthRepository{
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Result<String>, ApiError>> login(Map<String, dynamic> data) async {
    final res = await _remoteDataSource.login(data);
   return res.fold(
            (success)
            {
              if(success.isSuccess){
                final result = success.data;
                return Left(Result.success(result));
              } else {
                return Right(ApiError(message: "Login Request failed"));
              }

            },
            (error)
            {
              return Right(ApiError(message: error.message));
            }
    );

  }

  @override
  Future<Either<Result<UserEntity>, ApiError>> verify(Map<String, dynamic> data) async {
    final res = await _remoteDataSource.verify(data);
   return res.fold(
            (success)
            {
              if(success.isSuccess){
                final result = success.data?.toEntity();

                createLog(success.data);

                return Left(Result.success(result));
              } else {
                return Right(ApiError(message: "Verify Request failed"));
              }

            },
            (error)
            {
              return Right(ApiError(message: error.message));
            }
    );

  }

}