import 'package:ecomm/features/auth/domain/usecases/login_use_case.dart';
import 'package:ecomm/features/auth/domain/usecases/verify_use_case.dart';

class AuthUseCases {
  final LoginUseCase loginUseCase;
  final VerifyUseCase verifyUseCase;


  AuthUseCases({required this.loginUseCase,required  this.verifyUseCase});
}