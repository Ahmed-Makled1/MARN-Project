import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/auth/data/data_sources/auth_service.dart';
import 'package:MARN/features/auth/data/models/user_model.dart';
import 'package:MARN/features/auth/domain/repositories/auth_repo.dart';
import 'package:dartz/dartz.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthService authService;
  AuthRepoImpl({required this.authService});
  @override
  Future<Either<Failure, String>> register(UserModel user) async {
    try {
      var response = await authService.register(user);
      return right(response);
    } on ServerFailure catch (e) {
      return left(e);
    } catch (e) {
      return left(
        ServerFailure(errMessage: e.toString(), errors: ["Unexpected error ,please try again!"]),
      );
    }
  }
}
