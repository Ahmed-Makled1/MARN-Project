abstract class ChatUserEntity {
  final String id;
  final String userName;
  final bool isOnline;
  final int unreadCount;
  // final String? lastMessage;

  ChatUserEntity({
    required this.id,
    required this.userName,
    required this.isOnline,
    required this.unreadCount,
    // this.lastMessage,
  });
}