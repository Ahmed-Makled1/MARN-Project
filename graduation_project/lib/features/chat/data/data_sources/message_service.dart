import 'package:MARN/features/chat/data/models/chat_message_model.dart';

abstract class MessageService {
  // hub connection
  Future<void> connect();
  Stream<ChatMessageModel> get stream;
  // api calls
  Future<void> sendMessage({
    required String receiverId,
    required String content,
  });
  // hub actions
  Future<List<ChatMessageModel>> getChatHistory(String otherUserId);
  Future<void> inActiveChatWith({required String otherUserId});
  Future<void> leaveActiveChat({required String otherUserId});
  Future<void> markChatAsRead({required String otherUserId});
  // listeners
  void onReceiveMessage();
  void onSendMessage();
  void onUserOnline(void Function(String userId) callback);
  void onUserOffline(void Function(String userId) callback);
}
