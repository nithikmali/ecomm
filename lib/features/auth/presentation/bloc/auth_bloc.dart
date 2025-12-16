import 'dart:async';

import 'package:ecomm/features/auth/domain/entities/user_entity.dart';
import 'package:ecomm/features/auth/domain/usecases/auth_use_cases.dart';
import 'package:ecomm/services/session_manager.dart';
import 'package:ecomm/utils/bloc/api_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthUseCases authUseCases;
  final SessionManager sessionManager;

  AuthBloc({required this.authUseCases, required this.sessionManager})
      : super(AuthState(userEntity: ApiState.initial())) {
    on<LoginEvent>(_login);
    on<VerifyEvent>(_verify);
    on<ResetLoginStateEvent>(_resetLoginState);
    on<CheckAuthStatusEvent>(_checkAuthStatus);
    on<LogoutEvent>(_logout);

    // Check auth status on initialization
    add(CheckAuthStatusEvent());
  }

  Future<void> _checkAuthStatus(
      CheckAuthStatusEvent event,
      Emitter<AuthState> emit,
      ) async {
    final isAuthenticated = sessionManager.isAuthenticated();
    final user = sessionManager.getUserEntity;

    if (isAuthenticated && user != null) {
      emit(state.copyWith(
        isAuthenticated: true,
        userEntity: ApiState.success(user),
        loginRequested: false,
      ));
    } else {
      emit(state.copyWith(
        isAuthenticated: false,
        userEntity: ApiState.initial(),
        loginRequested: false,
      ));
    }
  }

  Future<void> _login(LoginEvent event, Emitter<AuthState> emit) async {
    if (event.email.trim().isEmpty) {
      emit(state.copyWith(
        loginRequested: false,
        userEntity: ApiState.initial(),
      ));
      return;
    }

    final data = {
      'email': event.email,
    };

    final result = await authUseCases.loginUseCase.call(data);

    await result.fold(
          (success) async {
        if (success.isSuccess) {
          final message = success.data;
          emit(state.copyWith(loginRequested: true));
          await Fluttertoast.showToast(
            webPosition: "top",
            msg: message ?? 'OTP sent successfully',
            backgroundColor: Colors.green,
          );
        } else {
          emit(state.copyWith(loginRequested: false));
          await Fluttertoast.showToast(
            msg: success.data ?? 'Failed to send OTP',
            backgroundColor: Colors.red,
          );
        }
      },
          (error) async {
        emit(state.copyWith(
          loginRequested: false,
          isAuthenticated: false,
        ));
        await Fluttertoast.showToast(
          webPosition: "top",
          msg: error.message ?? 'Failed to send OTP',
          backgroundColor: Colors.red,
        );
      },
    );
  }

  Future<void> _verify(VerifyEvent event, Emitter<AuthState> emit) async {
    final data = {
      'email': event.email,
      'otp': event.otp,
    };

    final result = await authUseCases.verifyUseCase.call(data);

    await result.fold(
          (success) async {
        if (success.isSuccess) {
          final userData = success.data;

          // Store session with user entity
          await sessionManager.setSession(
            jwtAccessToken: userData?.accessToken,
            jwtRefreshToken: userData?.refreshToken,
            userId: userData?.id.toString(),
            userEntity: userData, // Store the entire user entity
          );

          await Fluttertoast.showToast(
            webPosition: "top",
            msg: 'Logged in successfully',
            backgroundColor: Colors.green,
          );

          emit(state.copyWith(
            loginRequested: false,
            userEntity: ApiState.success(userData!),
            isAuthenticated: true,
          ));
        } else {
          emit(state.copyWith(
            loginRequested: true,
            userEntity: ApiState.error("Verification failed"),
          ));
          await Fluttertoast.showToast(
            webPosition: "top",
            msg: 'Verification failed',
            backgroundColor: Colors.red,
          );
        }
      },
          (error) async {
        emit(state.copyWith(
          loginRequested: true,
          userEntity: ApiState.error(error.message),
        ));
        await Fluttertoast.showToast(
          msg: error.message ?? 'Invalid OTP',
          backgroundColor: Colors.red,
        );
      },
    );
  }

  Future<void> _logout(LogoutEvent event, Emitter<AuthState> emit) async {
    await sessionManager.clearSession();
    emit(state.copyWith(
      loginRequested: false,
      userEntity: ApiState.initial(),
      isAuthenticated: false,
    ));

    await Fluttertoast.showToast(
      webPosition: "top",
      msg: 'Logged out successfully',
      backgroundColor: Colors.green,
    );
  }

  Future<void> _resetLoginState(
      ResetLoginStateEvent event,
      Emitter<AuthState> emit,
      ) async {
    await sessionManager.clearSession();
    emit(state.copyWith(
      loginRequested: false,
      userEntity: ApiState.initial(),
      isAuthenticated: false,
    ));
  }
}