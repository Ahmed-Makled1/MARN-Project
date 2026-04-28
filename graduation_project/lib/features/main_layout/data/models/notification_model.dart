import 'package:MARN/core/enums/notification_type.dart';
import 'package:MARN/core/enums/notification_action_type.dart';
import 'package:MARN/features/main_layout/domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  final int id;
  final NotificationType type;
  final dynamic data;
  final String? actionId;

  NotificationModel({
    required this.id,
    required this.type,
    required super.title,
    required super.body,
    required this.data,
    required super.actionType,
    required this.actionId,
    required super.isRead,
    required super.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      type: NotificationTypeX.fromString(json['type']),
      title: json['title'],
      body: json['body'],
      data: json['data'],
      actionType: json['actionType'] != null
          ? NotificationActionTypeX.fromString(json['actionType'])
          : null,
      actionId: json['actionId'],
      isRead: json['isRead'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
