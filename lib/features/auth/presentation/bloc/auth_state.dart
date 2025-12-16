part of 'auth_bloc.dart';


class AuthState {
  final ApiState<UserEntity>? userEntity;
  final bool loginRequested;
  final bool isAuthenticated;

  AuthState({required this.userEntity, this.loginRequested = false, this.isAuthenticated = false});

  AuthState copyWith({
    ApiState<UserEntity>? userEntity,
    bool? loginRequested = false,
    bool? isAuthenticated = false,
  }){
    return AuthState(
        userEntity: userEntity ?? this.userEntity,
        loginRequested: loginRequested ?? this.loginRequested,
        isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}