import 'package:MARN/features/main_layout/data/models/notification_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

abstract class NotificationService {
  Future<List<NotificationModel>> getNotifications();
  Future<void> initAndSyncFCMToken();
  Future<void> deleteFCMToken();
  Future<void> handelNotification(
    void Function(RemoteMessage) handleRemoteMessage,
  );

  // Future<List<NotificationModel>> getUnreadNotifications();
  // Future<List<NotificationModel>> getReadNotifications();
  // Future<List<NotificationModel>> getNotificationsByPage(int page);
  // Future<List<NotificationModel>> getUnreadNotificationsByPage(int page);
  // Future<List<NotificationModel>> getReadNotificationsByPage(int page);
  // Future<NotificationModel> getNotificationById(int id);
  // Future<void> markAllNotificationsAsRead();
  // Future<void> markNotificationAsRead(int id);
  // Future<void> markAllNotificationsAsUnread();
  // Future<void> markNotificationAsUnread(int id);
}
