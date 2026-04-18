import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/chat/data/data_sources/chat_service.dart';
import 'package:dartz/dartz.dart';
import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';
import 'package:MARN/features/chat/domain/repositories/chat_repo.dart';

class ChatRepoImpl implements ChatRepo {
  final ChatService chatService;
  ChatRepoImpl({required this.chatService});
  @override
  Future<Either<Failure, List<ChatUserEntity>>> searchUsers(
    String query,
  ) async {
    try {
      final response = await chatService.searchUsers(query);
      return Right(response);
    } catch (e) {
      if (e is Failure) {
        return Left(e);
      }
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ChatUserEntity>>> getUsers() async {
    try {
      final response = await chatService.getUsers();
      return Right(response);
    } catch (e) {
      if (e is Failure) {
        return Left(e);
      }
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }
}
