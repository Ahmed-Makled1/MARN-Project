import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';

class UserChatModel extends ChatUserEntity {
  final String email;
  UserChatModel({
    required super.id,
    required super.userName,
    required super.isOnline,
    required super.unreadCount,
    required this.email,
  });

  factory UserChatModel.fromJson(Map<String, dynamic> json) {
    return UserChatModel(
      id: json['id'],
      userName: json['userName'],
      email: json['email'],
      isOnline: json['isOnline'],
      unreadCount: json['unreadCount'],
    );
  }
}