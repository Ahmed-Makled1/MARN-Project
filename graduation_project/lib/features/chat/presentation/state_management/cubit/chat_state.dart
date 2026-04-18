part of 'chat_cubit.dart';

@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class ChatLoading extends ChatState {}

final class ChatSearchLoaded extends ChatState {
  final List<ChatUserEntity> users;
  ChatSearchLoaded({required this.users});
}
final class ChatGetUsersLoaded extends ChatState {
  final List<ChatUserEntity> users;
  ChatGetUsersLoaded({required this.users});
}

final class ChatFailure extends ChatState {
  final String errorMessage;
  ChatFailure({required this.errorMessage});
}

  
