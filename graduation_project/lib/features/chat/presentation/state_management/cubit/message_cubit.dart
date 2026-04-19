import 'dart:async';

import 'package:MARN/features/chat/domain/entities/chat_message_entity.dart';
import 'package:MARN/features/chat/domain/repositories/message_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'message_state.dart';

class MessageCubit extends Cubit<MessageState> {
  final MessageRepo messageRepo;
  StreamSubscription? _messageSubscription;
  final List<ChatMessageEntity> _messages = [];
  String? _currentOtherUserId;
  bool _isListening = false;

  MessageCubit({required this.messageRepo}) : super(MessageInitial());

  Future<void> connect() async {
    emit(MessageLoading());
    var result = await messageRepo.connect();
    result.fold((failure) {
      emit(MessageFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }

  Future<void> getChatHistory(String otherUserId) async {
    _currentOtherUserId = otherUserId;
    _messages.clear();
    emit(MessageLoading());
    var result = await messageRepo.getChatHistory(otherUserId);
    result.fold(
      (failure) {
        emit(MessageFailure(errorMessage: failure.errorMessage));
      },
      (messages) {
        _messages.addAll(messages);
        emit(HistoryLoaded(messages: List.from(_messages)));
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
    if (result) {
      emit(MessageSentSuccess());
    } else {
      emit(MessageSentFailed());
    }
  }

  Future<void> inActiveChatWith({required String otherUserId}) async {
    var result = await messageRepo.inActiveChatWith(otherUserId: otherUserId);
    result.fold((failure) {
      emit(MessageFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }

  Future<void> leaveActiveChat({required String otherUserId}) async {
    var result = await messageRepo.leaveActiveChat(otherUserId: otherUserId);
    result.fold((failure) {
      emit(MessageFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }

  Future<void> markChatAsRead({required String otherUserId}) async {
    var result = await messageRepo.markChatAsRead(otherUserId: otherUserId);
    result.fold((failure) {
      emit(MessageFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }

  void onUserOnline(void Function(String userId) callback) {
    messageRepo.onUserOnline((userId) {
      emit(GlobalUserStatusChanged(userId: userId, isOnline: true));
      callback(userId);
    });
  }

  void onUserOffline(void Function(String userId) callback) {
    messageRepo.onUserOffline((userId) {
      emit(GlobalUserStatusChanged(userId: userId, isOnline: false));
      callback(userId);
    });
  }

  void listenToMessages() {
    if (_isListening) return;
    _isListening = true;

    messageRepo.onReceiveMessage();
    messageRepo.onSendMessage();
    onUserOnline((userId) {});
    onUserOffline((userId) {});

    _messageSubscription?.cancel();
    _messageSubscription = messageRepo.stream.listen((message) {
      // Global notification (for ListChatsScreen to refresh)
      emit(GlobalMessageReceived(message: message));

      // Active chat history update
      if (message.senderId == _currentOtherUserId ||
          message.receiverId == _currentOtherUserId) {
        _messages.insert(0, message);
        emit(HistoryLoaded(messages: List.from(_messages)));
      }
    });
  }

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    return super.close();
  }
}
