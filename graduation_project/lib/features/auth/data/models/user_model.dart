import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/features/auth/domain/entites/user_entity.dart';

class UserModel extends UserEntity {
  bool? requiresTwoFactor;
  String? twoFactorProvider;
  bool? isExternalLogin;
  String? externalProvider;

  UserModel({
    super.firstName = "",
    super.lastName = "",
    super.email = "",
    super.dateOfBirth = "",
    super.password = "",
    super.confirmPassword = "",
    super.gender = "Unknown",
    super.rememberMe = false,
    super.token = "",
    super.expiration = "",
    this.requiresTwoFactor = false,
    this.twoFactorProvider = "",
    this.isExternalLogin = false,
    this.externalProvider = "",
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['firstName'] ?? "",
      lastName: json['lastName'] ?? "",
      email: json['email'] ?? "",
      dateOfBirth: json['dateOfBirth'] ?? "",
      password: json['password'] ?? "",
      confirmPassword: json['confirmPassword'] ?? "",
      gender: json['gender'] ?? Gender.unknown.value,
      rememberMe: json['rememberMe'] ?? false,
      token: json['data']['token'] ?? "",
      expiration: json['data']['expiration'] ?? "",
      requiresTwoFactor: json['data']['requiresTwoFactor'] ?? false,
      twoFactorProvider: json['data']['twoFactorProvider'] ?? "",
      isExternalLogin: json['data']['isExternalLogin'] ?? false,
      externalProvider: json['data']['externalProvider'] ?? "",
    );
  }

  // factory UserModel.fromEntity(UserEntity user) {
  //   return UserModel(
  //     firstName: user.firstName ?? "",
  //     lastName: user.lastName ?? "",
  //     email: user.email ?? "",
  //     dateOfBirth: user.dateOfBirth ?? "",
  //     password: user.password ?? "",
  //     confirmPassword: user.confirmPassword ?? "",
  //     gender: user.gender ?? Gender.unknown.value,
  //     rememberMe: user.rememberMe ?? false,
  //     token: user.token ?? "",
  //     expiration: user.expiration ?? "",
  //   );
  // }

  Map<String, dynamic> toJsonRegister() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'dateOfBirth': dateOfBirth,
      'password': password,
      'confirmPassword': confirmPassword,
      'gender': gender,
    };
  }

  Map<String, dynamic> toJsonLogin() {
    return {'email': email, 'password': password, 'rememberMe': rememberMe};
  }
}
