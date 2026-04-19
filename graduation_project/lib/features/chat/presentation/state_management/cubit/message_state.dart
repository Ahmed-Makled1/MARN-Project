part of 'message_cubit.dart';

@immutable
sealed class MessageState {}

final class MessageInitial extends MessageState {}

final class MessageLoading extends MessageState {}

final class MessageFailure extends MessageState {
  final String errorMessage;
  MessageFailure({required this.errorMessage});
}

final class MessageSentSuccess extends MessageState {}

final class MessageSentFailed extends MessageState {}

final class HistoryLoaded extends MessageState {
  final List<ChatMessageEntity> messages;
  HistoryLoaded({required this.messages});
}

final class MessageReceived extends MessageState {
  final ChatMessageEntity message;
  MessageReceived({required this.message});
}

final class MessageSent extends MessageState {
  final ChatMessageEntity message;
  MessageSent({required this.message});
}

final class GlobalMessageReceived extends MessageState {
  final ChatMessageEntity message;
  GlobalMessageReceived({required this.message});
}

final class GlobalUserStatusChanged extends MessageState {
  final String userId;
  final bool isOnline;
  GlobalUserStatusChanged({required this.userId, required this.isOnline});
}
