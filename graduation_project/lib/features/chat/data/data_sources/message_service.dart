import 'package:MARN/features/chat/data/models/chat_message_model.dart';

abstract class MessageService {
  Future<void> connect();
  // send actions
  Future<void> sendMessage({
    required String receiverId,
    required String content,
  });
  Future<List<ChatMessageModel>> getChatHistory(String otherUserId);
  Future<void> inActiveChatWith({required String otherUserId});
  Future<void> leaveActiveChat({required String otherUserId});
  // Future<void> markChatAsRead({required String senderId});
  // listeners
  // void onReceiveMessage(Function(dynamic message) callback);
  // void onSendMessage(Function(dynamic message) callback);
  // void onUserOnline(Function(String userId) callback);
  // void onUserOffline(Function(String userId) callback);
}
