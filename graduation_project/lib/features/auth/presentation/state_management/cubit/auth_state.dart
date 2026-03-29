part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class RegisterSuccess extends AuthState {
  final String response;
  RegisterSuccess({required this.response});
}

final class LoginSuccess extends AuthState {
  final String token;
  LoginSuccess({required this.token});
}

final class AuthError extends AuthState {
  final String errorMessage;
  final List<dynamic> errors;
  AuthError({required this.errorMessage, this.errors = const []});
}

