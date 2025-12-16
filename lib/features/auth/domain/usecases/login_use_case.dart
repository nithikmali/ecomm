import 'package:dartz/dartz.dart';
import 'package:ecomm/features/auth/data/repository/auth_repository_impl.dart';
import 'package:ecomm/utils/api/api_error.dart';
import 'package:ecomm/utils/api/api_result.dart';

class LoginUseCase {
  final AuthRepositoryImpl authRepository;

  LoginUseCase({required this.authRepository});

  Future<Either<Result<String>,ApiError>>call(Map<String,dynamic> data) async {
    return await authRepository.login(data);
  }
}