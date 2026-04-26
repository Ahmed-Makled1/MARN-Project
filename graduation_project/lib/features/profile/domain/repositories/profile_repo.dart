import 'dart:io';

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
  Future<Either<Failure, String>> editBasicProfile({
    required String firstName,
    required String lastName,
    required String? phoneNumber,
    required DateTime? dateOfBirth,
    required String gender,
    required String language,
    required String country,
    required String? bio,
    required File? profileImage,
  });
    Future<Either<Failure, String>> editIdentityProfile({
    required File frontIdImage,
    required File backIdImage,
    required String nationalIDNumber,
    required String arabicFullName,
    required String arabicAddress,
  });
}
