import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:MARN/features/auth/data/models/user_model.dart';
import 'package:MARN/features/auth/domain/repositories/auth_repo.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.authRepo}) : super(AuthInitial());

  final AuthRepo authRepo;

  Future<void> register(UserModel user) async {
    emit(RegisterLoading());
    var result = await authRepo.register(user);
    result.fold(
      (failure) {
        emit(
          RegisterError(
            errorMessage: failure.errMessage,
            errors: failure.errors,
          ),
        );
      },
      (response) {
        emit(RegisterSuccess(response: response));
      },
    );
    
  }
}
