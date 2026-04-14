import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/auth/domain/entities/auth_user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepo {
  Future<Either<Failure, String>> register(
    String firstName,
    String lastName,
    String email,
    String dateOfBirth,
    String password,
    String confirmPassword,
    String gender,
  );
  Future<Either<Failure, AuthUserEntity>> login(
    String email,
    String password,
    bool rememberMe,
  );

  Future<Either<Failure, String>> resendConfirmationEmail(String email);

  Future<Either<Failure, String>> forgotPassword(String email);

  Future<Either<Failure, String>> confirmEmail(String userId, String token);

  Future<Either<Failure, AuthUserEntity>> googleSignIn();
}
