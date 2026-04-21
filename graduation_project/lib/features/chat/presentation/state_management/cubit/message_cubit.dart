import 'dart:async';
import 'package:MARN/features/chat/domain/entities/chat_message_entity.dart';
import 'package:MARN/features/chat/domain/repositories/message_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'message_state.dart';

class MessageCubit extends Cubit<MessageState> {
  final MessageRepo messageRepo;
  MessageCubit({required this.messageRepo}) : super(MessageInitial());
  Future<void> connect() async {
    var result = await messageRepo.connect();
    result.fold(
      (failure) => emit(MessageFailure(errorMessage: failure.errorMessage)),
      (_) => null,
    );
  }

  Future<void> getChatHistory(String otherUserId) async {
    emit(MessageLoading());
    var result = await messageRepo.getChatHistory(otherUserId);
    result.fold(
      (failure) => emit(MessageFailure(errorMessage: failure.errorMessage)),
      (messages) {
        emit(HistoryLoaded(messages: messages));
      },
    );
  }

  Future<void> sendMessage({
    required String receiverId,
    required String content,
  }) async {
    var result = await messageRepo.sendMessage(
      receiverId: receiverId,
      content: content,
    );
    result.fold(
      (_) => emit(MessageSentFailed()),
      (_) => emit(MessageSentSuccess()),
    );
  }

  Future<void> activeChatWith({required String otherUserId}) async {
    await messageRepo.activeChatWith(otherUserId: otherUserId);
  }

  Future<void> leaveActiveChat({required String otherUserId}) async {
    await messageRepo.leaveActiveChat(otherUserId: otherUserId);
  }

  Future<void> markChatAsRead({required String otherUserId}) async {
    await messageRepo.markChatAsRead(otherUserId: otherUserId);
  }

  StreamSubscription? _subscription;
  void listenToNewMessages() {
    _subscription = messageRepo.messageStream.listen((message) {
      if (isClosed) return;
      emit(ListenToMessages(message: message));
    });
  }

  @override
  Future<void> close() {
    messageRepo.dispose();
    _subscription?.cancel();
    return super.close();
  }
}
