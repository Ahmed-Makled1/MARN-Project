import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/auth/data/models/user_model.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepo{
  Future<Either<Failure, String>> register(UserModel user);
}