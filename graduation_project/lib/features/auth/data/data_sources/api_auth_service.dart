import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:MARN/core/utilities/api_keys.dart';
import 'package:MARN/features/auth/data/data_sources/auth_service.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/features/auth/data/models/auth_user_model.dart';
import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';

class ApiAuthService implements AuthService {
  final ApiService apiService;

  ApiAuthService({required this.apiService});

  @override
  Future<String> register(AuthUserModel user) async {
    try {
      var response = await apiService.post(
        endPoint: ApiEndPoints.register,
        body: user.toJsonRegister(),
      );

      if (response.statusCode == 201) {
        return response.data["message"] ??
            "Registration successful. Please check your email.";
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    } on ServerFailure catch (e) {
      throw ServerFailure(errMessage: e.errMessage, errors: e.errors);
    } on DioException catch (e) {
      throw ServerFailure.fromDioException(e);
    } catch (e) {
      throw ServerFailure(errMessage: e.toString(), errors: []);
    }
  }

  @override
  Future<AuthUserModel> login(AuthUserModel user) async {
    try {
      var response = await apiService.post(
        endPoint: ApiEndPoints.login,
        body: user.toJsonLogin(),
      );

      if (response.statusCode == 200) {
        return AuthUserModel.fromJson(response.data);
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    } on ServerFailure catch (e) {
      throw ServerFailure(errMessage: e.errMessage, errors: e.errors);
    } on DioException catch (e) {
      throw ServerFailure.fromDioException(e);
    } catch (e) {
      throw ServerFailure(errMessage: e.toString(), errors: []);
    }
  }

  @override
  Future<String> resendConfirmationEmail(String email) async {
    try {
      var response = await apiService.post(
        endPoint: ApiEndPoints.resendConfirmationEmail,
        body: {"email": email},
      );

      if (response.statusCode == 200) {
        return response.data["message"] ??
            "Confirmation email resent successfully.";
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    } on ServerFailure catch (e) {
      throw ServerFailure(errMessage: e.errMessage, errors: e.errors);
    } on DioException catch (e) {
      throw ServerFailure.fromDioException(e);
    } catch (e) {
      throw ServerFailure(errMessage: e.toString(), errors: []);
    }
  }

  @override
  Future<String> forgotPassword(String email) async {
    try {
      var response = await apiService.post(
        endPoint: ApiEndPoints.forgotPassword,
        body: {"email": email},
      );

      if (response.statusCode == 200) {
        return response.data["message"] ??
            "Password reset email sent successfully.";
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    } on ServerFailure catch (e) {
      throw ServerFailure(errMessage: e.errMessage, errors: e.errors);
    } on DioException catch (e) {
      throw ServerFailure.fromDioException(e);
    } catch (e) {
      throw ServerFailure(errMessage: e.toString(), errors: []);
    }
  }

  @override
  Future<String> confirmEmail(String userId, String token) async {
    try {
      var response = await apiService.get(
        endPoint: ApiEndPoints.confirmEmail,
        queryParameters: {"userId": userId, "token": token},
      );

      if (response.statusCode == 200) {
        return response.data["message"] ?? "Email confirmed successfully.";
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    } on ServerFailure catch (e) {
      throw ServerFailure(errMessage: e.errMessage, errors: e.errors);
    } on DioException catch (e) {
      throw ServerFailure.fromDioException(e);
    } catch (e) {
      throw ServerFailure(errMessage: e.toString(), errors: []);
    }
  }

  @override
  Future<AuthUserModel> googleSignIn() async {
    final GoogleSignIn googleSignIn = GoogleSignIn.instance;

    try {
      await googleSignIn.initialize(serverClientId: ApiKeys.googleClientId);

      final account = await googleSignIn.authenticate();

      final auth = account.authentication;

      final idToken = auth.idToken;

      if (idToken == null) {
        throw ServerFailure(errMessage: "No idToken", errors: []);
      }

      final response = await apiService.post(
        endPoint: ApiEndPoints.googleLogin,
        body: {"idToken": idToken},
      );

      if (response.statusCode == 200) {
        return AuthUserModel.fromJson(response.data);
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    } on ServerFailure catch (e) {
      throw ServerFailure(errMessage: e.errMessage, errors: e.errors);
    } on DioException catch (e) {
      throw ServerFailure.fromDioException(e);
    } catch (e) {
      throw ServerFailure(errMessage: e.toString(), errors: []);
    }
  }
}


// void saveData() async {
//   await SharedPreferencesHelper.setString(
//     LocalStorageVariable.token,
//     state.token,
//   );
//   await SharedPreferencesHelper.setString(
//     LocalStorageVariable.expiration,
//     state.expiration,
//   );
// }
