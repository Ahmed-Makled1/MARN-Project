import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/chat/domain/entities/chat_message_entity.dart';
import 'package:dartz/dartz.dart';

abstract class MessageRepo {
  // signalr calls
  Future<Either<Failure, void>> connect();
  Future<bool> sendMessage({
    required String receiverId,
    required String content,
  });
  Future<Either<Failure, List<ChatMessageEntity>>> getChatHistory(
    String otherUserId,
  );
  Future<Either<Failure, void>> markChatAsRead({required String otherUserId});
  Future<Either<Failure, void>> inActiveChatWith({required String otherUserId});
  Future<Either<Failure, void>> leaveActiveChat({required String otherUserId});
  // listeners
  void onReceiveMessage();
  void onSendMessage();
  void onUserOnline(void Function(String userId) callback);
  void onUserOffline(void Function(String userId) callback);
  Stream<ChatMessageEntity> get stream;
}
