import 'package:MARN/features/profile/data/model/profile_model.dart';
import 'package:MARN/features/profile/data/model/profile_settings_model.dart';

abstract class ProfileService {
  Future<ProfileModel> getMyProfile();
  Future<ProfileModel> getMyProfileFromLocalStorage();
  Future<String> changePassword({
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  });

  Future<String> toggleTwoFactorAuth({required String password});
  Future<ProfileSettingsModel> getProfileSettingsInfo();
  Future<ProfileSettingsModel> getProfileSettingsInfoFromLocalStorage();
}
