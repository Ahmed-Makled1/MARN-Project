import 'package:MARN/features/auth/domain/entites/user_entity.dart';

class UserModel extends UserEntity {

  UserModel({
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.dateOfBirth,
    required super.password,
    required super.confirmPassword,
    required super.gender,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      dateOfBirth: json['dateOfBirth'],
      password: json['password'],
      confirmPassword: json['confirmPassword'],
      gender: json['gender'],
    );
  }

  Map<String, dynamic> toJson() {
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
}