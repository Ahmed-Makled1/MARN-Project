import 'package:MARN/core/enums/models/enum_item.dart';

class NotificationEntity {
  final int id;
  final String title;
  final String body;
  final EnumItem? actionType;
  final bool isRead;
  final DateTime createdAt;

  NotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.actionType,
    required this.isRead,
    required this.createdAt,
  });
}
