import 'package:MARN/features/auth/data/models/user_model.dart';

abstract class AuthService {
  Future<String> register(UserModel user);
}
