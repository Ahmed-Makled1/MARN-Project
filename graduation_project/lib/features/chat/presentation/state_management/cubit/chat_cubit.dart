import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';
import 'package:MARN/features/chat/domain/repositories/chat_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepo chatRepo;
  final List<ChatUserEntity> _users = [];
  ChatCubit({required this.chatRepo}) : super(ChatInitial());

  Future<void> searchUsers({required String query}) async {
    emit(ChatLoading());
    var result = await chatRepo.searchUsers(query: query);
    result.fold(
      (failure) {
        emit(ChatFailure(errorMessage: failure.errorMessage));
      },
      (users) {
        emit(SearchLoaded(users: users));
      },
    );
  }

  Future<void> getUsers({bool silent = false}) async {
    if (!silent) emit(ChatLoading());
    var result = await chatRepo.getUsers();
    result.fold(
      (failure) {
        emit(ChatFailure(errorMessage: failure.errorMessage));
      },
      (users) {
        _users.clear();
        _users.addAll(users);
        emit(GetUsersLoaded(users: List.from(_users)));
      },
    );
  }
}
