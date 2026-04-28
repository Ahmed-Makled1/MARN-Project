import 'package:MARN/core/enums/all_enums.dart';

abstract class NotificationEntity {
  final String title;
  final String body;
  final NotificationActionType? actionType;
  final bool isRead;
  final DateTime createdAt;

  NotificationEntity({
    required this.title,
    required this.body,
    required this.actionType,
    required this.isRead,
    required this.createdAt,
  });
}