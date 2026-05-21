import 'package:MARN/core/enums/models/enum_item.dart';
import 'package:MARN/core/enums/models/enum_type.dart';
import 'package:MARN/features/main_layout/domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  final EnumItem type;
  final dynamic data;
  final String? actionId;

  NotificationModel({
    required super.id,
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
    print(json);
    return NotificationModel(
      id: json['id'],
      type: EnumItem.resolve(EnumType.notificationTypes, json['type']),
      title: json['title'],
      body: json['body'],
      data: json['data'],
      actionType: json['actionType'] != null
          ? EnumItem.resolve(EnumType.notificationActionTypes, json['actionType'])
          : null,
      actionId: json['actionId'],
      isRead: json['isRead'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  NotificationEntity toEntity() {
    return NotificationEntity(
      id: id,
      title: title,
      body: body,
      actionType: actionType,
      isRead: isRead,
      createdAt: createdAt,
    );
  }
}
