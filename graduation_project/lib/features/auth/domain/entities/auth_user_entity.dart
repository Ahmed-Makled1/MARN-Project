abstract class AuthUserEntity {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? dateOfBirth;
  final String? password;
  final String? confirmPassword;
  final String? gender;
  final bool? rememberMe;
  final String? token;
  String? expiration;

  AuthUserEntity({
    this.firstName,
    this.lastName,
    this.email,
    this.dateOfBirth,
    this.password,
    this.confirmPassword,
    this.gender,
    this.rememberMe,
    this.token,
    this.expiration,
  });
}
