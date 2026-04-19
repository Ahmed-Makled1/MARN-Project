import 'package:MARN/features/chat/domain/entities/chat_message_entity.dart';
import 'package:MARN/features/chat/domain/repositories/message_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'message_state.dart';

class MessageCubit extends Cubit<MessageState> {
  final MessageRepo messageRepo;
  MessageCubit({required this.messageRepo}) : super(MessageInitial());
  
  Future<void> connect() async {
    emit(MessageLoading());
    var result = await messageRepo.connect();
    result.fold((failure) {
      emit(MessageFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }
    Future<void> getChatHistory(String otherUserId) async {
    emit(MessageLoading());
    var result = await messageRepo.getChatHistory(otherUserId);
    result.fold((failure) {
      emit(MessageFailure(errorMessage: failure.errorMessage));
    }, (messages) {
      emit(HistoryLoaded(messages: messages));
    });
  }

  Future<void> sendMessage({
    required String receiverId,
    required String content,
  }) async {
    emit(MessageLoading());
    var result = await messageRepo.sendMessage(
      receiverId: receiverId,
      content: content,
    );
    if (result) {
      emit(MessageSentSuccess());
    } else {
      emit(MessageSentFailed());
    }
  }

  Future<void> inActiveChatWith({required String otherUserId}) async {
    emit(MessageLoading());
    var result = await messageRepo.inActiveChatWith(otherUserId: otherUserId);
    result.fold((failure) {
      emit(MessageFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }

  Future<void> leaveActiveChat({required String otherUserId}) async {
    emit(MessageLoading());
    var result = await messageRepo.leaveActiveChat(otherUserId: otherUserId);
    result.fold((failure) {
      emit(MessageFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }

  Future<void> markChatAsRead({required String otherUserId}) async {
    emit(MessageLoading());
    var result = await messageRepo.markChatAsRead(otherUserId: otherUserId);
    result.fold((failure) {
      emit(MessageFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }
}
