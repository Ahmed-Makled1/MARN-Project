import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';
import 'package:MARN/features/chat/domain/repositories/chat_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepo chatRepo;
  ChatCubit({required this.chatRepo}) : super(ChatInitial());

  Future<void> searchUsers({required String query}) async {
    emit(ChatLoading());
    var result = await chatRepo.searchUsers(query: query);
    result.fold(
      (failure) {
        emit(ChatFailure(errorMessage: failure.errorMessage));
      },
      (users) {
        emit(ChatSearchLoaded(users: users));
      },
    );
  }

  Future<void> getUsers() async {
    emit(ChatLoading());
    var result = await chatRepo.getUsers();
    result.fold(
      (failure) {
        emit(ChatFailure(errorMessage: failure.errorMessage));
      },
      (users) {
        emit(ChatGetUsersLoaded(users: users));
      },
    );
  }
}
