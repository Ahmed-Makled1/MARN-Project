abstract class UserEntity {
  final String firstName;
  final String lastName;
  final String email;
  final String dateOfBirth;
  final String password;
  final String confirmPassword;
  final String gender;

  UserEntity({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.dateOfBirth,
    required this.password,
    required this.confirmPassword,
    required this.gender,
  });
}