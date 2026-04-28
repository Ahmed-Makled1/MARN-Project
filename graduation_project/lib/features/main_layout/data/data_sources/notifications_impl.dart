import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:MARN/features/main_layout/data/models/notification_model.dart';
import 'package:MARN/features/main_layout/data/data_sources/notifications_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationsServiceImpl implements NotificationService {
  final ApiService apiService;

  NotificationsServiceImpl({required this.apiService});
  @override
  Future<List<NotificationModel>> getNotifications() {
    return handleRequest(() async {
      var response = await apiService.get(
        endPoint: ApiEndPoints.getNotifications,
      );
      if (response.statusCode == 200) {
        return List<NotificationModel>.from(
          response.data["data"].map((x) => NotificationModel.fromJson(x)),
        );
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<void> initAndSyncFCMToken() async {
    await handleRequest(() async {
      final status = await FirebaseMessaging.instance.requestPermission();
      if (status.authorizationStatus != AuthorizationStatus.authorized) return;

      Future<void> sendToken(String token) async {
        print("token: $token");
        final response = await apiService.post(
          endPoint: ApiEndPoints.saveFCM,
          body: {"token": token},
        );
        if (response.statusCode != 200) {
          throw ServerFailure.fromResponse(response.statusCode!, response.data);
        }
      }

      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) {
        await sendToken(token);
      }

      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
        await sendToken(newToken);
      });
    });
  }

  @override
  Future<void> deleteFCMToken() async {
    await handleRequest(() async {
      final token = await FirebaseMessaging.instance.getToken();
      if (token == null) return;

      final response = await apiService.delete(
        endPoint: ApiEndPoints.removeFCM,
        body: {"token": token},
      );

      if (response.statusCode != 200) {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<void> handelNotification(
    void Function(RemoteMessage) handleRemoteMessage,
  ) async {
    Future<void> handleBackgroundMessage() async {
      FirebaseMessaging.onMessageOpenedApp.listen((message) {
        handleRemoteMessage(message);
      });
    }

    Future<void> handleTerminatedMessage() async {
      RemoteMessage? initialMessage = await FirebaseMessaging.instance
          .getInitialMessage();

      if (initialMessage != null) {
        handleRemoteMessage(initialMessage);
      }
    }

    handleBackgroundMessage();
    handleTerminatedMessage();
  }
}
