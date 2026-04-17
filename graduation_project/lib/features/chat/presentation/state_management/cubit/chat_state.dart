part of 'chat_cubit.dart';

@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class ChatSearchLoading extends ChatState {}

final class ChatSearchSuccess extends ChatState {
  final List<ChatUserEntity> users;
  ChatSearchSuccess({required this.users});
}

final class ChatSearchFailure extends ChatState {
  final String errorMessage;
  ChatSearchFailure({required this.errorMessage});
}

  
