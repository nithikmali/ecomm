import 'package:dartz/dartz.dart';
import 'package:ecomm/features/auth/data/repository/auth_repository_impl.dart';
import 'package:ecomm/features/auth/domain/entities/user_entity.dart';
import 'package:ecomm/utils/api/api_error.dart';
import 'package:ecomm/utils/api/api_result.dart';

class VerifyUseCase {
  final AuthRepositoryImpl authRepository;

  VerifyUseCase({required this.authRepository});

  Future<Either<Result<UserEntity>, ApiError>>call(Map<String,dynamic> data) async {
    return await authRepository.verify(data);

  }
}