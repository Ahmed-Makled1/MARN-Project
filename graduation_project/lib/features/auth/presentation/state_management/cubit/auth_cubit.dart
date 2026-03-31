import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:MARN/features/auth/domain/repositories/auth_repo.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.authRepo}) : super(AuthInitial());

  final AuthRepo authRepo;

  Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String dateOfBirth,
    required String password,
    required String confirmPassword,
    required String gender,
  }) async {
    emit(AuthLoading());
    var result = await authRepo.register(
      firstName,
      lastName,
      email,
      dateOfBirth,
      password,
      confirmPassword,
      gender,
    );
    result.fold(
      (failure) {
        emit(
          AuthError(errorMessage: failure.errMessage, errors: failure.errors),
        );
      },
      (response) {
        emit(RegisterSuccess(response: response));
      },
    );
  }

  Future<void> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    emit(AuthLoading());
    var result = await authRepo.login(email, password, rememberMe);
    result.fold(
      (failure) {
        emit(
          AuthError(errorMessage: failure.errMessage, errors: failure.errors),
        );
      },
      (user) {
        emit(
          LoginSuccess(
            token: user.token ?? "Unauthorized User",
            expiration: user.expiration ?? "Unauthorized User",
          ),
        );
      },
    );
  }
}
