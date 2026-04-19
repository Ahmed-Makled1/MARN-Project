import 'package:MARN/features/chat/data/models/chat_message_model.dart';

abstract class SignalRService {
  Future<void> connect();
  // send actions
  Future<void> sendMessage({
    required String receiverId,
    required String content,
  });
  Future<List<ChatMessageModel>> getChatHistory(String otherUserId);

  // Future<void> markChatAsRead({required String senderId});
  // Future<void> inActiveChatWith({required String senderId});
  // Future<void> leaveActiveChat({required String senderId});
  // listeners
  // void onReceiveMessage(Function(dynamic message) callback);
  // void onSendMessage(Function(dynamic message) callback);
  // void onUserOnline(Function(String userId) callback);
  // void onUserOffline(Function(String userId) callback);
}
