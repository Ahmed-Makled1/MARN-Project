import 'package:MARN/features/main_layout/domain/entities/signalr_notification_entity.dart';

class SignalrNotificationModel extends SignalrNotificationEntity {
  final String? userId;
  final int? userType;
  final int? type;
  final dynamic data;
  final int? actionType;
  final dynamic actionId;
  final bool? saveInDB;

  SignalrNotificationModel({
    required super.title,
    required super.body,
    this.userId,
    this.userType,
    this.type,
    this.data,
    this.actionType,
    this.actionId,
    this.saveInDB,
  });

  factory SignalrNotificationModel.fromSignalR(Map<String, dynamic> json) {
    return SignalrNotificationModel(
      title: json['title'],
      body: json['body'],
      // userId: json['userId'],
      // userType: json['userType'],
      // type: json['type'],
      // data: json['data'],
      // actionType: json['actionType'],
      // actionId: json['actionId'],
      // saveInDB: json['saveInDB'],
    );
  }

  SignalrNotificationEntity toEntity() {
    return SignalrNotificationEntity(title: title, body: body);
  }
}
