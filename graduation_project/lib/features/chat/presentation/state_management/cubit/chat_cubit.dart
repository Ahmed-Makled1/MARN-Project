import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';
import 'package:MARN/features/chat/domain/repositories/chat_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepo chatRepo;
  ChatCubit({required this.chatRepo}) : super(ChatInitial());

  Future<void> searchUsers(String query) async {
    emit(ChatSearchLoading());
    var result = await chatRepo.searchUsers(query);
    result.fold((failure) {
      emit(ChatSearchFailure(failure: failure));
    }, (users) {
      emit(ChatSearchSuccess(users: users));
    });
  }
}
