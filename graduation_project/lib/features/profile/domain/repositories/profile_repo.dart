import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/profile/domain/entities/profile_entity.dart';
import 'package:MARN/features/profile/domain/entities/profile_settings_entity.dart';
import 'package:dartz/dartz.dart';

abstract class ProfileRepo {
  Future<Either<Failure, ProfileEntity>> getMyProfile();
  Future<Either<Failure, ProfileEntity>> getMyProfileFromLocalStorage();
  Future<Either<Failure, String>> changePassword({
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  });
  Future<Either<Failure, String>> toggleTwoFactorAuth({
    required String password,
  });
  Future<Either<Failure, ProfileSettingsEntity>> getProfileSettingsInfo();
  Future<Either<Failure, ProfileSettingsEntity>>
  getProfileSettingsInfoFromLocalStorage();
}
