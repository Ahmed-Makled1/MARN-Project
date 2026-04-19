abstract class ChatUserEntity {
  final String id;
  final bool isDeleted;
  final String userName;
  final String? profileImage;
  final bool isOnline;
  final int unreadCount;
  final LastMessageEntity? lastMessage;

  ChatUserEntity({
    required this.id,
    required this.isDeleted,
    required this.userName,
    required this.profileImage,
    required this.isOnline,
    required this.unreadCount,
    required this.lastMessage,
  });
}

class LastMessageEntity {
  final String content;
  final String sentAt;
  final bool isMine;

  LastMessageEntity({
    required this.content,
    required this.sentAt,
    required this.isMine,
  });
}
