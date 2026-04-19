import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/chat/data/data_sources/message_service.dart';
import 'package:MARN/features/chat/domain/entities/chat_message_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:MARN/features/chat/domain/repositories/message_repo.dart';

class MessageRepoImpl implements MessageRepo {
  final SignalRService signalRService;
  MessageRepoImpl({required this.signalRService});
  // signalr calls
  @override
  Future<Either<Failure, void>> connect() async {
    try {
      await signalRService.connect();
      return right(null);
    } on Failure catch (e) {
      return Left(e);
    }
  }

  @override
  Future<bool> sendMessage({
    required String receiverId,
    required String content,
  }) async {
    try {
      await signalRService.sendMessage(
        receiverId: receiverId,
        content: content,
      );
      return true;
    } on Failure {
      return false;
    }
  }

  // @override
  // Future<Either<Failure, void>> markChatAsRead({
  //   required String senderId,
  // }) async {
  //   try {
  //     await signalRService.markChatAsRead(senderId: senderId);
  //     return right(null);
  //   } catch (e) {
  //     if (e is Failure) {
  //       return Left(e);
  //     }
  //     return Left(ServerFailure(errorMessage: e.toString()));
  //   }
  // }

  // @override
  // Future<Either<Failure, void>> inActiveChatWith({
  //   required String senderId,
  // }) async {
  //   try {
  //     await signalRService.inActiveChatWith(senderId: senderId);
  //     return right(null);
  //   } catch (e) {
  //     if (e is Failure) {
  //       return Left(e);
  //     }
  //     return Left(ServerFailure(errorMessage: e.toString()));
  //   }
  // }

  // @override
  // Future<Either<Failure, void>> leaveActiveChat({
  //   required String senderId,
  // }) async {
  //   try {
  //     await signalRService.leaveActiveChat(senderId: senderId);
  //     return right(null);
  //   } catch (e) {
  //     if (e is Failure) {
  //       return Left(e);
  //     }
  //     return Left(ServerFailure(errorMessage: e.toString()));
  //   }
  // }


  // api calls
  @override
  Future<Either<Failure, List<ChatMessageEntity>>> getChatHistory(
    String otherUserId,
  ) async {
    try {
      final response = await signalRService.getChatHistory(otherUserId);
      return Right(response);
    } on Failure catch (e) {
      return Left(e);
    }
  }
}
