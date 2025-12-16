part of 'auth_bloc.dart';

abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String email;

  LoginEvent({required this.email});
}

class VerifyEvent extends AuthEvent {
  final String email;
  final String otp;

  VerifyEvent({required this.email, required this.otp});
}

class LogoutEvent extends AuthEvent {}

class ResetLoginStateEvent extends AuthEvent {}

class CheckAuthStatusEvent extends AuthEvent {}