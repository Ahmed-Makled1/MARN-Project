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
