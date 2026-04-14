import 'package:MARN/features/chat/data/models/chat_user_model.dart';

abstract class ChatService {
  Future<List<UserChatModel>> getUsers();
  Future<List<UserChatModel>> searchUsers(String query);
  // Future<List<MessageEntity>> getChatHistory(String otherUserId) ;
  Future<void> handelFCMToken();
}
