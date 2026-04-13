import 'package:MARN/features/auth/data/models/user_model.dart';

abstract class AuthService {
  Future<String> register(UserModel user);
  Future<UserModel> login(UserModel user);
  Future<String> confirmEmail(String userId, String token);
  Future<String> resendConfirmationEmail(String email);
  Future<String> forgotPassword(String email);
  Future<UserModel> googleSignIn();
}
