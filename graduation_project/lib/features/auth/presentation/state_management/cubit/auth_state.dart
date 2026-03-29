part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class RegisterLoading extends AuthState {}

final class RegisterSuccess extends AuthState {
  final String response;
  RegisterSuccess({required this.response});
}

final class RegisterError extends AuthState {
  final String errorMessage;
  final List<dynamic> errors;
  RegisterError({required this.errorMessage, this.errors = const []});
}

